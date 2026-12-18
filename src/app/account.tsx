import { router } from "expo-router";
import { useState } from "react";
import {
  ActivityIndicator,
  Keyboard,
  KeyboardAvoidingView,
  Modal,
  Platform,
  Pressable,
  ScrollView,
  StyleSheet,
  TextInput,
  TouchableWithoutFeedback,
  View,
} from "react-native";

import { ThemedText } from "@/components/themed-text";
import { ThemedView } from "@/components/themed-view";
import { Section } from "@/components/ui/section";
import { Spacing } from "@/constants/theme";
import { useAuth } from "@/features/auth/auth-context";
import { LuggageCountField } from "@/features/auth/LuggageCountField";
import { capLuggageDraft, getLuggageCount } from "@/features/auth/luggage-count";
import { RequireAuth } from "@/features/auth/RequireAuth";
import {
  getPartySize,
  PartySizeField,
} from "@/features/auth/PartySizeField";
import { useI18n } from "@/features/i18n/i18n";
import { SimCardCountField } from "@/features/auth/SimCardCountField";
import { getSimCardCount } from "@/features/auth/sim-card-count";
import { getOriginalErrorMessage } from "@/features/network/supabase-read";
import { useTheme } from "@/hooks/use-theme";

type FeedbackState = {
  isError: boolean;
  message: string;
} | null;

type TravelCountField = "partySize" | "luggage" | "carryOn" | "simCard";

export default function AccountScreen() {
  return (
    <RequireAuth returnTo="/account">
      <AccountContent />
    </RequireAuth>
  );
}

