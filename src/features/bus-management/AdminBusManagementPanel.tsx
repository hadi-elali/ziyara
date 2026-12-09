import { useMemo, useState } from 'react';
import { ActivityIndicator, Alert, Pressable, ScrollView, StyleSheet, TextInput, View } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Button } from '@/components/ui/button';
import { Card } from '@/components/ui/card';
import { SymbolIcon } from '@/components/ui/symbol-icon';
import { Spacing } from '@/constants/theme';
import type { AccountFamily, AdminUserSummary } from '@/domain/database';
import { useAuth } from '@/features/auth/auth-context';
import { supabase } from '@/features/auth/supabase';
import { useBusManagement } from '@/features/bus-management/bus-management-context';
import { AdminBusRoster } from '@/features/bus-management/AdminBusRoster';
import { shouldRetryBusStatusAfterSessionRefresh } from '@/features/bus-management/bus-management-state';
import { useI18n } from '@/features/i18n/i18n';
import { getOriginalErrorMessage } from '@/features/network/supabase-read';
import { useTripGroups } from '@/features/trip-groups/trip-group-context';
import { useTheme } from '@/hooks/use-theme';

type AssignmentChoice =
  | { groupId: number; kind: 'group' }
  | { familyId: number; kind: 'family' }
  | { kind: 'person'; userId: string };

type AdminBusManagementPanelProps = {
  families: AccountFamily[];
  users: AdminUserSummary[];
};

