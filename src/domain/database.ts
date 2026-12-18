import type { RegistrationFamilyMember } from './registration';
import type { TextParagraph } from './types';

export type AppRole = 'admin' | 'medical_staff' | 'organization_team' | 'scholar' | 'user';
export type BusBoardingStatus = 'boarded' | 'on_way' | 'problem' | 'read';
export type EmergencyTeam = 'medical' | 'travel';
export type EmergencySendRestriction = {
  id: number;
  /** ISO timestamp, or PostgreSQL "infinity" until manual release. */
  restricted_until: string;
  reason: string;
  created_at: string;
  created_by_display_name: string;
};
export type EmergencyRestrictionTarget = { p_user_id?: string; p_request_id?: number };
export type MemberType = 'brother' | 'sister';
export type AdminPushAudience = 'all' | MemberType;
export type QuestionRoundAudience = 'all' | MemberType;
export type AppLock = {
  id: number;
  lock: boolean | null;
};
export type AdminPushMessage = {
  audience: AdminPushAudience;
  id: number;
  title: string;
  body: string;
  created_at: string;
  created_by_profile_id: number | null;
  started_at: string | null;
};
export type AdminPushMessageSummary = Omit<AdminPushMessage, 'created_by_profile_id' | 'audience'> & {
  total: number;
  accepted: number;
  failed: number;
  pending: number;
};
export type AdminPushNotificationAttempt = {
  id: number;
  message_id: number;
  device_id: number | null;
  recipient_profile_id: number | null;
  claimed_at: string | null;
  completed_at: string | null;
  accepted: boolean | null;
  error_code: string | null;
  expo_http_status: number | null;
  expo_ticket_id: string | null;
};
export type TripGroupLocationStatus = 'declined' | 'pending' | 'shared';
export type GroupCheckPushAttempt = Omit<AdminPushNotificationAttempt, 'message_id'> & {
  check_id: number;
};
export type TripGuidanceStatus =
  | 'almost_there'
  | 'at_meeting_point'
  | 'lost'
  | 'medical_help'
  | 'on_way'
  | 'problem';

export type UserProfile = {
  carry_on_count?: number;
  created_at: string;
  display_name: string;
  family_id: number | null;
  id: number;
  /** Admin-managed; absent in older profile snapshots. */
  is_sick?: boolean;
  is_battery_empty?: boolean;
  luggage_count: number;
  member_type: MemberType | null;
  party_size: number;
  role: AppRole;
  sim_card_count: number;
  updated_at: string;
  user_id: string;
};

export type AdminUserSummary = {
  /** Current completed years; absent until the admin-age migration is deployed. */
  age?: number | null;
  carry_on_count?: number;
  is_sick?: boolean;
  is_battery_empty?: boolean;
  display_name: string;
  emergency_on_duty: boolean;
  family_id: number | null;
  family_name: string | null;
  luggage_count: number;
  member_type: MemberType | null;
  party_size: number;
  role: AppRole;
  sim_card_count: number;
  user_id: string;
};

export type AdminTripBusMember = {
  bus_id: number | null;
  display_name: string;
  is_on_bus: boolean | null;
  participant_id: number | null;
  user_id: string;
};

export type AccountFamily = {
  created_at: string;
  created_by_profile_id: number | null;
  id: number;
  name: string;
  updated_at: string;
};

export type GroupCheck = {
  closed_at: string | null;
  created_at: string;
  created_by_profile_id: number | null;
  id: number;
  question: string;
};

export type GroupCheckResponse = {
  answer: boolean;
  check_id: number;
  created_at: string;
  id: number;
  profile_id: number;
  updated_at: string;
};

export type AdminGroupCheckResult = {
  answer: boolean | null;
  is_sick?: boolean;
  is_battery_empty?: boolean;
  display_name: string;
  party_size: number;
};

export type QuestionRound = {
  closed_at: string | null;
  created_at: string;
  id: number;
  target_member_type: QuestionRoundAudience | null;
};

export type QuestionRoundPushAttempt = Omit<AdminPushNotificationAttempt, 'message_id'> & {
  round_id: number;
};

export type AnonymousQuestion = {
  checked_at: string | null;
  created_at: string;
  id: number;
  is_checked: boolean;
  question: string;
  round_id: number;
};

export type QuestionSubmissionLimit = {
  profile_id: number;
  round_id: number;
  submission_count: number;
};

export type ReligiousContentRecord = {
  body?: string;
  reader_blocks?: TextParagraph[] | null;
  translation_language?: 'de' | 'en';
  is_imported?: boolean;
  place_ids?: string[];
  source_title?: string;
  source_url?: string;
  additional_source_urls?: string[];
  content_policy: 'approved_for_offline' | 'linked_not_copied' | 'pending_rights_review';
  content_type: 'dua' | 'instruction' | 'salawat' | 'surah' | 'ziyarah';
  created_at: string;
  id: string;
  is_published: boolean;
  language: string;
  notes: string;
  reviewed_at: string | null;
  reviewed_by: string | null;
  slug: string;
  source_references: string[];
  title: string;
  updated_at: string;
  verification_status: 'draft' | 'needs_review' | 'rejected' | 'verified';
  version: string;
};

export type RoleAssignmentAudit = {
  changed_by_profile_id: number | null;
  created_at: string;
  id: number;
  new_role: AppRole;
  previous_role: AppRole;
  target_user_id: string | null;
};

export type Trip = {
  archived_at: string | null;
  bus_selection_started_at: string | null;
  bus_setup_deleted_at: string | null;
  created_at: string;
  created_by_profile_id: number | null;
  id: number;
  name: string;
};

export type DailyProgramRow = {
  created_at: string;
  details: string;
  id: number;
  program_date: string;
  published_by_profile_id: number | null;
  push_scheduled_at: string | null;
  push_started_at: string | null;
  title: string | null;
  updated_at: string;
};

export type DailyProgramItem = {
  id: number;
  program_id: number;
  position: number;
  details: string;
  push_scheduled_at: string | null;
  push_started_at: string | null;
};