function AccountContent() {
  const theme = useTheme();
  const { t } = useI18n();
  const {
    changeEmail,
    changePassword,
    deleteAccount,
    profile,
    updateCarryOnCount,
    updateLuggageCount,
    updatePartySize,
    updateSimCardCount,
    user,
  } = useAuth();
  const [countDrafts, setCountDrafts] = useState<Partial<Record<TravelCountField, string>>>({});
  const [countFeedback, setCountFeedback] = useState<Partial<Record<TravelCountField, FeedbackState>>>({});
  const [savingCount, setSavingCount] = useState<TravelCountField | null>(null);
  const [newEmail, setNewEmail] = useState("");
  const [emailPassword, setEmailPassword] = useState("");
  const [emailFeedback, setEmailFeedback] = useState<FeedbackState>(null);
  const [isChangingEmail, setIsChangingEmail] = useState(false);
  const [currentPassword, setCurrentPassword] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [passwordConfirmation, setPasswordConfirmation] = useState("");
  const [passwordFeedback, setPasswordFeedback] = useState<FeedbackState>(null);
  const [isChangingPassword, setIsChangingPassword] = useState(false);
  const [deleteFeedback, setDeleteFeedback] = useState<FeedbackState>(null);
  const [isDeleteDialogVisible, setIsDeleteDialogVisible] = useState(false);
  const [isDeleting, setIsDeleting] = useState(false);

  const inputStyle = [
    styles.input,
    {
      backgroundColor: theme.background,
      borderColor: theme.border,
      color: theme.text,
    },
  ];

  const savedPartySize = profile?.party_size ?? 1;
  const partySize = countDrafts.partySize ?? String(savedPartySize);
  const luggageCount = capLuggageDraft(
    countDrafts.luggage ?? String(profile?.luggage_count ?? 0),
    savedPartySize,
  );
  const carryOnCount = capLuggageDraft(
    countDrafts.carryOn ?? String(profile?.carry_on_count ?? savedPartySize),
    savedPartySize,
  );
  const simCardCount = countDrafts.simCard ?? String(profile?.sim_card_count ?? 0);
  const countFields = {
    partySize: {
      count: getPartySize(partySize),
      invalid: t("family.validation.partySize"),
      update: updatePartySize,
    },
    luggage: {
      count: getLuggageCount(luggageCount, savedPartySize),
      invalid: t("luggage.validation.count"),
      update: updateLuggageCount,
    },
    carryOn: {
      count: getLuggageCount(carryOnCount, savedPartySize),
      invalid: t("luggage.validation.count"),
      update: updateCarryOnCount,
    },
    simCard: {
      count: getSimCardCount(simCardCount),
      invalid: t("simCards.validation.count"),
      update: updateSimCardCount,
    },
  };

  const changeTravelCount = (field: TravelCountField, value: string) => {
    setCountDrafts(current => ({ ...current, [field]: value }));
    setCountFeedback(current => ({ ...current, [field]: null }));
  };

  const submitTravelCount = async (field: TravelCountField) => {
    if (savingCount) return;

    const { count, invalid, update } = countFields[field];
    const showResult = (feedback: FeedbackState) =>
      setCountFeedback(current => ({ ...current, [field]: feedback }));

    if (count === null) {
      showResult({ isError: true, message: invalid });
      return;
    }

    setSavingCount(field);
    showResult(null);
    try {
      const { error } = await update(count);
      if (error) {
        showResult({ isError: true, message: error.message });
      } else {
        setCountDrafts(current => ({ ...current, [field]: undefined }));
        showResult({ isError: false, message: t(`account.${field}Success`) });
      }
    } catch (error) {
      showResult({
        isError: true,
        message: getOriginalErrorMessage(error) ?? t(`account.${field}Error`),
      });
    } finally {
      setSavingCount(null);
    }
  };

  const submitEmailChange = async () => {
    Keyboard.dismiss();
    setEmailFeedback(null);

    const normalizedEmail = newEmail.trim().toLowerCase();

    if (!normalizedEmail.includes("@") || !normalizedEmail.includes(".")) {
      setEmailFeedback({ isError: true, message: t("auth.validation.email") });
      return;
    }

    if (normalizedEmail === user?.email?.toLowerCase()) {
      setEmailFeedback({
        isError: true,
        message: t("account.error.sameEmail"),
      });
      return;
    }

    if (!emailPassword) {
      setEmailFeedback({
        isError: true,
        message: t("account.validation.currentPassword"),
      });
      return;
    }

    setIsChangingEmail(true);

    try {
      const { error } = await changeEmail(emailPassword, normalizedEmail);

      if (error) {
        setEmailFeedback({
          isError: true,
          message: error.message,
        });
      } else {
        setNewEmail("");
        setEmailPassword("");
        setEmailFeedback({
          isError: false,
          message: t("account.emailSuccess"),
        });
      }
    } catch (error) {
      const message = getOriginalErrorMessage(error);

      if (message) setEmailFeedback({ isError: true, message });
    } finally {
      setIsChangingEmail(false);
    }
  };

  const submitPasswordChange = async () => {
    Keyboard.dismiss();
    setPasswordFeedback(null);

    if (!currentPassword) {
      setPasswordFeedback({
        isError: true,
        message: t("account.validation.currentPassword"),
      });
      return;
    }

    if (newPassword.length < 8) {
      setPasswordFeedback({
        isError: true,
        message: t("auth.validation.password"),
      });
      return;
    }

    if (!/\p{L}/u.test(newPassword) || !/\p{N}/u.test(newPassword)) {
      setPasswordFeedback({
        isError: true,
        message: t("auth.validation.passwordPattern"),
      });
      return;
    }

    if (newPassword === currentPassword) {
      setPasswordFeedback({
        isError: true,
        message: t("account.error.samePassword"),
      });
      return;
    }

    if (newPassword !== passwordConfirmation) {
      setPasswordFeedback({
        isError: true,
        message: t("auth.validation.passwordMatch"),
      });
      return;
    }

    setIsChangingPassword(true);

    try {
      const { error } = await changePassword(currentPassword, newPassword);

      if (error) {
        setPasswordFeedback({
          isError: true,
          message: error.message,
        });
      } else {
        setCurrentPassword("");
        setNewPassword("");
        setPasswordConfirmation("");
        setPasswordFeedback({
          isError: false,
          message: t("account.passwordSuccess"),
        });
      }
    } catch (error) {
      const message = getOriginalErrorMessage(error);

      if (message) setPasswordFeedback({ isError: true, message });
    } finally {
      setIsChangingPassword(false);
    }
  };

  const submitAccountDeletion = async () => {
    setDeleteFeedback(null);
    setIsDeleting(true);

    try {
      const result = await deleteAccount();

      if (result.error) {
        setDeleteFeedback({
          isError: true,
          message: result.error.message,
        });
        setIsDeleteDialogVisible(false);
        return;
      }

      setIsDeleteDialogVisible(false);
      router.replace("/");
    } catch (error) {
      const message = getOriginalErrorMessage(error);

      if (message) setDeleteFeedback({ isError: true, message });
      setIsDeleteDialogVisible(false);
    } finally {
      setIsDeleting(false);
    }
  };

  return (
    <KeyboardAvoidingView
      behavior={Platform.OS === "ios" ? "padding" : "height"}
      style={styles.keyboardView}
    >
      <TouchableWithoutFeedback accessible={false} onPress={Keyboard.dismiss}>
        <ScrollView contentContainerStyle={{ paddingHorizontal: 10 }}>
          <View style={styles.intro}>
            <ThemedText type="title">{t("account.title")}</ThemedText>
            <ThemedText themeColor="textSecondary">
              {t("account.description")}
            </ThemedText>
          </View>
          <View style={{ gap: 30 }}>
        <Section title={t("account.partySizeTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <ThemedText type="small" themeColor="textSecondary">
              {t("account.partySizeBody")}
            </ThemedText>
            <PartySizeField
              disabled={savingCount !== null}
              onChange={value => changeTravelCount("partySize", value)}
              value={partySize}
            />
            <Feedback feedback={countFeedback.partySize ?? null} />
            <SubmitButton
              disabled={savingCount !== null}
              isLoading={savingCount === "partySize"}
              label={t("account.partySizeSave")}
              onPress={() => void submitTravelCount("partySize")}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.luggageTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <ThemedText type="small" themeColor="textSecondary">
              {t("account.luggageBody")}
            </ThemedText>
            <LuggageCountField
              disabled={savingCount !== null}
              maximum={savedPartySize}
              onChange={value => changeTravelCount("luggage", value)}
              value={luggageCount}
            />
            <Feedback feedback={countFeedback.luggage ?? null} />
            <SubmitButton
              disabled={savingCount !== null}
              isLoading={savingCount === "luggage"}
              label={t("account.luggageSave")}
              onPress={() => void submitTravelCount("luggage")}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.carryOnTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <LuggageCountField
              disabled={savingCount !== null}
              kind="carryOn"
              maximum={savedPartySize}
              onChange={value => changeTravelCount("carryOn", value)}
              value={carryOnCount}
            />
            <Feedback feedback={countFeedback.carryOn ?? null} />
            <SubmitButton
              disabled={savingCount !== null}
              isLoading={savingCount === "carryOn"}
              label={t("account.carryOnSave")}
              onPress={() => void submitTravelCount("carryOn")}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.simCardTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <ThemedText type="small" themeColor="textSecondary">
              {t("account.simCardBody")}
            </ThemedText>
            <SimCardCountField
              disabled={savingCount !== null}
              onChange={value => changeTravelCount("simCard", value)}
              value={simCardCount}
            />
            <Feedback feedback={countFeedback.simCard ?? null} />
            <SubmitButton
              disabled={savingCount !== null}
              isLoading={savingCount === "simCard"}
              label={t("account.simCardSave")}
              onPress={() => void submitTravelCount("simCard")}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.emailTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <View style={styles.field}>
              <ThemedText type="smallBold">
                {t("settings.accountEmail")}
              </ThemedText>
              <ThemedText themeColor="textSecondary">
                {user?.email ?? "—"}
              </ThemedText>
            </View>

            <ThemedText type="small" themeColor="textSecondary">
              {t("account.emailBody")}
            </ThemedText>

            <View style={styles.field}>
              <ThemedText type="smallBold">{t("account.newEmail")}</ThemedText>
              <TextInput
                autoCapitalize="none"
                autoComplete="email"
                autoCorrect={false}
                editable={!isChangingEmail}
                inputMode="email"
                keyboardType="email-address"
                maxLength={254}
                onChangeText={setNewEmail}
                placeholder={t("auth.emailPlaceholder")}
                placeholderTextColor={theme.textSecondary}
                style={inputStyle}
                textContentType="emailAddress"
                value={newEmail}
              />
            </View>

            <View style={styles.field}>
              <ThemedText type="smallBold">
                {t("account.currentPassword")}
              </ThemedText>
              <TextInput
                autoCapitalize="none"
                autoComplete="current-password"
                editable={!isChangingEmail}
                onChangeText={setEmailPassword}
                onSubmitEditing={() => void submitEmailChange()}
                placeholder="••••••••"
                placeholderTextColor={theme.textSecondary}
                secureTextEntry
                style={inputStyle}
                textContentType="password"
                value={emailPassword}
              />
            </View>

            <Feedback feedback={emailFeedback} />
            <SubmitButton
              isLoading={isChangingEmail}
              label={t("account.changeEmail")}
              onPress={() => void submitEmailChange()}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.passwordTitle")}>
          <ThemedView
            type="surface"
            style={[styles.panel, { borderColor: theme.border }]}
          >
            <ThemedText type="small" themeColor="textSecondary">
              {t("account.passwordBody")}
            </ThemedText>

            <View style={styles.field}>
              <ThemedText type="smallBold">
                {t("account.currentPassword")}
              </ThemedText>
              <TextInput
                autoCapitalize="none"
                autoComplete="current-password"
                editable={!isChangingPassword}
                onChangeText={setCurrentPassword}
                placeholder="••••••••"
                placeholderTextColor={theme.textSecondary}
                secureTextEntry
                style={inputStyle}
                textContentType="password"
                value={currentPassword}
              />
            </View>

            <View style={styles.field}>
              <ThemedText type="smallBold">
                {t("account.newPassword")}
              </ThemedText>
              <TextInput
                autoCapitalize="none"
                autoComplete="new-password"
                editable={!isChangingPassword}
                onChangeText={setNewPassword}
                placeholder="••••••••"
                placeholderTextColor={theme.textSecondary}
                secureTextEntry
                style={inputStyle}
                textContentType="newPassword"
                value={newPassword}
              />
              <ThemedText type="small" themeColor="textSecondary">
                {t("auth.passwordHint")}
              </ThemedText>
            </View>

            <View style={styles.field}>
              <ThemedText type="smallBold">
                {t("auth.passwordConfirm")}
              </ThemedText>
              <TextInput
                autoCapitalize="none"
                autoComplete="new-password"
                editable={!isChangingPassword}
                onChangeText={setPasswordConfirmation}
                onSubmitEditing={() => void submitPasswordChange()}
                placeholder="••••••••"
                placeholderTextColor={theme.textSecondary}
                secureTextEntry
                style={inputStyle}
                textContentType="newPassword"
                value={passwordConfirmation}
              />
            </View>

            <Feedback feedback={passwordFeedback} />
            <SubmitButton
              isLoading={isChangingPassword}
              label={t("account.changePassword")}
              onPress={() => void submitPasswordChange()}
            />
          </ThemedView>
        </Section>

        <Section title={t("account.deleteTitle")}>
          <ThemedView
            type="surface"
            style={[
              styles.panel,
              styles.dangerPanel,
              {
                backgroundColor: theme.dangerSoft,
                borderColor: theme.danger,
              },
            ]}
          >
            <ThemedText>{t("account.deleteBody")}</ThemedText>
            <ThemedText type="smallBold" themeColor="danger">
              {t("account.deleteWarning")}
            </ThemedText>
            <Feedback feedback={deleteFeedback} />
            <Pressable
              accessibilityRole="button"
              disabled={isDeleting}
              onPress={() => {
                setDeleteFeedback(null);
                setIsDeleteDialogVisible(true);
              }}
              style={({ pressed }) => [
                styles.submitButton,
                { backgroundColor: theme.danger },
                pressed && styles.pressed,
                isDeleting && styles.disabled,
              ]}
            >
              <ThemedText type="smallBold" style={{ color: theme.background }}>
                {t("account.deleteAction")}
              </ThemedText>
            </Pressable>
          </ThemedView>
        </Section>
      </View>

      <Modal
        animationType="fade"
        onRequestClose={() => {
          if (!isDeleting) {
            setIsDeleteDialogVisible(false);
          }
        }}
        transparent
        visible={isDeleteDialogVisible}
      >
        <View style={styles.modalBackdrop}>
          <ThemedView
            accessibilityViewIsModal
            type="surface"
            style={[styles.modalCard, { borderColor: theme.danger }]}
          >
            <ThemedText type="subtitle" themeColor="danger">
              {t("account.deleteConfirmTitle")}
            </ThemedText>
            <ThemedText>{t("account.deleteConfirmBody")}</ThemedText>
            <ThemedText type="smallBold" themeColor="danger">
              {t("account.deleteWarning")}
            </ThemedText>
            <View style={styles.modalActions}>
              <Pressable
                accessibilityRole="button"
                disabled={isDeleting}
                onPress={() => setIsDeleteDialogVisible(false)}
                style={({ pressed }) => [
                  styles.modalButton,
                  {
                    backgroundColor: theme.background,
                    borderColor: theme.border,
                  },
                  pressed && styles.pressed,
                  isDeleting && styles.disabled,
                ]}
              >
                <ThemedText type="smallBold">
                  {t("account.deleteCancel")}
                </ThemedText>
              </Pressable>
              <Pressable
                accessibilityRole="button"
                accessibilityState={{ busy: isDeleting, disabled: isDeleting }}
                disabled={isDeleting}
                onPress={() => void submitAccountDeletion()}
                style={({ pressed }) => [
                  styles.modalButton,
                  { backgroundColor: theme.danger, borderColor: theme.danger },
                  pressed && styles.pressed,
                  isDeleting && styles.disabled,
                ]}
              >
                {isDeleting ? (
                  <ActivityIndicator color={theme.background} />
                ) : (
                  <ThemedText type="smallBold" style={{ color: theme.background }}>
                    {t("account.deleteConfirm")}
                  </ThemedText>
                )}
              </Pressable>
            </View>
          </ThemedView>
        </View>
          </Modal>
        </ScrollView>
      </TouchableWithoutFeedback>
    </KeyboardAvoidingView>
  );
}

function Feedback({ feedback }: { feedback: FeedbackState }) {
  const theme = useTheme();

  if (!feedback) {
    return null;
  }

  return (
    <View
      accessibilityLiveRegion="polite"
      style={[
        styles.feedback,
        {
          backgroundColor: feedback.isError
            ? theme.dangerSoft
            : theme.successSoft,
          borderColor: feedback.isError ? theme.danger : theme.success,
        },
      ]}
    >
      <ThemedText
        type="small"
        themeColor={feedback.isError ? "danger" : "success"}
      >
        {feedback.message}
      </ThemedText>
    </View>
  );
}

function SubmitButton({
  disabled = false,
  isLoading,
  label,
  onPress,
}: {
  disabled?: boolean;
  isLoading: boolean;
  label: string;
  onPress: () => void;
}) {
  const theme = useTheme();

  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ busy: isLoading, disabled: disabled || isLoading }}
      disabled={disabled || isLoading}
      onPress={onPress}
      style={({ pressed }) => [
        styles.submitButton,
        { backgroundColor: theme.accent },
        pressed && styles.pressed,
        (disabled || isLoading) && styles.disabled,
      ]}
    >
      {isLoading ? (
        <ActivityIndicator color={theme.background} />
      ) : (
        <ThemedText type="smallBold" style={{ color: theme.background }}>
          {label}
        </ThemedText>
      )}
    </Pressable>
  );
}

