# Supabase-Datenbankinventar

**Stand 30.11.2026.** 89 lokale Migrationen in isoliertem PostgreSQL 17 angewandt. Remote sind dieselben 89 Versionen erfasst. Dieses Inventar kombiniert die lokale Definition aus dem [Schemaabzug](SUPABASE_SCHEMA_FULL.sql) mit den unten bezeichneten Produktionsmetadaten. Der Abzug enthält auch die verwalteten Supabase-Schemata. App-Inventar und Objektzahlen beziehen sich auf `public` sowie App-Trigger auf `auth.users`.

54 Anwendungstabellen, eine View, fünf Enums, 138 lokale Funktionen, 313 Constraints, 122 Indizes und 43 Policies. Lokal 37 App-Trigger, remote 36. Alle 54 Remote-Anwendungstabellen verwenden RLS. PostgreSQL meldet null Storage-Policies und null Buckets. Die schreibenden fachlichen Zugriffe erfolgen überwiegend per RPC und Trigger. Die Spalte **Lesen** zeigt wirksame Remote-SELECT-Grants vor RLS, A = anon, U = authenticated, S = service_role. Zeilen sind Schätzwerte aus `pg_stat_user_tables`, KiB enthalten Indizes und TOAST.

## Tabellen

| Tabelle | Einordnung und Zweck | Remote Zeilen / KiB | Lesen | Direkte App-/Edge-Dateien |
|---|---|---:|---|---|
| `account_families` | notwendig und sinnvoll. Admin-Gruppierung eigenständiger Konten. Zuordnung in Profilen, Busübernahme liest die Familie. | 3 / 48 | U S | [features/account-families/AdminAccountFamilyPanel.tsx](../src/features/account-families/AdminAccountFamilyPanel.tsx), [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx), [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `admin_push_messages` | notwendig und sinnvoll. Organisatorische Rundnachricht, Admin-Verlauf und Zielgruppendefinition. Letzte zehn im UI. | 19 / 32 | S | [features/admin/AdminPushHistory.tsx](../src/features/admin/AdminPushHistory.tsx), [features/admin/AdminPushPanel.tsx](../src/features/admin/AdminPushPanel.tsx), [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts) |
| `admin_push_notification_attempts` | notwendig, optimierungsbedürftig. Privater Gerätesnapshot und Versandzustand je Rundnachricht; Aufbewahrung und ungewisse Claims. | 149 / 112 | S | [features/admin/AdminPushHistory.tsx](../src/features/admin/AdminPushHistory.tsx), [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts) |
| `anonymous_questions` | notwendig und sinnvoll. Fragetexte und Bearbeitungsstatus ohne direkte Absender-ID. Lesbar für zuständige Admins/Gelehrte. | 20 / 48 | U S | [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx) |
| `bus_boarding_escalations` | historisch redundant. Historische Boarding-Eskalationen. Historische Referenz des Minutend dispatchers prüfen. | 2 / 48 | U S | Nur SQL / historische Zugriffe |
| `bus_boarding_responses` | historisch redundant. Historische Teilnehmerantwort auf Boarding. Aktuelles „Im Bus“ steht in trip_participants. | 2 / 40 | U S | [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `bus_boardings` | historisch redundant. Historische Boardingrunde. Alte RPCs und Fahrtansichten bleiben Kompatibilitätsoberfläche. | 1 / 80 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `bus_selection_notifications` | notwendig und sinnvoll. Ein Versandereignis pro Freigabe der aktuellen Buswahl. | 7 / 24 | S | Nur SQL / historische Zugriffe |
| `bus_selection_push_attempts` | notwendig, optimierungsbedürftig. Privater Versandzustand und Gerätesnapshot der Buswahl. | 80 / 96 | S | [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts) |
| `daily_program_items` | notwendig und sinnvoll. Stabile IDs und Positionen der Tagesprogramm-Unterpunkte samt geplantem und beanspruchtem Push. | 70 / 48 | U S | [features/daily-program/AdminDailyProgramPushEditor.tsx](../src/features/daily-program/AdminDailyProgramPushEditor.tsx), [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts) |
| `daily_program_push_attempts` | notwendig, optimierungsbedürftig. Private Geräteversandversuche zu Tages-/Unterpunktjobs, zwei Generationen über die Job-ID. | 95 / 104 | S | [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts) |
| `daily_program_push_jobs` | notwendig, optimierungsbedürftig. Fällige, stornierte und begonnene Programmjobs; Remote-Triggerdrift und Aufbewahrung prüfen. | 10 / 64 | S | [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts) |
| `daily_programs` | notwendig, optimierungsbedürftig. Tageskopf und kompatible JSON-Agenda. Lieferumfang/Datumsfilter und Altspalten prüfen. | 14 / 48 | U S | [features/daily-program/AdminDailyProgramPanel.tsx](../src/features/daily-program/AdminDailyProgramPanel.tsx), [features/daily-program/AdminDailyProgramPushEditor.tsx](../src/features/daily-program/AdminDailyProgramPushEditor.tsx), [features/daily-program/daily-program-context.tsx](../src/features/daily-program/daily-program-context.tsx), [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts) |
| `emergency_duty_notification_attempts` | historisch redundant. Privater Versand historischer Dienstzuweisungen. | 0 / 24 | S | [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts) |
| `emergency_duty_notifications` | historisch redundant. Aufträge an Dienstpersonal aus dem früheren Schichtmodell. | 0 / 24 | U S | [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts) |
| `emergency_notification_attempts` | notwendig, optimierungsbedürftig. Private Geräteversandversuche aktueller Notfälle. Sensible Aufbewahrung mit dem Fall koppeln. | 30 / 80 | S | [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts) |
| `emergency_request_recipients` | notwendig und sinnvoll. Snapshot berechtigter Empfänger und persönlicher Lesestatus. | 40 / 72 | U S | [app/emergency.tsx](../src/app/emergency.tsx), [features/emergency/use-emergency-inbox-alert.ts](../src/features/emergency/use-emergency-inbox-alert.ts), [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts) |
| `emergency_requests` | notwendig, optimierungsbedürftig. Autoritativer Notfall mit Ortsbeschreibung, optionalen Koordinaten und Abschluss. Minimierung nach Fallabschluss. | 10 / 48 | U S | [app/emergency-dashboard.tsx](../src/app/emergency-dashboard.tsx), [app/emergency.tsx](../src/app/emergency.tsx), [features/emergency/EmergencyRequestActions.tsx](../src/features/emergency/EmergencyRequestActions.tsx), [features/emergency/use-emergency-inbox-alert.ts](../src/features/emergency/use-emergency-inbox-alert.ts), [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts) |
| `emergency_send_restrictions` | notwendig und sinnvoll. Serverseitige Absendersperren beider Notfallarten und Historie. | 6 / 48 | S | [features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx), [features/emergency/use-emergency-send-restriction.ts](../src/features/emergency/use-emergency-send-restriction.ts) |
| `emergency_team_duties` | historisch redundant. Historische Diensteinteilung. Rollen steuern heutige Empfänger; Profiltrigger referenziert Tabelle weiterhin. | 0 / 16 | U S | [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `general_alarm_notification_attempts` | historisch redundant. Privater Versuch des historischen Boarding-Alarms, weder Weckruf noch heutige Buspräsenz. | 0 / 48 | S | [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `group_check_push_attempts` | notwendig, optimierungsbedürftig. Privater Gerätesnapshot und Zustandsprotokoll zu einer Pflichtabfrage. | 129 / 88 | S | [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts) |
| `group_check_responses` | notwendig und sinnvoll. Eine personenbezogene Antwort je Abfrage und Profil; nur eigene bzw. Admin-Gesamtansicht. | 71 / 72 | U S | [features/group-check/AdminGroupCheckPanel.tsx](../src/features/group-check/AdminGroupCheckPanel.tsx), [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx), [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts) |
| `group_checks` | notwendig und sinnvoll. Autoritative aktive Pflichtabfrage und Historie; erzeugt Push-Snapshot. | 25 / 48 | U S | [features/group-check/AdminGroupCheckPanel.tsx](../src/features/group-check/AdminGroupCheckPanel.tsx), [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx), [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts) |
| `group_location_push_attempts` | notwendig, optimierungsbedürftig. Privater Gerätesnapshot zur dauerhaften Gruppenleitung. Produktionsdispatcher fehlt. | 0 / 32 | S | [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts) |
| `lock_app` | notwendig und sinnvoll. Singleton für funktionale Home-Sperre, öffentlich lesbares Signal zur Navigation. | 1 / 24 | A U S | [features/home-lock/use-home-lock.ts](../src/features/home-lock/use-home-lock.ts) |
| `organization_group_location_requests` | notwendig, optimierungsbedürftig. Zustimmung, Ergebnis und Ablauf der Standortfreigabe. Ablauf ist Zugriffssperre; Koordinaten bleiben gespeichert. | 0 / 40 | U S | [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx), [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts) |
| `organization_group_members` | notwendig und sinnvoll. Dauerhafte Gruppenzugehörigkeit und Leitungsflag je Konto; unique user_id. | 0 / 40 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx), [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts) |
| `organization_groups` | notwendig und sinnvoll. Reisegruppen unabhängig von Fahrten. Aktueller Clientpfad trotz derzeit leerer Produktionstabelle. | 0 / 48 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `profiles` | notwendig, optimierungsbedürftig. Kontoinhaber, Rollen, Geburtsdaten, Familien- und Transportangaben. Auth-Metadaten, Darstellungsfelder und Aufbewahrung prüfen. | 13 / 112 | U S | [app/emergency-dashboard.tsx](../src/app/emergency-dashboard.tsx), [app/emergency.tsx](../src/app/emergency.tsx), [features/account-families/AdminAccountFamilyPanel.tsx](../src/features/account-families/AdminAccountFamilyPanel.tsx), [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx), [features/admin/AdminPushPanel.tsx](../src/features/admin/AdminPushPanel.tsx), [features/auth/auth-context.tsx](../src/features/auth/auth-context.tsx), [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx), [features/content-import/reader-content-admin.ts](../src/features/content-import/reader-content-admin.ts), [features/daily-program/AdminDailyProgramPanel.tsx](../src/features/daily-program/AdminDailyProgramPanel.tsx), [features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx), [features/emergency/EmergencyRequestActions.tsx](../src/features/emergency/EmergencyRequestActions.tsx), [features/emergency/use-emergency-send-restriction.ts](../src/features/emergency/use-emergency-send-restriction.ts), [features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts), [features/group-check/AdminGroupCheckPanel.tsx](../src/features/group-check/AdminGroupCheckPanel.tsx), [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx), [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx), [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx), [features/trip-guidance/AdminMeetingPointPanel.tsx](../src/features/trip-guidance/AdminMeetingPointPanel.tsx), [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx), [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts), [functions/delete-account/index.ts](../supabase/functions/delete-account/index.ts), [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts), [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts), [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts), [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts), [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts), [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts), [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts), [functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts), [functions/dispatch-wake-up-call/index.ts](../supabase/functions/dispatch-wake-up-call/index.ts) |
| `push_notification_devices` | notwendig, optimierungsbedürftig. Kontobindung der Geräte, Sprache und Push-Kanalfähigkeit. Token privat; Gültigkeit und Alter nachhalten. | 13 / 112 | S | [features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts), [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts), [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts), [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts), [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts), [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts), [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts), [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts), [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts), [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts), [functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts) |
| `question_round_push_attempts` | notwendig, optimierungsbedürftig. Privater Versandzustand für nach Zielgruppe ausgewählte Empfänger. | 57 / 64 | S | [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts) |
| `question_rounds` | notwendig und sinnvoll. Zielgruppe, Öffnung und Schließung der anonymen Runde. | 19 / 48 | U S | [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx), [functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts) |
| `question_submission_limits` | notwendig und sinnvoll. Temporärer privater Zähler je Runde und Konto, bei Rundenschluss bereinigt. | 0 / 24 | S | [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx), [features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx) |
| `reader_catalog_version` | notwendig und sinnvoll. Kleines Änderungssignal für den vollständigen veröffentlichten Offline-Katalog. | 1 / 24 | A U S | [features/reader/reader-catalog-sync.ts](../src/features/reader/reader-catalog-sync.ts) |
| `registration_settings` | notwendig und sinnvoll. Registrierungs-Singleton, öffentliche Lese-RPC und verbindlicher Auth-Trigger. | 1 / 24 | A U S | [features/admin/AdminRegistrationPanel.tsx](../src/features/admin/AdminRegistrationPanel.tsx), [features/auth/use-registration-availability.ts](../src/features/auth/use-registration-availability.ts) |
| `religious_content_imports` | notwendig, optimierungsbedürftig. Private redaktionelle Rohoriginale und ungelöste Zuordnungen mit eigenem Zweck und Aufbewahrungsfrist. | 66 / 544 | U S | [features/content-import/reader-content-admin.ts](../src/features/content-import/reader-content-admin.ts) |
| `religious_contents` | notwendig und sinnvoll. Führendes veröffentlichtes/entworfenes Dokument mit Metadaten, Volltext und optionalen Abschnitten. | 67 / 1488 | A U S | [features/content-import/reader-content-admin.ts](../src/features/content-import/reader-content-admin.ts) |
| `role_assignment_audit` | notwendig und sinnvoll. Wer wann welche Rolle änderte; bei Kontolöschung Bezüge minimiert, Aufbewahrungsfenster fehlt. | 17 / 40 | S | [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `screen_capture_settings` | notwendig und sinnvoll. Singleton für nativen Bildschirmaufnahmeschutz, öffentlich lesbares Signal mit Adminschreibrecht. | 1 / 24 | A U S | [features/admin/AdminScreenCapturePanel.tsx](../src/features/admin/AdminScreenCapturePanel.tsx), [features/privacy/screen-capture-context.tsx](../src/features/privacy/screen-capture-context.tsx) |
| `shrine_places` | notwendig und sinnvoll. Zusätzliche redaktionelle Orte neben statischem Seed, systemweit mit persistentem Cache. | 2 / 48 | U S | [features/places/place-catalog.ts](../src/features/places/place-catalog.ts) |
| `trip_buses` | notwendig und sinnvoll. Fahrtbus mit Sortierung und optionaler durch Fahrt-FK abgesicherter Führung. | 40 / 80 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx), [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts) |
| `trip_group_location_requests` | historisch redundant. Alte fahrtgebundene Standortfreigabe, verbleibende Policies und RPCs. | 0 / 56 | U S | Nur SQL / historische Zugriffe |
| `trip_group_members` | historisch redundant. Alte fahrtbezogene Gruppenmitglieder auf trip_participants; produktive Historie. | 3 / 56 | U S | Nur SQL / historische Zugriffe |
| `trip_groups` | historisch redundant. Alte fahrtbezogene Gruppen. Aktueller Client bezieht dauerhafte Gruppen aus organization_*. | 2 / 64 | U S | Nur SQL / historische Zugriffe |
| `trip_guidance_responses` | historisch redundant. Historische Antworten auf den laufenden Programmpunkt. Aktuelle Pflichtabfragen sind fachlich separat. | 0 / 32 | U S | Nur SQL / historische Zugriffe |
| `trip_guidance_updates` | historisch redundant. Historische laufende Programmpunkte/Meetingpunkt-Updates. Karte und Tagesagenda sind heute getrennte Domänen. | 1 / 80 | U S | Nur SQL / historische Zugriffe |
| `trip_navigation_destinations` | notwendig und sinnvoll. Geordnete Reiseziele, optionale historische Fahrtzuordnung, archivierte Einträge. | 11 / 48 | U S | [features/trip-guidance/AdminMeetingPointPanel.tsx](../src/features/trip-guidance/AdminMeetingPointPanel.tsx), [features/trip-guidance/trip-guidance-context.tsx](../src/features/trip-guidance/trip-guidance-context.tsx) |
| `trip_navigation_state` | notwendig und sinnvoll. Kleine Revisionszeile, auch beim Entfernen eines Navigationsziels. | 1 / 24 | U S | [features/trip-guidance/trip-guidance-context.tsx](../src/features/trip-guidance/trip-guidance-context.tsx) |
| `trip_participants` | notwendig und sinnvoll. Fahrtgebundene Buszuordnung, Präsenz und Snapshot. Aktuelle Kontakt-/Namensdetails bleiben im Profil. | 83 / 160 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx), [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `trips` | notwendig, optimierungsbedürftig. Aktive Fahrt und gespeicherte Fahrtvorlagen. Vollhistorie je Teilnehmerabruf reduzieren. | 25 / 80 | U S | [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx), [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx), [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts) |
| `wake_up_call_recipients` | notwendig und sinnvoll. Weckrufadressierung und idempotente personenbezogene Bestätigung. | 197 / 96 | U S | [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx), [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts) |
| `wake_up_calls` | notwendig und sinnvoll. Geplanter, aktiver oder geschlossener Weckruf; eigener Lebenszyklus. | 36 / 40 | U S | [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx), [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts) |
| `wake_up_notification_attempts` | notwendig, optimierungsbedürftig. Privater Pushversuch mit Diagnostik zum Weckruf, Aufbewahrung und ungewisse Claims prüfen. | 91 / 96 | S | [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts) |

Ein Nullwert in der Zeilenschätzung belegt weder das Fehlen einer Laufzeitreferenz noch die sichere Entfernung. Die historischen Tabellen wurden wegen aktueller SQL-Abhängigkeiten, Historie oder älterer App-Versionen als historisch redundant eingestuft. `religious_text_paragraphs` wurde bereits durch die Dokumentmigration entfernt.

## Relationen, Spalten, Constraints, Indizes, Policies und Trigger

Spalten zeigen PostgreSQL-Typ, Nullbarkeit und Default. Für jede Relation folgen die vollständigen Schlüssel-, Index-, Policy- und Triggerdefinitionen in komprimierter Katalogdarstellung. Die RPC-Liste am Ende zeigt statische Beziehungen aus qualifizierten Funktionsreferenzen. Dynamische SQL-Abhängigkeiten und mit unqualifizierten Namen erzeugte Definitionen erfordern zusätzlich die Prüfung der DDL bzw. des Funktionskörpers.

### `account_families`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `name` | `text` | ja | — | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `account_families_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `account_families_name_check` `c · CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 80)))`
- Constraint `account_families_pkey` `p · PRIMARY KEY (id)`
- Index `account_families_name_unique_idx` `CREATE UNIQUE INDEX account_families_name_unique_idx ON public.account_families USING btree (lower(btrim(name)))`
- Index `account_families_pkey` `CREATE UNIQUE INDEX account_families_pkey ON public.account_families USING btree (id)`
- RLS `Admins and assigned members can read account families` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR (EXISTS ( SELECT 1    FROM profiles own_profile   WHERE ((own_profile.user_id = ( SELECT auth.uid() AS uid)) AND (own_profile.family_id = account_families.id)))))`
- Trigger `set_account_families_updated_at` `O · CREATE TRIGGER set_account_families_updated_at BEFORE UPDATE ON public.account_families FOR EACH ROW EXECUTE FUNCTION set_profile_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_assign_trip_family`, `admin_delete_account_family`, `admin_list_account_families`, `admin_list_users`, `admin_save_organization_group`, `admin_upsert_account_family`, `get_organization_group_members`

### `admin_push_messages`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `title` | `text` | ja | — | — |
| `body` | `text` | ja | — | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `started_at` | `timestamp with time zone` | nein | — | — |
| `audience` | `text` | ja | `'all'::text` | — |

- Constraint `admin_push_messages_audience_check` `c · CHECK ((audience = ANY (ARRAY['all'::text, 'brother'::text, 'sister'::text])))`
- Constraint `admin_push_messages_body_check` `c · CHECK (((char_length(btrim(body)) >= 1) AND (char_length(btrim(body)) <= 500)))`
- Constraint `admin_push_messages_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `admin_push_messages_pkey` `p · PRIMARY KEY (id)`
- Constraint `admin_push_messages_title_check` `c · CHECK (((char_length(btrim(title)) >= 1) AND (char_length(btrim(title)) <= 100)))`
- Index `admin_push_messages_pkey` `CREATE UNIQUE INDEX admin_push_messages_pkey ON public.admin_push_messages USING btree (id)`
- SQL-Funktionen mit direktem Bezug `admin_list_push_messages`, `admin_prepare_push_message`, `claim_admin_push_notifications`

### `admin_push_notification_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `message_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `admin_push_notification_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `admin_push_notification_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `admin_push_notification_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `admin_push_notification_attempts_message_id_device_id_key` `u · UNIQUE (message_id, device_id)`
- Constraint `admin_push_notification_attempts_message_id_fkey` `f · FOREIGN KEY (message_id) REFERENCES admin_push_messages(id) ON DELETE CASCADE`
- Constraint `admin_push_notification_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `admin_push_notification_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `admin_push_attempts_message_idx` `CREATE INDEX admin_push_attempts_message_idx ON public.admin_push_notification_attempts USING btree (message_id)`
- Index `admin_push_notification_attempts_message_id_device_id_key` `CREATE UNIQUE INDEX admin_push_notification_attempts_message_id_device_id_key ON public.admin_push_notification_attempts USING btree (message_id, device_id)`
- Index `admin_push_notification_attempts_pkey` `CREATE UNIQUE INDEX admin_push_notification_attempts_pkey ON public.admin_push_notification_attempts USING btree (id)`
- SQL-Funktionen mit direktem Bezug `admin_list_push_messages`, `claim_admin_push_notifications`

### `anonymous_questions`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `round_id` | `bigint` | ja | — | — |
| `question` | `text` | ja | — | — |
| `is_checked` | `boolean` | ja | `false` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `checked_at` | `timestamp with time zone` | nein | — | — |

- Constraint `anonymous_questions_checked_state` `c · CHECK (((is_checked AND (checked_at IS NOT NULL)) OR ((NOT is_checked) AND (checked_at IS NULL))))`
- Constraint `anonymous_questions_pkey` `p · PRIMARY KEY (id)`
- Constraint `anonymous_questions_question_check` `c · CHECK (((char_length(btrim(question)) >= 3) AND (char_length(btrim(question)) <= 500)))`
- Constraint `anonymous_questions_round_id_fkey` `f · FOREIGN KEY (round_id) REFERENCES question_rounds(id) ON DELETE CASCADE`
- Index `anonymous_questions_pkey` `CREATE UNIQUE INDEX anonymous_questions_pkey ON public.anonymous_questions USING btree (id)`
- Index `anonymous_questions_round_state_idx` `CREATE INDEX anonymous_questions_round_state_idx ON public.anonymous_questions USING btree (round_id, is_checked, created_at)`
- RLS `Admins and scholars can read anonymous questions` `PERMISSIVE · ['authenticated'] · SELECT · ( SELECT can_manage_question_rounds() AS can_manage_question_rounds)`
- SQL-Funktionen mit direktem Bezug `set_anonymous_question_checked`, `submit_anonymous_question`

### `bus_boarding_escalations`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `boarding_id` | `bigint` | ja | — | — |
| `participant_id` | `bigint` | ja | — | — |
| `escalated_by_profile_id` | `bigint` | nein | — | — |
| `escalated_by_display_name` | `text` | ja | — | — |
| `escalated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `bus_boarding_escalations_boarding_id_participant_id_key` `u · UNIQUE (boarding_id, participant_id)`
- Constraint `bus_boarding_escalations_boarding_matches_trip` `f · FOREIGN KEY (boarding_id, trip_id) REFERENCES bus_boardings(id, trip_id) ON DELETE CASCADE`
- Constraint `bus_boarding_escalations_escalated_by_display_name_check` `c · CHECK (((char_length(btrim(escalated_by_display_name)) >= 2) AND (char_length(btrim(escalated_by_display_name)) <= 80)))`
- Constraint `bus_boarding_escalations_escalated_by_profile_id_fkey` `f · FOREIGN KEY (escalated_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `bus_boarding_escalations_participant_matches_trip` `f · FOREIGN KEY (participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE CASCADE`
- Constraint `bus_boarding_escalations_pkey` `p · PRIMARY KEY (id)`
- Index `bus_boarding_escalations_boarding_id_participant_id_key` `CREATE UNIQUE INDEX bus_boarding_escalations_boarding_id_participant_id_key ON public.bus_boarding_escalations USING btree (boarding_id, participant_id)`
- Index `bus_boarding_escalations_pkey` `CREATE UNIQUE INDEX bus_boarding_escalations_pkey ON public.bus_boarding_escalations USING btree (id)`
- RLS `Admins can read boarding escalations` `PERMISSIVE · ['authenticated'] · SELECT · ( SELECT is_admin() AS is_admin)`
- SQL-Funktionen mit direktem Bezug `admin_escalate_bus_boarding_participant`

### `bus_boarding_responses`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `boarding_id` | `bigint` | ja | — | — |
| `participant_id` | `bigint` | ja | — | — |
| `status` | `bus_boarding_status` | ja | — | — |
| `updated_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `bus_boarding_responses_boarding_id_participant_id_key` `u · UNIQUE (boarding_id, participant_id)`
- Constraint `bus_boarding_responses_boarding_matches_trip` `f · FOREIGN KEY (boarding_id, trip_id) REFERENCES bus_boardings(id, trip_id) ON DELETE CASCADE`
- Constraint `bus_boarding_responses_participant_matches_trip` `f · FOREIGN KEY (participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE CASCADE`
- Constraint `bus_boarding_responses_pkey` `p · PRIMARY KEY (id)`
- Constraint `bus_boarding_responses_updated_by_profile_id_fkey` `f · FOREIGN KEY (updated_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `bus_boarding_responses_boarding_id_participant_id_key` `CREATE UNIQUE INDEX bus_boarding_responses_boarding_id_participant_id_key ON public.bus_boarding_responses USING btree (boarding_id, participant_id)`
- Index `bus_boarding_responses_pkey` `CREATE UNIQUE INDEX bus_boarding_responses_pkey ON public.bus_boarding_responses USING btree (id)`
- RLS `Users can read linked boarding responses and admins can read al` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR (EXISTS ( SELECT 1    FROM (trip_participants participants      JOIN profiles profiles ON ((profiles.id = participants.profile_id)))   WHERE ((participants.id = bus_boarding_responses.participant_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid))))))`
- Trigger `set_bus_boarding_responses_updated_at` `O · CREATE TRIGGER set_bus_boarding_responses_updated_at BEFORE UPDATE ON public.bus_boarding_responses FOR EACH ROW EXECUTE FUNCTION set_bus_management_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_escalate_bus_boarding_participant`, `admin_set_bus_boarding_status`, `claim_due_general_alarm_notifications`, `respond_to_bus_boarding`

### `bus_boardings`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `title` | `text` | ja | — | — |
| `departure_at` | `timestamp with time zone` | ja | — | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `opened_at` | `timestamp with time zone` | ja | `now()` | — |
| `closed_at` | `timestamp with time zone` | nein | — | — |
| `reminder_interval_minutes` | `smallint` | ja | `5` | — |
| `urgent_before_minutes` | `smallint` | ja | `5` | — |

- Constraint `bus_boardings_closed_after_opening` `c · CHECK (((closed_at IS NULL) OR (closed_at >= opened_at)))`
- Constraint `bus_boardings_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `bus_boardings_id_trip_id_key` `u · UNIQUE (id, trip_id)`
- Constraint `bus_boardings_pkey` `p · PRIMARY KEY (id)`
- Constraint `bus_boardings_reminder_interval_minutes_check` `c · CHECK (((reminder_interval_minutes >= 1) AND (reminder_interval_minutes <= 60)))`
- Constraint `bus_boardings_title_check` `c · CHECK (((char_length(btrim(title)) >= 3) AND (char_length(btrim(title)) <= 120)))`
- Constraint `bus_boardings_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Constraint `bus_boardings_urgent_before_minutes_check` `c · CHECK (((urgent_before_minutes >= 1) AND (urgent_before_minutes <= 60)))`
- Index `bus_boardings_id_trip_id_key` `CREATE UNIQUE INDEX bus_boardings_id_trip_id_key ON public.bus_boardings USING btree (id, trip_id)`
- Index `bus_boardings_one_open_per_trip_idx` `CREATE UNIQUE INDEX bus_boardings_one_open_per_trip_idx ON public.bus_boardings USING btree (trip_id) WHERE (closed_at IS NULL)`
- Index `bus_boardings_pkey` `CREATE UNIQUE INDEX bus_boardings_pkey ON public.bus_boardings USING btree (id)`
- Index `bus_boardings_trip_history_idx` `CREATE INDEX bus_boardings_trip_history_idx ON public.bus_boardings USING btree (trip_id, opened_at DESC)`
- RLS `Trip members and admins can read boarding rounds` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_member(bus_boardings.trip_id) AS is_trip_member))`
- SQL-Funktionen mit direktem Bezug `admin_archive_trip`, `admin_assign_trip_family`, `admin_assign_trip_group`, `admin_assign_trip_person`, `admin_close_bus_boarding`, `admin_create_trip_bus_with_leader`, `admin_escalate_bus_boarding_participant`, `admin_remove_trip_bus_leader`, `admin_set_bus_boarding_status`, `admin_set_trip_bus_leader`, `admin_start_bus_boarding`, `claim_due_general_alarm_notifications`, `move_trip_profile_to_bus`, `respond_to_bus_boarding`

### `bus_selection_notifications`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `trip_id` | `bigint` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `bus_selection_notifications_pkey` `p · PRIMARY KEY (trip_id)`
- Constraint `bus_selection_notifications_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Index `bus_selection_notifications_pkey` `CREATE UNIQUE INDEX bus_selection_notifications_pkey ON public.bus_selection_notifications USING btree (trip_id)`
- SQL-Funktionen mit direktem Bezug `prepare_bus_selection_notification`

### `bus_selection_push_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `bus_selection_push_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `bus_selection_push_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `bus_selection_push_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `bus_selection_push_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `bus_selection_push_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `bus_selection_push_attempts_trip_id_device_id_key` `u · UNIQUE (trip_id, device_id)`
- Constraint `bus_selection_push_attempts_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES bus_selection_notifications(trip_id) ON DELETE CASCADE`
- Index `bus_selection_push_attempts_pkey` `CREATE UNIQUE INDEX bus_selection_push_attempts_pkey ON public.bus_selection_push_attempts USING btree (id)`
- Index `bus_selection_push_attempts_trip_id_device_id_key` `CREATE UNIQUE INDEX bus_selection_push_attempts_trip_id_device_id_key ON public.bus_selection_push_attempts USING btree (trip_id, device_id)`
- Index `bus_selection_push_attempts_trip_idx` `CREATE INDEX bus_selection_push_attempts_trip_idx ON public.bus_selection_push_attempts USING btree (trip_id)`
- SQL-Funktionen mit direktem Bezug `claim_bus_selection_notifications`, `prepare_bus_selection_notification`

### `daily_program_items`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `program_id` | `bigint` | ja | — | — |
| `position` | `integer` | ja | — | — |
| `details` | `text` | ja | — | — |
| `push_scheduled_at` | `timestamp with time zone` | nein | — | — |
| `push_started_at` | `timestamp with time zone` | nein | — | — |

- Constraint `daily_program_items_details_check` `c · CHECK (((char_length(btrim(details)) >= 1) AND (char_length(btrim(details)) <= 4000)))`
- Constraint `daily_program_items_pkey` `p · PRIMARY KEY (id)`
- Constraint `daily_program_items_position_check` `c · CHECK (("position" >= 0))`
- Constraint `daily_program_items_program_id_fkey` `f · FOREIGN KEY (program_id) REFERENCES daily_programs(id) ON DELETE CASCADE`
- Constraint `daily_program_items_program_id_position_key` `u · UNIQUE (program_id, "position") DEFERRABLE INITIALLY DEFERRED`
- Index `daily_program_items_pkey` `CREATE UNIQUE INDEX daily_program_items_pkey ON public.daily_program_items USING btree (id)`
- Index `daily_program_items_program_id_position_key` `CREATE UNIQUE INDEX daily_program_items_program_id_position_key ON public.daily_program_items USING btree (program_id, "position")`
- RLS `Authenticated users can read daily program items` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT auth.uid() AS uid) IS NOT NULL)`
- Trigger `cancel_daily_program_item_push` `O · CREATE TRIGGER cancel_daily_program_item_push BEFORE DELETE ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION queue_daily_program_item_push()`
- Trigger `queue_daily_program_item_push` `O · CREATE TRIGGER queue_daily_program_item_push AFTER INSERT OR UPDATE OF push_scheduled_at ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION queue_daily_program_item_push()`
- Trigger `validate_daily_program_item_push_schedule` `O · CREATE TRIGGER validate_daily_program_item_push_schedule BEFORE INSERT OR UPDATE OF push_scheduled_at ON public.daily_program_items FOR EACH ROW EXECUTE FUNCTION validate_daily_program_item_push_schedule()`
- SQL-Funktionen mit direktem Bezug `admin_schedule_daily_program_item_push`, `claim_due_daily_program_notifications`, `sync_daily_program_items`

### `daily_program_push_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `job_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `daily_program_push_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `daily_program_push_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `daily_program_push_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `daily_program_push_attempts_job_id_device_id_key` `u · UNIQUE (job_id, device_id)`
- Constraint `daily_program_push_attempts_job_id_fkey` `f · FOREIGN KEY (job_id) REFERENCES daily_program_push_jobs(id) ON DELETE CASCADE`
- Constraint `daily_program_push_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `daily_program_push_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `daily_program_push_attempts_job_id_device_id_key` `CREATE UNIQUE INDEX daily_program_push_attempts_job_id_device_id_key ON public.daily_program_push_attempts USING btree (job_id, device_id)`
- Index `daily_program_push_attempts_pkey` `CREATE UNIQUE INDEX daily_program_push_attempts_pkey ON public.daily_program_push_attempts USING btree (id)`
- Index `daily_program_push_pending_idx` `CREATE INDEX daily_program_push_pending_idx ON public.daily_program_push_attempts USING btree (job_id) WHERE (claimed_at IS NULL)`
- SQL-Funktionen mit direktem Bezug `claim_due_daily_program_notifications`

### `daily_program_push_jobs`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `program_id` | `bigint` | ja | — | — |
| `scheduled_at` | `timestamp with time zone` | ja | — | — |
| `started_at` | `timestamp with time zone` | nein | — | — |
| `cancelled_at` | `timestamp with time zone` | nein | — | — |
| `title` | `text` | nein | — | — |
| `body` | `text` | nein | — | — |
| `item_id` | `bigint` | nein | — | — |

- Constraint `daily_program_push_jobs_item_id_fkey` `f · FOREIGN KEY (item_id) REFERENCES daily_program_items(id) ON DELETE SET NULL`
- Constraint `daily_program_push_jobs_pkey` `p · PRIMARY KEY (id)`
- Constraint `daily_program_push_jobs_program_id_fkey` `f · FOREIGN KEY (program_id) REFERENCES daily_programs(id) ON DELETE CASCADE`
- Constraint `daily_program_push_jobs_scheduled_at_check` `c · CHECK (isfinite(scheduled_at))`
- Index `daily_program_one_live_item_push_job` `CREATE UNIQUE INDEX daily_program_one_live_item_push_job ON public.daily_program_push_jobs USING btree (item_id) WHERE ((cancelled_at IS NULL) AND (item_id IS NOT NULL))`
- Index `daily_program_push_due_idx` `CREATE INDEX daily_program_push_due_idx ON public.daily_program_push_jobs USING btree (scheduled_at) WHERE (cancelled_at IS NULL)`
- Index `daily_program_push_jobs_pkey` `CREATE UNIQUE INDEX daily_program_push_jobs_pkey ON public.daily_program_push_jobs USING btree (id)`
- SQL-Funktionen mit direktem Bezug `claim_due_daily_program_notifications`, `queue_daily_program_item_push`

### `daily_programs`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `program_date` | `date` | ja | — | — |
| `title` | `text` | nein | — | — |
| `details` | `text` | ja | — | — |
| `published_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `push_scheduled_at` | `timestamp with time zone` | nein | — | — |
| `push_started_at` | `timestamp with time zone` | nein | — | — |

- Constraint `daily_programs_pkey` `p · PRIMARY KEY (id)`
- Constraint `daily_programs_program_date_key` `u · UNIQUE (program_date)`
- Constraint `trip_daily_programs_details_check` `c · CHECK (((char_length(btrim(details)) >= 2) AND (char_length(btrim(details)) <= 4000)))`
- Constraint `trip_daily_programs_published_by_profile_id_fkey` `f · FOREIGN KEY (published_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_daily_programs_title_check` `c · CHECK (((title IS NULL) OR ((char_length(btrim(title)) >= 2) AND (char_length(btrim(title)) <= 120))))`
- Index `daily_programs_pkey` `CREATE UNIQUE INDEX daily_programs_pkey ON public.daily_programs USING btree (id)`
- Index `daily_programs_program_date_key` `CREATE UNIQUE INDEX daily_programs_program_date_key ON public.daily_programs USING btree (program_date)`
- RLS `Authenticated users can read the complete daily program` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT auth.uid() AS uid) IS NOT NULL)`
- Trigger `set_daily_programs_updated_at` `O · CREATE TRIGGER set_daily_programs_updated_at BEFORE UPDATE ON public.daily_programs FOR EACH ROW EXECUTE FUNCTION set_trip_guidance_updated_at()`
- Trigger `sync_daily_program_items` `O · CREATE TRIGGER sync_daily_program_items AFTER INSERT OR UPDATE OF details ON public.daily_programs FOR EACH ROW EXECUTE FUNCTION sync_daily_program_items()`
- SQL-Funktionen mit direktem Bezug `admin_schedule_daily_program_item_push`, `admin_schedule_daily_program_push`, `admin_upsert_daily_programs`, `claim_due_daily_program_notifications`

### `emergency_duty_notification_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `notification_id` | `bigint` | ja | — | — |
| `push_device_id` | `bigint` | ja | — | — |
| `claimed_at` | `timestamp with time zone` | ja | `now()` | — |
| `accepted_at` | `timestamp with time zone` | nein | — | — |
| `error_code` | `text` | nein | — | — |

- Constraint `emergency_duty_notification_a_notification_id_push_device_i_key` `u · UNIQUE (notification_id, push_device_id)`
- Constraint `emergency_duty_notification_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120)))`
- Constraint `emergency_duty_notification_attempts_notification_id_fkey` `f · FOREIGN KEY (notification_id) REFERENCES emergency_duty_notifications(id) ON DELETE CASCADE`
- Constraint `emergency_duty_notification_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `emergency_duty_notification_attempts_push_device_id_fkey` `f · FOREIGN KEY (push_device_id) REFERENCES push_notification_devices(id) ON DELETE CASCADE`
- Index `emergency_duty_notification_a_notification_id_push_device_i_key` `CREATE UNIQUE INDEX emergency_duty_notification_a_notification_id_push_device_i_key ON public.emergency_duty_notification_attempts USING btree (notification_id, push_device_id)`
- Index `emergency_duty_notification_attempts_pkey` `CREATE UNIQUE INDEX emergency_duty_notification_attempts_pkey ON public.emergency_duty_notification_attempts USING btree (id)`
- SQL-Funktionen mit direktem Bezug `claim_emergency_duty_notification_attempts`, `complete_emergency_duty_notification_attempt`

### `emergency_duty_notifications`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `recipient_profile_id` | `bigint` | ja | — | — |
| `team` | `text` | ja | — | — |
| `assigned_by_profile_id` | `bigint` | nein | — | — |
| `assigned_by_display_name` | `text` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `read_at` | `timestamp with time zone` | nein | — | — |

- Constraint `emergency_duty_notifications_assigned_by_display_name_check` `c · CHECK (((char_length(btrim(assigned_by_display_name)) >= 2) AND (char_length(btrim(assigned_by_display_name)) <= 80)))`
- Constraint `emergency_duty_notifications_assigned_by_profile_id_fkey` `f · FOREIGN KEY (assigned_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `emergency_duty_notifications_pkey` `p · PRIMARY KEY (id)`
- Constraint `emergency_duty_notifications_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `emergency_duty_notifications_team_check` `c · CHECK ((team = ANY (ARRAY['medical'::text, 'travel'::text])))`
- Index `emergency_duty_notifications_pkey` `CREATE UNIQUE INDEX emergency_duty_notifications_pkey ON public.emergency_duty_notifications USING btree (id)`
- Index `emergency_duty_notifications_recipient_created_idx` `CREATE INDEX emergency_duty_notifications_recipient_created_idx ON public.emergency_duty_notifications USING btree (recipient_profile_id, created_at DESC)`
- RLS `Recipients can read their emergency duty notifications` `PERMISSIVE · ['authenticated'] · SELECT · (recipient_profile_id = ( SELECT profiles.id    FROM profiles profiles   WHERE (profiles.user_id = ( SELECT auth.uid() AS uid))))`
- SQL-Funktionen mit direktem Bezug `claim_emergency_duty_notification_attempts`, `list_my_emergency_duty_notifications`, `mark_emergency_duty_notification_read`

### `emergency_notification_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `request_id` | `bigint` | ja | — | — |
| `recipient_profile_id` | `bigint` | ja | — | — |
| `push_device_id` | `bigint` | ja | — | — |
| `claimed_at` | `timestamp with time zone` | ja | `now()` | — |
| `accepted_at` | `timestamp with time zone` | nein | — | — |
| `error_code` | `text` | nein | — | — |

- Constraint `emergency_notification_attemp_request_id_recipient_profile_fkey` `f · FOREIGN KEY (request_id, recipient_profile_id) REFERENCES emergency_request_recipients(request_id, recipient_profile_id) ON DELETE CASCADE`
- Constraint `emergency_notification_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120)))`
- Constraint `emergency_notification_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `emergency_notification_attempts_push_device_id_fkey` `f · FOREIGN KEY (push_device_id) REFERENCES push_notification_devices(id) ON DELETE CASCADE`
- Constraint `emergency_notification_attempts_request_id_push_device_id_key` `u · UNIQUE (request_id, push_device_id)`
- Index `emergency_notification_attempts_pkey` `CREATE UNIQUE INDEX emergency_notification_attempts_pkey ON public.emergency_notification_attempts USING btree (id)`
- Index `emergency_notification_attempts_request_id_push_device_id_key` `CREATE UNIQUE INDEX emergency_notification_attempts_request_id_push_device_id_key ON public.emergency_notification_attempts USING btree (request_id, push_device_id)`
- SQL-Funktionen mit direktem Bezug `claim_emergency_notification_attempts`, `complete_emergency_notification_attempt`

### `emergency_request_recipients`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `request_id` | `bigint` | ja | — | — |
| `recipient_profile_id` | `bigint` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `read_at` | `timestamp with time zone` | nein | — | — |

- Constraint `emergency_request_recipients_pkey` `p · PRIMARY KEY (request_id, recipient_profile_id)`
- Constraint `emergency_request_recipients_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `emergency_request_recipients_request_id_fkey` `f · FOREIGN KEY (request_id) REFERENCES emergency_requests(id) ON DELETE CASCADE`
- Index `emergency_request_recipients_pkey` `CREATE UNIQUE INDEX emergency_request_recipients_pkey ON public.emergency_request_recipients USING btree (request_id, recipient_profile_id)`
- Index `emergency_request_recipients_profile_created_idx` `CREATE INDEX emergency_request_recipients_profile_created_idx ON public.emergency_request_recipients USING btree (recipient_profile_id, created_at DESC)`
- RLS `Recipients can read their emergency receipt` `PERMISSIVE · ['authenticated'] · SELECT · (recipient_profile_id = ( SELECT profiles.id    FROM profiles profiles   WHERE (profiles.user_id = ( SELECT auth.uid() AS uid))))`
- SQL-Funktionen mit direktem Bezug `claim_emergency_notification_attempts`, `list_my_emergency_messages`, `mark_emergency_request_read`, `submit_emergency_request`

### `emergency_requests`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `requester_profile_id` | `bigint` | nein | — | — |
| `requester_display_name` | `text` | ja | — | — |
| `target_team` | `text` | ja | — | — |
| `message` | `text` | ja | — | — |
| `location_label` | `text` | nein | — | — |
| `latitude` | `double precision` | nein | — | — |
| `longitude` | `double precision` | nein | — | — |
| `accuracy_meters` | `double precision` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `completed_by_profile_id` | `bigint` | nein | — | — |

- Constraint `emergency_requests_accuracy_meters_check` `c · CHECK (((accuracy_meters IS NULL) OR ((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision))))`
- Constraint `emergency_requests_complete_coordinates` `c · CHECK ((((latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL)) OR ((latitude IS NOT NULL) AND (longitude IS NOT NULL))))`
- Constraint `emergency_requests_completed_by_profile_id_fkey` `f · FOREIGN KEY (completed_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `emergency_requests_latitude_check` `c · CHECK (((latitude IS NULL) OR ((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision))))`
- Constraint `emergency_requests_location_label_check` `c · CHECK (((location_label IS NULL) OR ((char_length(btrim(location_label)) >= 1) AND (char_length(btrim(location_label)) <= 300))))`
- Constraint `emergency_requests_longitude_check` `c · CHECK (((longitude IS NULL) OR ((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision))))`
- Constraint `emergency_requests_message_check` `c · CHECK (((char_length(btrim(message)) >= 5) AND (char_length(btrim(message)) <= 1200)))`
- Constraint `emergency_requests_pkey` `p · PRIMARY KEY (id)`
- Constraint `emergency_requests_requester_display_name_check` `c · CHECK (((char_length(btrim(requester_display_name)) >= 2) AND (char_length(btrim(requester_display_name)) <= 80)))`
- Constraint `emergency_requests_requester_profile_id_fkey` `f · FOREIGN KEY (requester_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `emergency_requests_target_team_check` `c · CHECK ((target_team = ANY (ARRAY['medical'::text, 'travel'::text])))`
- Index `emergency_requests_pkey` `CREATE UNIQUE INDEX emergency_requests_pkey ON public.emergency_requests USING btree (id)`
- Index `emergency_requests_requester_created_idx` `CREATE INDEX emergency_requests_requester_created_idx ON public.emergency_requests USING btree (requester_profile_id, created_at DESC)`
- RLS `Authorized teams can read their emergency dashboard` `PERMISSIVE · ['authenticated'] · SELECT · (EXISTS ( SELECT 1    FROM profiles actor   WHERE ((actor.user_id = ( SELECT auth.uid() AS uid)) AND ((actor.role = 'admin'::app_role) OR ((actor.role = 'medical_staff'::app_role) AND (emergency_requests.target_team = 'medical'::text)) OR ((actor.role = 'organization_team'::app_role) AND (emergency_requests.target_team = 'travel'::text))))))`
- RLS `Senders and recipients can read emergency requests` `PERMISSIVE · ['authenticated'] · SELECT · ((requester_profile_id = ( SELECT profiles.id    FROM profiles profiles   WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))) OR (EXISTS ( SELECT 1    FROM emergency_request_recipients recipients   WHERE ((recipients.request_id = emergency_requests.id) AND (recipients.recipient_profile_id = ( SELECT profiles.id            FROM profiles profiles           WHERE (profiles.user_id = ( SELECT auth.uid() AS uid))))))))`
- Trigger `enforce_emergency_send_restriction` `O · CREATE TRIGGER enforce_emergency_send_restriction BEFORE INSERT ON public.emergency_requests FOR EACH ROW EXECUTE FUNCTION enforce_emergency_send_restriction()`
- Trigger `require_emergency_location_label` `O · CREATE TRIGGER require_emergency_location_label BEFORE INSERT ON public.emergency_requests FOR EACH ROW EXECUTE FUNCTION require_emergency_location_label()`
- SQL-Funktionen mit direktem Bezug `admin_delete_emergency_request`, `claim_emergency_notification_attempts`, `complete_emergency_request`, `list_emergency_dashboard`, `list_my_emergency_messages`, `remove_profile_active_emergencies`, `resolve_emergency_restriction_profile`, `submit_emergency_request`

### `emergency_send_restrictions`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `profile_id` | `bigint` | ja | — | — |
| `restricted_until` | `timestamp with time zone` | ja | — | — |
| `reason` | `text` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `clock_timestamp()` | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_by_display_name` | `text` | ja | — | — |
| `revoked_at` | `timestamp with time zone` | nein | — | — |
| `revoked_by_profile_id` | `bigint` | nein | — | — |
| `revoked_by_display_name` | `text` | nein | — | — |

- Constraint `emergency_send_restrictions_check` `c · CHECK ((restricted_until > created_at))`
- Constraint `emergency_send_restrictions_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `emergency_send_restrictions_pkey` `p · PRIMARY KEY (id)`
- Constraint `emergency_send_restrictions_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `emergency_send_restrictions_reason_check` `c · CHECK (((char_length(btrim(reason)) >= 5) AND (char_length(btrim(reason)) <= 500)))`
- Constraint `emergency_send_restrictions_revoked_by_profile_id_fkey` `f · FOREIGN KEY (revoked_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `emergency_send_restrictions_current_idx` `CREATE UNIQUE INDEX emergency_send_restrictions_current_idx ON public.emergency_send_restrictions USING btree (profile_id) WHERE (revoked_at IS NULL)`
- Index `emergency_send_restrictions_pkey` `CREATE UNIQUE INDEX emergency_send_restrictions_pkey ON public.emergency_send_restrictions USING btree (id)`
- SQL-Funktionen mit direktem Bezug `admin_get_emergency_send_restriction`, `admin_restrict_emergency_sender`, `admin_revoke_emergency_send_restriction`, `enforce_emergency_send_restriction`, `get_my_emergency_send_restriction`

### `emergency_team_duties`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `profile_id` | `bigint` | ja | — | — |
| `team` | `text` | ja | — | — |
| `assigned_by_profile_id` | `bigint` | nein | — | — |
| `assigned_by_display_name` | `text` | ja | — | — |
| `assigned_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `emergency_team_duties_assigned_by_display_name_check` `c · CHECK (((char_length(btrim(assigned_by_display_name)) >= 2) AND (char_length(btrim(assigned_by_display_name)) <= 80)))`
- Constraint `emergency_team_duties_assigned_by_profile_id_fkey` `f · FOREIGN KEY (assigned_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `emergency_team_duties_pkey` `p · PRIMARY KEY (profile_id)`
- Constraint `emergency_team_duties_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `emergency_team_duties_team_check` `c · CHECK ((team = ANY (ARRAY['medical'::text, 'travel'::text])))`
- Index `emergency_team_duties_pkey` `CREATE UNIQUE INDEX emergency_team_duties_pkey ON public.emergency_team_duties USING btree (profile_id)`
- RLS `Team members can read their own emergency duty` `PERMISSIVE · ['authenticated'] · SELECT · (profile_id = ( SELECT profiles.id    FROM profiles profiles   WHERE (profiles.user_id = ( SELECT auth.uid() AS uid))))`
- SQL-Funktionen mit direktem Bezug `admin_list_users`, `clear_emergency_duty_after_role_change`, `list_my_emergency_duty_notifications`

### `general_alarm_notification_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `boarding_id` | `bigint` | ja | — | — |
| `participant_id` | `bigint` | ja | — | — |
| `push_device_id` | `bigint` | ja | — | — |
| `expected_status` | `bus_boarding_status` | ja | — | — |
| `reminder_slot` | `integer` | ja | — | — |
| `claimed_at` | `timestamp with time zone` | ja | `now()` | — |
| `accepted_at` | `timestamp with time zone` | nein | — | — |
| `error_code` | `text` | nein | — | — |

- Constraint `general_alarm_notification_at_boarding_id_participant_id_pu_key` `u · UNIQUE (boarding_id, participant_id, push_device_id, expected_status, reminder_slot)`
- Constraint `general_alarm_notification_attempts_boarding_id_fkey` `f · FOREIGN KEY (boarding_id) REFERENCES bus_boardings(id) ON DELETE CASCADE`
- Constraint `general_alarm_notification_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (char_length(error_code) <= 120)))`
- Constraint `general_alarm_notification_attempts_participant_id_fkey` `f · FOREIGN KEY (participant_id) REFERENCES trip_participants(id) ON DELETE CASCADE`
- Constraint `general_alarm_notification_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `general_alarm_notification_attempts_push_device_id_fkey` `f · FOREIGN KEY (push_device_id) REFERENCES push_notification_devices(id) ON DELETE CASCADE`
- Constraint `general_alarm_notification_attempts_reminder_slot_check` `c · CHECK ((reminder_slot >= 0))`
- Index `general_alarm_notification_at_boarding_id_participant_id_pu_key` `CREATE UNIQUE INDEX general_alarm_notification_at_boarding_id_participant_id_pu_key ON public.general_alarm_notification_attempts USING btree (boarding_id, participant_id, push_device_id, expected_status, reminder_slot)`
- Index `general_alarm_notification_attempts_pkey` `CREATE UNIQUE INDEX general_alarm_notification_attempts_pkey ON public.general_alarm_notification_attempts USING btree (id)`
- SQL-Funktionen mit direktem Bezug `claim_due_general_alarm_notifications`, `complete_general_alarm_notification_attempts`

### `group_check_push_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `check_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `group_check_push_attempts_check_id_device_id_key` `u · UNIQUE (check_id, device_id)`
- Constraint `group_check_push_attempts_check_id_fkey` `f · FOREIGN KEY (check_id) REFERENCES group_checks(id) ON DELETE CASCADE`
- Constraint `group_check_push_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `group_check_push_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `group_check_push_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `group_check_push_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `group_check_push_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `group_check_push_attempts_check_id_device_id_key` `CREATE UNIQUE INDEX group_check_push_attempts_check_id_device_id_key ON public.group_check_push_attempts USING btree (check_id, device_id)`
- Index `group_check_push_attempts_pkey` `CREATE UNIQUE INDEX group_check_push_attempts_pkey ON public.group_check_push_attempts USING btree (id)`
- SQL-Funktionen mit direktem Bezug `claim_group_check_notifications`, `prepare_group_check_notification`

### `group_check_responses`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `check_id` | `bigint` | ja | — | — |
| `profile_id` | `bigint` | ja | — | — |
| `answer` | `boolean` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `group_check_responses_check_id_fkey` `f · FOREIGN KEY (check_id) REFERENCES group_checks(id) ON DELETE CASCADE`
- Constraint `group_check_responses_check_id_profile_id_key` `u · UNIQUE (check_id, profile_id)`
- Constraint `group_check_responses_pkey` `p · PRIMARY KEY (id)`
- Constraint `group_check_responses_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Index `group_check_responses_check_id_profile_id_key` `CREATE UNIQUE INDEX group_check_responses_check_id_profile_id_key ON public.group_check_responses USING btree (check_id, profile_id)`
- Index `group_check_responses_pkey` `CREATE UNIQUE INDEX group_check_responses_pkey ON public.group_check_responses USING btree (id)`
- RLS `Users read own responses and admins read all` `PERMISSIVE · ['authenticated'] · SELECT · ((EXISTS ( SELECT 1    FROM profiles   WHERE ((profiles.id = group_check_responses.profile_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid))))) OR ( SELECT is_admin() AS is_admin))`
- Trigger `set_group_check_responses_updated_at` `O · CREATE TRIGGER set_group_check_responses_updated_at BEFORE UPDATE ON public.group_check_responses FOR EACH ROW EXECUTE FUNCTION set_group_check_response_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_group_check_results`, `claim_group_check_notifications`, `respond_to_group_check`

### `group_checks`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `closed_at` | `timestamp with time zone` | nein | — | — |
| `question` | `text` | ja | — | — |

- Constraint `group_checks_closed_after_creation` `c · CHECK (((closed_at IS NULL) OR (closed_at >= created_at)))`
- Constraint `group_checks_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `group_checks_pkey` `p · PRIMARY KEY (id)`
- Constraint `group_checks_question_length` `c · CHECK (((char_length(btrim(question)) >= 3) AND (char_length(btrim(question)) <= 240)))`
- Index `group_checks_one_active_idx` `CREATE UNIQUE INDEX group_checks_one_active_idx ON public.group_checks USING btree (((closed_at IS NULL))) WHERE (closed_at IS NULL)`
- Index `group_checks_pkey` `CREATE UNIQUE INDEX group_checks_pkey ON public.group_checks USING btree (id)`
- RLS `Signed-in users can read group checks` `PERMISSIVE · ['authenticated'] · SELECT · true`
- Trigger `prepare_group_check_notification` `O · CREATE TRIGGER prepare_group_check_notification AFTER INSERT ON public.group_checks FOR EACH ROW WHEN ((new.closed_at IS NULL)) EXECUTE FUNCTION prepare_group_check_notification()`
- SQL-Funktionen mit direktem Bezug `admin_group_check_results`, `claim_group_check_notifications`, `close_group_check`, `respond_to_group_check`, `start_group_check`

### `group_location_push_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `request_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `group_location_push_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `group_location_push_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `group_location_push_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `group_location_push_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `group_location_push_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `group_location_push_attempts_request_id_device_id_key` `u · UNIQUE (request_id, device_id)`
- Constraint `group_location_push_attempts_request_id_fkey` `f · FOREIGN KEY (request_id) REFERENCES organization_group_location_requests(id) ON DELETE CASCADE`
- Index `group_location_push_attempts_pkey` `CREATE UNIQUE INDEX group_location_push_attempts_pkey ON public.group_location_push_attempts USING btree (id)`
- Index `group_location_push_attempts_request_id_device_id_key` `CREATE UNIQUE INDEX group_location_push_attempts_request_id_device_id_key ON public.group_location_push_attempts USING btree (request_id, device_id)`
- Index `group_location_push_attempts_request_idx` `CREATE INDEX group_location_push_attempts_request_idx ON public.group_location_push_attempts USING btree (request_id)`
- SQL-Funktionen mit direktem Bezug `claim_group_location_notifications`, `prepare_group_location_notification`

### `lock_app`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres, anon=r/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `1` | — |
| `lock` | `boolean` | ja | `false` | — |

- Constraint `lock_app_pkey` `p · PRIMARY KEY (id)`
- Index `lock_app_pkey` `CREATE UNIQUE INDEX lock_app_pkey ON public.lock_app USING btree (id)`
- RLS `Home lock is publicly readable` `PERMISSIVE · ['anon', 'authenticated'] · SELECT · (id = 1)`

### `organization_group_location_requests`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `group_id` | `bigint` | ja | — | — |
| `leader_user_id` | `uuid` | ja | — | — |
| `requested_at` | `timestamp with time zone` | ja | `now()` | — |
| `responded_at` | `timestamp with time zone` | nein | — | — |
| `status` | `trip_group_location_status` | ja | `'pending'::trip_group_location_status` | — |
| `latitude` | `double precision` | nein | — | — |
| `longitude` | `double precision` | nein | — | — |
| `accuracy_meters` | `double precision` | nein | — | — |
| `location_expires_at` | `timestamp with time zone` | nein | — | — |

- Constraint `organization_group_location_reques_group_id_leader_user_id_fkey` `f · FOREIGN KEY (group_id, leader_user_id) REFERENCES organization_group_members(group_id, user_id) ON DELETE CASCADE`
- Constraint `organization_group_location_request_group_id_leader_user_id_key` `u · UNIQUE (group_id, leader_user_id)`
- Constraint `organization_group_location_requests_accuracy_meters_check` `c · CHECK (((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision)))`
- Constraint `organization_group_location_requests_check` `c · CHECK ((((status = 'pending'::trip_group_location_status) AND (responded_at IS NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NULL)) OR ((status = 'shared'::trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NOT NULL) AND (longitude IS NOT NULL) AND (location_expires_at IS NOT NULL)) OR ((status = 'declined'::trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NOT NULL))))`
- Constraint `organization_group_location_requests_latitude_check` `c · CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision)))`
- Constraint `organization_group_location_requests_longitude_check` `c · CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))`
- Constraint `organization_group_location_requests_pkey` `p · PRIMARY KEY (id)`
- Index `organization_group_location_request_group_id_leader_user_id_key` `CREATE UNIQUE INDEX organization_group_location_request_group_id_leader_user_id_key ON public.organization_group_location_requests USING btree (group_id, leader_user_id)`
- Index `organization_group_location_requests_pkey` `CREATE UNIQUE INDEX organization_group_location_requests_pkey ON public.organization_group_location_requests USING btree (id)`
- RLS `organization_group_locations_read` `PERMISSIVE · ['authenticated'] · SELECT · (((status = 'pending'::trip_group_location_status) OR (location_expires_at > now())) AND (( SELECT is_admin() AS is_admin) OR (leader_user_id = ( SELECT auth.uid() AS uid))))`
- Trigger `prepare_group_location_notification` `O · CREATE TRIGGER prepare_group_location_notification AFTER INSERT ON public.organization_group_location_requests FOR EACH ROW EXECUTE FUNCTION prepare_group_location_notification()`
- SQL-Funktionen mit direktem Bezug `admin_request_organization_group_location`, `claim_group_location_notifications`, `respond_to_organization_group_location`

### `organization_group_members`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `group_id` | `bigint` | ja | — | — |
| `user_id` | `uuid` | ja | — | — |
| `is_leader` | `boolean` | ja | `false` | — |

- Constraint `organization_group_members_group_id_fkey` `f · FOREIGN KEY (group_id) REFERENCES organization_groups(id) ON DELETE CASCADE`
- Constraint `organization_group_members_pkey` `p · PRIMARY KEY (group_id, user_id)`
- Constraint `organization_group_members_user_id_fkey` `f · FOREIGN KEY (user_id) REFERENCES profiles(user_id) ON DELETE CASCADE`
- Constraint `organization_group_members_user_id_key` `u · UNIQUE (user_id)`
- Index `organization_group_members_pkey` `CREATE UNIQUE INDEX organization_group_members_pkey ON public.organization_group_members USING btree (group_id, user_id)`
- Index `organization_group_members_user_id_key` `CREATE UNIQUE INDEX organization_group_members_user_id_key ON public.organization_group_members USING btree (user_id)`
- RLS `organization_group_members_read` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR is_organization_group_member(group_id))`
- SQL-Funktionen mit direktem Bezug `admin_assign_trip_group`, `admin_request_organization_group_location`, `admin_save_organization_group`, `claim_group_location_notifications`, `get_organization_group_members`, `is_organization_group_member`, `respond_to_organization_group_location`

### `organization_groups`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `name` | `text` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `organization_groups_name_check` `c · CHECK (((btrim(name) <> ''::text) AND (char_length(btrim(name)) <= 80)))`
- Constraint `organization_groups_pkey` `p · PRIMARY KEY (id)`
- Index `organization_groups_name_unique` `CREATE UNIQUE INDEX organization_groups_name_unique ON public.organization_groups USING btree (name)`
- Index `organization_groups_pkey` `CREATE UNIQUE INDEX organization_groups_pkey ON public.organization_groups USING btree (id)`
- RLS `organization_groups_read` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR is_organization_group_member(id))`
- Trigger `organization_groups_updated_at` `O · CREATE TRIGGER organization_groups_updated_at BEFORE UPDATE ON public.organization_groups FOR EACH ROW EXECUTE FUNCTION set_bus_management_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_assign_trip_group`, `admin_delete_organization_group`, `admin_save_organization_group`

### `profiles`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `user_id` | `uuid` | ja | — | — |
| `display_name` | `text` | ja | — | `authenticated=w/postgres` |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `role` | `app_role` | ja | `'user'::app_role` | — |
| `party_size` | `bigint` | ja | `1` | `authenticated=w/postgres` |
| `member_type` | `member_type` | nein | — | — |
| `luggage_count` | `bigint` | ja | `0` | `authenticated=w/postgres` |
| `family_id` | `bigint` | nein | — | — |
| `sim_card_count` | `bigint` | ja | `0` | `authenticated=w/postgres` |
| `name` | `text` | ja | — | — |
| `surname` | `text` | nein | — | — |
| `age` | `smallint` | nein | — | — |
| `family_members` | `jsonb` | ja | `'[]'::jsonb` | — |
| `birth_date` | `date` | nein | — | — |
| `is_sick` | `boolean` | ja | `false` | — |
| `is_battery_empty` | `boolean` | ja | `false` | — |

- Constraint `profiles_display_name_check` `c · CHECK (((char_length(btrim(display_name)) >= 1) AND (char_length(display_name) <= 80)))`
- Constraint `profiles_family_id_fkey` `f · FOREIGN KEY (family_id) REFERENCES account_families(id) ON DELETE SET NULL`
- Constraint `profiles_family_members_check` `c · CHECK (((jsonb_typeof(family_members) = 'array'::text) AND (jsonb_array_length(family_members) <= 49)))`
- Constraint `profiles_first_name_check` `c · CHECK (((char_length(btrim(name)) >= 1) AND (char_length(name) <= 80)))`
- Constraint `profiles_luggage_count_check` `c · CHECK (((luggage_count >= 0) AND (luggage_count <= 50)))`
- Constraint `profiles_one_status_exemption` `c · CHECK ((NOT (is_sick AND is_battery_empty)))`
- Constraint `profiles_party_size_check` `c · CHECK (((party_size >= 1) AND (party_size <= 50)))`
- Constraint `profiles_pkey` `p · PRIMARY KEY (id)`
- Constraint `profiles_registration_age_check` `c · CHECK (((age IS NULL) OR CASE     WHEN (btrim((age)::text) ~ '^[0-9]{1,3}$'::text) THEN (((btrim((age)::text))::integer >= 0) AND ((btrim((age)::text))::integer <= 120))     ELSE false END)) NOT VALID`
- Constraint `profiles_sim_card_count_check` `c · CHECK (((sim_card_count >= 0) AND (sim_card_count <= 50)))`
- Constraint `profiles_user_id_fkey` `f · FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE`
- Constraint `profiles_user_id_key` `u · UNIQUE (user_id)`
- Index `profiles_family_id_idx` `CREATE INDEX profiles_family_id_idx ON public.profiles USING btree (family_id) WHERE (family_id IS NOT NULL)`
- Index `profiles_pkey` `CREATE UNIQUE INDEX profiles_pkey ON public.profiles USING btree (id)`
- Index `profiles_role_idx` `CREATE INDEX profiles_role_idx ON public.profiles USING btree (role)`
- Index `profiles_user_id_key` `CREATE UNIQUE INDEX profiles_user_id_key ON public.profiles USING btree (user_id)`
- RLS `Admins can read all profiles` `PERMISSIVE · ['authenticated'] · SELECT · ( SELECT is_admin() AS is_admin)`
- RLS `Users can read their own profile` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT auth.uid() AS uid) = user_id)`
- RLS `Users can update their own profile` `PERMISSIVE · ['authenticated'] · UPDATE · (( SELECT auth.uid() AS uid) = user_id) · (( SELECT auth.uid() AS uid) = user_id)`
- Trigger `capture_birth_date_before_profile_insert` `O · CREATE TRIGGER capture_birth_date_before_profile_insert BEFORE INSERT ON public.profiles FOR EACH ROW EXECUTE FUNCTION capture_registration_birth_date()`
- Trigger `capture_family_members_before_profile_insert` `O · CREATE TRIGGER capture_family_members_before_profile_insert BEFORE INSERT ON public.profiles FOR EACH ROW EXECUTE FUNCTION capture_registration_family_members()`
- Trigger `clear_emergency_duty_after_role_change` `O · CREATE TRIGGER clear_emergency_duty_after_role_change AFTER UPDATE OF role ON public.profiles FOR EACH ROW EXECUTE FUNCTION clear_emergency_duty_after_role_change()`
- Trigger `remove_profile_active_emergencies` `O · CREATE TRIGGER remove_profile_active_emergencies BEFORE DELETE ON public.profiles FOR EACH ROW EXECUTE FUNCTION remove_profile_active_emergencies()`
- Trigger `set_profiles_updated_at` `O · CREATE TRIGGER set_profiles_updated_at BEFORE UPDATE ON public.profiles FOR EACH ROW EXECUTE FUNCTION set_profile_updated_at()`
- Trigger `sync_profile_names` `O · CREATE TRIGGER sync_profile_names BEFORE INSERT OR UPDATE OF name, surname, display_name ON public.profiles FOR EACH ROW EXECUTE FUNCTION sync_profile_names()`
- SQL-Funktionen mit direktem Bezug `admin_acknowledge_trip_guidance_problem`, `admin_assign_trip_family`, `admin_assign_trip_group`, `admin_assign_trip_person`, `admin_copy_trip_bus_setup`, `admin_create_trip`, `admin_create_trip_bus_with_leader`, `admin_escalate_bus_boarding_participant`, `admin_group_check_results`, `admin_list_users`, `admin_move_trip_person`, `admin_prepare_push_message`, `admin_publish_trip_guidance`, `admin_request_trip_group_location`, `admin_restrict_emergency_sender`, `admin_revoke_emergency_send_restriction`, `admin_save_organization_group`, `admin_save_reader_content`, `admin_set_bus_boarding_status`, `admin_set_trip_bus_leader`, `admin_set_user_battery_empty`, `admin_set_user_role`, `admin_set_user_sick`, `admin_start_bus_boarding`, `admin_start_wake_up_call`, `admin_trip_bus_roster`, `admin_upsert_account_family`, `admin_upsert_daily_programs`, `admin_upsert_trip_group`, `admin_upsert_trip_navigation_destination`, `admin_upsert_trip_participant`, `can_delete_account`, `can_dispatch_general_alarm`, `can_manage_question_rounds`, `claim_admin_push_notifications`, `claim_bus_selection_notifications`, `claim_due_wake_up_notifications`, `claim_emergency_duty_notification_attempts`, `claim_emergency_notification_attempts`, `claim_group_check_notifications`, `claim_group_location_notifications`, `claim_question_round_notifications`, `claim_wake_up_notifications`, `complete_emergency_request`, `enforce_emergency_send_restriction`, `ensure_trip_profile_bus_assignment`, `get_my_emergency_send_restriction`, `get_organization_group_members`, `handle_new_auth_user`, `is_admin`, `is_trip_group_leader`, `is_trip_group_member`, `is_trip_member`, `list_emergency_dashboard`, `list_my_emergency_duty_notifications`, `list_my_emergency_messages`, `mark_emergency_duty_notification_read`, `mark_emergency_request_read`, `open_question_round`, `prepare_group_location_notification`, `protect_account_deletion`, `register_push_notification_device`, `resolve_emergency_restriction_profile`, `respond_to_bus_boarding`, `respond_to_group_check`, `respond_to_trip_group_location`, `respond_to_trip_guidance`, `select_trip_bus`, `set_trip_bus_presence`, `start_group_check`, `submit_anonymous_question`, `submit_emergency_request`, `unregister_push_notification_device`

### `published_reader_documents`

Typ `v`, RLS `False`, FORCE RLS `False`, Replica Identity `n`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, anon=r/postgres, authenticated=r/postgres`. Optionen `security_invoker=true`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `text` | nein | — | — |
| `slug` | `text` | nein | — | — |
| `title` | `text` | nein | — | — |
| `content_type` | `text` | nein | — | — |
| `language` | `text` | nein | — | — |
| `notes` | `text` | nein | — | — |
| `source_references` | `text[]` | nein | — | — |
| `verification_status` | `text` | nein | — | — |
| `content_policy` | `text` | nein | — | — |
| `reviewed_by` | `text` | nein | — | — |
| `reviewed_at` | `timestamp with time zone` | nein | — | — |
| `version` | `text` | nein | — | — |
| `is_published` | `boolean` | nein | — | — |
| `created_at` | `timestamp with time zone` | nein | — | — |
| `updated_at` | `timestamp with time zone` | nein | — | — |
| `is_imported` | `boolean` | nein | — | — |
| `place_ids` | `text[]` | nein | — | — |
| `source_title` | `text` | nein | — | — |
| `source_url` | `text` | nein | — | — |
| `translation_language` | `text` | nein | — | — |
| `reader_blocks` | `jsonb` | nein | — | — |
| `body` | `text` | nein | — | — |

- View ` SELECT id,     slug,     title,     content_type,     language,     notes,     source_references,     verification_status,     content_policy,     reviewed_by,     reviewed_at,     version,     is_published,     created_at,     updated_at,     is_imported,     place_ids,     source_title,     source_url,     translation_language,     reader_blocks,         CASE             WHEN (reader_blocks IS NULL) THEN body             ELSE ''::text         END AS body    FROM religious_contents   WHERE is_published;`

### `push_notification_devices`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `profile_id` | `bigint` | ja | — | — |
| `expo_push_token` | `text` | ja | — | — |
| `platform` | `text` | ja | — | — |
| `locale` | `text` | ja | `'de'::text` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `wake_up_channel_id` | `text` | ja | `'wake-up-calls-v1'::text` | — |

- Constraint `push_notification_devices_expo_push_token_check` `c · CHECK ((((char_length(expo_push_token) >= 24) AND (char_length(expo_push_token) <= 200)) AND (expo_push_token ~ '^Expo(nent)?PushToken\[[^]]{8,180}\]$'::text)))`
- Constraint `push_notification_devices_expo_push_token_key` `u · UNIQUE (expo_push_token)`
- Constraint `push_notification_devices_id_profile_id_key` `u · UNIQUE (id, profile_id)`
- Constraint `push_notification_devices_locale_check` `c · CHECK ((locale = ANY (ARRAY['ar'::text, 'de'::text, 'en'::text])))`
- Constraint `push_notification_devices_pkey` `p · PRIMARY KEY (id)`
- Constraint `push_notification_devices_platform_check` `c · CHECK ((platform = ANY (ARRAY['android'::text, 'ios'::text])))`
- Constraint `push_notification_devices_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `push_notification_devices_wake_up_channel_id_check` `c · CHECK ((wake_up_channel_id = ANY (ARRAY['wake-up-calls-v1'::text, 'wake-up-calls-v2'::text])))`
- Index `push_notification_devices_expo_push_token_key` `CREATE UNIQUE INDEX push_notification_devices_expo_push_token_key ON public.push_notification_devices USING btree (expo_push_token)`
- Index `push_notification_devices_id_profile_id_key` `CREATE UNIQUE INDEX push_notification_devices_id_profile_id_key ON public.push_notification_devices USING btree (id, profile_id)`
- Index `push_notification_devices_pkey` `CREATE UNIQUE INDEX push_notification_devices_pkey ON public.push_notification_devices USING btree (id)`
- Index `push_notification_devices_profile_idx` `CREATE INDEX push_notification_devices_profile_idx ON public.push_notification_devices USING btree (profile_id)`
- Trigger `set_push_notification_devices_updated_at` `O · CREATE TRIGGER set_push_notification_devices_updated_at BEFORE UPDATE ON public.push_notification_devices FOR EACH ROW EXECUTE FUNCTION set_bus_management_updated_at()`
- SQL-Funktionen mit direktem Bezug `claim_admin_push_notifications`, `claim_bus_selection_notifications`, `claim_due_daily_program_notifications`, `claim_due_general_alarm_notifications`, `claim_due_wake_up_notifications`, `claim_emergency_duty_notification_attempts`, `claim_emergency_notification_attempts`, `claim_group_check_notifications`, `claim_group_location_notifications`, `claim_question_round_notifications`, `open_question_round`, `prepare_bus_selection_notification`, `prepare_group_check_notification`, `prepare_group_location_notification`, `register_push_notification_device`, `unregister_push_notification_device`

### `question_round_push_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=arwdDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `round_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | nein | — | — |
| `recipient_profile_id` | `bigint` | nein | — | — |
| `claimed_at` | `timestamp with time zone` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `accepted` | `boolean` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `integer` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `question_round_push_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE SET NULL`
- Constraint `question_round_push_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `question_round_push_attempts_expo_http_status_check` `c · CHECK (((expo_http_status >= 100) AND (expo_http_status <= 599)))`
- Constraint `question_round_push_attempts_pkey` `p · PRIMARY KEY (id)`
- Constraint `question_round_push_attempts_recipient_profile_id_fkey` `f · FOREIGN KEY (recipient_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `question_round_push_attempts_round_id_device_id_key` `u · UNIQUE (round_id, device_id)`
- Constraint `question_round_push_attempts_round_id_fkey` `f · FOREIGN KEY (round_id) REFERENCES question_rounds(id) ON DELETE CASCADE`
- Index `question_round_push_attempts_pkey` `CREATE UNIQUE INDEX question_round_push_attempts_pkey ON public.question_round_push_attempts USING btree (id)`
- Index `question_round_push_attempts_round_id_device_id_key` `CREATE UNIQUE INDEX question_round_push_attempts_round_id_device_id_key ON public.question_round_push_attempts USING btree (round_id, device_id)`
- Index `question_round_push_attempts_round_idx` `CREATE INDEX question_round_push_attempts_round_idx ON public.question_round_push_attempts USING btree (round_id)`
- SQL-Funktionen mit direktem Bezug `claim_question_round_notifications`, `open_question_round`

### `question_rounds`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `closed_at` | `timestamp with time zone` | nein | — | — |
| `target_member_type` | `text` | nein | — | — |

- Constraint `question_rounds_closed_after_creation` `c · CHECK (((closed_at IS NULL) OR (closed_at >= created_at)))`
- Constraint `question_rounds_pkey` `p · PRIMARY KEY (id)`
- Constraint `question_rounds_valid_audience` `c · CHECK ((target_member_type = ANY (ARRAY['all'::text, 'brother'::text, 'sister'::text])))`
- Index `question_rounds_one_active_idx` `CREATE UNIQUE INDEX question_rounds_one_active_idx ON public.question_rounds USING btree (((closed_at IS NULL))) WHERE (closed_at IS NULL)`
- Index `question_rounds_pkey` `CREATE UNIQUE INDEX question_rounds_pkey ON public.question_rounds USING btree (id)`
- RLS `Signed-in users can read question rounds` `PERMISSIVE · ['authenticated'] · SELECT · true`
- SQL-Funktionen mit direktem Bezug `claim_question_round_notifications`, `close_question_round`, `open_question_round`, `submit_anonymous_question`

### `question_submission_limits`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `round_id` | `bigint` | ja | — | — |
| `profile_id` | `bigint` | ja | — | — |
| `submission_count` | `integer` | ja | `1` | — |

- Constraint `question_submission_limits_pkey` `p · PRIMARY KEY (round_id, profile_id)`
- Constraint `question_submission_limits_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE CASCADE`
- Constraint `question_submission_limits_round_id_fkey` `f · FOREIGN KEY (round_id) REFERENCES question_rounds(id) ON DELETE CASCADE`
- Constraint `question_submission_limits_valid_count` `c · CHECK (((submission_count >= 1) AND (submission_count <= 5)))`
- Index `question_submission_limits_pkey` `CREATE UNIQUE INDEX question_submission_limits_pkey ON public.question_submission_limits USING btree (round_id, profile_id)`
- SQL-Funktionen mit direktem Bezug `close_question_round`, `submit_anonymous_question`

### `reader_catalog_version`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, anon=r/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `smallint` | ja | `1` | — |
| `version` | `bigint` | ja | `1` | — |

- Constraint `reader_catalog_version_id_check` `c · CHECK ((id = 1))`
- Constraint `reader_catalog_version_pkey` `p · PRIMARY KEY (id)`
- Constraint `reader_catalog_version_version_check` `c · CHECK ((version > 0))`
- Index `reader_catalog_version_pkey` `CREATE UNIQUE INDEX reader_catalog_version_pkey ON public.reader_catalog_version USING btree (id)`
- RLS `Readers can check the catalog version` `PERMISSIVE · ['anon', 'authenticated'] · SELECT · (id = 1)`
- SQL-Funktionen mit direktem Bezug `bump_reader_catalog_version`

### `registration_settings`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres, anon=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `integer` | ja | `1` | — |
| `enabled` | `boolean` | ja | `true` | — |

- Constraint `registration_settings_id_check` `c · CHECK ((id = 1))`
- Constraint `registration_settings_pkey` `p · PRIMARY KEY (id)`
- Index `registration_settings_pkey` `CREATE UNIQUE INDEX registration_settings_pkey ON public.registration_settings USING btree (id)`
- RLS `Clients can read registration availability` `PERMISSIVE · ['anon', 'authenticated'] · SELECT · (id = 1)`
- SQL-Funktionen mit direktem Bezug `admin_set_registration_enabled`, `enforce_registration_enabled`, `get_registration_enabled`

### `religious_content_imports`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `content_id` | `text` | ja | — | — |
| `raw_text` | `text` | ja | `''::text` | — |
| `raw_german` | `text` | ja | `''::text` | — |
| `unresolved_blocks` | `integer[]` | ja | `'{}'::integer[]` | — |

- Constraint `religious_content_imports_content_id_fkey` `f · FOREIGN KEY (content_id) REFERENCES religious_contents(id) ON DELETE CASCADE`
- Constraint `religious_content_imports_pkey` `p · PRIMARY KEY (content_id)`
- Index `religious_content_imports_pkey` `CREATE UNIQUE INDEX religious_content_imports_pkey ON public.religious_content_imports USING btree (content_id)`
- RLS `Admins read original reader imports` `PERMISSIVE · ['authenticated'] · SELECT · ( SELECT is_admin() AS is_admin)`
- SQL-Funktionen mit direktem Bezug `admin_save_reader_content`

### `religious_contents`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, anon=r/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `text` | ja | — | — |
| `slug` | `text` | ja | — | — |
| `title` | `text` | ja | — | — |
| `content_type` | `text` | ja | — | — |
| `language` | `text` | ja | `'Arabisch'::text` | — |
| `notes` | `text` | ja | `''::text` | — |
| `source_references` | `text[]` | ja | — | — |
| `verification_status` | `text` | ja | `'draft'::text` | — |
| `content_policy` | `text` | ja | `'pending_rights_review'::text` | — |
| `reviewed_by` | `text` | nein | — | — |
| `reviewed_at` | `timestamp with time zone` | nein | — | — |
| `version` | `text` | ja | — | — |
| `is_published` | `boolean` | ja | `false` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `place_ids` | `text[]` | ja | `'{}'::text[]` | — |
| `source_title` | `text` | ja | `''::text` | — |
| `source_url` | `text` | ja | `''::text` | — |
| `is_imported` | `boolean` | ja | `false` | — |
| `body` | `text` | ja | `''::text` | — |
| `translation_language` | `text` | ja | `'en'::text` | — |
| `reader_blocks` | `jsonb` | nein | — | — |

- Constraint `religious_contents_check` `c · CHECK (((NOT is_published) OR ((verification_status = 'verified'::text) AND (content_policy = 'approved_for_offline'::text) AND (reviewed_by IS NOT NULL) AND (reviewed_at IS NOT NULL)) OR (is_imported AND (verification_status = 'needs_review'::text) AND (content_policy = 'pending_rights_review'::text) AND (reviewed_by IS NULL) AND (reviewed_at IS NULL))))`
- Constraint `religious_contents_content_policy_check` `c · CHECK ((content_policy = ANY (ARRAY['linked_not_copied'::text, 'pending_rights_review'::text, 'approved_for_offline'::text])))`
- Constraint `religious_contents_content_type_check` `c · CHECK ((content_type = ANY (ARRAY['dua'::text, 'ziyarah'::text, 'salawat'::text, 'surah'::text, 'instruction'::text])))`
- Constraint `religious_contents_id_check` `c · CHECK (((char_length(btrim(id)) >= 2) AND (char_length(btrim(id)) <= 120)))`
- Constraint `religious_contents_language_check` `c · CHECK (((char_length(btrim(language)) >= 2) AND (char_length(btrim(language)) <= 80)))`
- Constraint `religious_contents_pkey` `p · PRIMARY KEY (id)`
- Constraint `religious_contents_reader_blocks_check` `c · CHECK ( CASE     WHEN (reader_blocks IS NULL) THEN true     WHEN (jsonb_typeof(reader_blocks) <> 'array'::text) THEN false     ELSE (((jsonb_array_length(reader_blocks) >= 1) AND (jsonb_array_length(reader_blocks) <= 5000)) AND (octet_length((reader_blocks)::text) <= 8000000)) END)`
- Constraint `religious_contents_slug_check` `c · CHECK (((slug = lower(slug)) AND (slug ~ '^[a-z0-9]+(?:-[a-z0-9]+)*$'::text)))`
- Constraint `religious_contents_slug_key` `u · UNIQUE (slug)`
- Constraint `religious_contents_source_references_check` `c · CHECK ((cardinality(source_references) > 0))`
- Constraint `religious_contents_title_check` `c · CHECK (((char_length(btrim(title)) >= 2) AND (char_length(btrim(title)) <= 200)))`
- Constraint `religious_contents_translation_language_check` `c · CHECK ((translation_language = ANY (ARRAY['de'::text, 'en'::text])))`
- Constraint `religious_contents_verification_status_check` `c · CHECK ((verification_status = ANY (ARRAY['draft'::text, 'needs_review'::text, 'verified'::text, 'rejected'::text])))`
- Constraint `religious_contents_version_check` `c · CHECK (((char_length(btrim(version)) >= 1) AND (char_length(btrim(version)) <= 40)))`
- Index `religious_contents_pkey` `CREATE UNIQUE INDEX religious_contents_pkey ON public.religious_contents USING btree (id)`
- Index `religious_contents_slug_key` `CREATE UNIQUE INDEX religious_contents_slug_key ON public.religious_contents USING btree (slug)`
- RLS `Admins read reader drafts` `PERMISSIVE · ['authenticated'] · SELECT · ( SELECT is_admin() AS is_admin)`
- RLS `Published religious contents are public` `PERMISSIVE · ['anon', 'authenticated'] · SELECT · (is_published AND (((verification_status = 'verified'::text) AND (content_policy = 'approved_for_offline'::text)) OR (is_imported AND (verification_status = 'needs_review'::text) AND (content_policy = 'pending_rights_review'::text))))`
- Trigger `clear_reader_layout_on_body_change` `O · CREATE TRIGGER clear_reader_layout_on_body_change BEFORE UPDATE OF body, translation_language ON public.religious_contents FOR EACH ROW EXECUTE FUNCTION clear_reader_layout_on_body_change()`
- Trigger `reader_catalog_delete` `O · CREATE TRIGGER reader_catalog_delete AFTER DELETE ON public.religious_contents FOR EACH ROW WHEN (old.is_published) EXECUTE FUNCTION bump_reader_catalog_version()`
- Trigger `reader_catalog_insert` `O · CREATE TRIGGER reader_catalog_insert AFTER INSERT ON public.religious_contents FOR EACH ROW WHEN (new.is_published) EXECUTE FUNCTION bump_reader_catalog_version()`
- Trigger `reader_catalog_truncate` `O · CREATE TRIGGER reader_catalog_truncate AFTER TRUNCATE ON public.religious_contents FOR EACH STATEMENT EXECUTE FUNCTION bump_reader_catalog_version()`
- Trigger `reader_catalog_update` `O · CREATE TRIGGER reader_catalog_update AFTER UPDATE ON public.religious_contents FOR EACH ROW WHEN ((old.is_published OR new.is_published)) EXECUTE FUNCTION bump_reader_catalog_version()`
- Trigger `set_religious_contents_updated_at` `O · CREATE TRIGGER set_religious_contents_updated_at BEFORE UPDATE ON public.religious_contents FOR EACH ROW EXECUTE FUNCTION set_profile_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_save_reader_content`

### `role_assignment_audit`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `changed_by_profile_id` | `bigint` | nein | — | — |
| `target_user_id` | `uuid` | nein | — | — |
| `previous_role` | `app_role` | ja | — | — |
| `new_role` | `app_role` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `role_assignment_audit_changed_by_profile_id_fkey` `f · FOREIGN KEY (changed_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `role_assignment_audit_changed_role` `c · CHECK ((previous_role <> new_role))`
- Constraint `role_assignment_audit_pkey` `p · PRIMARY KEY (id)`
- Index `role_assignment_audit_pkey` `CREATE UNIQUE INDEX role_assignment_audit_pkey ON public.role_assignment_audit USING btree (id)`
- Index `role_assignment_audit_target_created_idx` `CREATE INDEX role_assignment_audit_target_created_idx ON public.role_assignment_audit USING btree (target_user_id, created_at DESC)`
- SQL-Funktionen mit direktem Bezug `admin_set_user_role`, `protect_account_deletion`

### `screen_capture_settings`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, anon=r/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `integer` | ja | `1` | — |
| `allowed` | `boolean` | ja | `false` | — |

- Constraint `screen_capture_settings_id_check` `c · CHECK ((id = 1))`
- Constraint `screen_capture_settings_pkey` `p · PRIMARY KEY (id)`
- Index `screen_capture_settings_pkey` `CREATE UNIQUE INDEX screen_capture_settings_pkey ON public.screen_capture_settings USING btree (id)`
- RLS `Clients can read screen capture settings` `PERMISSIVE · ['anon', 'authenticated'] · SELECT · (id = 1)`
- SQL-Funktionen mit direktem Bezug `admin_set_screen_capture_allowed`

### `shrine_places`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `text` | ja | — | — |
| `slug` | `text` | nein | `('schrein-'::text &#124;&#124; id)` | — |
| `name` | `text` | ja | — | — |
| `city` | `text` | ja | — | — |
| `province` | `text` | ja | `''::text` | — |
| `description` | `text` | ja | `''::text` | — |
| `latitude` | `double precision` | ja | — | — |
| `longitude` | `double precision` | ja | — | — |
| `source_url` | `text` | ja | `''::text` | — |
| `image_url` | `text` | ja | `''::text` | — |
| `verification_status` | `text` | ja | `'needs_review'::text` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `shrine_image_source` `c · CHECK (((image_url = ''::text) OR (source_url <> ''::text)))`
- Constraint `shrine_places_city_check` `c · CHECK (((char_length(btrim(city)) >= 2) AND (char_length(btrim(city)) <= 100)))`
- Constraint `shrine_places_description_check` `c · CHECK ((char_length(description) <= 10000))`
- Constraint `shrine_places_id_check` `c · CHECK ((id ~ '^custom-[a-z0-9-]{8,100}$'::text))`
- Constraint `shrine_places_image_url_check` `c · CHECK (((image_url = ''::text) OR ((char_length(image_url) <= 2000) AND (image_url ~ '^https?://[^[:space:]]+$'::text))))`
- Constraint `shrine_places_latitude_check` `c · CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision)))`
- Constraint `shrine_places_longitude_check` `c · CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))`
- Constraint `shrine_places_name_check` `c · CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 200)))`
- Constraint `shrine_places_pkey` `p · PRIMARY KEY (id)`
- Constraint `shrine_places_province_check` `c · CHECK ((char_length(province) <= 100))`
- Constraint `shrine_places_slug_key` `u · UNIQUE (slug)`
- Constraint `shrine_places_source_url_check` `c · CHECK (((source_url = ''::text) OR ((char_length(source_url) <= 2000) AND (source_url ~ '^https?://[^[:space:]]+$'::text))))`
- Constraint `shrine_places_verification_status_check` `c · CHECK ((verification_status = 'needs_review'::text))`
- Index `shrine_places_pkey` `CREATE UNIQUE INDEX shrine_places_pkey ON public.shrine_places USING btree (id)`
- Index `shrine_places_slug_key` `CREATE UNIQUE INDEX shrine_places_slug_key ON public.shrine_places USING btree (slug)`
- RLS `Signed-in users read additional shrines` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT auth.uid() AS uid) IS NOT NULL)`
- SQL-Funktionen mit direktem Bezug `admin_create_shrine`

### `trip_buses`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `name` | `text` | ja | — | — |
| `sort_order` | `integer` | ja | `0` | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `leader_participant_id` | `bigint` | nein | — | — |

- Constraint `trip_buses_id_trip_id_key` `u · UNIQUE (id, trip_id)`
- Constraint `trip_buses_leader_matches_trip` `f · FOREIGN KEY (leader_participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE SET NULL (leader_participant_id)`
- Constraint `trip_buses_name_check` `c · CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 60)))`
- Constraint `trip_buses_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_buses_sort_order_check` `c · CHECK (((sort_order >= 0) AND (sort_order <= 999)))`
- Constraint `trip_buses_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Constraint `trip_buses_trip_id_name_key` `u · UNIQUE (trip_id, name)`
- Index `trip_buses_id_trip_id_key` `CREATE UNIQUE INDEX trip_buses_id_trip_id_key ON public.trip_buses USING btree (id, trip_id)`
- Index `trip_buses_leader_once_per_trip_idx` `CREATE UNIQUE INDEX trip_buses_leader_once_per_trip_idx ON public.trip_buses USING btree (trip_id, leader_participant_id) WHERE (leader_participant_id IS NOT NULL)`
- Index `trip_buses_pkey` `CREATE UNIQUE INDEX trip_buses_pkey ON public.trip_buses USING btree (id)`
- Index `trip_buses_trip_id_name_key` `CREATE UNIQUE INDEX trip_buses_trip_id_name_key ON public.trip_buses USING btree (trip_id, name)`
- RLS `Signed-in accounts can read active trip buses` `PERMISSIVE · ['authenticated'] · SELECT · (EXISTS ( SELECT 1    FROM trips trips   WHERE ((trips.id = trip_buses.trip_id) AND (trips.archived_at IS NULL))))`
- RLS `Trip members and admins can read buses` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_member(trip_buses.trip_id) AS is_trip_member))`
- SQL-Funktionen mit direktem Bezug `admin_assign_trip_family`, `admin_assign_trip_group`, `admin_assign_trip_person`, `admin_copy_trip_bus_setup`, `admin_create_trip_bus`, `admin_create_trip_bus_with_leader`, `admin_remove_trip_bus_leader`, `admin_set_trip_bus_leader`, `admin_start_trip_bus_selection`, `admin_upsert_trip_participant`, `claim_bus_selection_notifications`, `move_trip_profile_to_bus`

### `trip_group_location_requests`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `group_id` | `bigint` | ja | — | — |
| `trip_id` | `bigint` | ja | — | — |
| `status` | `trip_group_location_status` | ja | `'pending'::trip_group_location_status` | — |
| `requested_by_profile_id` | `bigint` | nein | — | — |
| `requested_at` | `timestamp with time zone` | ja | `now()` | — |
| `responded_at` | `timestamp with time zone` | nein | — | — |
| `latitude` | `double precision` | nein | — | — |
| `longitude` | `double precision` | nein | — | — |
| `accuracy_meters` | `double precision` | nein | — | — |
| `location_expires_at` | `timestamp with time zone` | nein | — | — |

- Constraint `trip_group_location_request_state_valid` `c · CHECK ((((status = 'pending'::trip_group_location_status) AND (responded_at IS NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NULL)) OR ((status = 'shared'::trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NOT NULL) AND (longitude IS NOT NULL) AND (location_expires_at IS NOT NULL)) OR ((status = 'declined'::trip_group_location_status) AND (responded_at IS NOT NULL) AND (latitude IS NULL) AND (longitude IS NULL) AND (accuracy_meters IS NULL) AND (location_expires_at IS NOT NULL))))`
- Constraint `trip_group_location_requests_accuracy_meters_check` `c · CHECK (((accuracy_meters IS NULL) OR ((accuracy_meters >= (0)::double precision) AND (accuracy_meters <= (100000)::double precision))))`
- Constraint `trip_group_location_requests_group_id_key` `u · UNIQUE (group_id)`
- Constraint `trip_group_location_requests_group_matches_trip` `f · FOREIGN KEY (group_id, trip_id) REFERENCES trip_groups(id, trip_id) ON DELETE CASCADE`
- Constraint `trip_group_location_requests_latitude_check` `c · CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision)))`
- Constraint `trip_group_location_requests_longitude_check` `c · CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))`
- Constraint `trip_group_location_requests_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_group_location_requests_requested_by_profile_id_fkey` `f · FOREIGN KEY (requested_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Index `trip_group_location_requests_group_id_key` `CREATE UNIQUE INDEX trip_group_location_requests_group_id_key ON public.trip_group_location_requests USING btree (group_id)`
- Index `trip_group_location_requests_pkey` `CREATE UNIQUE INDEX trip_group_location_requests_pkey ON public.trip_group_location_requests USING btree (id)`
- Index `trip_group_location_requests_visibility_idx` `CREATE INDEX trip_group_location_requests_visibility_idx ON public.trip_group_location_requests USING btree (trip_id, status, location_expires_at)`
- RLS `Leaders and admins can read current group location requests` `PERMISSIVE · ['authenticated'] · SELECT · (((status = 'pending'::trip_group_location_status) OR (location_expires_at > now())) AND (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_group_leader(trip_group_location_requests.group_id) AS is_trip_group_leader)))`
- SQL-Funktionen mit direktem Bezug `admin_request_trip_group_location`, `admin_upsert_trip_group`, `respond_to_trip_group_location`

### `trip_group_members`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `group_id` | `bigint` | ja | — | — |
| `trip_id` | `bigint` | ja | — | — |
| `participant_id` | `bigint` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `trip_group_members_group_matches_trip` `f · FOREIGN KEY (group_id, trip_id) REFERENCES trip_groups(id, trip_id) ON DELETE CASCADE`
- Constraint `trip_group_members_participant_id_key` `u · UNIQUE (participant_id)`
- Constraint `trip_group_members_participant_matches_trip` `f · FOREIGN KEY (participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE CASCADE`
- Constraint `trip_group_members_pkey` `p · PRIMARY KEY (group_id, participant_id)`
- Index `trip_group_members_group_idx` `CREATE INDEX trip_group_members_group_idx ON public.trip_group_members USING btree (group_id, participant_id)`
- Index `trip_group_members_participant_id_key` `CREATE UNIQUE INDEX trip_group_members_participant_id_key ON public.trip_group_members USING btree (participant_id)`
- Index `trip_group_members_pkey` `CREATE UNIQUE INDEX trip_group_members_pkey ON public.trip_group_members USING btree (group_id, participant_id)`
- RLS `Members and admins can read trip group membership` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_group_member(trip_group_members.group_id) AS is_trip_group_member))`
- SQL-Funktionen mit direktem Bezug `admin_upsert_trip_group`, `get_trip_group_member_summaries`, `is_trip_group_member`

### `trip_groups`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `name` | `text` | ja | — | — |
| `leader_participant_id` | `bigint` | ja | — | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `trip_groups_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_groups_id_trip_id_key` `u · UNIQUE (id, trip_id)`
- Constraint `trip_groups_leader_matches_trip` `f · FOREIGN KEY (leader_participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE RESTRICT`
- Constraint `trip_groups_name_check` `c · CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 80)))`
- Constraint `trip_groups_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_groups_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Constraint `trip_groups_trip_id_name_key` `u · UNIQUE (trip_id, name)`
- Index `trip_groups_id_trip_id_key` `CREATE UNIQUE INDEX trip_groups_id_trip_id_key ON public.trip_groups USING btree (id, trip_id)`
- Index `trip_groups_pkey` `CREATE UNIQUE INDEX trip_groups_pkey ON public.trip_groups USING btree (id)`
- Index `trip_groups_trip_id_name_key` `CREATE UNIQUE INDEX trip_groups_trip_id_name_key ON public.trip_groups USING btree (trip_id, name)`
- RLS `Members and admins can read trip groups` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_group_member(trip_groups.id) AS is_trip_group_member))`
- Trigger `set_trip_groups_updated_at` `O · CREATE TRIGGER set_trip_groups_updated_at BEFORE UPDATE ON public.trip_groups FOR EACH ROW EXECUTE FUNCTION set_bus_management_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_delete_trip_group`, `admin_request_trip_group_location`, `admin_upsert_trip_group`, `get_trip_group_member_summaries`, `is_trip_group_leader`, `is_trip_group_member`, `respond_to_trip_group_location`

### `trip_guidance_responses`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `guidance_id` | `bigint` | ja | — | — |
| `participant_id` | `bigint` | ja | — | — |
| `status` | `trip_guidance_status` | ja | — | — |
| `acknowledged_by_profile_id` | `bigint` | nein | — | — |
| `acknowledged_by_display_name` | `text` | nein | — | — |
| `acknowledged_at` | `timestamp with time zone` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |

- Constraint `only_problem_status_can_be_acknowledged` `c · CHECK (((acknowledged_at IS NULL) OR (status = 'problem'::trip_guidance_status)))`
- Constraint `trip_guidance_acknowledgement_complete` `c · CHECK ((((acknowledged_by_display_name IS NULL) AND (acknowledged_at IS NULL)) OR ((acknowledged_by_display_name IS NOT NULL) AND (acknowledged_at IS NOT NULL))))`
- Constraint `trip_guidance_responses_acknowledged_by_display_name_check` `c · CHECK (((acknowledged_by_display_name IS NULL) OR ((char_length(btrim(acknowledged_by_display_name)) >= 2) AND (char_length(btrim(acknowledged_by_display_name)) <= 80))))`
- Constraint `trip_guidance_responses_acknowledged_by_profile_id_fkey` `f · FOREIGN KEY (acknowledged_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_guidance_responses_guidance_id_participant_id_key` `u · UNIQUE (guidance_id, participant_id)`
- Constraint `trip_guidance_responses_guidance_matches_trip` `f · FOREIGN KEY (guidance_id, trip_id) REFERENCES trip_guidance_updates(id, trip_id) ON DELETE CASCADE`
- Constraint `trip_guidance_responses_participant_matches_trip` `f · FOREIGN KEY (participant_id, trip_id) REFERENCES trip_participants(id, trip_id) ON DELETE CASCADE`
- Constraint `trip_guidance_responses_pkey` `p · PRIMARY KEY (id)`
- Index `trip_guidance_responses_guidance_id_participant_id_key` `CREATE UNIQUE INDEX trip_guidance_responses_guidance_id_participant_id_key ON public.trip_guidance_responses USING btree (guidance_id, participant_id)`
- Index `trip_guidance_responses_pkey` `CREATE UNIQUE INDEX trip_guidance_responses_pkey ON public.trip_guidance_responses USING btree (id)`
- Index `trip_guidance_responses_status_idx` `CREATE INDEX trip_guidance_responses_status_idx ON public.trip_guidance_responses USING btree (guidance_id, status, updated_at DESC)`
- RLS `Users can read own guidance responses and admins can read all` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR (EXISTS ( SELECT 1    FROM (trip_participants participants      JOIN profiles profiles ON ((profiles.id = participants.profile_id)))   WHERE ((participants.id = trip_guidance_responses.participant_id) AND (profiles.user_id = ( SELECT auth.uid() AS uid))))))`
- Trigger `set_trip_guidance_responses_updated_at` `O · CREATE TRIGGER set_trip_guidance_responses_updated_at BEFORE UPDATE ON public.trip_guidance_responses FOR EACH ROW EXECUTE FUNCTION set_trip_guidance_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_acknowledge_trip_guidance_problem`, `respond_to_trip_guidance`

### `trip_guidance_updates`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `current_place_name` | `text` | ja | — | — |
| `current_place_slug` | `text` | nein | — | — |
| `current_latitude` | `double precision` | nein | — | — |
| `current_longitude` | `double precision` | nein | — | — |
| `next_program_name` | `text` | ja | — | — |
| `departure_at` | `timestamp with time zone` | ja | — | — |
| `meeting_point` | `text` | ja | — | — |
| `meeting_latitude` | `double precision` | nein | — | — |
| `meeting_longitude` | `double precision` | nein | — | — |
| `relevant_gate` | `text` | nein | — | — |
| `distance_hint` | `text` | nein | — | — |
| `description` | `text` | nein | — | — |
| `acts` | `text` | nein | — | — |
| `published_by_profile_id` | `bigint` | nein | — | — |
| `published_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `closed_at` | `timestamp with time zone` | nein | — | — |

- Constraint `trip_guidance_closed_after_publication` `c · CHECK (((closed_at IS NULL) OR (closed_at >= published_at)))`
- Constraint `trip_guidance_current_coordinates_complete` `c · CHECK (((current_latitude IS NULL) = (current_longitude IS NULL)))`
- Constraint `trip_guidance_meeting_coordinates_complete` `c · CHECK (((meeting_latitude IS NULL) = (meeting_longitude IS NULL)))`
- Constraint `trip_guidance_updates_acts_check` `c · CHECK (((acts IS NULL) OR ((char_length(btrim(acts)) >= 1) AND (char_length(btrim(acts)) <= 1000))))`
- Constraint `trip_guidance_updates_current_latitude_check` `c · CHECK (((current_latitude IS NULL) OR ((current_latitude >= ('-90'::integer)::double precision) AND (current_latitude <= (90)::double precision))))`
- Constraint `trip_guidance_updates_current_longitude_check` `c · CHECK (((current_longitude IS NULL) OR ((current_longitude >= ('-180'::integer)::double precision) AND (current_longitude <= (180)::double precision))))`
- Constraint `trip_guidance_updates_current_place_name_check` `c · CHECK (((char_length(btrim(current_place_name)) >= 2) AND (char_length(btrim(current_place_name)) <= 120)))`
- Constraint `trip_guidance_updates_current_place_slug_check` `c · CHECK (((current_place_slug IS NULL) OR (current_place_slug ~ '^[a-z0-9][a-z0-9-]{1,99}$'::text)))`
- Constraint `trip_guidance_updates_description_check` `c · CHECK (((description IS NULL) OR ((char_length(btrim(description)) >= 1) AND (char_length(btrim(description)) <= 1000))))`
- Constraint `trip_guidance_updates_distance_hint_check` `c · CHECK (((distance_hint IS NULL) OR ((char_length(btrim(distance_hint)) >= 1) AND (char_length(btrim(distance_hint)) <= 80))))`
- Constraint `trip_guidance_updates_id_trip_id_key` `u · UNIQUE (id, trip_id)`
- Constraint `trip_guidance_updates_meeting_latitude_check` `c · CHECK (((meeting_latitude IS NULL) OR ((meeting_latitude >= ('-90'::integer)::double precision) AND (meeting_latitude <= (90)::double precision))))`
- Constraint `trip_guidance_updates_meeting_longitude_check` `c · CHECK (((meeting_longitude IS NULL) OR ((meeting_longitude >= ('-180'::integer)::double precision) AND (meeting_longitude <= (180)::double precision))))`
- Constraint `trip_guidance_updates_meeting_point_check` `c · CHECK (((char_length(btrim(meeting_point)) >= 2) AND (char_length(btrim(meeting_point)) <= 160)))`
- Constraint `trip_guidance_updates_next_program_name_check` `c · CHECK (((char_length(btrim(next_program_name)) >= 2) AND (char_length(btrim(next_program_name)) <= 120)))`
- Constraint `trip_guidance_updates_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_guidance_updates_published_by_profile_id_fkey` `f · FOREIGN KEY (published_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_guidance_updates_relevant_gate_check` `c · CHECK (((relevant_gate IS NULL) OR ((char_length(btrim(relevant_gate)) >= 1) AND (char_length(btrim(relevant_gate)) <= 80))))`
- Constraint `trip_guidance_updates_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Index `trip_guidance_history_idx` `CREATE INDEX trip_guidance_history_idx ON public.trip_guidance_updates USING btree (trip_id, published_at DESC)`
- Index `trip_guidance_one_open_per_trip_idx` `CREATE UNIQUE INDEX trip_guidance_one_open_per_trip_idx ON public.trip_guidance_updates USING btree (trip_id) WHERE (closed_at IS NULL)`
- Index `trip_guidance_updates_id_trip_id_key` `CREATE UNIQUE INDEX trip_guidance_updates_id_trip_id_key ON public.trip_guidance_updates USING btree (id, trip_id)`
- Index `trip_guidance_updates_pkey` `CREATE UNIQUE INDEX trip_guidance_updates_pkey ON public.trip_guidance_updates USING btree (id)`
- RLS `Trip members and admins can read guidance` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_member(trip_guidance_updates.trip_id) AS is_trip_member))`
- Trigger `set_trip_guidance_updates_updated_at` `O · CREATE TRIGGER set_trip_guidance_updates_updated_at BEFORE UPDATE ON public.trip_guidance_updates FOR EACH ROW EXECUTE FUNCTION set_trip_guidance_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_acknowledge_trip_guidance_problem`, `admin_publish_trip_guidance`, `admin_update_trip_guidance`, `respond_to_trip_guidance`

### `trip_navigation_destinations`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | nein | — | — |
| `name` | `text` | ja | — | — |
| `details` | `text` | nein | — | — |
| `latitude` | `double precision` | ja | — | — |
| `longitude` | `double precision` | ja | — | — |
| `sort_order` | `integer` | ja | `0` | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `archived_at` | `timestamp with time zone` | nein | — | — |

- Constraint `trip_navigation_destinations_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_navigation_destinations_details_check` `c · CHECK (((details IS NULL) OR ((char_length(btrim(details)) >= 1) AND (char_length(btrim(details)) <= 500))))`
- Constraint `trip_navigation_destinations_latitude_check` `c · CHECK (((latitude >= ('-90'::integer)::double precision) AND (latitude <= (90)::double precision)))`
- Constraint `trip_navigation_destinations_longitude_check` `c · CHECK (((longitude >= ('-180'::integer)::double precision) AND (longitude <= (180)::double precision)))`
- Constraint `trip_navigation_destinations_name_check` `c · CHECK (((char_length(btrim(name)) >= 2) AND (char_length(btrim(name)) <= 120)))`
- Constraint `trip_navigation_destinations_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_navigation_destinations_sort_order_check` `c · CHECK ((sort_order >= 0))`
- Constraint `trip_navigation_destinations_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE SET NULL`
- Index `trip_navigation_destinations_active_idx` `CREATE INDEX trip_navigation_destinations_active_idx ON public.trip_navigation_destinations USING btree (sort_order, id) WHERE (archived_at IS NULL)`
- Index `trip_navigation_destinations_pkey` `CREATE UNIQUE INDEX trip_navigation_destinations_pkey ON public.trip_navigation_destinations USING btree (id)`
- RLS `Authenticated users can read active navigation destinations` `PERMISSIVE · ['authenticated'] · SELECT · (archived_at IS NULL)`
- Trigger `bump_trip_navigation_revision` `O · CREATE TRIGGER bump_trip_navigation_revision AFTER INSERT OR DELETE OR UPDATE ON public.trip_navigation_destinations FOR EACH STATEMENT EXECUTE FUNCTION bump_trip_navigation_revision()`
- Trigger `set_trip_navigation_destinations_updated_at` `O · CREATE TRIGGER set_trip_navigation_destinations_updated_at BEFORE UPDATE ON public.trip_navigation_destinations FOR EACH ROW EXECUTE FUNCTION set_trip_guidance_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_archive_trip_navigation_destination`, `admin_upsert_trip_navigation_destination`

### `trip_navigation_state`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `smallint` | ja | `1` | — |
| `revision` | `bigint` | ja | `0` | — |

- Constraint `trip_navigation_state_id_check` `c · CHECK ((id = 1))`
- Constraint `trip_navigation_state_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_navigation_state_revision_check` `c · CHECK ((revision >= 0))`
- Index `trip_navigation_state_pkey` `CREATE UNIQUE INDEX trip_navigation_state_pkey ON public.trip_navigation_state USING btree (id)`
- RLS `Authenticated users can read navigation revision` `PERMISSIVE · ['authenticated'] · SELECT · (id = 1)`
- SQL-Funktionen mit direktem Bezug `bump_trip_navigation_revision`

### `trip_participants`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `trip_id` | `bigint` | ja | — | — |
| `bus_id` | `bigint` | nein | — | — |
| `profile_id` | `bigint` | nein | — | — |
| `participant_code` | `text` | ja | — | — |
| `display_name` | `text` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `updated_at` | `timestamp with time zone` | ja | `now()` | — |
| `assignment_family_id` | `bigint` | nein | — | — |
| `is_on_bus` | `boolean` | nein | — | — |

- Constraint `trip_participants_assignment_family_id_fkey` `f · FOREIGN KEY (assignment_family_id) REFERENCES account_families(id) ON DELETE SET NULL`
- Constraint `trip_participants_bus_matches_trip` `f · FOREIGN KEY (bus_id, trip_id) REFERENCES trip_buses(id, trip_id) ON DELETE SET NULL (bus_id)`
- Constraint `trip_participants_display_name_check` `c · CHECK (((char_length(btrim(display_name)) >= 2) AND (char_length(btrim(display_name)) <= 80)))`
- Constraint `trip_participants_id_trip_id_key` `u · UNIQUE (id, trip_id)`
- Constraint `trip_participants_participant_code_check` `c · CHECK ((participant_code ~ '^[A-Z0-9][A-Z0-9_-]{1,19}$'::text))`
- Constraint `trip_participants_pkey` `p · PRIMARY KEY (id)`
- Constraint `trip_participants_profile_id_fkey` `f · FOREIGN KEY (profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trip_participants_trip_id_fkey` `f · FOREIGN KEY (trip_id) REFERENCES trips(id) ON DELETE CASCADE`
- Constraint `trip_participants_trip_id_participant_code_key` `u · UNIQUE (trip_id, participant_code)`
- Index `trip_participants_assignment_family_idx` `CREATE INDEX trip_participants_assignment_family_idx ON public.trip_participants USING btree (trip_id, assignment_family_id, bus_id) WHERE (assignment_family_id IS NOT NULL)`
- Index `trip_participants_bus_idx` `CREATE INDEX trip_participants_bus_idx ON public.trip_participants USING btree (bus_id, participant_code) WHERE (bus_id IS NOT NULL)`
- Index `trip_participants_id_trip_id_key` `CREATE UNIQUE INDEX trip_participants_id_trip_id_key ON public.trip_participants USING btree (id, trip_id)`
- Index `trip_participants_pkey` `CREATE UNIQUE INDEX trip_participants_pkey ON public.trip_participants USING btree (id)`
- Index `trip_participants_profile_idx` `CREATE INDEX trip_participants_profile_idx ON public.trip_participants USING btree (profile_id, trip_id) WHERE (profile_id IS NOT NULL)`
- Index `trip_participants_trip_id_participant_code_key` `CREATE UNIQUE INDEX trip_participants_trip_id_participant_code_key ON public.trip_participants USING btree (trip_id, participant_code)`
- RLS `Users can read linked participants and admins can read all` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR (profile_id = ( SELECT profiles.id    FROM profiles profiles   WHERE (profiles.user_id = ( SELECT auth.uid() AS uid)))))`
- Trigger `reset_presence_on_bus_change` `O · CREATE TRIGGER reset_presence_on_bus_change BEFORE UPDATE OF bus_id ON public.trip_participants FOR EACH ROW EXECUTE FUNCTION reset_presence_on_bus_change()`
- Trigger `set_trip_participants_updated_at` `O · CREATE TRIGGER set_trip_participants_updated_at BEFORE UPDATE ON public.trip_participants FOR EACH ROW EXECUTE FUNCTION set_bus_management_updated_at()`
- SQL-Funktionen mit direktem Bezug `admin_assign_trip_family`, `admin_assign_trip_group`, `admin_assign_trip_person`, `admin_copy_trip_bus_setup`, `admin_create_trip_bus_with_leader`, `admin_escalate_bus_boarding_participant`, `admin_request_trip_group_location`, `admin_set_bus_boarding_status`, `admin_set_trip_bus_leader`, `admin_trip_bus_roster`, `admin_upsert_trip_group`, `admin_upsert_trip_participant`, `claim_due_general_alarm_notifications`, `ensure_trip_profile_bus_assignment`, `get_trip_group_member_summaries`, `is_trip_group_leader`, `is_trip_group_member`, `is_trip_member`, `move_trip_profile_to_bus`, `respond_to_bus_boarding`, `respond_to_trip_group_location`, `respond_to_trip_guidance`, `set_trip_bus_presence`

### `trips`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `name` | `text` | ja | — | — |
| `created_by_profile_id` | `bigint` | nein | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `archived_at` | `timestamp with time zone` | nein | — | — |
| `bus_setup_deleted_at` | `timestamp with time zone` | nein | — | — |
| `bus_selection_started_at` | `timestamp with time zone` | nein | — | — |

- Constraint `trips_archived_after_creation` `c · CHECK (((archived_at IS NULL) OR (archived_at >= created_at)))`
- Constraint `trips_created_by_profile_id_fkey` `f · FOREIGN KEY (created_by_profile_id) REFERENCES profiles(id) ON DELETE SET NULL`
- Constraint `trips_name_check` `c · CHECK (((char_length(btrim(name)) >= 3) AND (char_length(btrim(name)) <= 120)))`
- Constraint `trips_pkey` `p · PRIMARY KEY (id)`
- Index `trips_one_active_idx` `CREATE UNIQUE INDEX trips_one_active_idx ON public.trips USING btree (((archived_at IS NULL))) WHERE (archived_at IS NULL)`
- Index `trips_pkey` `CREATE UNIQUE INDEX trips_pkey ON public.trips USING btree (id)`
- RLS `Signed-in accounts can read the active trip` `PERMISSIVE · ['authenticated'] · SELECT · (archived_at IS NULL)`
- RLS `Trip members and admins can read trips` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ( SELECT is_trip_member(trips.id) AS is_trip_member))`
- Trigger `prepare_bus_selection_notification` `O · CREATE TRIGGER prepare_bus_selection_notification AFTER UPDATE OF bus_selection_started_at ON public.trips FOR EACH ROW EXECUTE FUNCTION prepare_bus_selection_notification()`
- SQL-Funktionen mit direktem Bezug `admin_archive_trip`, `admin_assign_trip_family`, `admin_assign_trip_group`, `admin_assign_trip_person`, `admin_copy_trip_bus_setup`, `admin_create_trip`, `admin_create_trip_bus`, `admin_create_trip_bus_with_leader`, `admin_delete_trip_bus_setup`, `admin_delete_trip_group`, `admin_publish_trip_guidance`, `admin_remove_trip_bus_leader`, `admin_request_trip_group_location`, `admin_set_trip_bus_leader`, `admin_start_bus_boarding`, `admin_start_trip_bus_selection`, `admin_trip_bus_roster`, `admin_update_trip_guidance`, `admin_upsert_trip_group`, `admin_upsert_trip_participant`, `claim_bus_selection_notifications`, `get_trip_group_member_summaries`, `is_trip_group_leader`, `is_trip_group_member`, `move_trip_profile_to_bus`, `respond_to_trip_group_location`, `select_trip_bus`, `set_trip_bus_presence`

### `wake_up_call_recipients`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `call_id` | `bigint` | ja | — | — |
| `user_id` | `uuid` | ja | — | — |
| `acknowledged_at` | `timestamp with time zone` | nein | — | — |

- Constraint `wake_up_call_recipients_call_id_fkey` `f · FOREIGN KEY (call_id) REFERENCES wake_up_calls(id) ON DELETE CASCADE`
- Constraint `wake_up_call_recipients_pkey` `p · PRIMARY KEY (call_id, user_id)`
- Constraint `wake_up_call_recipients_user_id_fkey` `f · FOREIGN KEY (user_id) REFERENCES profiles(user_id) ON DELETE CASCADE`
- Index `wake_up_call_recipients_pkey` `CREATE UNIQUE INDEX wake_up_call_recipients_pkey ON public.wake_up_call_recipients USING btree (call_id, user_id)`
- Index `wake_up_call_recipients_user_idx` `CREATE INDEX wake_up_call_recipients_user_idx ON public.wake_up_call_recipients USING btree (user_id)`
- RLS `wake_up_call_recipients_read` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR (user_id = ( SELECT auth.uid() AS uid)))`
- SQL-Funktionen mit direktem Bezug `acknowledge_wake_up_call`, `admin_start_wake_up_call`, `claim_due_wake_up_notifications`