export function AdminBusManagementPanel({
  families,
  users,
}: AdminBusManagementPanelProps) {
  const theme = useTheme();
  const { language, t } = useI18n();
  const { session } = useAuth();
  const {
    activeTrip,
    buses,
    hasSyncError,
    isLoading,
    participants,
    refresh,
    roster = [],
    syncErrorMessage,
    trips,
  } = useBusManagement();
  const {
    groups,
    hasSyncError: hasGroupSyncError,
    isLoading: areGroupsLoading,
    refresh: refreshGroups,
    syncErrorMessage: groupSyncErrorMessage,
  } = useTripGroups();
  const [tripName, setTripName] = useState('');
  const [templateTripId, setTemplateTripId] = useState<number | null>(null);
  const [tripExpanded, setTripExpanded] = useState(true);
  const [busName, setBusName] = useState('');
  const [leaderSearch, setLeaderSearch] = useState('');
  const [selectedLeaderUserId, setSelectedLeaderUserId] = useState<string | null>(null);
  const [editingLeaderBusId, setEditingLeaderBusId] = useState<number | null>(null);
  const [replacementLeaderSearch, setReplacementLeaderSearch] = useState('');
  const [replacementLeaderUserId, setReplacementLeaderUserId] = useState<string | null>(null);
  const [assignmentKind, setAssignmentKind] = useState<AssignmentChoice['kind']>('group');
  const [assignmentSearch, setAssignmentSearch] = useState('');
  const [isAssignmentSearchOpen, setIsAssignmentSearchOpen] = useState(false);
  const [assignmentChoice, setAssignmentChoice] = useState<AssignmentChoice | null>(null);
  const [groupLeaderChoice, setGroupLeaderChoice] = useState<{ groupId: number; userId: string } | null>(null);
  const [selectedBusId, setSelectedBusId] = useState<number | null>(null);
  const [isWorking, setIsWorking] = useState(false);
  const [actionErrorMessage, setActionErrorMessage] = useState<string | null>(null);
  const [pushFailedTripId, setPushFailedTripId] = useState<number | null>(null);
  const [assignmentSaved, setAssignmentSaved] = useState(false);
  const [templateDeleted, setTemplateDeleted] = useState(false);
  const [deletedTemplateIds, setDeletedTemplateIds] = useState<number[]>([]);

  const archivedTrips = useMemo(
    () => trips.filter((trip) => trip.archived_at !== null && trip.bus_setup_deleted_at === null && !deletedTemplateIds.includes(trip.id)),
    [deletedTemplateIds, trips],
  );
  const selectedTemplate = archivedTrips.find((trip) => trip.id === templateTripId) ?? null;
  const assignmentUnitCount = useMemo(() => {
    const familyIds = new Set<number>();
    let people = 0;
    for (const participant of participants) {
      if (participant.assignment_family_id === null) people += 1;
      else familyIds.add(participant.assignment_family_id);
    }
    return people + familyIds.size;
  }, [participants]);
  const participantById = useMemo(
    () => new Map(participants.map((participant) => [participant.id, participant])),
    [participants],
  );
  const usersById = useMemo(
    () => new Map(users.map((user) => [user.user_id, user])),
    [users],
  );

  const matchingLeaders = useMemo(
    () => matchingUsers(users, leaderSearch, language),
    [language, leaderSearch, users],
  );
  const matchingReplacementLeaders = useMemo(
    () => matchingUsers(users, replacementLeaderSearch, language),
    [language, replacementLeaderSearch, users],
  );
  const matchingPeople = useMemo(
    () => matchingUsers(users, assignmentSearch, language, true),
    [assignmentSearch, language, users],
  );
  const matchingFamilies = useMemo(() => {
    const normalized = assignmentSearch.trim().toLocaleLowerCase(language);
    return families
      .filter((family) => users.some((user) => user.family_id === family.id))
      .filter(
        (family) =>
          family.name.toLocaleLowerCase(language).includes(normalized),
      )
      .sort((left, right) => left.name.localeCompare(right.name, language));
  }, [assignmentSearch, families, language, users]);
  const matchingGroups = useMemo(() => {
    const normalized = assignmentSearch.trim().toLocaleLowerCase(language);
    return groups.filter((group) =>
      !normalized || group.name.toLocaleLowerCase(language).includes(normalized),
    ).sort((left, right) => left.name.localeCompare(right.name, language));
  }, [assignmentSearch, groups, language]);
  const selectedGroup = assignmentChoice?.kind === 'group'
    ? groups.find((group) => group.id === assignmentChoice.groupId)
    : null;
  const selectedAssignmentName = assignmentChoice?.kind === 'person'
    ? usersById.get(assignmentChoice.userId)?.display_name
    : assignmentChoice?.kind === 'family'
      ? families.find((family) => family.id === assignmentChoice.familyId)?.name
      : selectedGroup?.name;
  const selectedGroupLeader = selectedGroup?.leaders.length === 1
    ? selectedGroup.leaders[0]
    : selectedGroup?.leaders.find((leader) =>
        groupLeaderChoice?.groupId === selectedGroup.id && leader.user_id === groupLeaderChoice.userId,
      );

  const runAction = async <T extends { error: unknown }>(
    action: () => PromiseLike<T>,
    onSuccess?: (result: T) => void | Promise<void>,
  ) => {
    if (isWorking) return;
    setAssignmentSaved(false);
    setTemplateDeleted(false);
    setActionErrorMessage(null);
    setIsWorking(true);

    try {
      let result = await action();

      if (result.error && shouldRetryBusStatusAfterSessionRefresh(result.error)) {
        const refreshedSession = await supabase.auth.refreshSession();

        if (
          !refreshedSession.error &&
          refreshedSession.data.session?.user.id === session?.user.id
        ) {
          result = await action();
        }
      }

      if (result.error) {
        setActionErrorMessage(actionErrorText(result.error));
        await refresh(true);
      } else {
        await onSuccess?.(result);
        await refresh(true);
      }
    } catch (error) {
      setActionErrorMessage(actionErrorText(error));
    } finally {
      setIsWorking(false);
    }
  };

  const dispatchBusSelectionPush = async (tripId: number) => {
    try {
      const { data, error } = await supabase.functions.invoke<{
        code: string;
        pushFailed: boolean;
      }>('dispatch-bus-selection', { body: { tripId } });
      setPushFailedTripId(
        error || data?.code !== 'processed' || data?.pushFailed ? tripId : null,
      );
    } catch {
      // A dispatch failure must not turn successful activation into an error.
      setPushFailedTripId(tripId);
    }
  };

  const retryBusSelectionPush = async () => {
    if (!activeTrip?.bus_selection_started_at || isWorking || hasSyncError) return;
    setIsWorking(true);
    try {
      await dispatchBusSelectionPush(activeTrip.id);
    } finally {
      setIsWorking(false);
    }
  };

  const actionErrorText = (error: unknown) => {
    const message = getOriginalErrorMessage(error);
    if (message === 'Create at least one bus before starting selection.') return t('bus.admin.selectionNeedsBus');
    if (message === 'A group member leads another bus.') return t('bus.admin.groupLeaderConflict');
    if (message === 'The group would split an existing family bus assignment.') return t('bus.admin.groupFamilyConflict');
    if (message === 'The selected group has no accounts.') return t('bus.admin.groupEmpty');
    if (message === 'The selected group has no leader.') return t('bus.admin.groupNoLeader');
    if (message === 'Select a group leader to lead the bus.') return t('bus.admin.groupSelectBusLeader');
    if (message === 'Selected group leader not found.') return t('bus.admin.groupLeaderChanged');
    if (message === 'Saved bus setup not found.' || message === 'Closed source trip not found.') return t('bus.admin.templateUnavailable');
    return message;
  };

  const confirmDeleteTemplate = () => {
    if (!selectedTemplate || isWorking) return;
    const tripId = selectedTemplate.id;
    Alert.alert(
      t('bus.admin.deleteTemplateTitle', { name: selectedTemplate.name }),
      t('bus.admin.deleteTemplateBody'),
      [
        { style: 'cancel', text: t('bus.admin.cancel') },
        {
          style: 'destructive',
          text: t('bus.admin.deleteTemplate'),
          onPress: () => void runAction(
            () => supabase.rpc('admin_delete_trip_bus_setup', { p_trip_id: tripId }),
            () => {
              setDeletedTemplateIds((current) => [...current, tripId]);
              setTemplateTripId(null);
              setTemplateDeleted(true);
            },
          ),
        },
      ],
    );
  };

  const createTrip = () => {
    const action =
      templateTripId === null
        ? () => supabase.rpc('admin_create_trip', { p_name: tripName.trim() })
        : () =>
            supabase.rpc('admin_copy_trip_bus_setup', {
              p_name: tripName.trim(),
              p_source_trip_id: templateTripId,
            });

    void runAction(action, () => {
      setTripName('');
      setTemplateTripId(null);
      setTripExpanded(true);
    });
  };

  const createBus = () => {
    if (!activeTrip) return;
    void runAction(
      () =>
        selectedLeaderUserId ? supabase.rpc('admin_create_trip_bus_with_leader', {
          p_leader_user_id: selectedLeaderUserId,
          p_name: busName.trim(),
          p_trip_id: activeTrip.id,
        }) : supabase.rpc('admin_create_trip_bus', {
          p_name: busName.trim(),
          p_trip_id: activeTrip.id,
        }),
      () => {
        setBusName('');
        setLeaderSearch('');
        setSelectedLeaderUserId(null);
      },
    );
  };

  const startBusSelection = () => {
    if (!activeTrip || activeTrip.bus_selection_started_at || isWorking || hasSyncError ||
      buses.length === 0 || busName.trim()) return;
    void runAction(
      () => supabase.rpc('admin_start_trip_bus_selection', { p_trip_id: activeTrip.id }),
      () => dispatchBusSelectionPush(activeTrip.id),
    );
  };

  const saveBusLeader = (busId: number) => {
    if (!replacementLeaderUserId) return;
    void runAction(
      () =>
        supabase.rpc('admin_set_trip_bus_leader', {
          p_bus_id: busId,
          p_leader_user_id: replacementLeaderUserId,
        }),
      () => {
        setEditingLeaderBusId(null);
        setReplacementLeaderSearch('');
        setReplacementLeaderUserId(null);
      },
    );
  };

  const removeBusLeader = (busId: number) => {
    if (isWorking || hasSyncError) return;
    void runAction(
      () => supabase.rpc('admin_remove_trip_bus_leader', { p_bus_id: busId }),
      () => {
        setEditingLeaderBusId(null);
        setReplacementLeaderSearch('');
        setReplacementLeaderUserId(null);
      },
    );
  };

  const saveAssignment = () => {
    if (!activeTrip || selectedBusId === null || !assignmentChoice) return;
    if (assignmentChoice.kind === 'group' &&
      (areGroupsLoading || hasGroupSyncError || !selectedGroup?.members.length || !selectedGroupLeader)) return;
    setAssignmentSaved(false);
    const action =
      assignmentChoice.kind === 'group'
        ? () =>
            supabase.rpc('admin_assign_trip_group', {
              p_bus_id: selectedBusId,
              p_group_id: assignmentChoice.groupId,
              p_leader_user_id: selectedGroupLeader?.user_id ?? null,
              p_trip_id: activeTrip.id,
            })
        : assignmentChoice.kind === 'person'
        ? () =>
            supabase.rpc('admin_move_trip_person', {
              p_bus_id: selectedBusId,
              p_trip_id: activeTrip.id,
              p_user_id: assignmentChoice.userId,
            })
        : () =>
            supabase.rpc('admin_assign_trip_family', {
              p_bus_id: selectedBusId,
              p_family_id: assignmentChoice.familyId,
              p_trip_id: activeTrip.id,
            });

    void runAction(async () => action(), () => {
      setAssignmentSaved(true);
      setAssignmentSearch('');
      setAssignmentChoice(null);
      setGroupLeaderChoice(null);
      setSelectedBusId(null);
    });
  };

  const confirmCloseTrip = () => {
    if (!activeTrip) return;
    Alert.alert(t('bus.admin.archiveTitle'), t('bus.admin.archiveBody'), [
      { style: 'cancel', text: t('bus.admin.cancel') },
      {
        onPress: () =>
          void runAction(
            () => supabase.rpc('admin_archive_trip', { p_trip_id: activeTrip.id }),
            () => setTemplateTripId(activeTrip.id),
          ),
        style: 'destructive',
        text: t('bus.admin.archiveConfirm'),
      },
    ]);
  };

  if (isLoading) {
    return (
      <Card style={styles.stateCard}>
        <ActivityIndicator color={theme.accent} />
        <ThemedText themeColor="textSecondary">{t('bus.loading')}</ThemedText>
      </Card>
    );
  }

  if (hasSyncError && !activeTrip && trips.length === 0) {
    return (
      <Card style={styles.stateCard}>
        <ThemedText type="heading">{t('bus.syncErrorTitle')}</ThemedText>
        <ThemedText themeColor="textSecondary">
          {syncErrorMessage}
        </ThemedText>
        <Button icon="refresh" label={t('bus.retry')} onPress={() => void refresh()} />
      </Card>
    );
  }

  if (!activeTrip) {
    return (
      <View style={styles.container}>
        <Card style={styles.formCard}>
          <ThemedText type="heading">{t('bus.admin.createTripTitle')}</ThemedText>
          <ThemedText themeColor="textSecondary">
            {t('bus.admin.createTripBody')}
          </ThemedText>
          <LabeledInput
            label={t('bus.admin.tripName')}
            onChangeText={setTripName}
            placeholder={t('bus.admin.tripNamePlaceholder')}
            value={tripName}
          />

          {archivedTrips.length > 0 ? (
            <View style={styles.field}>
              <ThemedText type="smallBold">{t('bus.admin.templateTitle')}</ThemedText>
              <ThemedText type="small" themeColor="textSecondary">
                {t('bus.admin.templateBody')}
              </ThemedText>
              <View accessibilityRole="radiogroup" style={styles.chips}>
                <SelectionChip
                  label={t('bus.admin.templateEmpty')}
                  onPress={() => setTemplateTripId(null)}
                  selected={templateTripId === null}
                />
                {archivedTrips.map((trip) => (
                  <SelectionChip
                    key={trip.id}
                    label={trip.name}
                    onPress={() => setTemplateTripId(trip.id)}
                    selected={templateTripId === trip.id}
                  />
                ))}
              </View>
              {selectedTemplate ? (
                <Button
                  disabled={isWorking || hasSyncError}
                  icon="close"
                  label={t('bus.admin.deleteTemplate')}
                  onPress={confirmDeleteTemplate}
                  variant="danger"
                />
              ) : null}
            </View>
          ) : null}

          <Button
            disabled={isWorking || tripName.trim().length < 3 || (templateTripId !== null && !selectedTemplate)}
            icon="plus"
            label={t(
              templateTripId === null
                ? 'bus.admin.createTrip'
                : 'bus.admin.createTripFromTemplate',
            )}
            onPress={createTrip}
          />
          {isWorking ? <ActivityIndicator color={theme.accent} /> : null}
          {templateDeleted ? (
            <ThemedText accessibilityLiveRegion="polite" type="small" themeColor="success">
              {t('bus.admin.templateDeleted')}
            </ThemedText>
          ) : null}
          {actionErrorMessage ? <ActionError message={actionErrorMessage} /> : null}
        </Card>
      </View>
    );
  }

  return (
    <View style={styles.container}>
      <Card style={styles.tripHeader}>
        <Pressable
          accessibilityRole="button"
          accessibilityState={{ expanded: tripExpanded }}
          onPress={() => setTripExpanded((current) => !current)}
          style={({ pressed }) => [styles.tripToggle, pressed && styles.pressed]}>
          <View style={styles.tripHeaderText}>
            <ThemedText type="heading">{activeTrip.name}</ThemedText>
            <ThemedText type="small" themeColor="textSecondary">
              {t('bus.admin.tripSummary', {
                assignments: assignmentUnitCount,
                buses: buses.length,
              })}
            </ThemedText>
          </View>
          <View style={tripExpanded ? styles.chevronExpanded : undefined}>
            <SymbolIcon color={theme.textSecondary} name="chevron" size={22} />
          </View>
        </Pressable>
        <Button
          disabled={isWorking}
          icon="close"
          label={t('bus.admin.archive')}
          onPress={confirmCloseTrip}
          variant="ghost"
        />
      </Card>

      {pushFailedTripId === activeTrip.id ? (
        <Card style={styles.formCard}>
          <ThemedText accessibilityLiveRegion="polite" type="small" themeColor="warning">
            {t('bus.admin.pushFailed')}
          </ThemedText>
          <Button
            disabled={isWorking || hasSyncError}
            icon="refresh"
            label={t('bus.admin.retryPush')}
            onPress={() => void retryBusSelectionPush()}
            variant="secondary"
          />
        </Card>
      ) : null}

      {hasSyncError ? (
        <Card style={[styles.inlineError, { borderColor: theme.warning }]}>
          <ThemedText type="small" themeColor="warning">
            {syncErrorMessage}
          </ThemedText>
          <Button
            icon="refresh"
            label={t('bus.retry')}
            onPress={() => void refresh()}
            variant="secondary"
          />
        </Card>
      ) : null}

      {tripExpanded ? (
        <>
          <AdminBusRoster
            key={activeTrip.id}
            buses={buses}
            disabled={isWorking || hasSyncError}
            roster={roster}
            onMove={(userId, busId) => void runAction(
              () => supabase.rpc('admin_move_trip_person', {
                p_trip_id: activeTrip.id, p_bus_id: busId, p_user_id: userId,
              }),
              () => setAssignmentSaved(true),
            )}
          />
          <Card style={styles.formCard}>
            <ThemedText type="heading">{t('bus.admin.busesTitle')}</ThemedText>
            <ThemedText type="small" themeColor="textSecondary">
              {t('bus.admin.busLeaderRequired')}
            </ThemedText>
            <LabeledInput
              label={t('bus.admin.busName')}
              onChangeText={setBusName}
              placeholder={t('bus.admin.busNamePlaceholder')}
              value={busName}
            />
            <AccountSearch
              label={t('bus.admin.busLeader')}
              onSearchChange={(value) => {
                setLeaderSearch(value);
                setSelectedLeaderUserId(null);
              }}
              onSelect={setSelectedLeaderUserId}
              results={matchingLeaders}
              search={leaderSearch}
              selected={selectedLeaderUserId ? usersById.get(selectedLeaderUserId) ?? null : null}
            />
            <Button
              disabled={
                isWorking ||
                busName.trim().length < 2 || busName.trim().length > 60
              }
              icon="plus"
              label={t('bus.admin.addBus')}
              onPress={createBus}
            />

            {buses.map((bus) => {
              const leader =
                bus.leader_participant_id === null
                  ? null
                  : participantById.get(bus.leader_participant_id) ?? null;
              const editingLeader = editingLeaderBusId === bus.id;
              return (
                <View
                  key={bus.id}
                  style={[styles.busCard, { borderColor: theme.border }]}>
                  <View style={styles.rowBetween}>
                    <View style={styles.flexText}>
                      <ThemedText type="heading">{bus.name}</ThemedText>
                      <ThemedText
                        type="smallBold"
                        themeColor={leader ? 'accent' : 'textSecondary'}>
                        {leader
                          ? t('bus.admin.busLeaderName', { name: leader.display_name })
                          : t('bus.admin.busLeaderMissing')}
                      </ThemedText>
                    </View>
                    <Button
                      disabled={isWorking}
                      icon="settings"
                      label={t(
                        leader
                          ? 'bus.admin.changeBusLeader'
                          : 'bus.admin.setBusLeader',
                      )}
                      onPress={() => {
                        setEditingLeaderBusId(editingLeader ? null : bus.id);
                        setReplacementLeaderSearch('');
                        setReplacementLeaderUserId(null);
                      }}
                      variant="secondary"
                    />
                  </View>
                  {bus.leader_participant_id !== null ? (
                    <View style={styles.field}>
                      <Button
                        disabled={isWorking || hasSyncError}
                        icon="minus"
                        label={t('bus.admin.removeBusLeader')}
                        onPress={() => removeBusLeader(bus.id)}
                        variant="secondary"
                      />
                      <ThemedText type="small" themeColor="textSecondary">
                        {t('bus.admin.removeBusLeaderBody')}
                      </ThemedText>
                    </View>
                  ) : null}
                  {editingLeader ? (
                    <View style={styles.leaderEditor}>
                      <AccountSearch
                        label={t('bus.admin.busLeader')}
                        onSearchChange={(value) => {
                          setReplacementLeaderSearch(value);
                          setReplacementLeaderUserId(null);
                        }}
                        onSelect={setReplacementLeaderUserId}
                        results={matchingReplacementLeaders}
                        search={replacementLeaderSearch}
                        selected={
                          replacementLeaderUserId
                            ? usersById.get(replacementLeaderUserId) ?? null
                            : null
                        }
                      />
                      <Button
                        disabled={isWorking || replacementLeaderUserId === null}
                        icon="confirm"
                        label={t('bus.admin.saveBusLeader')}
                        onPress={() => saveBusLeader(bus.id)}
                      />
                    </View>
                  ) : null}
                </View>
              );
            })}

            <ThemedText accessibilityLiveRegion="polite" type="small" themeColor="textSecondary">
              {t(activeTrip.bus_selection_started_at ? 'bus.admin.selectionStarted' : 'bus.admin.selectionDraft')}
            </ThemedText>
            {!activeTrip.bus_selection_started_at ? (
              <Button
                disabled={isWorking || hasSyncError || buses.length === 0 || busName.trim().length > 0}
                icon="confirm"
                label={t('bus.admin.startSelection')}
                onPress={startBusSelection}
              />
            ) : null}
          </Card>

          <Card style={styles.formCard}>
            <ThemedText type="heading">{t('bus.admin.assignmentTitle')}</ThemedText>
            <ThemedText type="small" themeColor="textSecondary">
              {t('bus.admin.assignmentBody')}
            </ThemedText>
            <View accessibilityRole="radiogroup" style={styles.chips}>
              <SelectionChip
                label={t('bus.admin.group')}
                onPress={() => {
                  setAssignmentKind('group');
                  setIsAssignmentSearchOpen(false);
                  setAssignmentChoice(null);
                  setAssignmentSearch('');
                  setAssignmentSaved(false);
                }}
                selected={assignmentKind === 'group'}
              />
              <SelectionChip
                label={t('bus.admin.person')}
                onPress={() => {
                  setAssignmentKind('person');
                  setIsAssignmentSearchOpen(false);
                  setAssignmentChoice(null);
                  setAssignmentSearch('');
                  setAssignmentSaved(false);
                }}
                selected={assignmentKind === 'person'}
              />
              <SelectionChip
                label={t('bus.admin.family')}
                onPress={() => {
                  setAssignmentKind('family');
                  setIsAssignmentSearchOpen(false);
                  setAssignmentChoice(null);
                  setAssignmentSearch('');
                  setAssignmentSaved(false);
                }}
                selected={assignmentKind === 'family'}
              />
            </View>

            <LabeledInput
              label={t(
                assignmentKind === 'group'
                  ? 'bus.admin.groupSearch'
                  : assignmentKind === 'person'
                  ? 'bus.admin.personSearch'
                  : 'bus.admin.familySearch',
              )}
              onChangeText={(value) => {
                setAssignmentSearch(value);
                setIsAssignmentSearchOpen(true);
                setAssignmentChoice(null);
                setAssignmentSaved(false);
              }}
              onFocus={() => {
                setIsAssignmentSearchOpen(true);
              }}
              placeholder={t(
                assignmentKind === 'group'
                  ? 'bus.admin.groupSearchPlaceholder'
                  : assignmentKind === 'person'
                  ? 'bus.admin.personSearchPlaceholder'
                  : 'bus.admin.familySearchPlaceholder',
              )}
              value={assignmentSearch}
            />

            {selectedAssignmentName ? (
              <ThemedText type="smallBold" themeColor="success">
                {t('bus.admin.selectedPerson', { name: selectedAssignmentName })}
              </ThemedText>
            ) : null}

            {isAssignmentSearchOpen && (
              (assignmentKind === 'person' && matchingPeople.length > 0) ||
              (assignmentKind === 'family' && matchingFamilies.length > 0) ||
              (assignmentKind === 'group' && !areGroupsLoading && !hasGroupSyncError && matchingGroups.length > 0)
            ) ? (
              <ScrollView
                accessibilityLabel={t(assignmentKind === 'group' ? 'bus.admin.groupSearch'
                  : assignmentKind === 'family' ? 'bus.admin.familySearch' : 'bus.admin.personSearch')}
                accessibilityRole="radiogroup"
                contentContainerStyle={styles.accountResults}
                keyboardDismissMode="on-drag"
                keyboardShouldPersistTaps="handled"
                nestedScrollEnabled
                style={styles.assignmentResults}>
                {assignmentKind === 'person' ? matchingPeople.map((user) => (
                  <ChoiceRow
                    key={user.user_id}
                    label={user.display_name}
                    note={t('bus.admin.accountPartySize', { count: user.party_size })}
                    onPress={() => {
                      setAssignmentChoice({ kind: 'person', userId: user.user_id });
                      setIsAssignmentSearchOpen(false);
                      setAssignmentSaved(false);
                    }}
                    selected={assignmentChoice?.kind === 'person' && assignmentChoice.userId === user.user_id}
                  />
                )) : null}
                {assignmentKind === 'group' ? matchingGroups.map((group) => (
                  <ChoiceRow
                    key={group.id}
                    label={group.name}
                    note={t('bus.admin.groupMembers', {
                      count: group.members.length,
                      people: group.members.reduce((sum, member) => sum + member.party_size, 0),
                      leaders: group.leaders.map((leader) => leader.display_name).join(', '),
                    })}
                    onPress={() => {
                      setAssignmentChoice({ kind: 'group', groupId: group.id });
                      setGroupLeaderChoice(null);
                      setIsAssignmentSearchOpen(false);
                      setAssignmentSaved(false);
                    }}
                    selected={assignmentChoice?.kind === 'group' && assignmentChoice.groupId === group.id}
                  />
                )) : null}
                {assignmentKind === 'family' ? matchingFamilies.map((family) => {
                  const members = users.filter((user) => user.family_id === family.id);
                  return (
                    <ChoiceRow
                      key={family.id}
                      label={family.name}
                      note={t('bus.admin.familyMembers', {
                        count: members.length,
                        names: members.map((member) => member.display_name).join(', '),
                      })}
                      onPress={() => {
                        setAssignmentChoice({ kind: 'family', familyId: family.id });
                        setIsAssignmentSearchOpen(false);
                        setAssignmentSaved(false);
                      }}
                      selected={assignmentChoice?.kind === 'family' && assignmentChoice.familyId === family.id}
                    />
                  );
                }) : null}
              </ScrollView>
            ) : null}

            {assignmentKind === 'group' ? (
              areGroupsLoading ? (
                <View style={styles.field}>
                  <ActivityIndicator color={theme.accent} />
                  <ThemedText type="small" themeColor="textSecondary">{t('tripGroups.loading')}</ThemedText>
                </View>
              ) : hasGroupSyncError ? (
                <View style={styles.field}>
                  <ThemedText type="small" themeColor="danger">{groupSyncErrorMessage}</ThemedText>
                  <Button icon="refresh" label={t('bus.retry')} onPress={() => void refreshGroups()} variant="secondary" />
                </View>
              ) : isAssignmentSearchOpen && matchingGroups.length === 0 ? (
                <ThemedText type="small" themeColor="textSecondary">
                  {t(groups.length === 0 ? 'bus.admin.noGroups' : 'bus.admin.noMatchingGroups')}
                </ThemedText>
              ) : null
            ) : null}

            {selectedGroup && !hasGroupSyncError && !areGroupsLoading ? (
              <View style={styles.field}>
                <ThemedText type="small" themeColor="textSecondary">
                  {t('bus.admin.groupSelectedMembers', {
                    names: selectedGroup.members.map((member) => member.display_name).join(', '),
                  })}
                </ThemedText>
                {selectedGroup.leaders.length > 1 ? (
                  <>
                    <ThemedText type="smallBold">{t('bus.admin.groupSelectBusLeader')}</ThemedText>
                    <View accessibilityRole="radiogroup" style={styles.chips}>
                      {selectedGroup.leaders.map((leader) => (
                        <SelectionChip
                          key={leader.user_id}
                          label={leader.display_name}
                          onPress={() => {
                            setGroupLeaderChoice({ groupId: selectedGroup.id, userId: leader.user_id });
                            setAssignmentSaved(false);
                          }}
                          selected={selectedGroupLeader?.user_id === leader.user_id}
                        />
                      ))}
                    </View>
                  </>
                ) : null}
                {selectedGroupLeader ? (
                  <ThemedText type="smallBold" themeColor="accent">
                    {t('bus.admin.groupBecomesBusLeader', { name: selectedGroupLeader.display_name })}
                  </ThemedText>
                ) : selectedGroup.leaders.length === 0 ? (
                  <ThemedText type="small" themeColor="danger">{t('bus.admin.groupNoLeader')}</ThemedText>
                ) : null}
              </View>
            ) : null}

            {isAssignmentSearchOpen &&
            assignmentKind === 'person' &&
            matchingPeople.length === 0 ? (
              <ThemedText type="small" themeColor="textSecondary">
                {t('bus.admin.noPeopleAvailable')}
              </ThemedText>
            ) : null}
            {isAssignmentSearchOpen &&
            assignmentKind === 'family' &&
            matchingFamilies.length === 0 ? (
              <ThemedText type="small" themeColor="textSecondary">
                {t('bus.admin.noFamiliesAvailable')}
              </ThemedText>
            ) : null}

            <ThemedText type="smallBold">{t('bus.admin.selectBus')}</ThemedText>
            <View accessibilityRole="radiogroup" style={styles.chips}>
              {buses.map((bus) => (
                <SelectionChip
                  key={bus.id}
                  label={bus.name}
                  onPress={() => {
                    setSelectedBusId(bus.id);
                    setAssignmentSaved(false);
                  }}
                  selected={selectedBusId === bus.id}
                />
              ))}
            </View>

            {buses.length === 0 ? (
              <ThemedText type="small" themeColor="textSecondary">{t('bus.admin.createBusFirst')}</ThemedText>
            ) : null}
            <Button
              disabled={
                isWorking ||
                buses.length === 0 ||
                selectedBusId === null ||
                assignmentChoice === null ||
                (assignmentKind === 'group' &&
                  (areGroupsLoading || hasGroupSyncError || !selectedGroup?.members.length || !selectedGroupLeader))
              }
              icon="confirm"
              label={t(assignmentKind === 'group' ? 'bus.admin.saveGroupAssignment' : 'bus.admin.saveAssignment')}
              onPress={saveAssignment}
            />
          </Card>

        </>
      ) : null}

      {isWorking ? <ActivityIndicator color={theme.accent} /> : null}
      {assignmentSaved ? <ThemedText accessibilityLiveRegion="polite" type="small" themeColor="success">{t('bus.admin.assignmentSaved')}</ThemedText> : null}
      {actionErrorMessage ? <ActionError message={actionErrorMessage} /> : null}
    </View>
  );
}

