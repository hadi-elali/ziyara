import { WakeUpCallPanel } from '@/features/wake-up-call/WakeUpCallPanel';
import { router } from "expo-router";
import { Pressable, ScrollView, StyleSheet, View } from "react-native";
import { Button } from "@/components/ui/button";
import { Screen } from "@/components/ui/screen";
import { Section } from "@/components/ui/section";
import { ThemedText } from "@/components/themed-text";
import { Colors, Spacing } from "@/constants/theme";
import { usePlaceCatalog } from "@/features/places/place-catalog";
import type { Place } from "@/domain/types";
import { useAuth } from "@/features/auth/auth-context";
import { useBusManagement } from "@/features/bus-management/bus-management-context";
import { DailyProgramHome } from "@/features/daily-program/DailyProgramHome";
import { useEmergencyInboxAlert } from "@/features/emergency/use-emergency-inbox-alert";
import { useI18n } from "@/features/i18n/i18n";
import { useGroupCheck } from "@/features/group-check/group-check-context";
import { localizeCityName, localizePlace } from "@/features/i18n/localizedData";
import {
  busRoute,
  cityRoute,
  emergencyRoute,
  groupRoute,
} from "@/features/navigation/routes";
import { PlaceImageCard } from "@/features/places/PlaceImageCard";
import { useQuestionRound } from "@/features/question-round/question-round-context";
import { useTheme } from "@/hooks/use-theme";
import { useTripGroups } from "@/features/trip-groups/trip-group-context";
import { SymbolIcon } from "@/components/ui/symbol-icon";
import { useThemeMode } from "@/features/theme/theme-mode";
import AsyncStorage from "@react-native-async-storage/async-storage";

const featuredSlugs = [
  "shrine-imam-hussain",
  "shrine-imam-ali",
  "masjid-al-kufa",
  "shrine-kadhimayn",
];

function isPlace(place: Place | undefined): place is Place {
  return Boolean(place);
}