### `wake_up_calls`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=Dxtm/postgres, authenticated=r/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `message` | `text` | ja | — | — |
| `created_at` | `timestamp with time zone` | ja | `now()` | — |
| `closed_at` | `timestamp with time zone` | nein | — | — |
| `created_by_user_id` | `uuid` | nein | — | — |
| `scheduled_for` | `timestamp with time zone` | ja | `now()` | — |
| `activated_at` | `timestamp with time zone` | nein | — | — |

- Constraint `wake_up_calls_created_by_user_id_fkey` `f · FOREIGN KEY (created_by_user_id) REFERENCES profiles(user_id) ON DELETE SET NULL`
- Constraint `wake_up_calls_message_check` `c · CHECK (((char_length(btrim(message)) >= 1) AND (char_length(btrim(message)) <= 500)))`
- Constraint `wake_up_calls_pkey` `p · PRIMARY KEY (id)`
- Index `wake_up_calls_due_idx` `CREATE INDEX wake_up_calls_due_idx ON public.wake_up_calls USING btree (scheduled_for) WHERE ((closed_at IS NULL) AND (activated_at IS NULL))`
- Index `wake_up_calls_pkey` `CREATE UNIQUE INDEX wake_up_calls_pkey ON public.wake_up_calls USING btree (id)`
- RLS `wake_up_calls_read` `PERMISSIVE · ['authenticated'] · SELECT · (( SELECT is_admin() AS is_admin) OR ((activated_at IS NOT NULL) AND (scheduled_for <= now()) AND (EXISTS ( SELECT 1    FROM wake_up_call_recipients   WHERE ((wake_up_call_recipients.call_id = wake_up_calls.id) AND (wake_up_call_recipients.user_id = ( SELECT auth.uid() AS uid)))))))`
- SQL-Funktionen mit direktem Bezug `acknowledge_wake_up_call`, `admin_close_wake_up_call`, `admin_schedule_wake_up_call`, `admin_start_wake_up_call`, `claim_due_wake_up_notifications`