function matchingUsers(users: AdminUserSummary[], search: string, language: string, showAll = false) {
  const normalized = search.trim().toLocaleLowerCase(language);
  if (!normalized && !showAll) return [];
  const matches = users
    .filter(
      (user) => user.display_name.toLocaleLowerCase(language).includes(normalized),
    )
    .sort((left, right) => left.display_name.localeCompare(right.display_name, language));
  return showAll ? matches : matches.slice(0, 8);
}

function AccountSearch({
  label,
  onSearchChange,
  onSelect,
  results,
  search,
  selected,
}: {
  label: string;
  onSearchChange: (value: string) => void;
  onSelect: (userId: string) => void;
  results: AdminUserSummary[];
  search: string;
  selected: AdminUserSummary | null;
}) {
  const { t } = useI18n();
  return (
    <View style={styles.field}>
      <LabeledInput
        label={label}
        onChangeText={onSearchChange}
        placeholder={t('bus.admin.personSearchPlaceholder')}
        value={search}
      />
      {selected ? (
        <ThemedText type="smallBold" themeColor="success">
          {t('bus.admin.selectedPerson', { name: selected.display_name })}
        </ThemedText>
      ) : null}
      <View style={styles.accountResults}>
        {results.map((user) => (
          <ChoiceRow
            key={user.user_id}
            label={user.display_name}
            note={t('bus.admin.accountPartySize', { count: user.party_size })}
            onPress={() => onSelect(user.user_id)}
            selected={selected?.user_id === user.user_id}
          />
        ))}
      </View>
    </View>
  );
}