export type DailyProgram = Pick<DailyProgramRow, 'id' | 'program_date' | 'title' | 'details'> &
  Partial<Omit<DailyProgramRow, 'id' | 'program_date' | 'title' | 'details'>> & { items: DailyProgramItem[] };

export type DailyProgramInput = {
  details: string;
  program_date: string;
  title: string;
};

export type TripBus = {
  created_at: string;
  id: number;
  leader_participant_id: number | null;
  name: string;
  sort_order: number;
  trip_id: number;
};

export type TripParticipant = {
  assignment_family_id: number | null;
  bus_id: number | null;
  created_at: string;
  display_name: string;
  id: number;
  is_on_bus: boolean | null;
  participant_code: string;
  profile_id: number | null;
  trip_id: number;
  updated_at: string;
};

export type OrganizationGroup = {
  id: number;
  /** Required name; a single character is sufficient (maximum 80 characters). */
  name: string;
  created_at: string;
  updated_at: string;
};
export type OrganizationGroupMember = {
  group_id: number;
  user_id: string;
  display_name: string;
  party_size: number;
  family_name: string | null;
  is_leader: boolean;
};
export type OrganizationGroupLocationRequest = Omit<TripGroupLocationRequest, 'trip_id' | 'requested_by_profile_id'> & {
  leader_user_id: string;
};
export type GroupLocationPushAttempt = Omit<AdminPushNotificationAttempt, 'message_id'> & {
  request_id: number;
};
export type WakeUpCall = {
  id: number;
  scheduled_for: string;
  activated_at: string | null;
  message: string;
  created_at: string;
  closed_at: string | null;
  created_by_user_id: string | null;
};
export type WakeUpCallRecipient = {
  call_id: number;
  user_id: string;
  acknowledged_at: string | null;
};

export type WakeUpNotificationAttempt = {
  id: number;
  call_id: number;
  device_id: number;
  accepted: boolean | null;
  completed_at: string | null;
  error_code: string | null;
  expo_http_status: number | null;
  expo_ticket_id: string | null;
};

export type TripGroup = {
  created_at: string;
  created_by_profile_id: number | null;
  id: number;
  leader_participant_id: number;
  name: string;
  trip_id: number;
  updated_at: string;
};

export type TripGroupMember = {
  created_at: string;
  group_id: number;
  participant_id: number;
  trip_id: number;
};

export type TripGroupMemberSummary = {
  display_name: string;
  group_id: number;
  is_leader: boolean;
  participant_code: string;
  participant_id: number;
  trip_id: number;
};

export type TripGroupLocationRequest = {
  accuracy_meters: number | null;
  group_id: number;
  id: number;
  latitude: number | null;
  location_expires_at: string | null;
  longitude: number | null;
  requested_at: string;
  requested_by_profile_id: number | null;
  responded_at: string | null;
  status: TripGroupLocationStatus;
  trip_id: number;
};

export type TripNavigationDestination = {
  archived_at: string | null;
  created_at: string;
  created_by_profile_id: number | null;
  details: string | null;
  id: number;
  latitude: number;
  longitude: number;
  name: string;
  sort_order: number;
  trip_id: number | null;
  updated_at: string;
};

export type BusBoarding = {
  closed_at: string | null;
  created_by_profile_id: number | null;
  departure_at: string;
  id: number;
  opened_at: string;
  reminder_interval_minutes: number;
  title: string;
  trip_id: number;
  urgent_before_minutes: number;
};

export type BusBoardingResponse = {
  boarding_id: number;
  created_at: string;
  id: number;
  participant_id: number;
  status: BusBoardingStatus;
  trip_id: number;
  updated_at: string;
  updated_by_profile_id: number | null;
};

export type BusBoardingEscalation = {
  boarding_id: number;
  escalated_at: string;
  escalated_by_display_name: string;
  escalated_by_profile_id: number | null;
  id: number;
  participant_id: number;
  trip_id: number;
};

export type PushNotificationDevice = {
  created_at: string;
  expo_push_token: string;
  id: number;
  locale: 'ar' | 'de' | 'en';
  platform: 'android' | 'ios';
  profile_id: number;
  updated_at: string;
  wake_up_channel_id: 'wake-up-calls-v1' | 'wake-up-calls-v2';
};

export type GeneralAlarmNotificationAttempt = {
  accepted_at: string | null;
  boarding_id: number;
  claimed_at: string;
  error_code: string | null;
  expected_status: BusBoardingStatus;
  id: number;
  participant_id: number;
  push_device_id: number;
  reminder_slot: number;
};

export type GeneralAlarmNotificationClaim = {
  attempt_id: number;
  boarding_id: number;
  departure_at: string;
  expected_status: BusBoardingStatus;
  expo_push_token: string;
  is_urgent: boolean;
  locale: string;
  participant_code: string;
  participant_id: number;
  platform: string;
  title: string;
};

export type EmergencyRequest = {
  accuracy_meters: number | null;
  completed_at: string | null;
  completed_by_profile_id: number | null;
  created_at: string;
  id: number;
  latitude: number | null;
  location_label: string | null;
  longitude: number | null;
  message: string;
  requester_display_name: string;
  requester_profile_id: number | null;
  target_team: EmergencyTeam;
};

export type EmergencyRequestRecipient = {
  created_at: string;
  read_at: string | null;
  recipient_profile_id: number;
  request_id: number;
};

export type EmergencyNotificationAttempt = {
  accepted_at: string | null;
  claimed_at: string;
  error_code: string | null;
  id: number;
  push_device_id: number;
  recipient_profile_id: number;
  request_id: number;
};

export type EmergencyInboxMessage = {
  accuracy_meters: number | null;
  completed_at: string | null;
  created_at: string;
  latitude: number | null;
  location_label: string | null;
  longitude: number | null;
  message: string;
  read_at: string | null;
  request_id: number;
  requester_display_name: string;
  target_team: EmergencyTeam;
};

export type EmergencySubmissionResult = {
  recipient_count: number;
  request_id: number;
};

export type EmergencyNotificationClaim = {
  attempt_id: number;
  expo_push_token: string;
  locale: string;
  request_id: number;
  target_team: EmergencyTeam;
};

export type EmergencyDashboardItem = Omit<
  EmergencyInboxMessage,
  'read_at'