### `wake_up_notification_attempts`

Typ `r`, RLS `True`, FORCE RLS `False`, Replica Identity `d`. Lokale ACL `postgres=arwdDxtm/postgres, service_role=rwDxtm/postgres`.

| Spalte | Typ | Pflicht | Default / Identität | Spalten-Grants |
|---|---|---|---|---|
| `id` | `bigint` | ja | `a` | — |
| `call_id` | `bigint` | ja | — | — |
| `device_id` | `bigint` | ja | — | — |
| `accepted` | `boolean` | nein | — | — |
| `completed_at` | `timestamp with time zone` | nein | — | — |
| `error_code` | `text` | nein | — | — |
| `expo_http_status` | `smallint` | nein | — | — |
| `expo_ticket_id` | `uuid` | nein | — | — |

- Constraint `wake_up_notification_attempts_call_id_device_id_key` `u · UNIQUE (call_id, device_id)`
- Constraint `wake_up_notification_attempts_call_id_fkey` `f · FOREIGN KEY (call_id) REFERENCES wake_up_calls(id) ON DELETE CASCADE`
- Constraint `wake_up_notification_attempts_device_id_fkey` `f · FOREIGN KEY (device_id) REFERENCES push_notification_devices(id) ON DELETE CASCADE`
- Constraint `wake_up_notification_attempts_error_code_check` `c · CHECK (((error_code IS NULL) OR (error_code ~ '^[A-Za-z][A-Za-z0-9_]{0,79}$'::text)))`
- Constraint `wake_up_notification_attempts_expo_http_status_check` `c · CHECK (((expo_http_status IS NULL) OR ((expo_http_status >= 100) AND (expo_http_status <= 599))))`
- Constraint `wake_up_notification_attempts_pkey` `p · PRIMARY KEY (id)`
- Index `wake_up_notification_attempts_call_id_device_id_key` `CREATE UNIQUE INDEX wake_up_notification_attempts_call_id_device_id_key ON public.wake_up_notification_attempts USING btree (call_id, device_id)`
- Index `wake_up_notification_attempts_pkey` `CREATE UNIQUE INDEX wake_up_notification_attempts_pkey ON public.wake_up_notification_attempts USING btree (id)`
- SQL-Funktionen mit direktem Bezug `claim_due_wake_up_notifications`