export default function HomeScreen() {
  const { places: allPlaces } = usePlaceCatalog();
  const theme = useTheme();
  const { language, t } = useI18n();
  const { isAdmin, profile, session } = useAuth();
  const { activeTrip: activeBusTrip, participants: busParticipants } = useBusManagement();
  const hasBusAssignment = busParticipants.some((participant) => participant.profile_id === profile?.id);
  const { activeCheck, currentResponse } = useGroupCheck();
  const { groups: tripGroups } = useTripGroups();
  const {
    hasSyncError: hasEmergencyInboxSyncError,
    hasUnreadMessages: hasUnreadEmergencyMessages,
    refresh: refreshEmergencyInbox,
    syncErrorMessage: emergencyInboxSyncErrorMessage,
  } = useEmergencyInboxAlert();
  const {  resolvedTheme: scheme } = useThemeMode();
  const colors = Colors[scheme];
  const {
    activeRound,
    canSubmitQuestion,
    hasSyncError: hasQuestionRoundSyncError,
    refresh: refreshQuestionRound,
    syncErrorMessage: questionRoundSyncErrorMessage,
  } = useQuestionRound();
  const ownTripGroups = tripGroups.filter(
    (group) => group.is_current_user_member,
  );
  const hasPendingLeaderLocationRequest = ownTripGroups.some(
    (group) =>
      group.is_current_user_leader &&
      group.location_request?.status === "pending",
  );
  const featuredPlaces = featuredSlugs
    .map((slug) => allPlaces.find((place) => place.slug === slug))
    .filter(isPlace)
    .map((place) => localizePlace(place, language));
  const cities = [...new Set(["Kadhimayn", "Samarra", "Balad", "Karbala", "Najaf", "Kufa", ...allPlaces.map((place) => place.city)])];

  return (
    <>
    <Screen>
      {session && isAdmin ? (
        <Button
          icon="people"
          label={t("settings.openAdmin")}
          onPress={() => router.push("/admin")}
        />
      ) : null}
      {session ? <WakeUpCallPanel compact /> : null}
      {session ? (
        <View
          style={[
            styles.hero,
            {
              backgroundColor: "#618764",
              flex: 1,
            },
          ]}
        >
          <DailyProgramHome />
        </View>
      ) : null}

      {session && hasUnreadEmergencyMessages ? (
        <View
          accessibilityLiveRegion="polite"
          style={[
            styles.notice,
            { backgroundColor: theme.dangerSoft, borderColor: theme.danger },
          ]}
        >
          <ThemedText type="heading">{t("emergency.staffHomeTitle")}</ThemedText>
          <ThemedText themeColor="textSecondary">
            {t("emergency.staffHomeBody")}
          </ThemedText>
          <Button
            icon="alarm"
            label={t("emergency.staffOpen")}
            onPress={() => router.push(emergencyRoute())}
          />
        </View>
      ) : null}

      {session && hasEmergencyInboxSyncError && !hasUnreadEmergencyMessages ? (
        <View
          accessibilityLiveRegion="polite"
          style={[
            styles.notice,
            { backgroundColor: theme.warningSoft, borderColor: theme.warning },
          ]}
        >
          <ThemedText type="heading">{t("emergency.syncErrorTitle")}</ThemedText>
          <ThemedText themeColor="textSecondary">
            {emergencyInboxSyncErrorMessage ?? t("emergency.feedback.error")}
          </ThemedText>
          <Button
            icon="refresh"
            label={t("emergency.retry")}
            onPress={() => void refreshEmergencyInbox()}
            variant="secondary"
          />
        </View>
      ) : null}

      {session && activeCheck && !profile?.is_sick && !profile?.is_battery_empty ? (
        <View
          style={[
            styles.notice,
            { backgroundColor: theme.warningSoft, borderColor: theme.warning },
          ]}
        >
          <ThemedText type="heading">{t("groupCheck.homeTitle")}</ThemedText>
          <ThemedText themeColor="textSecondary">
            {t("groupCheck.homeBody")}
          </ThemedText>
          <Button
            icon="confirm"
            label={t(
              currentResponse === null
                ? "groupCheck.openForm"
                : "groupCheck.changeAnswer",
            )}
            onPress={() => router.push("/check-in")}
          />
        </View>
      ) : null}

      {session && activeBusTrip?.bus_selection_started_at ? (
        <View
          style={[
            styles.notice,
            { backgroundColor: theme.accentSoft, borderColor: theme.accent },
          ]}
        >
          <ThemedText type="heading">{t("bus.homeTitle")}</ThemedText>
          <ThemedText themeColor="textSecondary">
            {t(hasBusAssignment ? "bus.homeBody" : "bus.selection.homeBody")}
          </ThemedText>
          <Button
            icon="bus"
            label={t("bus.open")}
            onPress={() => router.push(busRoute())}
          />
        </View>
      ) : null}

      {session && ownTripGroups.length > 0 ? (
        <View
          style={[
            styles.notice,
            hasPendingLeaderLocationRequest
              ? {
                  backgroundColor: theme.warningSoft,
                  borderColor: theme.warning,
                }
              : {
                  backgroundColor: theme.accentSoft,
                  borderColor: theme.accent,
                },
          ]}
        >
          <ThemedText type="heading">
            {t(
              hasPendingLeaderLocationRequest
                ? "tripGroups.homeRequestTitle"
                : "tripGroups.homeTitle",
            )}
          </ThemedText>
          <ThemedText themeColor="textSecondary">
            {t(
              hasPendingLeaderLocationRequest
                ? "tripGroups.homeRequestBody"
                : "tripGroups.homeBody",
              { count: ownTripGroups.length },
            )}
          </ThemedText>
          <ThemedText type="smallBold">{ownTripGroups.map((group) => group.name).join(', ') || t('tripGroups.emptyTitle')}</ThemedText>
          <Button
            icon="people"
            label={t("tripGroups.open")}
            onPress={() => router.push(groupRoute())}
          />
        </View>
      ) : null}

      {session && activeRound && canSubmitQuestion ? (
        <View
          style={[
            styles.notice,
            { backgroundColor: theme.accentSoft, borderColor: theme.accent },
          ]}
        >
          <ThemedText type="heading">{t("questionRound.homeTitle")}</ThemedText>
          <ThemedText type="smallBold">
            {t(`questionRound.audience.${activeRound.target_member_type ?? 'all'}`)}
          </ThemedText>
          <ThemedText themeColor="textSecondary">
            {t("questionRound.homeBody")}
          </ThemedText>
          <Button
            icon="question"
            label={t("questionRound.openForm")}
            onPress={() => router.push("/question-round")}
          />
        </View>
      ) : null}

      {session && hasQuestionRoundSyncError && !activeRound ? (
        <View
          style={[
            styles.notice,
            { backgroundColor: theme.warningSoft, borderColor: theme.warning },
          ]}
        >
          <ThemedText type="heading">
            {t("questionRound.syncErrorTitle")}
          </ThemedText>
          <ThemedText themeColor="textSecondary">
            {questionRoundSyncErrorMessage}
          </ThemedText>
          <Button
            icon="refresh"
            label={t("groupCheck.retry")}
            onPress={() => void refreshQuestionRound()}
            variant="secondary"
          />
        </View>
      ) : null}

      <Section title={t("home.importantCities")}>
        <ScrollView
          style={styles.cityGrid}
          contentContainerStyle={{ gap: Spacing.two }}
          horizontal
          showsHorizontalScrollIndicator={false}
        >
          {cities.map((city) => (
            <Pressable
              accessibilityRole="button"
              key={city}
              onPress={() => router.push(cityRoute(city))}
              style={({ pressed }) => [
                styles.cityPill,
                {
                  backgroundColor: theme.accent,
                  borderColor: theme.border,
                },
                pressed && styles.pressed,
              ]}
            >
              <ThemedText type="smallBold" style={{ color: theme.background }}>
                {localizeCityName(city, language)}
              </ThemedText>
            </Pressable>
          ))}
        </ScrollView>
      </Section>

      <Section title={t("home.featuredPlaces")}>
        <View style={styles.list}>
          {featuredPlaces.map((place) => (
            <PlaceImageCard key={place.id} place={place} />
          ))}
        </View>
      </Section>

    </Screen>
    {session  ? (
        <Pressable
          accessibilityLabel={t('emergency.homeButton')}
          accessibilityRole="button"
          onPress={() => router.push(emergencyRoute())}
          style={({ pressed }) => [
            styles.emergencyButton,
            {
              backgroundColor: colors.danger,
              borderColor: colors.surface,
              shadowColor: colors.text,
            },
            pressed && styles.emergencyButtonPressed,
          ]}>
          <SymbolIcon color={colors.surface} name="alarm" size={25} />
        </Pressable>
      ) : null}
      </>
  );
}