>;

export type EmergencyTeamDuty = {
  assigned_at: string;
  assigned_by_display_name: string;
  assigned_by_profile_id: number | null;
  profile_id: number;
  team: EmergencyTeam;
};

export type EmergencyDutyNotification = {
  assigned_by_display_name: string;
  created_at: string;
  is_on_duty: boolean;
  notification_id: number;
  read_at: string | null;
  team: EmergencyTeam;
};

export type EmergencyDutyNotificationAttempt = {
  accepted_at: string | null;
  claimed_at: string;
  error_code: string | null;
  id: number;
  notification_id: number;
  push_device_id: number;
};

export type EmergencyDutyNotificationClaim = {
  attempt_id: number;
  expo_push_token: string;
  locale: string;
  notification_id: number;
  team: EmergencyTeam;
};

export type TripGuidanceUpdate = {
  acts: string | null;
  closed_at: string | null;
  current_latitude: number | null;
  current_longitude: number | null;
  current_place_name: string;
  current_place_slug: string | null;
  departure_at: string;
  description: string | null;
  distance_hint: string | null;
  id: number;
  meeting_latitude: number | null;
  meeting_longitude: number | null;
  meeting_point: string;
  next_program_name: string;
  published_at: string;
  published_by_profile_id: number | null;
  relevant_gate: string | null;
  trip_id: number;
  updated_at: string;
};

export type TripGuidanceResponse = {
  acknowledged_at: string | null;
  acknowledged_by_display_name: string | null;
  acknowledged_by_profile_id: number | null;
  created_at: string;
  guidance_id: number;
  id: number;
  participant_id: number;
  status: TripGuidanceStatus;
  trip_id: number;
  updated_at: string;
};

export type ShrinePlaceRecord = {
  id: string; slug: string; name: string; city: string; province: string; description: string;
  latitude: number; longitude: number; source_url: string; image_url: string;
  verification_status: 'needs_review'; created_at: string;
};