## Enums

- `app_role` `admin`, `medical_staff`, `organization_team`, `scholar`, `user`
- `bus_boarding_status` `boarded`, `on_way`, `problem`, `read`
- `member_type` `brother`, `sister`
- `trip_group_location_status` `declined`, `pending`, `shared`
- `trip_guidance_status` `almost_there`, `at_meeting_point`, `lost`, `medical_help`, `on_way`, `problem`

## App-Trigger auf verwalteten Tabellen

- `CREATE TRIGGER create_profile_after_auth_signup AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION handle_new_auth_user()`
- `CREATE TRIGGER enforce_registration_enabled BEFORE INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION enforce_registration_enabled()`
- `CREATE TRIGGER protect_auth_user_account_deletion BEFORE DELETE ON auth.users FOR EACH ROW EXECUTE FUNCTION protect_account_deletion()`

## Realtime und Storage

Lokal 31 und remote 32 Tabellen in `supabase_realtime`. Remote zusätzlich `daily_program_items`. In beiden Umgebungen sind historische Tabellen enthalten. Veröffentlichung allein erzeugt noch keine abrechenbare Nachricht je Client.

Remote `anonymous_questions`, `bus_boarding_escalations`, `bus_boarding_responses`, `bus_boardings`, `daily_program_items`, `daily_programs`, `emergency_duty_notifications`, `emergency_request_recipients`, `emergency_requests`, `emergency_team_duties`, `group_check_responses`, `group_checks`, `lock_app`, `organization_group_location_requests`, `organization_group_members`, `organization_groups`, `profiles`, `question_rounds`, `registration_settings`, `screen_capture_settings`, `trip_buses`, `trip_group_location_requests`, `trip_group_members`, `trip_groups`, `trip_guidance_responses`, `trip_guidance_updates`, `trip_navigation_destinations`, `trip_navigation_state`, `trip_participants`, `trips`, `wake_up_call_recipients`, `wake_up_calls`.