function LabeledInput({
  label,
  onChangeText,
  onFocus,
  placeholder,
  value,
}: {
  label: string;
  onChangeText: (value: string) => void;
  onFocus?: () => void;
  placeholder: string;
  value: string;
}) {
  const theme = useTheme();
  return (
    <View style={styles.field}>
      <ThemedText type="smallBold">{label}</ThemedText>
      <TextInput
        accessibilityLabel={label}
        onChangeText={onChangeText}
        onFocus={onFocus}
        onPressIn={onFocus}
        placeholder={placeholder}
        placeholderTextColor={theme.textSecondary}
        style={[
          styles.input,
          {
            backgroundColor: theme.backgroundElement,
            borderColor: theme.border,
            color: theme.text,
          },
        ]}
        value={value}
      />
    </View>
  );
}

function ChoiceRow({
  label,
  note,
  onPress,
  selected,
}: {
  label: string;
  note: string;
  onPress: () => void;
  selected: boolean;
}) {
  const theme = useTheme();
  return (
    <Pressable
      accessibilityRole="radio"
      accessibilityState={{ checked: selected }}
      onPress={onPress}
      style={({ pressed }) => [
        styles.accountResult,
        {
          backgroundColor: selected ? theme.accentSoft : theme.backgroundElement,
          borderColor: selected ? theme.accent : theme.border,
        },
        pressed && styles.pressed,
      ]}>
      <ThemedText type="smallBold">{label}</ThemedText>
      <ThemedText type="small" themeColor="textSecondary">
        {note}
      </ThemedText>
    </Pressable>
  );
}