const styles = StyleSheet.create({
  keyboardView: {
    flex: 1,
  },
  intro: {
    gap: Spacing.two,
  },
  panel: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.three,
    padding: Spacing.three,
  },
  dangerPanel: {
    marginBottom: Spacing.five,
  },
  field: {
    gap: Spacing.two,
    minWidth: 0,
  },
  input: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    fontSize: 16,
    minHeight: 50,
    minWidth: 0,
    paddingHorizontal: Spacing.three,
    paddingVertical: Spacing.two,
    textAlign: "left",
    writingDirection: "ltr",
  },
  feedback: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    padding: Spacing.three,
  },
  submitButton: {
    alignItems: "center",
    borderRadius: 8,
    justifyContent: "center",
    minHeight: 50,
    paddingHorizontal: Spacing.three,
  },
  modalBackdrop: {
    alignItems: "center",
    backgroundColor: "rgba(0, 0, 0, 0.56)",
    flex: 1,
    justifyContent: "center",
    padding: Spacing.three,
  },
  modalCard: {
    borderRadius: 12,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.three,
    maxWidth: 520,
    padding: Spacing.four,
    width: "100%",
  },
  modalActions: {
    flexDirection: "row",
    flexWrap: "wrap",
    gap: Spacing.two,
    justifyContent: "flex-end",
  },
  modalButton: {
    alignItems: "center",
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    flexGrow: 1,
    justifyContent: "center",
    minHeight: 50,
    minWidth: 160,
    paddingHorizontal: Spacing.three,
  },
  pressed: {
    opacity: 0.72,
  },
  disabled: {
    opacity: 0.6,
  },
});