Keine App-Storage-Aufrufe, Storage-Policies oder Buckets im geprüften Stand. `religious_content_imports` sind PostgreSQL-Zeilen. App-Policies und verwaltete SQL-Objekte sind im Schemaabzug einsehbar.

## Funktionen und effektive Freigaben

Lokale Funktionssignaturen und rohe PostgreSQL-ACL. Bei leerer ACL gelten Default-Rechte. Funktionen können trotz EXECUTE eine fachliche Autorisierung erzwingen. Vollständige Körper und Sequenz-/Schema-Grants stehen im Schemaabzug. Beim Remote-Abgleich haben alle SECURITY-DEFINER-Funktionen einen expliziten Suchpfad. Bei `anon` ausführbar sind `get_registration_enabled` und die Triggerfunktion `handle_new_auth_user`. Letztere kann nur im Triggerkontext laufen und braucht keinen Client-Grant.

| Signatur | Modus / Einstellung | Lokale ACL | Beziehungen zu App-Tabellen / Aufrufer |
|---|---|---|---|
| `acknowledge_wake_up_call(p_call_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `wake_up_call_recipients`, `wake_up_calls` · [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx) |
| `admin_acknowledge_trip_guidance_problem(p_response_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_guidance_responses`, `trip_guidance_updates` |
| `admin_archive_trip(p_trip_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_archive_trip_navigation_destination(p_destination_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_navigation_destinations` · [features/trip-guidance/AdminMeetingPointPanel.tsx](../src/features/trip-guidance/AdminMeetingPointPanel.tsx) |
| `admin_assign_trip_family(p_trip_id bigint, p_bus_id bigint, p_family_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families`, `bus_boardings`, `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `organization_group_members`, `organization_groups`, `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_assign_trip_group(p_trip_id bigint, p_bus_id bigint, p_group_id bigint, p_leader_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `organization_group_members`, `organization_groups`, `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_assign_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `profiles`, `trip_buses`, `trip_participants`, `trips` |
| `admin_close_bus_boarding(p_boarding_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings` |
| `admin_close_wake_up_call(p_call_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `wake_up_calls` · [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx) |
| `admin_copy_trip_bus_setup(p_source_trip_id bigint, p_name text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_create_shrine(p_entry jsonb)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `shrine_places` · [features/places/place-catalog.ts](../src/features/places/place-catalog.ts) |
| `admin_create_trip(p_name text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_create_trip_bus(p_trip_id bigint, p_name text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_buses`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_create_trip_bus_with_leader(p_trip_id bigint, p_name text, p_leader_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_delete_account_family(p_family_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families` · [features/account-families/AdminAccountFamilyPanel.tsx](../src/features/account-families/AdminAccountFamilyPanel.tsx) |
| `admin_delete_emergency_request(p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_requests` · [features/emergency/EmergencyRequestActions.tsx](../src/features/emergency/EmergencyRequestActions.tsx) |
| `admin_delete_organization_group(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `organization_groups` · [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `admin_delete_trip_bus_setup(p_trip_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_delete_trip_group(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_groups`, `trips` |
| `admin_delete_user(p_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | — · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_escalate_bus_boarding_participant(p_boarding_id bigint, p_participant_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boarding_escalations`, `bus_boarding_responses`, `bus_boardings`, `profiles`, `trip_participants` |
| `admin_get_emergency_send_restriction(p_user_id uuid, p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_send_restrictions` · [features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx) |
| `admin_group_check_results(p_check_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `group_check_responses`, `group_checks`, `profiles` · [features/group-check/AdminGroupCheckPanel.tsx](../src/features/group-check/AdminGroupCheckPanel.tsx) |
| `admin_list_account_families()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families` · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_list_push_messages()` | DEFINER / `search_path=public` | `authenticated=X/postgres`, `postgres=X/postgres` | `admin_push_messages`, `admin_push_notification_attempts` · [features/admin/AdminPushHistory.tsx](../src/features/admin/AdminPushHistory.tsx) |
| `admin_list_users()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families`, `emergency_team_duties`, `profiles` · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_move_trip_person(p_trip_id bigint, p_bus_id bigint, p_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_prepare_push_message(p_title text, p_body text)` | DEFINER / `search_path=public` | `authenticated=X/postgres`, `postgres=X/postgres` | `admin_push_messages`, `profiles` · [features/admin/AdminPushPanel.tsx](../src/features/admin/AdminPushPanel.tsx) |
| `admin_prepare_push_message(p_title text, p_body text, p_audience text)` | DEFINER / `search_path=public` | `authenticated=X/postgres`, `postgres=X/postgres` | `admin_push_messages`, `profiles` · [features/admin/AdminPushPanel.tsx](../src/features/admin/AdminPushPanel.tsx) |
| `admin_publish_trip_guidance(p_trip_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_guidance_updates`, `trips` |
| `admin_remove_trip_bus_leader(p_bus_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `trip_buses`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_request_organization_group_location(p_group_id bigint, p_leader_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `organization_group_location_requests`, `organization_group_members` · [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `admin_request_trip_group_location(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_group_location_requests`, `trip_groups`, `trip_participants`, `trips` |
| `admin_restrict_emergency_sender(p_duration_hours integer, p_reason text, p_user_id uuid, p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_send_restrictions`, `profiles` · [features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx) |
| `admin_revoke_emergency_send_restriction(p_restriction_id bigint, p_user_id uuid, p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_send_restrictions`, `profiles` · [features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx) |
| `admin_save_organization_group(p_name text, p_leader_user_ids uuid[], p_member_user_ids uuid[], p_family_ids bigint[], p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families`, `organization_group_members`, `organization_groups`, `profiles` · [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `admin_save_reader_content(p_content jsonb, p_paragraphs jsonb, p_raw_text text, p_raw_german text, p_expected_updated_at timestamp with time zone)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `religious_content_imports`, `religious_contents` · [features/content-import/reader-content-admin.ts](../src/features/content-import/reader-content-admin.ts) |
| `admin_schedule_daily_program_item_push(p_item_id bigint, p_scheduled_at timestamp with time zone, p_send_now boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `daily_program_items`, `daily_programs` · [features/daily-program/AdminDailyProgramPushEditor.tsx](../src/features/daily-program/AdminDailyProgramPushEditor.tsx) |
| `admin_schedule_daily_program_push(p_program_id bigint, p_scheduled_at timestamp with time zone)` | DEFINER / `search_path=""` | `postgres=X/postgres` | `daily_programs` |
| `admin_schedule_wake_up_call(p_message text, p_scheduled_for timestamp with time zone, p_call_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `wake_up_calls` · [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx) |
| `admin_set_bus_boarding_status(p_boarding_id bigint, p_participant_id bigint, p_status bus_boarding_status)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boarding_responses`, `bus_boardings`, `profiles`, `trip_participants` |
| `admin_set_registration_enabled(p_enabled boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `registration_settings` · [features/admin/AdminRegistrationPanel.tsx](../src/features/admin/AdminRegistrationPanel.tsx) |
| `admin_set_screen_capture_allowed(p_allowed boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `screen_capture_settings` · [features/admin/AdminScreenCapturePanel.tsx](../src/features/admin/AdminScreenCapturePanel.tsx) |
| `admin_set_trip_bus_leader(p_bus_id bigint, p_leader_user_id uuid)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boardings`, `profiles`, `trip_buses`, `trip_participants`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_set_user_battery_empty(p_user_id uuid, p_is_battery_empty boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles` · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_set_user_role(p_user_id uuid, p_role app_role)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `role_assignment_audit` · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_set_user_sick(p_user_id uuid, p_is_sick boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles` · [features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx) |
| `admin_start_bus_boarding(p_trip_id bigint, p_title text, p_departure_at timestamp with time zone)` | DEFINER / `search_path=""` | `postgres=X/postgres` | `bus_boardings`, `profiles`, `trips` |
| `admin_start_trip_bus_selection(p_trip_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_buses`, `trips` · [features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx) |
| `admin_start_wake_up_call(p_message text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `wake_up_call_recipients`, `wake_up_calls` · [features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx) |
| `admin_trip_bus_roster(p_trip_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_participants`, `trips` · [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx) |
| `admin_update_trip_guidance(p_guidance_id bigint, p_current_place_name text, p_current_place_slug text, p_current_latitude double precision, p_current_longitude double precision, p_next_program_name text, p_departure_at timestamp with time zone, p_meeting_point text, p_meeting_latitude double precision, p_meeting_longitude double precision, p_relevant_gate text, p_distance_hint text, p_description text, p_acts text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_guidance_updates`, `trips` |
| `admin_upsert_account_family(p_name text, p_member_user_ids uuid[], p_family_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families`, `profiles` · [features/account-families/AdminAccountFamilyPanel.tsx](../src/features/account-families/AdminAccountFamilyPanel.tsx) |
| `admin_upsert_daily_programs(p_programs jsonb)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `daily_programs`, `profiles` · [features/daily-program/AdminDailyProgramPanel.tsx](../src/features/daily-program/AdminDailyProgramPanel.tsx) |
| `admin_upsert_trip_group(p_trip_id bigint, p_name text, p_leader_participant_id bigint, p_member_participant_ids bigint[], p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_group_location_requests`, `trip_group_members`, `trip_groups`, `trip_participants`, `trips` |
| `admin_upsert_trip_navigation_destination(p_trip_id bigint, p_name text, p_latitude double precision, p_longitude double precision, p_details text, p_destination_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_navigation_destinations` · [features/trip-guidance/AdminMeetingPointPanel.tsx](../src/features/trip-guidance/AdminMeetingPointPanel.tsx) |
| `admin_upsert_trip_participant(p_trip_id bigint, p_participant_code text, p_display_name text, p_user_id uuid, p_bus_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_buses`, `trip_participants`, `trips` |
| `bump_reader_catalog_version()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `reader_catalog_version` |
| `bump_trip_navigation_revision()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `trip_navigation_state` |
| `can_delete_account(p_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `profiles` · [functions/delete-account/index.ts](../supabase/functions/delete-account/index.ts) |
| `can_dispatch_general_alarm(p_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `profiles` · [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts), [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts), [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts), [functions/dispatch-wake-up-call/index.ts](../supabase/functions/dispatch-wake-up-call/index.ts) |
| `can_manage_question_rounds()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles` |
| `capture_registration_birth_date()` | DEFINER / `search_path=""` | `postgres=X/postgres` | — |
| `capture_registration_family_members()` | DEFINER / `search_path=""` | `postgres=X/postgres` | — |
| `claim_admin_push_notifications(p_message_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=public` | `postgres=X/postgres`, `service_role=X/postgres` | `admin_push_messages`, `admin_push_notification_attempts`, `profiles`, `push_notification_devices` · [functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts) |
| `claim_bus_selection_notifications(p_trip_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `bus_selection_push_attempts`, `profiles`, `push_notification_devices`, `trip_buses`, `trips` · [functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts) |
| `claim_due_daily_program_notifications()` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `daily_program_items`, `daily_program_push_attempts`, `daily_program_push_jobs`, `daily_programs`, `push_notification_devices` · [functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts) |
| `claim_due_general_alarm_notifications()` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `bus_boarding_responses`, `bus_boardings`, `general_alarm_notification_attempts`, `push_notification_devices`, `trip_participants` · [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `claim_due_wake_up_notifications(p_call_id bigint)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `profiles`, `push_notification_devices`, `wake_up_call_recipients`, `wake_up_calls`, `wake_up_notification_attempts` · [functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts) |
| `claim_emergency_duty_notification_attempts(p_notification_id bigint, p_assigner_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `emergency_duty_notification_attempts`, `emergency_duty_notifications`, `profiles`, `push_notification_devices` · [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts) |
| `claim_emergency_notification_attempts(p_request_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `emergency_notification_attempts`, `emergency_request_recipients`, `emergency_requests`, `profiles`, `push_notification_devices` · [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts) |
| `claim_group_check_notifications(p_check_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `group_check_push_attempts`, `group_check_responses`, `group_checks`, `profiles`, `push_notification_devices` · [functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts) |
| `claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `group_location_push_attempts`, `organization_group_location_requests`, `organization_group_members`, `profiles`, `push_notification_devices` · [functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts) |
| `claim_question_round_notifications(p_round_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `profiles`, `push_notification_devices`, `question_round_push_attempts`, `question_rounds` · [functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts) |
| `claim_wake_up_notifications(p_call_id bigint, p_requester_user_id uuid)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `profiles` |
| `clear_emergency_duty_after_role_change()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `emergency_team_duties` |
| `clear_reader_layout_on_body_change()` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `close_group_check(p_check_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `group_checks` · [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx) |
| `close_question_round(p_round_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `question_rounds`, `question_submission_limits` · [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx) |
| `complete_emergency_duty_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `emergency_duty_notification_attempts` · [functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts) |
| `complete_emergency_notification_attempt(p_attempt_id bigint, p_accepted boolean, p_error_code text)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `emergency_notification_attempts` · [functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts) |
| `complete_emergency_request(p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_requests`, `profiles` · [features/emergency/EmergencyRequestActions.tsx](../src/features/emergency/EmergencyRequestActions.tsx) |
| `complete_general_alarm_notification_attempts(p_attempt_ids bigint[], p_accepted boolean, p_error_code text)` | DEFINER / `search_path=""` | `postgres=X/postgres`, `service_role=X/postgres` | `general_alarm_notification_attempts` · [functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts) |
| `enforce_emergency_send_restriction()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `emergency_send_restrictions`, `profiles` |
| `enforce_registration_enabled()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `registration_settings` |
| `ensure_trip_profile_bus_assignment(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint, p_assignment_family_id bigint)` | INVOKER / `search_path=""` | `postgres=X/postgres` | `profiles`, `trip_participants` |
| `get_my_emergency_send_restriction()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_send_restrictions`, `profiles` · [features/emergency/use-emergency-send-restriction.ts](../src/features/emergency/use-emergency-send-restriction.ts) |
| `get_organization_group_members()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `account_families`, `organization_group_members`, `profiles` · [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `get_registration_enabled()` | DEFINER / `search_path=""` | `anon=X/postgres`, `authenticated=X/postgres`, `postgres=X/postgres` | `registration_settings` · [features/auth/use-registration-availability.ts](../src/features/auth/use-registration-availability.ts) |
| `get_trip_group_member_summaries()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `trip_group_members`, `trip_groups`, `trip_participants`, `trips` |
| `handle_new_auth_user()` | DEFINER / `search_path=""` | — | `profiles` |
| `is_admin()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles` |
| `is_organization_group_member(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `organization_group_members` |
| `is_trip_group_leader(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_groups`, `trip_participants`, `trips` |
| `is_trip_group_member(p_group_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_group_members`, `trip_groups`, `trip_participants`, `trips` |
| `is_trip_member(p_trip_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_participants` |
| `list_emergency_dashboard()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_requests`, `profiles` · [app/emergency-dashboard.tsx](../src/app/emergency-dashboard.tsx) |
| `list_my_emergency_duty_notifications()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_duty_notifications`, `emergency_team_duties`, `profiles` |
| `list_my_emergency_messages()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_request_recipients`, `emergency_requests`, `profiles` · [app/emergency.tsx](../src/app/emergency.tsx) |
| `mark_emergency_duty_notification_read(p_notification_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_duty_notifications`, `profiles` |
| `mark_emergency_request_read(p_request_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_request_recipients`, `profiles` · [app/emergency.tsx](../src/app/emergency.tsx) |
| `move_trip_profile_to_bus(p_trip_id bigint, p_bus_id bigint, p_profile_id bigint)` | INVOKER / `search_path=""` | `postgres=X/postgres` | `bus_boardings`, `trip_buses`, `trip_participants`, `trips` |
| `open_question_round()` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices`, `question_round_push_attempts`, `question_rounds` · [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx) |
| `open_question_round(p_audience text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices`, `question_round_push_attempts`, `question_rounds` · [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx) |
| `open_question_round(p_target_member_type member_type)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices`, `question_round_push_attempts`, `question_rounds` · [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx) |
| `parse_registration_birth_date(p_value jsonb)` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `prepare_bus_selection_notification()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `bus_selection_notifications`, `bus_selection_push_attempts`, `push_notification_devices` |
| `prepare_group_check_notification()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `group_check_push_attempts`, `push_notification_devices` |
| `prepare_group_location_notification()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `group_location_push_attempts`, `profiles`, `push_notification_devices` |
| `protect_account_deletion()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `profiles`, `role_assignment_audit` |
| `queue_daily_program_item_push()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `daily_program_push_jobs` |
| `reader_body_from_blocks(blocks jsonb)` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices` · [features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts) |
| `register_push_notification_device(p_expo_push_token text, p_platform text, p_locale text, p_wake_up_channel_id text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices` · [features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts) |
| `remove_profile_active_emergencies()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `emergency_requests` |
| `require_emergency_location_label()` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `reset_presence_on_bus_change()` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `resolve_emergency_restriction_profile(p_user_id uuid, p_request_id bigint)` | DEFINER / `search_path=""` | `postgres=X/postgres` | `emergency_requests`, `profiles` |
| `respond_to_bus_boarding(p_boarding_id bigint, p_participant_id bigint, p_status bus_boarding_status)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `bus_boarding_responses`, `bus_boardings`, `profiles`, `trip_participants` |
| `respond_to_group_check(p_check_id bigint, p_answer boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `group_check_responses`, `group_checks`, `profiles` · [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx) |
| `respond_to_organization_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `organization_group_location_requests`, `organization_group_members` · [features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx) |
| `respond_to_trip_group_location(p_request_id bigint, p_share boolean, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_group_location_requests`, `trip_groups`, `trip_participants`, `trips` |
| `respond_to_trip_guidance(p_guidance_id bigint, p_participant_id bigint, p_status trip_guidance_status)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_guidance_responses`, `trip_guidance_updates`, `trip_participants` |
| `select_trip_bus(p_trip_id bigint, p_bus_id bigint)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trips` · [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx) |
| `set_anonymous_question_checked(p_question_id bigint, p_is_checked boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `anonymous_questions` · [features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx) |
| `set_bus_management_updated_at()` | INVOKER / `search_path=""` | — | — |
| `set_group_check_response_updated_at()` | INVOKER / `search_path=""` | — | — |
| `set_profile_updated_at()` | INVOKER / `search_path=""` | — | — |
| `set_trip_bus_presence(p_trip_id bigint, p_bus_id bigint, p_is_on_bus boolean)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `trip_participants`, `trips` · [features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx) |
| `set_trip_guidance_updated_at()` | INVOKER / `search_path=""` | — | — |
| `start_group_check(p_question text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `group_checks`, `profiles` · [features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx) |
| `submit_anonymous_question(p_round_id bigint, p_question text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `anonymous_questions`, `profiles`, `question_rounds`, `question_submission_limits` · [features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx) |
| `submit_emergency_request(p_target_team text, p_message text, p_location_label text, p_latitude double precision, p_longitude double precision, p_accuracy_meters double precision)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `emergency_request_recipients`, `emergency_requests`, `profiles` · [app/emergency.tsx](../src/app/emergency.tsx) |
| `sync_daily_program_items()` | DEFINER / `search_path=""` | `postgres=X/postgres` | `daily_program_items` |
| `sync_profile_names()` | INVOKER / `search_path=""` | `postgres=X/postgres` | — |
| `unregister_push_notification_device(p_expo_push_token text)` | DEFINER / `search_path=""` | `authenticated=X/postgres`, `postgres=X/postgres` | `profiles`, `push_notification_devices` · [features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts) |
| `validate_daily_program_item_push_schedule()` | DEFINER / `search_path=""` | `postgres=X/postgres` | — |

## Verifizierung gegen Produktion

View, Enums und alle Policy-Definitionen sind im Prüfumfang gleich. Remote existieren 139 statt 138 Funktionen durch eine ältere Überladung von `admin_schedule_daily_program_item_push(bigint,timestamptz)`. Der Vergleich prüft Namen und Hashes der Katalogdefinitionen einschließlich ACL, sodass bereits eine andere Reihenfolge oder ein anderer Grantor einen Hash ändert. Lokal und remote sind daher trotz identischer Migrationsliste nicht austauschbar.

- Remote enthält `daily_program_items` in Realtime und hat einen kombinierten AFTER-Trigger für INSERT/UPDATE/DELETE. Lokal gibt es einen separaten BEFORE-DELETE-Trigger. Zwei Funktionskörper weichen ab. Das produktive Queueing lehnt `now()` bei Sofortversand ab. Der produktive Claim aktualisiert beim Versandstart nur das Item, während der lokale Claim auch den abonnierbaren Programm-Kopf aktualisiert. Siehe [Maßnahmenplan](SUPABASE_OPTIMIZATION_PLAN.md).
- Bei `profiles` unterscheidet sich der Spaltenkatalog. Remote enthält das historische physische `name` und ein gesondertes `display_name`; `age` ist nullable Text. `lock_app` zeigt ebenfalls Unterschiede im Spaltenkatalog.
- Wirksame Remote-SELECT/UPDATE/DELETE-Privilegien für `service_role` auf `profiles` und `push_notification_devices` sind vorhanden. Der frische lokale Zustand gewährt sie nicht. Die lokalen Tests und CI müssen diese Abweichung gezielt behandeln.
- Der Minutenjob ist Dashboard-/Betriebskonfiguration. Keine Migration erstellt ihn. Die Live-Definition wurde auf Zeitplan, Aktivstatus und Zielkategorie untersucht. Siehe [Hauptaudit](SUPABASE_PRODUCTION_AUDIT.md).