function SelectionChip({
  label,
  onPress,
  selected,
}: {
  label: string;
  onPress: () => void;
  selected: boolean;
}) {
  const theme = useTheme();
  return (
    <Pressable
      accessibilityRole="radio"
      accessibilityState={{ checked: selected }}
      onPress={onPress}
      style={({ pressed }) => [
        styles.selectionChip,
        {
          backgroundColor: selected ? theme.accent : theme.backgroundElement,
          borderColor: selected ? theme.accent : theme.border,
        },
        pressed && styles.pressed,
      ]}>
      <ThemedText
        type="smallBold"
        style={selected ? { color: theme.background } : undefined}>
        {label}
      </ThemedText>
    </Pressable>
  );
}

function ActionError({ message }: { message: string }) {
  return (
    <ThemedText accessibilityLiveRegion="polite" themeColor="danger" type="small">
      {message}
    </ThemedText>
  );
}

const styles = StyleSheet.create({
  accountResult: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.half,
    padding: Spacing.two,
  },
  accountResults: {
    gap: Spacing.one,
  },
  assignmentResults: {
    maxHeight: 288,
  },
  busCard: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.two,
    padding: Spacing.two,
  },
  chevronExpanded: {
    transform: [{ rotate: '90deg' }],
  },
  chips: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.two,
  },
  container: {
    gap: Spacing.three,
  },
  field: {
    gap: Spacing.one,
  },
  flexText: {
    flex: 1,
    gap: Spacing.half,
  },
  formCard: {
    gap: Spacing.three,
  },
  inlineError: {
    alignItems: 'center',
    borderWidth: StyleSheet.hairlineWidth,
    flexDirection: 'row',
    gap: Spacing.two,
    justifyContent: 'space-between',
  },
  input: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    fontSize: 16,
    minHeight: 48,
    paddingHorizontal: Spacing.three,
    paddingVertical: Spacing.two,
  },
  leaderEditor: {
    gap: Spacing.two,
  },
  pressed: {
    opacity: 0.72,
  },
  rowBetween: {
    alignItems: 'center',
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.two,
    justifyContent: 'space-between',
  },
  selectionChip: {
    borderRadius: 999,
    borderWidth: StyleSheet.hairlineWidth,
    minHeight: 44,
    paddingHorizontal: Spacing.three,
    paddingVertical: Spacing.two,
  },
  stateCard: {
    alignItems: 'center',
    gap: Spacing.two,
  },
  tripHeader: {
    alignItems: 'center',
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.two,
  },
  tripHeaderText: {
    flex: 1,
    gap: Spacing.half,
  },
  tripToggle: {
    alignItems: 'center',
    flex: 1,
    flexDirection: 'row',
    gap: Spacing.two,
    minWidth: 220,
  },
});