const styles = StyleSheet.create({
  hero: {
    borderRadius: 8,
    gap: Spacing.four,
    padding: Spacing.four,
    borderWidth: 0.2,
  },
  heroText: {
    gap: Spacing.two,
  },
  title: {
    maxWidth: 640,
  },
  actions: {
    flex: 1,
    flexDirection: "row",
    gap: Spacing.two,
  },
  cityGrid: {
    flexDirection: "row",
  },
  cityPill: {
    minHeight: 44,
    justifyContent: "center",
    borderRadius: 10,
    borderWidth: 1,
    paddingHorizontal: Spacing.three,
  },
  list: {
    gap: Spacing.three,
  },
  notice: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.two,
    padding: Spacing.three,
  },
  pressed: {
    opacity: 0.72,
  },
   emergencyButton: {
    alignItems: 'center',
    borderRadius: 26,
    borderWidth: 2,
    elevation: 6,
    height: 52,
    justifyContent: 'center',
    position: 'absolute',
    right: Spacing.three,
    shadowOffset: { height: 2, width: 0 },
    shadowOpacity: 0.28,
    shadowRadius: 5,
    top: '50%',
    transform: [{ translateY: -26 }],
    width: 52,
    zIndex: 20,
  },
  emergencyButtonPressed: {
    opacity: 0.72,
    transform: [{ translateY: -26 }, { scale: 0.96 }],
  },
});