export type Database = {
  public: {
    Tables: {
      shrine_places: { Row: ShrinePlaceRecord; Insert: never; Update: never; Relationships: [] };
      registration_settings: { Row: { id: number; enabled: boolean }; Insert: never; Update: never; Relationships: [] };
      screen_capture_settings: { Row: { id: number; allowed: boolean }; Insert: never; Update: never; Relationships: [] };
      admin_push_messages: { Row: AdminPushMessage; Insert: never; Update: never; Relationships: [] };
      admin_push_notification_attempts: { Row: AdminPushNotificationAttempt; Insert: never; Update: never; Relationships: [] };
      question_round_push_attempts: { Row: QuestionRoundPushAttempt; Insert: never; Update: never; Relationships: [] };
      lock_app: { Row: AppLock; Insert: never; Update: never; Relationships: [] };
      organization_groups: { Row: OrganizationGroup; Insert: never; Update: never; Relationships: [] };
      organization_group_members: { Row: Pick<OrganizationGroupMember, 'group_id' | 'user_id' | 'is_leader'>; Insert: never; Update: never; Relationships: [] };
      organization_group_location_requests: { Row: OrganizationGroupLocationRequest; Insert: never; Update: never; Relationships: [] };
      group_location_push_attempts: { Row: GroupLocationPushAttempt; Insert: never; Update: never; Relationships: [] };
      wake_up_calls: { Row: WakeUpCall; Insert: never; Update: never; Relationships: [] };
      wake_up_call_recipients: { Row: WakeUpCallRecipient; Insert: never; Update: never; Relationships: [] };
      wake_up_notification_attempts: { Row: WakeUpNotificationAttempt; Insert: never; Update: never; Relationships: [] };
      account_families: {
        Insert: {
          created_at?: string;
          created_by_profile_id?: number | null;
          id?: never;
          name: string;
          updated_at?: string;
        };
        Relationships: [];
        Row: AccountFamily;
        Update: {
          name?: string;
          updated_at?: string;
        };
      };
      anonymous_questions: {
        Insert: {
          checked_at?: string | null;
          created_at?: string;
          id?: never;
          is_checked?: boolean;
          question: string;
          round_id: number;
        };
        Relationships: [];
        Row: AnonymousQuestion;
        Update: {
          checked_at?: string | null;
          is_checked?: boolean;
        };
      };
      bus_boarding_responses: {
        Insert: {
          boarding_id: number;
          created_at?: string;
          id?: never;
          participant_id: number;
          status: BusBoardingStatus;
          trip_id: number;
          updated_at?: string;
          updated_by_profile_id?: number | null;
        };
        Relationships: [];
        Row: BusBoardingResponse;
        Update: {
          status?: BusBoardingStatus;
          updated_at?: string;
          updated_by_profile_id?: number | null;
        };
      };
      bus_boarding_escalations: {
        Insert: {
          boarding_id: number;
          escalated_at?: string;
          escalated_by_display_name: string;
          escalated_by_profile_id?: number | null;
          id?: never;
          participant_id: number;
          trip_id: number;
        };
        Relationships: [];
        Row: BusBoardingEscalation;
        Update: {
          escalated_at?: string;
          escalated_by_display_name?: string;
          escalated_by_profile_id?: number | null;
        };
      };
      bus_boardings: {
        Insert: {
          closed_at?: string | null;
          created_by_profile_id?: number | null;
          departure_at: string;
          id?: never;
          opened_at?: string;
          reminder_interval_minutes?: number;
          title: string;
          trip_id: number;
          urgent_before_minutes?: number;
        };
        Relationships: [];
        Row: BusBoarding;
        Update: {
          closed_at?: string | null;
          departure_at?: string;
          reminder_interval_minutes?: number;
          title?: string;
          urgent_before_minutes?: number;
        };
      };
      emergency_notification_attempts: {
        Insert: {
          accepted_at?: string | null;
          claimed_at?: string;
          error_code?: string | null;
          id?: never;
          push_device_id: number;
          recipient_profile_id: number;
          request_id: number;
        };
        Relationships: [];
        Row: EmergencyNotificationAttempt;
        Update: {
          accepted_at?: string | null;
          error_code?: string | null;
        };
      };
      emergency_duty_notification_attempts: {
        Insert: {
          accepted_at?: string | null;
          claimed_at?: string;
          error_code?: string | null;
          id?: never;
          notification_id: number;
          push_device_id: number;
        };
        Relationships: [];
        Row: EmergencyDutyNotificationAttempt;
        Update: {
          accepted_at?: string | null;
          error_code?: string | null;
        };
      };
      emergency_duty_notifications: {
        Insert: {
          assigned_by_display_name: string;
          assigned_by_profile_id?: number | null;
          created_at?: string;
          id?: never;
          read_at?: string | null;
          recipient_profile_id: number;
          team: EmergencyTeam;
        };
        Relationships: [];
        Row: {
          assigned_by_display_name: string;
          assigned_by_profile_id: number | null;
          created_at: string;
          id: number;
          read_at: string | null;
          recipient_profile_id: number;
          team: EmergencyTeam;
        };
        Update: { read_at?: string | null };
      };
      emergency_team_duties: {
        Insert: {
          assigned_at?: string;
          assigned_by_display_name: string;
          assigned_by_profile_id?: number | null;
          profile_id: number;
          team: EmergencyTeam;
        };
        Relationships: [];
        Row: EmergencyTeamDuty;
        Update: {
          assigned_at?: string;
          assigned_by_display_name?: string;
          assigned_by_profile_id?: number | null;
          team?: EmergencyTeam;
        };
      };
      emergency_request_recipients: {
        Insert: {
          created_at?: string;
          read_at?: string | null;
          recipient_profile_id: number;
          request_id: number;
        };
        Relationships: [{
          foreignKeyName: 'emergency_request_recipients_request_id_fkey';
          columns: ['request_id'];
          isOneToOne: false;
          referencedRelation: 'emergency_requests';
          referencedColumns: ['id'];
        }];
        Row: EmergencyRequestRecipient;
        Update: {
          read_at?: string | null;
        };
      };
      emergency_requests: {
        Insert: {
          accuracy_meters?: number | null;
          completed_at?: string | null;
          completed_by_profile_id?: number | null;
          created_at?: string;
          id?: never;
          latitude?: number | null;
          location_label?: string | null;
          longitude?: number | null;
          message: string;
          requester_display_name: string;
          requester_profile_id?: number | null;
          target_team: EmergencyTeam;
        };
        Relationships: [];
        Row: EmergencyRequest;
        Update: never;
      };
      general_alarm_notification_attempts: {
        Insert: {
          accepted_at?: string | null;
          boarding_id: number;
          claimed_at?: string;
          error_code?: string | null;
          expected_status: BusBoardingStatus;
          id?: never;
          participant_id: number;
          push_device_id: number;
          reminder_slot: number;
        };
        Relationships: [];
        Row: GeneralAlarmNotificationAttempt;
        Update: {
          accepted_at?: string | null;
          error_code?: string | null;
        };
      };
      group_check_push_attempts: {
        Insert: never;
        Relationships: [];
        Row: GroupCheckPushAttempt;
        Update: never;
      };
      group_check_responses: {
        Insert: {
          answer: boolean;
          check_id: number;
          created_at?: string;
          id?: never;
          profile_id: number;
          updated_at?: string;
        };
        Relationships: [];
        Row: GroupCheckResponse;
        Update: {
          answer?: boolean;
          updated_at?: string;
        };
      };
      group_checks: {
        Insert: {
          closed_at?: string | null;
          created_at?: string;
          created_by_profile_id?: number | null;
          id?: never;
          question: string;
        };
        Relationships: [];
        Row: GroupCheck;
        Update: {
          closed_at?: string | null;
        };
      };
      profiles: {
        Insert: {
          age?: number | string | null;
          birth_date?: string | null;
          carry_on_count?: number;
          created_at?: string;
          display_name?: string;
          family_id?: number | null;
          family_members?: RegistrationFamilyMember[];
          id?: never;
          luggage_count?: number;
          member_type?: MemberType | null;
          name?: string;
          party_size?: number;
          role?: AppRole;
          sim_card_count?: number;
          surname?: string | null;
          updated_at?: string;
          user_id: string;
        };
        Relationships: [];
        Row: UserProfile & {
          // Remote stores age as text; fresh local schemas use smallint.
          age: number | string | null;
          birth_date: string | null;
          carry_on_count: number;
          family_members: RegistrationFamilyMember[];
          name: string;
          surname: string | null;
        };
        Update: {
          age?: number | string | null;
          birth_date?: string | null;
          carry_on_count?: number;
          display_name?: string;
          family_id?: number | null;
          luggage_count?: number;
          family_members?: RegistrationFamilyMember[];
          member_type?: MemberType | null;
          name?: string;
          party_size?: number;
          role?: AppRole;
          sim_card_count?: number;
          surname?: string | null;
          updated_at?: string;
        };
      };
      religious_content_imports: {
        Row: { content_id: string; raw_text: string; raw_german: string; unresolved_blocks: number[] };
        Insert: never;
        Update: never;
        Relationships: [];
      };
      reader_catalog_version: {
        Insert: { id?: number; version?: number };
        Row: { id: number; version: number };
        Update: { version?: number };
        Relationships: [];
      };
      religious_contents: {
        Insert: {
          body?: string;
          reader_blocks?: TextParagraph[] | null;
          translation_language?: 'de' | 'en';
          is_imported?: boolean;
          place_ids?: string[];
          source_title?: string;
          source_url?: string;
          additional_source_urls?: string[];
          content_policy?: ReligiousContentRecord['content_policy'];
          content_type: ReligiousContentRecord['content_type'];
          created_at?: string;
          id: string;
          is_published?: boolean;
          language?: string;
          notes?: string;
          reviewed_at?: string | null;
          reviewed_by?: string | null;
          slug: string;
          source_references: string[];
          title: string;
          updated_at?: string;
          verification_status?: ReligiousContentRecord['verification_status'];
          version: string;
        };
        Relationships: [];
        Row: ReligiousContentRecord;
        Update: {
          body?: string;
          reader_blocks?: TextParagraph[] | null;
          translation_language?: 'de' | 'en';
          is_imported?: boolean;
          place_ids?: string[];
          source_title?: string;
          source_url?: string;
          additional_source_urls?: string[];
          content_policy?: ReligiousContentRecord['content_policy'];
          content_type?: ReligiousContentRecord['content_type'];
          is_published?: boolean;
          language?: string;
          notes?: string;
          reviewed_at?: string | null;
          reviewed_by?: string | null;
          slug?: string;
          source_references?: string[];
          title?: string;
          updated_at?: string;
          verification_status?: ReligiousContentRecord['verification_status'];
          version?: string;
        };
      };
      push_notification_devices: {
        Insert: {
          created_at?: string;
          expo_push_token: string;
          id?: never;
          locale?: 'ar' | 'de' | 'en';
          platform: 'android' | 'ios';
          profile_id: number;
          updated_at?: string;
          wake_up_channel_id?: 'wake-up-calls-v1' | 'wake-up-calls-v2';
        };
        Relationships: [];
        Row: PushNotificationDevice;
        Update: {
          expo_push_token?: string;
          locale?: 'ar' | 'de' | 'en';
          platform?: 'android' | 'ios';
          profile_id?: number;
          updated_at?: string;
          wake_up_channel_id?: 'wake-up-calls-v1' | 'wake-up-calls-v2';
        };
      };
      question_rounds: {
        Insert: {
          closed_at?: string | null;
          created_at?: string;
          id?: never;
          target_member_type?: QuestionRoundAudience | null;
        };
        Relationships: [];
        Row: QuestionRound;
        Update: {
          closed_at?: string | null;
          target_member_type?: QuestionRoundAudience | null;
        };
      };
      question_submission_limits: {
        Insert: {
          profile_id: number;
          round_id: number;
          submission_count?: number;
        };
        Relationships: [];
        Row: QuestionSubmissionLimit;
        Update: {
          submission_count?: number;
        };
      };
      role_assignment_audit: {
        Insert: {
          changed_by_profile_id?: number | null;
          created_at?: string;
          id?: never;
          new_role: AppRole;
          previous_role: AppRole;
          target_user_id?: string | null;
        };
        Relationships: [];
        Row: RoleAssignmentAudit;
        Update: never;
      };
      trip_buses: {
        Insert: {
          created_at?: string;
          id?: never;
          leader_participant_id?: number | null;
          name: string;
          sort_order?: number;
          trip_id: number;
        };
        Relationships: [];
        Row: TripBus;
        Update: {
          leader_participant_id?: number | null;
          name?: string;
          sort_order?: number;
        };
      };
      trip_group_location_requests: {
        Insert: {
          accuracy_meters?: number | null;
          group_id: number;
          id?: never;
          latitude?: number | null;
          location_expires_at?: string | null;
          longitude?: number | null;
          requested_at?: string;
          requested_by_profile_id?: number | null;
          responded_at?: string | null;
          status?: TripGroupLocationStatus;
          trip_id: number;
        };
        Relationships: [];
        Row: TripGroupLocationRequest;
        Update: {
          accuracy_meters?: number | null;
          latitude?: number | null;
          location_expires_at?: string | null;
          longitude?: number | null;
          requested_at?: string;
          requested_by_profile_id?: number | null;
          responded_at?: string | null;
          status?: TripGroupLocationStatus;
        };
      };
      trip_group_members: {
        Insert: {
          created_at?: string;
          group_id: number;
          participant_id: number;
          trip_id: number;
        };
        Relationships: [];
        Row: TripGroupMember;
        Update: never;
      };
      trip_groups: {
        Insert: {
          created_at?: string;
          created_by_profile_id?: number | null;
          id?: never;
          leader_participant_id: number;
          name: string;
          trip_id: number;
          updated_at?: string;
        };
        Relationships: [];
        Row: TripGroup;
        Update: {
          leader_participant_id?: number;
          name?: string;
          updated_at?: string;
        };
      };
      daily_programs: {
        Insert: {
          created_at?: string;
          details: string;
          id?: never;
          program_date: string;
          published_by_profile_id?: number | null;
          push_scheduled_at?: string | null;
          push_started_at?: string | null;
          title?: string | null;
          updated_at?: string;
        };
        Relationships: [];
        Row: DailyProgramRow;
        Update: {
          details?: string;
          program_date?: string;
          published_by_profile_id?: number | null;
          push_scheduled_at?: string | null;
          push_started_at?: string | null;
          title?: string | null;
          updated_at?: string;
        };
      };
      daily_program_items: {
        Row: DailyProgramItem;
        Insert: never;
        Update: never;
        Relationships: [{
          foreignKeyName: 'daily_program_items_program_id_fkey';
          columns: ['program_id'];
          isOneToOne: false;
          referencedRelation: 'daily_programs';
          referencedColumns: ['id'];
        }];
      };
      trip_participants: {
        Insert: {
          assignment_family_id?: number | null;
          bus_id?: number | null;
          created_at?: string;
          display_name: string;
          is_on_bus?: boolean | null;
          id?: never;
          participant_code: string;
          profile_id?: number | null;
          trip_id: number;
          updated_at?: string;
        };
        Relationships: [];
        Row: TripParticipant;
        Update: {
          assignment_family_id?: number | null;
          bus_id?: number | null;
          display_name?: string;
          is_on_bus?: boolean | null;
          participant_code?: string;
          profile_id?: number | null;
          updated_at?: string;
        };
      };
      trip_navigation_state: {
        Insert: { id?: number; revision?: number };
        Relationships: [];
        Row: { id: number; revision: number };
        Update: { revision?: number };
      };
      trip_navigation_destinations: {
        Insert: {
          archived_at?: string | null;
          created_at?: string;
          created_by_profile_id?: number | null;
          details?: string | null;
          id?: never;
          latitude: number;
          longitude: number;
          name: string;
          sort_order?: number;
          trip_id?: number | null;
          updated_at?: string;
        };
        Relationships: [];
        Row: TripNavigationDestination;
        Update: {
          archived_at?: string | null;
          details?: string | null;
          latitude?: number;
          longitude?: number;
          name?: string;
          sort_order?: number;
          updated_at?: string;
        };
      };
      trips: {
        Insert: {
          archived_at?: string | null;
          bus_selection_started_at?: string | null;
          bus_setup_deleted_at?: string | null;
          created_at?: string;
          created_by_profile_id?: number | null;
          id?: never;
          name: string;
        };
        Relationships: [];
        Row: Trip;
        Update: {
          archived_at?: string | null;
          bus_selection_started_at?: string | null;
          bus_setup_deleted_at?: string | null;
          name?: string;
        };
      };
      trip_guidance_responses: {
        Insert: {
          acknowledged_at?: string | null;
          acknowledged_by_display_name?: string | null;
          acknowledged_by_profile_id?: number | null;
          created_at?: string;
          guidance_id: number;
          id?: never;
          participant_id: number;
          status: TripGuidanceStatus;
          trip_id: number;
          updated_at?: string;
        };
        Relationships: [];
        Row: TripGuidanceResponse;
        Update: {
          acknowledged_at?: string | null;
          acknowledged_by_display_name?: string | null;
          acknowledged_by_profile_id?: number | null;
          status?: TripGuidanceStatus;
          updated_at?: string;
        };
      };
      trip_guidance_updates: {
        Insert: {
          acts?: string | null;
          closed_at?: string | null;
          current_latitude?: number | null;
          current_longitude?: number | null;
          current_place_name: string;
          current_place_slug?: string | null;
          departure_at: string;
          description?: string | null;
          distance_hint?: string | null;
          id?: never;
          meeting_latitude?: number | null;
          meeting_longitude?: number | null;
          meeting_point: string;
          next_program_name: string;
          published_at?: string;
          published_by_profile_id?: number | null;
          relevant_gate?: string | null;
          trip_id: number;
          updated_at?: string;
        };
        Relationships: [];
        Row: TripGuidanceUpdate;
        Update: {
          acts?: string | null;
          closed_at?: string | null;
          current_latitude?: number | null;
          current_longitude?: number | null;
          current_place_name?: string;
          current_place_slug?: string | null;
          departure_at?: string;
          description?: string | null;
          distance_hint?: string | null;
          meeting_latitude?: number | null;
          meeting_longitude?: number | null;
          meeting_point?: string;
          next_program_name?: string;
          relevant_gate?: string | null;
          updated_at?: string;
        };
      };
    };
    Views: {
      published_reader_documents: { Row: ReligiousContentRecord; Relationships: [] };
    };
    Functions: {
      admin_create_shrine: {
        Args: { p_entry: { id: string; name: string; city: string; province: string; description: string;
          latitude: number; longitude: number; source_url: string; image_url: string } };
        Returns: ShrinePlaceRecord;
      };
      admin_save_reader_content: {
        Args: {
          p_content: {
            id: string; slug: string; title: string; notes: string; content_type: ReligiousContentRecord['content_type'];
            place_ids: string[]; source_title: string; source_url: string;
            additional_source_urls?: string[];
            publish: boolean; unresolved_blocks: number[]; translation_language?: 'de' | 'en';
          };
          p_paragraphs: TextParagraph[];
          p_raw_text: string;
          p_raw_german: string;
          p_expected_updated_at: string | null;
        };
        Returns: ReligiousContentRecord;
      };
      admin_delete_reader_content: {
        Args: { p_content_id: string; p_expected_updated_at: string };
        Returns: undefined;
      };
      get_registration_enabled: { Args: Record<string, never>; Returns: boolean };
      admin_set_registration_enabled: { Args: { p_enabled: boolean }; Returns: boolean };
      admin_set_screen_capture_allowed: { Args: { p_allowed: boolean }; Returns: boolean };
      admin_prepare_push_message: { Args: { p_title: string; p_body: string; p_audience?: AdminPushAudience }; Returns: number };
      admin_list_push_messages: { Args: Record<string, never>; Returns: AdminPushMessageSummary[] };
      claim_admin_push_notifications: {
        Args: { p_message_id: number; p_requester_user_id: string };
        Returns: { attempt_id: number; expo_push_token: string; title: string; body: string }[];
      };
      claim_question_round_notifications: {
        Args: { p_round_id: number; p_requester_user_id: string };
        Returns: { attempt_id: number; expo_push_token: string; title: string; body: string }[];
      };
      get_organization_group_members: { Args: Record<string, never>; Returns: OrganizationGroupMember[] };
      admin_save_organization_group: {
        Args: { p_name: string; p_leader_user_ids: string[]; p_member_user_ids: string[]; p_family_ids: number[]; p_group_id: number | null };
        Returns: OrganizationGroup;
      };
      admin_delete_organization_group: { Args: { p_group_id: number }; Returns: undefined };
      admin_request_organization_group_location: { Args: { p_group_id: number; p_leader_user_id: string }; Returns: OrganizationGroupLocationRequest };
      claim_group_location_notifications: {
        Args: { p_request_id: number; p_requester_user_id: string };
        Returns: { attempt_id: number; expo_push_token: string; title: string; body: string }[];
      };
      respond_to_organization_group_location: {
        Args: { p_request_id: number; p_share: boolean; p_latitude: number | null; p_longitude: number | null; p_accuracy_meters: number | null };
        Returns: OrganizationGroupLocationRequest;
      };
      admin_schedule_wake_up_call: {
        Args: { p_message: string; p_scheduled_for: string; p_call_id: number | null };
        Returns: WakeUpCall;
      };
      admin_start_wake_up_call: { Args: { p_message: string }; Returns: WakeUpCall };
      admin_close_wake_up_call: { Args: { p_call_id: number }; Returns: undefined };
      acknowledge_wake_up_call: { Args: { p_call_id: number }; Returns: undefined };
      admin_delete_account_family: {
        Args: { p_family_id: number };
        Returns: AccountFamily;
      };
      admin_archive_trip: {
        Args: { p_trip_id: number };
        Returns: Trip;
      };
      admin_escalate_bus_boarding_participant: {
        Args: { p_boarding_id: number; p_participant_id: number };
        Returns: BusBoardingEscalation;
      };
      admin_close_bus_boarding: {
        Args: { p_boarding_id: number };
        Returns: BusBoarding;
      };
      admin_create_trip: {
        Args: { p_name: string };
        Returns: Trip;
      };
      admin_start_trip_bus_selection: {
        Args: { p_trip_id: number };
        Returns: Trip;
      };
      admin_create_trip_bus: {
        Args: { p_name: string; p_trip_id: number };
        Returns: TripBus;
      };
      admin_create_trip_bus_with_leader: {
        Args: { p_leader_user_id: string; p_name: string; p_trip_id: number };
        Returns: TripBus;
      };
      admin_copy_trip_bus_setup: {
        Args: { p_name: string; p_source_trip_id: number };
        Returns: Trip;
      };
      admin_delete_trip_bus_setup: {
        Args: { p_trip_id: number };
        Returns: Trip;
      };
      admin_delete_trip_group: {
        Args: { p_group_id: number };
        Returns: TripGroup;
      };
      admin_request_trip_group_location: {
        Args: { p_group_id: number };
        Returns: TripGroupLocationRequest;
      };
      admin_upsert_daily_programs: {
        Args: { p_programs: DailyProgramInput[] };
        Returns: DailyProgramRow[];
      };
      claim_due_daily_program_notifications: {
        Args: Record<string, never>;
        Returns: { attempt_id: number; program_id: number; item_id: number; expo_push_token: string; title: string; body: string }[];
      };
      admin_schedule_daily_program_push: {
        Args: { p_program_id: number; p_scheduled_at: string | null };
        Returns: DailyProgramRow;
      };
      admin_schedule_daily_program_item_push: {
        Args: { p_item_id: number; p_scheduled_at: string | null; p_send_now?: boolean };
        Returns: DailyProgramItem;
      };
      admin_upsert_trip_group: {
        Args: {
          p_group_id?: number | null;
          p_leader_participant_id: number;
          p_member_participant_ids: number[];
          p_name: string;
          p_trip_id: number;
        };
        Returns: TripGroup;
      };
      admin_group_check_results: {
        Args: { p_check_id: number };
        Returns: AdminGroupCheckResult[];
      };
      admin_acknowledge_trip_guidance_problem: {
        Args: { p_response_id: number };
        Returns: TripGuidanceResponse;
      };
      admin_archive_trip_navigation_destination: {
        Args: { p_destination_id: number };
        Returns: TripNavigationDestination;
      };
      admin_publish_trip_guidance: {
        Args: {
          p_acts: string;
          p_current_latitude: number | null;
          p_current_longitude: number | null;
          p_current_place_name: string;
          p_current_place_slug: string;
          p_departure_at: string;
          p_description: string;
          p_distance_hint: string;
          p_meeting_latitude: number | null;
          p_meeting_longitude: number | null;
          p_meeting_point: string;
          p_next_program_name: string;
          p_relevant_gate: string;
          p_trip_id: number;
        };
        Returns: TripGuidanceUpdate;
      };
      admin_update_trip_guidance: {
        Args: {
          p_acts: string;
          p_current_latitude: number | null;
          p_current_longitude: number | null;
          p_current_place_name: string;
          p_current_place_slug: string;
          p_departure_at: string;
          p_description: string;
          p_distance_hint: string;
          p_guidance_id: number;
          p_meeting_latitude: number | null;
          p_meeting_longitude: number | null;
          p_meeting_point: string;
          p_next_program_name: string;
          p_relevant_gate: string;
        };
        Returns: TripGuidanceUpdate;
      };
      admin_upsert_trip_navigation_destination: {
        Args: {
          p_destination_id?: number | null;
          p_details: string;
          p_latitude: number;
          p_longitude: number;
          p_name: string;
          p_trip_id: number | null;
        };
        Returns: TripNavigationDestination;
      };
      admin_list_users: {
        Args: never;
        Returns: AdminUserSummary[];
      };
      admin_list_account_families: {
        Args: never;
        Returns: AccountFamily[];
      };
      admin_delete_user: {
        Args: { p_user_id: string };
        Returns: string;
      };
      admin_set_user_role: {
        Args: { p_role: AppRole; p_user_id: string };
        Returns: UserProfile;
      };
      admin_set_user_battery_empty: {
        Args: { p_is_battery_empty: boolean; p_user_id: string };
        Returns: boolean;
      };
      admin_set_user_sick: {
        Args: { p_is_sick: boolean; p_user_id: string };
        Returns: boolean;
      };
      admin_set_bus_boarding_status: {
        Args: {
          p_boarding_id: number;
          p_participant_id: number;
          p_status: BusBoardingStatus;
        };
        Returns: BusBoardingResponse;
      };
      admin_set_trip_bus_leader: {
        Args: { p_bus_id: number; p_leader_user_id: string };
        Returns: TripBus;
      };
      admin_remove_trip_bus_leader: {
        Args: { p_bus_id: number };
        Returns: TripBus;
      };
      admin_start_bus_boarding: {
        Args: { p_departure_at: string; p_title: string; p_trip_id: number };
        Returns: BusBoarding;
      };
      admin_upsert_trip_participant: {
        Args: {
          p_bus_id: number | null;
          p_display_name: string;
          p_participant_code: string;
          p_trip_id: number;
          p_user_id: string | null;
        };
        Returns: TripParticipant;
      };
      admin_assign_trip_family: {
        Args: { p_bus_id: number; p_family_id: number; p_trip_id: number };
        Returns: TripParticipant[];
      };
      admin_assign_trip_group: {
        Args: { p_bus_id: number; p_group_id: number; p_trip_id: number; p_leader_user_id?: string | null };
        Returns: TripParticipant[];
      };
      admin_assign_trip_person: {
        Args: { p_bus_id: number; p_trip_id: number; p_user_id: string };
        Returns: TripParticipant;
      };
      admin_move_trip_person: {
        Args: { p_bus_id: number; p_trip_id: number; p_user_id: string };
        Returns: TripParticipant;
      };
      admin_trip_bus_roster: {
        Args: { p_trip_id: number };
        Returns: AdminTripBusMember[];
      };
      select_trip_bus: {
        Args: { p_bus_id: number; p_trip_id: number };
        Returns: TripParticipant;
      };
      set_trip_bus_presence: {
        Args: { p_bus_id: number; p_is_on_bus: boolean; p_trip_id: number };
        Returns: TripParticipant;
      };
      admin_upsert_account_family: {
        Args: {
          p_family_id?: number | null;
          p_member_user_ids: string[];
          p_name: string;
        };
        Returns: AccountFamily;
      };
      can_delete_account: {
        Args: { p_user_id: string };
        Returns: boolean;
      };
      can_dispatch_general_alarm: {
        Args: { p_user_id: string };
        Returns: boolean;
      };
      claim_group_check_notifications: {
        Args: { p_check_id: number; p_requester_user_id: string };
        Returns: { attempt_id: number; expo_push_token: string; title: string; body: string }[];
      };
      claim_emergency_notification_attempts: {
        Args: { p_request_id: number; p_requester_user_id: string };
        Returns: EmergencyNotificationClaim[];
      };
      claim_emergency_duty_notification_attempts: {
        Args: { p_assigner_user_id: string; p_notification_id: number };
        Returns: EmergencyDutyNotificationClaim[];
      };
      claim_due_general_alarm_notifications: {
        Args: never;
        Returns: GeneralAlarmNotificationClaim[];
      };
      complete_emergency_notification_attempt: {
        Args: {
          p_accepted: boolean;
          p_attempt_id: number;
          p_error_code: string;
        };
        Returns: undefined;
      };
      complete_emergency_duty_notification_attempt: {
        Args: {
          p_accepted: boolean;
          p_attempt_id: number;
          p_error_code: string;
        };
        Returns: undefined;
      };
      get_trip_group_member_summaries: {
        Args: never;
        Returns: TripGroupMemberSummary[];
      };
      complete_general_alarm_notification_attempts: {
        Args: {
          p_accepted: boolean;
          p_attempt_ids: number[];
          p_error_code: string;
        };
        Returns: undefined;
      };
      is_admin: {
        Args: never;
        Returns: boolean;
      };
      list_my_emergency_messages: {
        Args: never;
        Returns: EmergencyInboxMessage[];
      };
      list_emergency_dashboard: {
        Args: never;
        Returns: EmergencyDashboardItem[];
      };
      list_my_emergency_duty_notifications: {
        Args: never;
        Returns: EmergencyDutyNotification[];
      };
      mark_emergency_duty_notification_read: {
        Args: { p_notification_id: number };
        Returns: undefined;
      };
      mark_emergency_request_read: {
        Args: { p_request_id: number };
        Returns: undefined;
      };
      complete_emergency_request: {
        Args: { p_request_id: number };
        Returns: string;
      };
      admin_delete_emergency_request: {
        Args: { p_request_id: number };
        Returns: undefined;
      };
      admin_get_emergency_send_restriction: {
        Args: EmergencyRestrictionTarget;
        Returns: EmergencySendRestriction[];
      };
      admin_restrict_emergency_sender: {
        Args: EmergencyRestrictionTarget & { p_duration_hours: number | null; p_reason: string };
        Returns: EmergencySendRestriction[];
      };
      admin_revoke_emergency_send_restriction: {
        Args: EmergencyRestrictionTarget & { p_restriction_id: number };
        Returns: undefined;
      };
      get_my_emergency_send_restriction: {
        Args: never;
        Returns: string | null;
      };
      close_group_check: {
        Args: { p_check_id: number };
        Returns: GroupCheck;
      };
      close_question_round: {
        Args: { p_round_id: number };
        Returns: QuestionRound;
      };
      can_manage_question_rounds: {
        Args: never;
        Returns: boolean;
      };
      open_question_round: {
        Args: { p_audience: QuestionRoundAudience } | { p_target_member_type: MemberType };
        Returns: QuestionRound;
      };
      is_trip_member: {
        Args: { p_trip_id: number };
        Returns: boolean;
      };
      respond_to_group_check: {
        Args: { p_answer: boolean; p_check_id: number };
        Returns: GroupCheckResponse;
      };
      respond_to_trip_group_location: {
        Args: {
          p_accuracy_meters?: number | null;
          p_latitude?: number | null;
          p_longitude?: number | null;
          p_request_id: number;
          p_share: boolean;
        };
        Returns: TripGroupLocationRequest;
      };
      respond_to_trip_guidance: {
        Args: {
          p_guidance_id: number;
          p_participant_id: number;
          p_status: TripGuidanceStatus;
        };
        Returns: TripGuidanceResponse;
      };
      respond_to_bus_boarding: {
        Args: {
          p_boarding_id: number;
          p_participant_id: number;
          p_status: BusBoardingStatus;
        };
        Returns: BusBoardingResponse;
      };
      register_push_notification_device: {
        Args: {
          p_expo_push_token: string;
          p_locale: 'ar' | 'de' | 'en';
          p_platform: 'android' | 'ios';
          p_wake_up_channel_id?: 'wake-up-calls-v1' | 'wake-up-calls-v2';
        };
        Returns: undefined;
      };
      start_group_check: {
        Args: { p_question: string };
        Returns: GroupCheck;
      };
      set_anonymous_question_checked: {
        Args: { p_is_checked: boolean; p_question_id: number };
        Returns: AnonymousQuestion;
      };
      submit_anonymous_question: {
        Args: { p_question: string; p_round_id: number };
        Returns: AnonymousQuestion;
      };
      submit_emergency_request: {
        Args: {
          p_accuracy_meters?: number | null;
          p_latitude?: number | null;
          p_location_label?: string | null;
          p_longitude?: number | null;
          p_message: string;
          p_target_team: EmergencyTeam;
        };
        Returns: EmergencySubmissionResult[];
      };
      unregister_push_notification_device: {
        Args: { p_expo_push_token: string };
        Returns: undefined;
      };
    };
    Enums: {
      app_role: AppRole;
      bus_boarding_status: BusBoardingStatus;
      member_type: MemberType;
      trip_group_location_status: TripGroupLocationStatus;
      trip_guidance_status: TripGuidanceStatus;
    };
    CompositeTypes: Record<string, never>;
  };
};
