# Shia Ziyarah Iraq Implementation Plan

This app is a production-ready mobile guide for Shia ziyarah in Iraq, built with Expo SDK 57, React Native, Expo Router, and TypeScript.

Religious-content rule: do not write unverified duas, ziyarat, Arabic text, transliteration, translation, hadith, devotional instructions, or religious claims. Use placeholders, source fields, and `needs_review` status until qualified review is complete.

## 14 November 2026: Auto-collapse imports and expose section removal

- Collapse the original text and dismiss the keyboard after creating/recreating a preview, adding an introduction/text/note, or automatically preparing the first preview on save/publication. Retain the original and manual expand/collapse controls; successful saves still reset to a fresh empty form.
- Expose the existing remove action directly beside each section's Edit button, with a danger style and trash icon. Keep it available when the section editor is closed, including for newly added empty sections. Preserve the existing index adjustment, busy state and protection against recreating deleted sections during saving.
- Update existing editor cases for auto-collapse, reopening, failed-save retries and removing all three insertable section kinds. No schema, package or native configuration changes. Validation: 57 targeted tests in three existing suites, TypeScript and diff checks pass. Lint retains the existing Home AsyncStorage warning; the local Expo alignment check retains its offline caveat. No additional Doctor, export, browser or device runs with unchanged packages; practical device validation remains pending.

## 14 November 2026: Focused reader performance improvements

- Keep the existing document schema and paragraph-card appearance. Use one virtualized `FlatList`, share the existing paragraph component with the editor preview, memoize localized/visible content and generate the full clipboard text only on demand. Preserve safe areas, display controls and reading progress.
- Read stored blocks without the duplicate body. Fetch a plain body only when blocks are absent, require the same `updated_at`, and retry a version race once. Preserve withdrawal/error handling. No new backend RPC or migration.
- Bound the existing published cache to 20 opened documents and 500,000 serialized body characters, retaining metadata for evicted/oversized bodies. Preserve read recency, migrate old cache snapshots and reconcile catalogue versions with a linear Map lookup rather than repeated array scans.
- Validation: 88 focused Jest tests in eight suites, TypeScript, diff checks and iOS/Android exports pass. Lint retains the known Home AsyncStorage warning; local Expo validation retains its offline caveat and online Doctor passes 20/21 with nine known patch mismatches. No dependency/native configuration changes, browser/web exports, device validation or load benchmark. Reload/deliver the updated JavaScript client.

## 14 November 2026: Reconcile the pending shrine migration

- Apply the previously excluded `20261113020000_admin_create_shrines.sql` remotely using `--include-all --skip-vault` after a dry run confirms it is the only pending migration. Its timestamp precedes the already applied reader-document migration, which caused the ordinary push to refuse it. The final ordinary dry run without `--include-all` reports the remote database is up to date.
- All 22 existing shrine pgTAP checks pass again in a fully rolled-back local transaction. Confirm the remote shrine table, creation RPC, RLS, denied anonymous reads and denied direct client writes. All seven reader documents and 680 blocks remain present, with the old paragraph table removed. No app, dependency or native configuration changes.

## 14 November 2026: One complete reader document per row

- Replace paragraph records through `20261114000000_store_reader_documents.sql`. Store readable full text in `religious_contents.body`, default input translation language to English, and support German explicitly without requiring it. Parse pasted Arabic/transliteration/translation into the existing cards.
- Backfill every existing component in reading order before dropping `religious_text_paragraphs`. Keep exact editor corrections, Markdown, block roles and both translations in optional ordered `reader_blocks` within the same row. Clear obsolete layout whenever body/input language changes directly; retain it on metadata changes. Preserve private originals, publication policy, RLS, atomic saves and optimistic concurrency.
- Read full documents once in the reader/editor, without paragraph pagination. Select metadata only for lists. Coordinate migration and updated client delivery because old paragraph-querying clients become incompatible. No dependency or native configuration changes; keep the existing no-browser/no-web-export preference. Validation: 75 focused Jest tests in six suites, 65 rolled-back pgTAP assertions, exact migration snapshot comparisons, TypeScript, diff checks and iOS/Android exports pass. Lint retains the existing Home AsyncStorage warning; offline Expo alignment passes with its caveat and online Doctor passes 20/21 with nine known patch mismatches. No native build or device verification.
- Applied only `20261114000000` remotely on 14 November 2026 after an isolated dry run; leave the unrelated pending `20261113020000` shrine migration out. All seven documents and 680 blocks are preserved. Before/after text, metadata and private-original checksums match, the old paragraph table is gone, and document bodies match their layouts. Local SQL tests were fully rolled back. Deliver/reload the updated client.

## 13 November 2026: Admin-created shrines

- Add `/admin/shrines` as the thirteenth protected admin section. Create shrines with name, existing/new city, optional province/description, required map coordinates and optional source/image links with image attribution. Preserve failed submissions and request identity; reset only on successful saving. Provide German, English and Arabic UI.
- Add `20261113020000_admin_create_shrines.sql` with an authenticated-readable `shrine_places` table and a current-admin-only creation RPC. Deny direct writes and anonymous access, validate fields on the server, generate nonconflicting slugs, keep every entry `needs_review`, and make retries idempotent without overwriting saved entries.
- Merge additions with unchanged bundled offline places through `usePlaceCatalog`. Cache validated metadata, reconcile on focus and ignore stale responses after creation. Integrate Home cities, city/detail views, both maps, search, bookmarks and reader-editor place assignment. External images still need network/cache; no new dependencies or native configuration changes.
- Apply the new migration on the target project before client delivery. Local database checks run in a fully rolled-back transaction; remote rollout was completed on 14 November as described above; practical device checks remain pending. Preserve the documented preference to skip browser tests and web exports.
- Validation: 93 focused Jest tests in eight suites, 22 rolled-back pgTAP assertions, TypeScript, diff checks and iOS/Android exports pass. Lint retains the existing Home AsyncStorage warning; local Expo alignment has its offline caveat. Online Doctor passes 20/21 checks with the same nine known SDK-57 patch mismatches. No package/configuration changes, device validation or remote deployment.

## 13 November 2026: Preserve edited sections when publishing

- Remove save/publication's dependency on matching original input with the preview. Existing sections are authoritative, including edited translations, introduction/note types and accepted assignments. Only import automatically before the first preview and without manually created sections; never restore deliberately deleted sections during saving.
- Recreate existing sections only through the separate secondary “Recreate sections” action and explicit confirmation. Selecting introduction, note or heading explicitly accepts that section's assignment. Keep publication attempts available and show unresolved assignments on the relevant preview page without re-importing. Preserve failed-save edits/retries and clear the form only after server success. No schema, dependency, navigation or native configuration changes.
- Validation: seven regression cases fail before the fix; all 52 focused editor/validation/import tests in three suites, TypeScript and diff checks pass afterward. Lint retains the existing Home AsyncStorage warning. No additional SDK, export, browser or device runs with unchanged packages; actual device validation remains pending.

## 13 November 2026: Direct reader saves and collapsible editor

- Automatically create the first sections from pasted input on draft save or publication; keep preview creation optional. Preserve explicit re-import confirmation and publication assignment checks. The follow-up correction above removes the initial implementation's automatic re-import of changed originals during saving.
- Collapse original text and preview independently without losing edits or disabling save actions. On successful saves/publication, open a fresh empty form with a new identity and reset place/editor state, keyboard and scroll position. Preserve input and generated sections after failures so saving can be retried. No schema, dependency, navigation or native configuration change.
- Validation: seven new or adjusted editor cases fail before implementation; all 48 focused editor/validation/import tests in three suites and TypeScript pass afterward. Lint retains the existing Home AsyncStorage warning. No additional SDK, export, browser or device runs for unchanged dependencies; native keyboard, scroll and collapse behavior still needs device validation.

## 13 November 2026: Specific reader validation feedback

- Keep punctuation and parentheses valid in titles; preserve the title verbatim while deriving its link name. Centralize existing save checks and report the specific invalid field/state, including missing place versus city selection, absent/outdated preview, source URL and numbered empty section. Match the request's trimming of surrounding slug whitespace; clear stale feedback after edits. Provide DE/EN/AR messages.
- Preserve preview alignment, empty-section protection, draft handling and publication assignment checks. No schema, dependency, navigation or native configuration change. Four editor regression cases fail before the fix; all 44 focused editor/validation/import tests in three suites, TypeScript and diff checks pass afterward. Lint retains the existing Home AsyncStorage warning. No additional SDK, export, browser or device runs for this validation-only change.

## 13 November 2026: Stable loading when navigating back to places

- Distinguish first-load progress from background catalog refreshes. Keep existing entries and confirmed empty results ready across focus changes/remounts; keep the current focus refresh and stale-response protection. Do not show an import-catalog spinner beside already available bundled actions.
- Persist catalog readiness together with contents in the existing cache key. Migrate valid legacy array caches, including empty results; let hydration settle before showing an initial spinner. Preserve reader body caching, private-data exclusions, withdrawal/version reconciliation and error/retry behavior. No backend, dependency, navigation or native configuration changes; device validation remains pending.
- Validation: two regression cases fail before the fix; all 20 focused catalog/place/reader/persistence tests in four suites, TypeScript, diff checks and iOS/Android exports pass afterward. Lint retains the existing Home AsyncStorage warning; local Expo alignment passes with its offline caveat. No additional Doctor/browser/device runs for this unchanged dependency/configuration state.

## 13 November 2026: Simplified reader editor and honest publication status

- Consolidate imported reader entries and existing recommended actions into one place-detail section titled “Recommended acts” in DE/EN/AR. Remove the separate reader-text heading while retaining all cards, reader routes and loading/error behavior.
- Remove the extra return-to-list button, source title, metadata notes, bulk German import and assignment controls, draft explanation and both review switches as explicitly requested. Keep optional source URL, section-level German editing and hidden legacy metadata/originals. Use ordinary guarded back navigation.
- Add forward migration `20261113010000_simplify_reader_content_editor.sql`: backfill an explicit import marker, allow missing source metadata and separate publishing imported texts from verifying them. The admin RPC always keeps new/edited imports pending review with no reviewer/date or rights attestation, ignoring obsolete client flags. Preserve private drafts/originals, RPC-only writes, optimistic concurrency and atomic saves. Published pending imports carry their actual status through reader/place/search/bookmarks and cache. Original rules for non-imported reviewed content remain.
- Apply this migration after the original import migration before distributing the client. Only fully rolled-back local SQL tests so far; no remote deployment or additional native dependency/configuration changes. See `docs/READER_CONTENT_IMPORT.md`.
- Validation: all 43 focused Jest tests in five suites, 56 fully rolled-back pgTAP assertions in two suites, TypeScript, diff checks and iOS/Android exports pass. Lint retains the existing Home AsyncStorage warning; local Expo alignment passes with its offline caveat. No additional Doctor/browser/device runs, native build or remote deployment; dependencies are unchanged.

## 13 November 2026: Plain reader text import

- Accept complete unformatted sources with consecutive Arabic, transliteration and English lines. The next Arabic line starts a new section, without requiring blank separators or Markdown markers. Preserve multiline Arabic/English and compatibility with marked Markdown sources.
- Flag incomplete inferred sections for review instead of silently accepting a lone Latin line as a complete section. Preserve original input and existing review gates. Update DE/EN/AR input guidance and documentation; no schema, dependency, navigation or native configuration changes.
- Validation: five new parser cases and two editor cases using plain input fail before the change; all 22 focused import/editor tests pass afterward, along with TypeScript and diff checks. Lint retains the existing Home AsyncStorage warning; local Expo alignment passes with its offline caveat. No additional browser/export/Doctor/device runs for this parser-only adjustment.

## 13 November 2026: Unified reader texts

- Remove the content-type choice from the import editor and category subtitles from place actions. Use one translated reader-text label for content in search/bookmarks and a generic recommended-act label for action results. Stop matching hidden legacy type values in catalog search; retain actual titles and religious contents.
- Carry existing stored classification values only for schema/RPC/cache compatibility; no additional migration, native configuration or dependency change. Update the import instructions accordingly.
- Validation: all 19 existing editor/catalog tests, TypeScript and diff checks pass; lint retains only the existing Home AsyncStorage warning. No additional dependency, browser, export or device checks for this presentation-only change.

## 13 November 2026: First-login and registration navigation

- Include the current launch's intro completion in the shared login/registration decision. After profile validation, explicitly open the available intro before attempting Home or mandatory check-in, which remain protected until the intro finishes. Preserve profile-error recovery, email-confirmation forms and direct verified emergency targets.
- Extend the existing root-navigation suite with both real auth route components through the first session/profile transition, intro completion, pending/blocking checks, profile errors and emergency entry. Four of six new regression cases fail before the fix; older registration tests assumed an already completed intro.
- Validation: 96 focused Jest tests across five existing suites, TypeScript, diff checks and iOS JavaScript export pass. Lint retains the existing Home AsyncStorage warning; local Expo alignment passes with its offline caveat. After the sandbox DNS failure, online Doctor passes 20/21 checks and retains the nine known SDK-57 patch mismatches. Preserve the user's preference to skip browser checks/web exports. Actual iOS login and registration remain unverified. Deliver the updated JavaScript client; no additional backend, dependency or native configuration changes for this fix.

## 13 November 2026: Full-text reader import

- Add `/admin/content` as the twelfth protected admin section. Paste complete mixed Arabic/italic transliteration/English sources, decode source newlines and review whole multilingual blocks. Import complete German translations only when text-block counts match; never silently shift missing translations. Preserve originals, flag ambiguous sections, allow introductions, notes, headings, ordering and inline bold/italic edits.
- Use Software Mansion `react-native-enriched-markdown` 1.2.0 for native preview/reader and rich section inputs. Disable unused code highlighting, math and video. Extend persisted preferences to German, English or both translations with a visible language fallback. Preserve transliteration backticks as literal pronunciation characters and existing bundled religious content.
- Add the forward migration `20261113000000_reader_content_import.sql`: place/source metadata, English and block-role columns, private original imports and an atomic admin-only save RPC with review gates, optimistic concurrency and immutable saved slugs. Keep drafts private, public original access denied and direct writes revoked. Require actual human content and rights review; no religious text was introduced.
- Link published imports from place pages, search and bookmarks; retain only published metadata/read bodies in a validated offline cache and reconcile on screen focus. Apply migration before the updated client, and make a **new native build**. Migration/tests only run inside fully rolled-back local transactions; remote rollout and device checks remain pending. Preserve the user preference to skip browser checks and web exports. See `docs/READER_CONTENT_IMPORT.md`.
- Validation: 78 focused Jest tests in eight suites, 31 fully rolled-back pgTAP assertions, TypeScript, diff checks and iOS/Android exports pass. Lint retains only the existing Home AsyncStorage warning. Local dependency alignment passes with its offline caveat; online Doctor passes 20/21 checks with nine existing SDK-57 patch mismatches. No native build, device test, full E2E run or remote deployment.

## 11 November 2026: Synchronize removed navigation destinations

- Archiving hides a destination under SELECT RLS, so its UPDATE cannot reliably reach other Postgres Changes subscribers. Add `20261111030000_sync_navigation_destination_removals.sql`: an authenticated-readable singleton with only ID/revision, bumped transactionally by a protected trigger after destination INSERT/UPDATE/DELETE and published to Realtime. Preserve hidden archived content and RPC-only destination writes.
- Subscribe to the revision and refresh active destinations on change, subscription/reconnection, app/browser focus and existing fallback. Ignore stale responses and late events after cleanup. Keep the validated account-scoped offline cache; confirmed empty responses clear it. Store map selection by ID and derive details/navigation coordinates from the current list on both platforms so removed selections disappear.
- All 32 focused Jest tests in five suites and 44 transactional pgTAP assertions pass, as do TypeScript and diff checks. Lint retains four existing warnings; local Expo alignment passes with its offline caveat and online Doctor passes 20/21 checks with nine existing SDK-57 patch mismatches. Schema/test accounts are fully rolled back. Apply the migration before distributing the updated client; remote rollout and real multiple-device verification remain pending. No dependency/native configuration changes; preserve the user's preference to skip browser tests/web exports.

## 11 November 2026: Stable question checkboxes

- Keep loaded question lists, including confirmed empty lists, visible during Realtime refreshes. Sort by creation time and ID so checking a question preserves its position. Reserve the status label's height, hide unused labels from accessibility and retain mutation locking without fading the entire list.
- Invalidate reads started before a successful checkbox save so older results cannot undo the confirmed state. Preserve existing questions on read/write failures and allow retries. Client-only fix; distribute the updated client. No dependency, backend or native configuration changes. Preserve the documented preference to skip browser tests/web exports; native visual validation remains pending.
- Validation: three of four added regressions fail before the fix; all 27 tests in the existing question UI/context suites pass afterward, along with TypeScript and diff checks. Lint retains four existing warnings. Local Expo alignment passes with its offline caveat; online Doctor passes 20/21 checks with nine known SDK-57 patch mismatches. Manifest/lockfile unchanged.

## 11 November 2026: Android notification channel null-group crash

- Omit absent/empty group IDs when migrating the wake-up channel. Expo otherwise passes a present `groupId: null` to Android's group lookup, causing the reported `Object.hashCode()` NullPointerException and preventing permission/token registration. Omit missing audio/light options as well; retain populated groups, muted sound, disabled vibration and existing privacy settings.
- Four new boundary cases fail before the fix; all 24 tests in four existing notification suites pass afterward, along with TypeScript and diff checks. Lint retains four existing warnings; local Expo alignment passes with its offline caveat and online Doctor passes 20/21 checks with nine existing SDK-57 patch mismatches. Preserve the documented preference to skip browser tests/web exports. No dependency, native configuration or backend changes. Distribute an updated Android build containing the JavaScript fix; physical-device registration/delivery confirmation remains pending.

## 11 November 2026: Compact destination management

- Contrast follow-up: tint destination cards with the existing accent-soft token, use a solid 1-point accent border and a filled accent navigation action, and give edit/remove separate contrasting surfaces. All affected text/background pairs reach at least 4.70:1 in both themes. Keep this change local to destination management; native visual validation remains pending.
- Use a short localized Stack title and remove the repeated content heading. Place the destination count and Add action above standalone compact cards with a red map pin, name, optional details and subdued selectable coordinates. Provide distinct navigation/edit actions and a trash action with named confirmation, cancellation and local errors; stack fully labeled actions on narrow screens or with large system text.
- Open creation/editing in a separate modal with the existing platform map picker, a scrollable form, safe-area/keyboard handling and a fixed save footer. Prefill edits, discard canceled drafts without mutation, preserve failed drafts for retry and lock controls/closing during saves. Support DE/EN/AR and RTL while keeping coordinates LTR. Let shared Button labels wrap; add platform mappings for pin, pencil and trash.
- Reuse existing RPCs, refresh and navigation. No schema, package or native config change; release the updated client. All 50 focused tests in the existing destination/admin/routes suites, TypeScript and diff checks pass. Lint retains four known warnings; local Expo alignment passes with its offline caveat and online Doctor passes 20/21 with nine existing SDK-57 patch mismatches. Preserve the documented preference to skip browser tests/web exports. Update the existing E2E creation flow without running it; native visual, keyboard and screenreader validation remains pending.

## 11 November 2026: Empty-battery status

- Extend Admin → Users → Details with a reversible “Battery empty” marker and a fifth status-check result category. Keep it exclusive with sickness, retain saved answers and account/person totals, and reuse mutation locking, feedback and stale-read protection. Provide DE/EN/AR text.
- Add `20261111000000_add_user_battery_empty_status.sql`: protected profile field and constraint, admin-only setter, atomic replacement through both status RPCs, expanded admin lists/results and exclusion from unclaimed response pushes. Load the field on profile refresh/restart, exempt all affected account roles and suppress response prompts.
- Validate with 84 focused App tests and 92 transactional pgTAP assertions, TypeScript and diff checks. Lint retains four existing warnings; online Doctor reports nine existing patch mismatches (20/21). Preserve the user's existing preference to skip web tests/exports. Migration and synthetic accounts are fully rolled back; apply the migration before distributing the updated client. Remote rollout and native device validation remain pending. Dependencies/native configuration unchanged.

## 11 November 2026: Synchronize public registration availability and admin controls

- Enable an individual Postgres Changes subscription for login, registration and every admin registration panel. Refetch the confirmed Boolean on changes and successful subscription/reconnection; retain stale-response protection, foreground polling and resume reconciliation. Remove subscriptions and ignore late events on unmount. Public auth screens now update without waiting for the 30-second fallback.
- Add `20261111010000_sync_registration_settings.sql` to publish the singleton, followed by `20261111020000_sync_public_registration_availability.sql` to grant SELECT for anonymous and authenticated subscribers under an `id = 1` RLS policy. The table contains only the already-public Boolean and singleton ID; closed rows stay readable so subscribers also receive reopening. Preserve RPC-only admin writes and signup enforcement. Deploy both migrations in order before distributing the updated client; no remote deployment or native/dependency changes.
- Extend the existing suites with public closure/reopening, login-link visibility, draft preservation, two simultaneous admin panels, reconnection, fallback polling, stale reads and cleanup. All 40 targeted Jest tests and 42 local Supabase pgTAP assertions pass, including anonymous/ordinary read access and rejected direct writes. SQL migrations and synthetic accounts are fully rolled back. TypeScript passes; lint retains four existing warnings and local Expo alignment passes with its offline caveat. Online Doctor passes 20/21 checks with nine existing SDK-57 patch mismatches. Preserve the user's existing preference to skip browser tests and web exports. Real multiple-device validation remains pending.

## 11 November 2026: Show status checks directly to admins

- Include admins in mandatory status checks, startup/login waiting and administrative route guards. Return to the safe destination after a saved answer; preserve sickness exemptions and both emergency routes.
- Refresh check-in on focus before redirecting from an empty cached state so a notification tap arriving before Realtime still shows the current check. Retain cold-start notification deferral until authentication, intro and startup checks are ready. Update DE/EN/AR admin copy.
- Keep push failures and dispatch retries scoped to account/check in the provider so the initiating admin can still resume sending after completing check-in and reopening the administration panel. Clear the warning after successful retry; full app restarts still discard local warnings.
- Client-only change; distribute the updated JavaScript client. No backend, dependency or native configuration changes. Do not run web tests or exports, as explicitly requested by the user. Focused app validation is recorded in `LLM_CONTEXT.md`.

## 10 November 2026: Remove active emergencies when deleting a person

- Add `20261110030000_remove_deleted_users_active_emergencies.sql`: a private before-delete trigger on profiles removes the sender's open emergencies for admin, self-service Auth and direct profile deletions. Existing cascades remove receipts and private push attempts. Retain completed history and unrelated senders' emergencies.
- Clean up existing open requests whose requester profile is already null. Keep client permissions and RPC signatures unchanged; existing Realtime/refresh flows update inboxes, dashboards and Home alerts. Apply the migration remotely before use; no client or Function deployment, dependency or native configuration change is required.
- Validation: 127 local Supabase pgTAP assertions pass, including 23 new lifecycle/permission checks, 95 existing account-deletion/emergency checks and nine migration-backfill checks. All database changes were rolled back; no persistent local or remote application. TypeScript, web export and diff checks pass; lint retains four warnings. Offline SDK alignment passes; online Doctor retains nine existing patch mismatches (20/21). Package files unchanged; no multiple-device/concurrency test.

## 10 November 2026: Sick accounts in status checks

- Add persistent, reversible account sickness management under Admin → Users → Details, with a visible summary marker, DE/EN/AR feedback and protection against duplicate writes and stale list reads.
- Add the admin-only `admin_set_user_sick` RPC and `profiles.is_sick` through `20261110010000_add_user_sickness_status.sql`. Include the field in admin lists/results and authenticated profile selects; retain column-level write restrictions and serialize with role changes/deletion.
- Count sick accounts exclusively in a fourth status-check category, preserving existing responses and represented-person totals. Exempt them from mandatory responses and response prompts; refresh results through profile Realtime events. Skip sick accounts in unclaimed status-check notifications.
- Apply the migration before distributing the updated client. Local schema is updated and test data cleaned; remote rollout and native device validation remain pending. No dependency or native configuration changes.
- Validation: 77 focused Jest tests and 59 transactional SQL assertions across the sickness/push suites pass. TypeScript and web export pass; lint retains four existing warnings. Local Expo alignment passes with its offline caveat; online Doctor passes 20/21 checks with nine existing patch mismatches. Dependencies unchanged.

## 10 November 2026: Release bus selection after entering all buses

- Separate preparing buses from releasing selection with an explicit “Start bus selection” action. New and copied trips wait for admin release; `/bus` shows a waiting state and Home offers selection only after release. Disable start without buses, with an unsaved bus name, during mutations or on sync failure. Provide DE/EN/AR text.
- Add `20261110020000_start_bus_selection_explicitly.sql` with persistent `trips.bus_selection_started_at` and an admin-only start RPC using existing bus/trip locks. Enforce release in own selection/presence and push claims. Capture the one-time private device audience atomically at release, preserve idempotence and existing selectable trips without historical notification backfills. Remove dispatch from bus creation and trip copying; keep the existing dispatcher and explicit failure/resume behavior.
- Apply the new migration before releasing the client; no remote deployment, dependency/native changes or additional development build. See `docs/BUS_SELECTION_PUSH.md`.
- Validation: 35 focused tests in three existing bus suites, TypeScript and web export pass. Lint retains four existing warnings. All 66 pgTAP assertions pass against local Supabase PostgreSQL, plus migration checks with legacy bus/empty-trip fixtures; all database changes were rolled back. Existing E2E smoke updated but not run. Local Expo alignment passes with the offline caveat; online Doctor passes 20/21 with nine existing patch mismatches. Manifest/lockfile unchanged. No real push, concurrency or device run.

## 10 November 2026: Remove an assigned bus leader

- Add “Remove leader” directly to buses with assigned leadership, with DE/EN/AR copy explaining that the person keeps their bus assignment. Reuse mutation locking, error/retry feedback and refresh; close the replacement editor after success and disable removal while saving or when bus synchronization has failed.
- Add the admin-only `admin_remove_trip_bus_leader(bigint)` RPC in `20261110000000_remove_trip_bus_leader.sql` and its domain type. Clear only the leadership pointer; retain all participant data, family markers and presence responses. Share the bus advisory lock and lock both trip and bus to serialize with assignment and archival; reject unknown/ended buses and open legacy boarding. Keep repeat removal harmless and permit subsequent leader assignment.
- Apply the migration remotely before delivering the updated client. No deployment, native config/dependency change or additional development build for this feature; device validation remains pending.
- Validation: twelve existing bus-admin suite tests including three focused removal additions, TypeScript and web export pass; lint retains four existing warnings. Resolve the existing assignment RPC union return-type conflict in the touched panel. Extend the existing SQL bus-selection suite from 33 to 44 assertions; these have not run because local Docker/Supabase is unavailable. Local Expo alignment passes with its offline caveat; online Doctor passes 20/21 checks with nine existing Expo patch mismatches. Package manifest and lockfile remain unchanged.

## 10 November 2026: Admin push message history

- Restore a read-only history below the composer at `/admin/push`, showing the latest ten persisted messages with complete title/body, local creation time and aggregated dispatch status. Include saved messages whose dispatch has not started.
- Reuse the deployed admin-only `admin_list_push_messages` RPC. No schema, Function, navigation, dependency or native changes are needed. The existing RPC does not return audience information.
- Refresh on opening, after sending, on app foreground and manually. Keep loaded messages during refresh failures, distinguish loading/empty/offline/timeout/server states, and ignore stale responses after refreshes and account changes. Provide DE/EN/AR text.
- Preserve direct sending and idempotent retries. History does not send or retry messages; Expo acceptance does not establish device delivery.
- Validation: all 37 tests in the existing admin-push suite, TypeScript, lint (four existing warnings), web export and diff checks pass. Local Expo alignment passes with its offline caveat; after a sandbox DNS failure and approved network access, online Doctor passes 20/21 with nine existing SDK-57 patch mismatches. Dependencies remain unchanged. No full coverage, E2E, device run or real push; deliver the updated client.

## 10 November 2026: Square admin dashboard tiles

- Replace the long admin accordion rows with a shared grid of eleven square tiles, including registration. Adapt one to four columns to measured content width and system font scale, with two adjacent tiles on common phone widths. Preserve theme tokens, German/English/Arabic text, RTL ordering, status labels and full accessible names/descriptions.
- Each tile pushes its own `/admin/[section]` Stack page; the dashboard contains only the overview. Validate the eleven section names, translate page titles, keep admin guards and allowlisted login returns, and provide Back with an `/admin` fallback. Reuse `AdminDashboard` from the admin feature directory and reload account/family data on focus. Keep the user list virtualized. This supersedes the initial inline expansion.
- Fix the iOS top gap on return by separating focus loading from the native pull-to-refresh state. Enable that indicator only for a user pull, and reset it on completion, blur and confirmed account/family mutations. Keep cached content visible during the automatic focus read. Five targeted refresh/race checks and lint of the two changed source files pass; no broad tests, exports or dependency rechecks. Actual iOS device validation remains pending.
- Prioritize iOS/Android per the user; skip further browser verification. No dependency, native configuration, backend or deployment changes; release the updated client. Real device and screenreader validation remain pending.
- Validation after the page-navigation adjustment: 32 existing focused admin/navigation tests and targeted lint pass. Adapt existing admin tests to individual sections and update the two E2E user-tile selectors; no new suite or E2E run. TypeScript keeps only the known bus-management error at line 326. Per user request, skip broad tests and additional browser/export/Doctor runs. Earlier native exports and dependency checks predate this navigation adjustment; dependencies remain unchanged.

## 4 November 2026: Push when starting status checks

- After a successful start, invoke `dispatch-group-check` using the existing Expo batching/ticket handling. Snapshot all registered devices, including admins, atomically through an insert trigger in `20261104010000_notify_group_checks.sql`. No trip prerequisite, no old-check or later-device backfill.
- Verify the session and current admin role, independently recheck it per service-only claim, serialize with closure, skip answered accounts and removed/reassigned devices, and claim at most 100 devices once. Never resend uncertain attempts.
- Use DE/EN/AR device-language copy, standard sound and the existing Android channel. Keep the custom question inside the app. Tapping opens protected `/check-in` after sign-in, intro and startup guards release it, including cold starts.
- Preserve a saved check when dispatch fails and show translated failure/resume controls in its admin panel. Resume only unclaimed attempts; local warnings do not survive panel remounts. No scheduler or automatic recovery after an interrupted start.
- Live follow-up on 4 November confirms migration `20261104010000` was already applied but `dispatch-group-check` was missing. Deploy that Function with its existing handler dependencies; GET now returns 405 and unauthenticated POST 401. Confirm the existing Expo secret is present without reading/changing its value. No further database mutation or real push was triggered. Earlier checks do not resend automatically: resume from the still-open panel or start a new check with the updated client. No dependency/native config change or additional development build solely for this feature; validation and limits in `docs/GROUP_CHECK_PUSH.md`.

## 2 November 2026: Admin user deletion and required sign-in

- Add a permanent-delete action to each user's expanded dashboard details, with a named confirmation, pending/error/retry/success states and DE/EN/AR copy. Block dashboard self-deletion and duplicate submissions. Remove confirmed deletions from all shared user selections and invalidate older list responses; preserve existing families.
- Add `admin_delete_user(uuid)` in `20261102000000_allow_admin_user_deletion.sql`. Verify the current administrator before and after the shared role/deletion advisory lock; delete the target Auth account atomically using the existing last-admin protection, cascades and audit anonymization. Revoke sessions and refresh tokens without exposing service credentials. Leave self-service account deletion unchanged.
- Require a checked account for all app routes, including bundled guide, intro, details, disclaimer, emergency deep links and admin. Keep only login, registration and password recovery public. Startup and profile-error guards must not reveal app content; logout returns to login. This supersedes older public/guest-guide acceptance criteria below.
- Check the actual Auth user before profile refresh, including stored sessions on startup, foreground/browser-focus, a matching own-profile Realtime DELETE and a 30-second visible-app fallback. Definitive deletion/revocation or a successful empty profile clears local credentials; temporary network failures retain them and keep initial app access closed.
- Disable Expo's outer built-in sitemap and unmatched screens via `extra.router.sitemap: false` and `extra.router.notFound: false`; use a protected custom `+not-found` route. These outer screens bypass user-layout guards and must be checked in a real browser.
- Cover mutation confirmation, server rejection, stale list/auth responses, deleted-session startup/resume and anonymous direct links. Apply the additive migration before shipping the updated client. No dependency or Edge Function change. The app/router config changed; per repository rules a new development/preview build and native checks remain required. See `docs/USER_ADMINISTRATION.md` for rollout and practical limits.
- Validation: 587 Jest tests in 68 suites (88.51% global line coverage), 30 new plus 18 existing isolated PostgreSQL assertions, clean web export with `--clear`, and 14 actual anonymous Chrome direct-link checks pass. Clear Metro after router config changes to refresh its embedded `APP_MANIFEST`. Lint retains four existing warnings; TypeScript retains only the known bus-management return-type conflict at line 326. Local dependency alignment passes with an offline caveat; online Doctor retains seven existing patch mismatches (20/21). Full local Supabase/Playwright, multiple SQL connections, native build/device checks and remote deployment remain outstanding.

## 31 October 2026: First-use feature slides on Home

- Add six swipeable, translated DE/EN/AR slides explaining Home/travel notices, the full daily program with dates and ordered activities immediately after Home, map/destinations, place details/search/bookmarks/reader, settings/language/notifications, and emergency help with optional location. Keep bus/group/question guidance on Home. Explain which features require sign-in without requesting permissions or triggering those features.
- Bundle the six real iOS screenshots supplied by the user unchanged under `assets/images/onboarding/`, at 942 × 2048 pixels. Match every screenshot to its slide. Preserve the German capture contents as examples while translating surrounding explanations. Do not generate substitutes or import screenshot text into religious content data.
- Allow tapping each preview to open a full-screen, pinch/pan/double-tap image view in the same modal using the existing image-zoom and gesture-handler dependencies. Closing it or pressing Android Back returns to the same slide without completing the tour.
- Show the tour only after the video intro and startup guards have released Home, after local hydration and while Home is unlocked. Defer it on other routes, mandatory checks and emergency deep links. Preserve the existing video on every app launch.
- Persist Skip/Finish/Android Back independently as the validated device-wide `ziyara.home-tour.completed.v1` Boolean. Interruptions do not count as completion. Offer replay from Settings without resetting that status.
- Use existing symbols, theme tokens, safe areas, accessible button names, hidden inactive slides, scrollable slide content and always-visible navigation. Keep the selected page aligned after viewport resizing.
- Add focused interaction, restart-persistence and root-guard tests, and extend the existing browser smoke. No new dependencies, routes, native configuration or backend changes; deliver the updated client without another development build. Actual native swipe and screenreader checks remain pending.
- Validation after screenshot integration: 41 focused Jest tests in five suites, iOS/Android Hermes exports including all six screenshots, and diff checks pass. Cover screenshot enlargement, return to the selected slide and Android Back without premature completion. Lint retains four existing warnings; TypeScript reports only the existing bus-management return-type conflict at line 326. Dependencies are unchanged; the earlier local Expo alignment passed with its offline caveat and online Doctor reported seven existing patch mismatches (20/21). Native mobile is the user's priority; no further web checking. No device run of the image viewer or deployment.

## 30 October 2026: Restrict abusive emergency senders

- Let admins manage 1-hour/24-hour sending restrictions or restrict until manual release in user details and directly on incoming emergencies. Require a private 5–500-character reason, display the expiry or manual-release requirement and responsible admin, and allow immediate revocation. Translate loading, pending, failure/retry and sender notices into DE/EN/AR.
- Add `20261030000000_restrict_emergency_senders.sql`: private RLS-protected moderation history, guarded admin RPCs with exactly one account/request target, and an own-expiry-only read. Keep direct writes unavailable. Enforce both teams in a private insert trigger, sharing a profile lock with restriction/revocation. Preserve the existing submission API for old clients. Rejections create no request/recipients and dispatch no push. Expiry needs no scheduler; stale revocations cannot affect a newer restriction. Retain actor/time/reason history without changing unrelated access or incoming emergency management.
- Follow with `20261030010000_allow_indefinite_emergency_restrictions.sql`: an explicit null duration stores PostgreSQL `infinity` until admin revocation. Preserve signatures, current restrictions, reasons, grants and locking. Treat the value as an active restriction in the client without date formatting or an expiry timer; retain null own status for unrestricted accounts.
- Refresh visible status on focus, app return, foreground polling and successful admin mutations. Preserve drafts on rejection, clearly state that no emergency was sent and direct the sender to the organization/medical team. Advisory status read errors must not prevent submission; the server guard remains authoritative.
- Both migrations prepared and verified in isolated PostgreSQL with 73 restriction plus 47 existing assertions; apply them in order before releasing the updated client. No Function, dependency or native configuration changes or extra development build. No remote deployment or full Supabase/concurrency/E2E/device run. See `docs/EMERGENCY_ALERTS.md`.
- Validation: latest run passes 44 focused tests in four emergency suites, including four manual-release additions; an earlier run also passed eight admin-family tests. Web export and lint (four existing warnings) pass. TypeScript reports only the documented bus-management return-type conflict at line 326. Local Expo alignment passes with the offline caveat; online Doctor passes 20/21 checks with seven known SDK-57 patch mismatches. Manifest/lockfile unchanged.

## 29 October 2026: Longer wake-up vibration on Android

- Add `wake-up-calls-v2` with four 800 ms vibration pulses separated by 250 ms pauses (3.95 seconds total). Keep v1 available and preserve the exposed existing channel preferences, including muted or disabled vibration. Expo exposes custom sounds only as `custom`, so v2 uses the bundled wake-up tone in that case; users may need to reselect a personal sound. Other notification kinds remain unchanged. iOS push vibration is system-controlled; no programmable strength/duration or silent/Focus bypass is promised.
- Migration `20261029200000_strengthen_wake_up_vibration.sql` stores the installed channel privately per device, defaulting to v1. Keep three-argument registration working and add an atomic four-argument overload, allowing v2 only for Android. Advertise v2 only after native channel creation; fall back to old registration on missing-RPC `PGRST202` before migration deployment. Include the channel in service-only claims and use v1 whenever the new capability is absent. Preserve activation, recipient snapshots, 15-minute window and idempotence.
- Prepared locally; deploy the migration, both wake-up dispatcher Functions and the updated client. Open the updated client once with notifications enabled. No dependency/native configuration or scheduler change and no additional development build solely for this change. See `docs/GENERAL_ALARM.md` for rollout and iPhone settings.
- Validation: 34 focused Jest tests in five suites, 62 isolated PostgreSQL assertions in three existing suites using actual migrations with PGlite/pgTAP-equivalent assertions plus historical-device backfill, both Deno checks and web export pass. Lint retains four existing warnings; TypeScript reports only the documented unrelated bus-management return-type error at line 326. Local Expo alignment passes with its offline caveat; online Doctor passes 20/21 with seven known patch mismatches. No remote deployment, real push or device/concurrency run.

## 29 October 2026: Show family assignments immediately

- Apply the server-confirmed family and selected account IDs directly to the admin screen's shared users/families state after saving. Update family cards, grouped user rows and group/bus family choices together, including renames, removals, moves and deletion. Invalidate earlier list requests; preserve authoritative later manual refreshes and retain assignments/drafts after mutation errors.
- Twelve focused rendered-screen and user-grouping tests pass, covering pending/successful/failed saves, deletion, reassignment, stale reads/errors and subsequent refresh. Web export, scoped diff checks and targeted ESLint pass; global lint has four existing warnings. TypeScript retains the documented bus-management return-type error at line 326; online Expo alignment and Doctor (20/21) report the seven existing patch mismatches. No backend, dependency or native configuration change, deployment or device run; deliver the updated client.

## 29 October 2026: Push notifications for group location requests

- After saving a consent-based request, notify only the addressed group leader's registered devices in DE/EN/AR. Tapping opens protected `/group`, including cold starts. Push never reads or shares a location.
- Add `20261029190000_notify_group_location_requests.sql` with private per-request device snapshots and service-only claims. Recheck admin role per batch, share the group mutation lock, exclude answered/replaced/deleted requests and removed/reassigned devices, and claim at most 100 devices once. Existing requests and empty snapshots are not backfilled.
- Add `dispatch-group-location`, reusing the tested Expo batching/ticket handling, existing token secret, default sound and notification channel. A dispatch failure preserves the saved request and shows a translated admin message; an explicit new request gets a new notification. Repeated dispatch of the same ID never resends uncertain claims.
- Deploy the additive migration and new Function before releasing the client; neither was deployed remotely in this task. No dependency/native configuration change or additional development build. See `docs/GROUP_LOCATION_PUSH.md` for rollout, checks and limits.
- Validation: 57 focused Jest tests, 33 new and 20 existing isolated PostgreSQL assertions plus historical-backfill check, web export, Deno and diff checks pass. Lint has four existing warnings. TypeScript remains blocked only by the existing bus-management return-type error at line 326; online Doctor retains the seven known patch mismatches (20/21). No real pushes or complete Supabase/concurrency/device run.

## 29 October 2026: Admin-controlled registration

- Add a persistent global “Allow registration” switch to the admin dashboard, with loading, save-error and retry states and DE/EN/AR copy. Keep sign-in available regardless of registration status.
- Migration `20261029160000_control_registration.sql` creates a private singleton setting (initially enabled), an anonymous Boolean getter and an admin-only setter. Enforce closure through a private `BEFORE INSERT` trigger on `auth.users`, including direct signup and old clients. Serialize creation with closure through a shared row lock; preserve existing accounts and normal auth updates.
- Refresh registration availability on mount, foreground/browser focus and a 30-second foreground poll with bounded reads and stale-response protection. Fail closed for signup on unknown/error states, keep login usable, recheck before signup and after signup failures, and show an explanatory sign-in/retry screen for a closed registration route.
- Prepare the migration locally and deploy it before the updated client. No dependencies or native configuration changes or additional development build. Focused UI/auth/navigation and isolated PostgreSQL checks cover availability, permissions, persistence, rejection and reopening; actual Supabase/device checks remain pending.
- Validation: 74 targeted Jest tests in four suites, 25 isolated PostgreSQL assertions, web export and diff checks pass; lint has only four existing warnings. Final TypeScript checking reports the documented unrelated bus-management return-type error at line 326 plus missing `DailyProgramInput.push_scheduled_at` in concurrently edited daily-program tests at lines 161, 201 and 205. Local Expo alignment passes with its offline caveat; online Doctor passes 20/21 checks with the seven existing SDK-57 patch mismatches. No running local Supabase/Docker, actual Auth-service/concurrency or native-device verification.

## 29 October 2026: Register with birth date and show current age in admin

- Remove manual age inputs for the registering owner and additional family members. Require valid dates of birth and derive completed ages for the existing signup payload, preserving the 0–120 range, stored snapshots and family coverage behavior. Update DE/EN/AR validation copy and existing registration tests; remove the obsolete E2E age-entry step without running E2E.
- Migration `20261029145000_derive_admin_user_ages.sql` adds a current computed `age` to the admin-only user-list RPC, using the stored owner birth date and current database date on every read. Show age in expanded user details and “Not provided” for accounts without a birth date. Preserve every existing field and permission; do not expose birth dates through this RPC or rewrite registration snapshots.
- Migration prepared locally, not applied or executed against PostgreSQL; requires the existing birth-date registration migrations through `20261024040000`. Deliver it with the updated client. All 61 tests in the two existing registration suites, targeted lint and diff checks pass. TypeScript reports an unrelated `TripParticipant` versus `TripParticipant[]` return-type conflict at `AdminBusManagementPanel.tsx:326` in concurrently edited bus management code. No broad tests, SQL, E2E, export or Doctor run, and no new test suite. No dependency/native configuration change or additional development build.

## 29 October 2026: Push notifications when bus selection becomes available

- Prepare one private registered-device snapshot when an active trip receives its first bus, including copied trips with buses. Keep empty trips silent, avoid historical backfills and preserve empty audiences. Additional buses, assignments and presence responses do not create another notification event.
- After successful bus creation or trip copying, invoke the new admin-only `dispatch-bus-selection` Function. Reuse Expo batching, privacy-safe completion handling, default sound/channel and the existing `/bus` response navigation including cold starts. Localize notification text and admin failure/resume copy in DE/EN/AR.
- Keep successful trip/bus creation intact after dispatch errors. Resume only unclaimed attempts for the same trip, retain warnings for failed/uncertain claimed attempts, recheck admin permission per batch and skip removed/reassigned devices. Serialize claims against trip archival.
- Migration `20261029020000_notify_bus_selection_available.sql`, Function and rollout notes in `docs/BUS_SELECTION_PUSH.md` are prepared locally and have not been deployed. Updated clients initiate sending. Per explicit user request, no tests or other validation programs were run. No dependency/native configuration change or additional development build required.

## 29 October 2026: Role labels in the admin user list

- Show special roles beside each name before expanding user details, including family members. Use blue for admins, red for medical staff and yellow for the organization team through centralized light/dark theme colors; retain a neutral scholar badge and ordinary user rows.
- Reuse translated role names in German, English and Arabic, include special roles in the disclosure's accessible label, and allow wrapping on narrow screens with RTL layout. Keep role assignment and backend behavior unchanged.

## 29 October 2026: Push notifications when opening anonymous question rounds

- Add explicit All/Brothers/Sisters selection and matching participation rules, audience labels and DE/EN/AR copy. After a successful opening, automatically invoke `dispatch-question-round`. Tapping its notification opens `/question-round` using the existing notification response lifecycle, including cold starts and a web stub.
- Migration `20261029000000_notify_question_round_audience.sql` widens only the round audience column to constrained text; keep profile member types unchanged, preserve legacy nulls and the old explicit opening signature. Atomically snapshot matching registered devices when opening a round. Keep snapshots and attempt results private, recheck manager permissions and changed device/audience assignments per batch, serialize claims against closing and process devices at most once in batches of 100. Reuse existing Expo transport and default notification sound/channel. Localize push text by device locale.
- Keep the round open after push failures and expose a separate resume action for the same round ID. Resume handles only unclaimed attempts and retains warnings for prior failed or uncertain outcomes. No client device/token/recipient reads. No changes to unrelated admin broadcast permissions or dispatch behavior.
- Implementation and rollout instructions are prepared locally in `docs/QUESTION_ROUNDS.md`; the migration and new Function have not been deployed. Updated clients are required to initiate dispatch. Per explicit user instruction, no tests, TypeScript/lint, exports or other validation programs were run. Only adapt existing test mocks and the changed RPC expectation. No dependency/native configuration changes or additional development build required for this extension.

## 26 October 2026: Wait for route readiness after registration

- Give `/register` the same loading/redirect decision as `/login`. A newly issued session must wait for profile loading and, for ordinary targets, the group check before redirecting into routes that the root guards still exclude. Show the existing themed loading indicator. Route profile failures to the retryable check-in, preserve mandatory-check return targets and emergency access, and leave email-confirmation registrations without a session on the form.
- Extend the existing root-navigation suite with the actual registration route and root guards through the session/profile/group-check lifecycle, including iOS, profile failure, mandatory checks and emergency return targets. Three of the four added cases fail before the fix because the target is excluded or the profile-error destination is wrong. Physical-device reproduction/verification remains pending. Updated client required; no backend, dependency or native configuration change and no additional development build for this fix.
- Validation: all 63 targeted tests in the four existing form/navigation suites, TypeScript, web export and diff checks pass. Lint has four existing warnings. Manifest/lockfile match and remain unchanged; local Expo alignment passes with its offline caveat, and online Doctor retains the seven known SDK-57 patch mismatches (20/21 checks). No full E2E or device run.

## 24 October 2026: Admin push messages and recipient selection (historical; history restored 10 November)

- Add accessible All/Brothers/Sisters radios, defaulting to All on opening, with DE/EN/AR copy, RTL order and a send label matching the selection. Preserve direct one-tap sending. Freeze the choice while saving/dispatching; keep the last selection after success. The retry identity includes title, body and audience, so changing recipients creates a new message.
- `20261024010000_target_admin_push_audience.sql` adds a validated stored audience and a guarded three-argument prepare RPC. Preserve All for existing rows and the old two-argument API. Filter snapshots through `profiles.member_type` for every role; null assignments belong only to All. Before later batches, exclude accounts whose assignment changed. Reject null/invalid audiences, retain empty targets without fallback and preserve device privacy, admin checks, batching and idempotence. The existing dispatcher API needs no Function deployment.
- Twenty-four focused UI tests and 61 isolated PostgreSQL assertions (34 regression, 27 audience) pass using actual migrations and local assertion replacements for pgTAP. TypeScript, lint (four existing warnings), web export and diff checks pass; local Expo alignment passes with its offline caveat. Doctor retains seven known patch mismatches (20/21). After a dry run naming only the new migration, it was applied remotely; the CLI's local migration-cache warning reflects stopped Docker and did not fail the remote push. No actual push, full E2E/device or Supabase concurrency run. Updated client required; no native/dependency change or additional development build.
- Direct-send follow-up: remove the review/preview/confirmation step. One tap on “Send to everyone” saves the message and immediately invokes dispatch. Disable inputs/actions throughout both calls. Retain the saved ID for retries with unchanged trimmed content; edited content creates a new message. Preserve input on failure, clear input/ID on success and ignore late saves after account changes. Twenty focused UI tests, TypeScript, lint (four existing warnings), web export and diff checks pass. Expo alignment and Doctor report the same seven existing patch mismatches (Doctor 20/21). No backend, remote, dependency or native change and no additional development build.
- Follow-up dispatch fix: a live GET returned 404 `NOT_FOUND` and the remote Function list confirmed the dispatcher was absent, while migration `20261024000000` was already applied. After explicit approval, deploy only `dispatch-admin-push`: version 1 is `ACTIVE`. GET now returns 405 and an unauthenticated empty POST returns 401; no push was sent. The client now maps known HTTP/Function error codes to DE/EN/AR guidance and preserves the saved message ID for uncertain retries with unchanged text. Thirty-five focused tests, TypeScript, lint (four existing warnings), web export, Deno and diff checks pass; Doctor retains the seven known patch mismatches (20/21). No schema, credential, dependency, native or other-Function changes; real-device delivery remains unverified.
- Add an independent collapsible `/admin` section with title/body and a single immediate-send action. Per user follow-up, remove the entire last-ten-messages block, its counts, refresh/resume controls and client history reads. Provide DE/EN/AR copy, RTL inputs, loading, validation and dispatch error states. An ambiguous failure retains the saved message ID for retry with unchanged text while the form remains open; closing/remounting does not restore drafts.
- Migration `20261024000000_add_admin_push_broadcasts.sql` adds private message/attempt tables, guarded admin draft/history RPCs and a service-only claim RPC. At first dispatch, snapshot all registered devices across all roles without a trip prerequisite. Serialize batches of 100 and never reclaim attempted devices, including uncertain outcomes. Preserve totals after unregister/account deletion and skip removed or reassigned devices before claiming.
- `dispatch-admin-push` verifies the token and admin role; the claim RPC independently verifies the role per batch. Reuse Expo credentials, registration and the existing `general-alarm` channel/default sound. Keep the wake-up tone unchanged. The retained backend history RPC exposes counts only and is no longer used by the client; no tokens, device IDs or recipient identities reach the client. Expo acceptance does not assert device delivery. Resuming uses the same message ID and sends only unclaimed attempts.
- Follow-up history removal: ten adapted tests in the existing admin-panel suite, TypeScript, lint (four existing warnings), web export and diff checks pass. The local Expo version check passes with its offline caveat; online Doctor again reports the same seven known patch mismatches (20/21). Remove obsolete history copy and update success/error text to refer only to the open preview. No backend, dependency or native changes for this correction.
- Original implementation in the new admin panel, domain types, three dictionaries, additive migration, Function/config and focused tests: thirty Jest tests and 34 committed SQL assertions pass in isolated PGlite PostgreSQL using actual migration SQL and local assertion replacements for pgTAP. TypeScript, lint (four existing warnings), web export, Deno and diff checks pass; offline Expo version check passes with its caveat. Online Doctor reports the same seven existing SDK-57 patch mismatches (20/21). No full coverage, Supabase/concurrency, E2E or device run; no real messages sent.
- Remote migration and Function deployment are confirmed above. Deliver the updated client for the improved error text. Existing remote Expo credentials/secrets and real device reception were not checked. No dependency/native configuration change or additional development build required for this extension. Deployment instructions and limits: `docs/ADMIN_PUSH.md`.

## 24 October 2026: Collapsible wake-up confirmations

- For each active wake-up call, show two separate bordered sections for confirmed and not yet confirmed recipients. Each section expands and collapses independently and starts collapsed. Sort names alphabetically, retain visible total/per-section counts and preserve each section's expansion across acknowledgement refreshes.
- Use the theme's red `danger` color for the not-yet-confirmed heading, count, chevron and section border, with a soft red `dangerSoft` background; retain green `success` for the confirmed heading in both light and dark mode.
- The follow-up separation changes only `WakeUpCallRecipients` and product/plan documentation. TypeScript, lint (the same four existing warnings), web export and the offline Expo version check pass again. The immediately preceding online Doctor result below still describes the unchanged dependencies; no extra Doctor, Jest, E2E or device run for this layout correction.
- Join the existing saved recipients to the already loaded admin account names in the client. Preserve the recipient snapshot, existing acknowledgement synchronization and admin-only access. Provide loading, empty, retryable error and missing-name states plus German, English and Arabic copy and accessible expansion controls.
- Implemented in `WakeUpCallRecipients`, the existing alarm admin panel and its admin-page composition. No backend, dependency or native configuration change and no additional development build required for this extension. Deliver the updated client; real-device and multi-account checks remain pending.
- TypeScript, web export and diff checks pass; lint has only four existing warnings. Manifest/lockfile match. The local Expo version check passes in offline mode; online Expo Doctor passes 20/21 checks with seven existing SDK-57 patch mismatches. No additional Jest, coverage, E2E or device suite ran for this display change.

## 23 October 2026: Delete saved bus arrangements

- Let admins select an archived arrangement and delete it after a native confirmation naming that arrangement. Immediately remove confirmed deletions from the choices, clear the selected template and show success. Keep errors actionable and refuse stale template choices.
- Migration `20261023020000_delete_saved_bus_setups.sql` persists removal in `trips.bus_setup_deleted_at` through an admin-only RPC. Reject active trips; preserve historical records. Exclude removed arrangements both in the UI and in the existing copy RPC, using its shared transaction lock to serialize copying and deletion. No direct client writes.
- Adminpanel, context, domain/RPC types and DE/EN/AR copy are updated. TypeScript and lint pass (four existing warnings); six affected admin UI tests and eight isolated PostgreSQL assertions pass. No web or broad test runs. Migration not deployed; native/Realtime checks remain pending. No dependency/native configuration changes or new development build required.

## 23 October 2026: Own bus presence confirmation

- After choosing a bus, users explicitly report “On the bus” or “Not on the bus yet” and can revise their response. Keep unanswered distinct from no. Store the nullable Boolean with the trip participant and load it after restart.
- Show each response in the expanded admin name list and per-bus yes/no/unanswered totals while collapsed. Reuse the existing bus synchronization, save feedback, auth retry and private participant permissions; provide German, English and Arabic text.
- Migration `20261023010000_add_bus_presence_confirmation.sql` follows `20261023000000`. Its guarded RPC accepts only the authenticated account's assignment in an active trip and checks the expected bus, serialized with moves and archival. A trigger resets the confirmation on any actual bus change, including admin/group/family moves. Same-bus reassignment preserves it; trip copying starts unanswered. This does not restore historical boarding rounds or alarms.
- Implemented in the existing bus selection panel, admin roster, context, domain/RPC types and translations. TypeScript and lint pass (four existing warnings); only seven affected UI tests and twelve focused PostgreSQL assertions ran. No web or broad test runs per user preference. Migration not deployed; actual Supabase/device validation remains pending. No dependency/native changes or additional development build required.

## 23 October 2026: Self-service bus selection and collapsible rosters

- Person, family and group search open bounded, nested-scrollable alphabetical lists on focus/tap. Include every registered account and eligible family without an eight-result cap, and all groups. Typing filters; choosing an entry closes the list and visibly retains its name. Preserve selected group details and leader selection. Client-only change, verified with the affected nine-test admin suite plus TypeScript/lint; no web or broad test runs.
- Admins create an active trip and its buses; a bus leader is optional. This supersedes Phase 11's earlier mandatory-leader requirement for new buses.
- Every signed-in account sees the active trip and its buses before assignment, chooses its own bus under `/bus`, and can change buses later. Home links to the selection as soon as an active trip exists. Persist choices in PostgreSQL and load them again after restart.
- Admins see collapsed per-bus name lists plus accounts with no bus yet, and can move individual accounts directly. Keep existing optional group/family import and trip copying. Individual selection or admin movement detaches only that account's family assignment marker; leaving a bus vacates its leadership.
- Migration `20261023000000_allow_self_service_bus_selection.sql` adds guarded self-selection, single-account admin movement, the minimal admin roster, active trip/bus reads and empty bus creation. Preserve private participant RLS, revoked direct writes, stable participant IDs and serialized mutations against trip archival. Apply remotely before client rollout; it has not been deployed here.
- Implemented in the bus route, `BusSelectionPanel`, `AdminBusRoster`, the existing admin panel/context, domain RPC types, Home and all three UI languages. Providers hide previous account/admin data immediately on scope changes and refresh through Realtime, reconnect, app focus and fallback.
- Validation: 69 targeted Jest tests pass; 33 committed SQL assertions pass using isolated PGlite PostgreSQL with local assertion functions instead of pgTAP. TypeScript and web export pass; lint has four existing warnings. Local SDK version check passes in offline mode; online Doctor reports the seven existing SDK-57 patch mismatches (20/21 checks). No dependency or native configuration changes. The browser smoke is updated but cannot even be listed without the stopped local Docker/Supabase environment; no full E2E, Supabase/pgTAP concurrency or device run. Per user instruction, no further tests or web checks.

## 23 October 2026: Preserve login after pauses

- On temporary startup refresh failures, recover the validated stored session identity from the existing SDK storage key. Never rewrite stale tokens or restore server-rejected credentials. Let explicit session reads distinguish an empty `INITIAL_SESSION` from a temporary outage; newer sign-in/sign-out events take precedence over delayed restoration.
- Keep native foreground auto-refresh and retry profile loading when the access token changes. Preserve existing profiles and navigation during background refreshes; server profile roles, RLS and mandatory checks remain authoritative.
- Scope ordinary sign-out to the current session; keep global revocation after password recovery. No backend, dependency or native configuration change and no new development build required for this fix. Updated clients must be delivered.
- Verify Android/iOS recovery, token renewal, rejected credentials, corrupt/removed storage and logout/account-switch races, including a reproduction with the installed Supabase SDK. Run required project checks. The exact reported Admin error, remote session settings and physical-device pause/restart behavior remain unverified.

## 23 October 2026: Back navigation after emergency notifications

- Give `/emergency` and `/emergency-dashboard` an explicit translated Back button on both iOS and Android. Use existing navigation history; otherwise replace the emergency route with Home, or the currently available startup/check-in route while guards restrict Home.
- Handle Android system Back only on active emergency routes without history, preventing an immediate app exit after a notification cold start. Preserve normal stack navigation, emergency access during mandatory checks and authentication/role guards.
- Keep verification focused on the existing navigation regression suite and required static checks; no additional broad test or web runs requested. Ship the updated client and verify a real push cold start on iOS/Android. No dependency, native configuration or backend changes.

## 22 October 2026: Database-controlled black Home screen

- Read `public.lock_app.lock` for `id = 1` independently of login. Default to `false`; `true` covers Home, its controls and native tabs with a plain black fullscreen modal. `false` dismisses it automatically. Keep other routes and existing startup/group-check guards intact.
- Preserve confirmed state across restart and failed reads using a validated local Boolean. Refresh through Realtime/reconnection, app/browser focus and a 30–40 second fallback; keep syncing while covered. Ignore stale reads and use the existing read timeout.
- Migration `20261022040000_add_home_screen_lock.sql` preserves existing values, sets the database default to `false`, seeds only a missing `id = 1`, grants anonymous/authenticated read access with RLS, denies client writes, and registers the table for Realtime. Apply before shipping the client. No native dependency/configuration change.
- Verify focused UI, sync/persistence/race and database permissions/default tests, TypeScript, lint, Expo alignment/Doctor and web export. Real native fullscreen and live Supabase-Realtime verification remain necessary.

## Phase 1: Architecture and project setup

Files to create or modify:

- `package.json`
- `package-lock.json`
- `app.json`
- `tsconfig.json`
- `AGENTS.md`
- `README.md`
- `docs/IMPLEMENTATION_PLAN.md`
- `src/app/_layout.tsx`
- `src/constants/theme.ts`

Risks:

- SDK/package drift if dependencies are manually pinned instead of installed with `npx expo install`.
- Expo SDK 57 requires a supported Node engine range. Node `23.x` can trigger engine warnings even when commands run.
- App config changes for location and maps may require a new development build.

Acceptance criteria:

- Project uses Expo SDK 57-compatible packages.
- App name and config reflect `Shia Ziyarah Iraq`.
- Expo Router, TypeScript strict mode, and path aliases work.
- Repo instructions define conventions, review rules, test commands, and done criteria.

Tests/checks:

- `node -v`
- `npm install`
- `npx expo install --check`
- `npx tsc --noEmit`
- `npm run lint`
- `npx expo-doctor@latest`

## Phase 2: Data models and seed content structure

Files to create or modify:

- `src/domain/types.ts`
- `src/data/places.ts`
- `src/data/recommendedActs.ts`
- `src/data/religiousContent.ts`
- `src/data/sourceReferences.ts`
- `src/data/catalog.ts`
- Future: `src/data/contentReview.ts`
- Future: `src/data/candidatePlaces.ts`

Risks:

- Accidentally presenting unverified religious content as authoritative.
- Mixing UI copy with religious content, making review and replacement difficult.
- Coordinates, opening hours, accessibility notes, and historical notes may be inaccurate without source review.
- Conditional places, such as sites listed only if verified, should not be seeded as verified without sources.

Acceptance criteria:

- Strong TypeScript models exist for `Place`, `RecommendedAct`, `ReligiousContent`, `SourceReference`, and `VerificationStatus`.
- Seed content is local and offline-available.
- Religious content uses placeholder text and source/reference fields until reviewed.
- Every recommended act is either sourced or marked `needs_review`.
- Conditional places are omitted or clearly marked as candidates until verified.

Tests/checks:

- `npx tsc --noEmit`
- Unit tests for catalog lookup and search once test tooling is added.
- Manual audit: no fabricated Arabic, transliteration, translation, hadith, or devotional claims.
- Manual audit: each content item has `verificationStatus` and `sourceReferences`.

## Phase 3: Navigation and base UI

Files to create or modify:

- `src/app/_layout.tsx`
- `src/app/(tabs)/_layout.tsx`
- `src/app/(tabs)/index.tsx`
- `src/app/(tabs)/map.tsx`
- `src/app/(tabs)/search.tsx`
- `src/app/(tabs)/bookmarks.tsx`
- `src/app/(tabs)/settings.tsx`
- `src/app/about.tsx`
- `src/app/sources.tsx`
- `src/app/disclaimer.tsx`
- `src/components/ui/*`
- `src/components/themed-text.tsx`
- `src/constants/theme.ts`

Risks:

- Tab and stack route conflicts if both root and grouped routes map to the same path.
- UI can become marketing-like instead of a usable app surface.
- Text may overflow in compact buttons, cards, or RTL contexts.
- Palette can become too one-note or fail contrast requirements.

Acceptance criteria:

- Main tabs exist: Home, Map, Search, Bookmarks, Settings.
- Stack screens exist: Place Detail, Reader, About, Sources, Disclaimer.
- Base UI includes accessible buttons, cards, sections, status badges, and light/dark themes.
- First screen is useful app functionality, not a landing page.
- Disclaimer is reachable from the UI.

Tests/checks:

- `npx tsc --noEmit`
- `npm run lint`
- Manual navigation through every route on iOS/Android/web.
- Screenshot review for mobile and desktop web widths.
- Accessibility checks for tap targets, labels, contrast, and dynamic text sizes.

## Phase 4: Map and place detail experience

Files to create or modify:

- `src/features/map/MapScreen.tsx`
- `src/features/map/MapScreen.web.tsx`
- `src/app/place/[slug].tsx`
- `src/features/places/openNavigation.ts`
- `app.json`
- `src/data/places.ts`
- `src/data/recommendedActs.ts`

Risks:

- iOS, Android, and web need separate map renderers: Apple Maps on iOS, locally bundled Leaflet/OpenStreetMap HTML hosted directly by `react-native-webview` on Android, and the schematic offline fallback on web.
- Location permission denial must not block place markers.
- Map tile availability can fail offline even though place data is offline.
- Native map/location changes require a development build, not just Expo Go in all cases.
- Navigation URLs vary by platform.

Acceptance criteria:

- iOS and Android maps show Iraq-centered markers for seeded places; Android is geographically bounded to Iraq and needs no paid map API key.
- Web shows a functional fallback map/list without importing native-only map modules.
- Users can request location, see denied-permission messaging, and still browse places.
- Tapping markers opens a preview with place name, city, description, details, navigation, and acts actions.
- Place detail shows metadata, recommended acts, visiting notes, accessibility notes, and review status.

Tests/checks:

- `npx tsc --noEmit`
- `npm run lint`
- Manual test: permission granted.
- Manual test: permission denied.
- Manual test: airplane/offline mode still shows local place data.
- Manual test: navigation URL opens correctly on iOS, Android, and web.

## Phase 5: Dua/Ziyarah reader

Files to create or modify:

- `src/app/reader/[slug].tsx`
- `src/data/religiousContent.ts`
- `src/features/reader/SegmentedReligiousText.tsx`
- `src/features/storage/useReaderPreferences.ts`
- `src/features/storage/useReadingPosition.ts`
- `src/components/ui/button.tsx`
- `src/constants/theme.ts`

Risks:

- Unverified religious text could accidentally be introduced.
- Arabic text layout may be wrong without RTL and typography checks.
- Copy/share can expose placeholder content without enough context.
- Reading-position saves can be too frequent and hurt performance.

Acceptance criteria:

- Reader shows title, type, review status, paragraph blocks, notes, and sources.
- Placeholder text is visibly used where verified content is unavailable.
- Every paragraph keeps Arabic, transliteration, and German translation in one structured record.
- Arabic uses RTL writing direction; all three text components have separate persistent font sizes and visibility switches.
- Reader display controls are collapsed behind a settings icon.
- Bookmark, copy, share, and reading-position persistence are implemented.
- Source references are shown or clearly marked pending review; the Reader does not link to an external full-text page.

Tests/checks:

- `npx tsc --noEmit`
- `npm run lint`
- Manual test: font size increase/decrease.
- Manual test: copy and share actions.
- Manual test: bookmark reader entry.
- Manual audit: no unverified religious content beyond approved placeholders.

## Phase 6: Search and bookmarks

Files to create or modify:

- `src/app/(tabs)/search.tsx`
- `src/app/(tabs)/bookmarks.tsx`
- `src/data/catalog.ts`
- `src/features/storage/useBookmarks.ts`
- Future: `src/features/search/searchIndex.ts`

Risks:

- Search may not normalize Arabic, English, and transliteration well enough.
- Bookmarks can become stale if slugs change.
- Search results for recommended acts need a route target even when content is pending.

Acceptance criteria:

- Search covers places, cities, content, and recommended acts.
- Search supports filters for all, places, content, and acts.
- Results include verification status.
- Bookmarks persist locally for places and content.
- Empty states are clear and useful.

Tests/checks:

- `npx tsc --noEmit`
- Unit tests for `searchCatalog` once test tooling is added.
- Manual test: search by city, alternative name, content type, and act type.
- Manual test: add, revisit, and clear bookmarks.

## Phase 7: Offline persistence

Files to create or modify:

- `src/features/storage/persistentState.ts`
- `src/features/storage/useBookmarks.ts`
- `src/features/storage/useReaderPreferences.ts`
- `src/features/storage/useReadingPosition.ts`
- Future: `src/features/storage/sqliteContentStore.ts`
- Future: `src/features/storage/contentMigrations.ts`
- `app.json`

Risks:

- AsyncStorage is enough for preferences/bookmarks, but larger reviewed content may need SQLite migrations.
- Persisted schema changes can break older installs.
- Offline map tiles are not guaranteed unless a tile strategy is added.

Acceptance criteria:

- Seeded places and placeholder religious content are bundled locally.
- Bookmarks, reader preferences, and reading positions persist locally.
- SQLite should only be added once structured content has a concrete schema and migration need.
- Offline UI states explain what is available without internet.

Tests/checks:

- `npx tsc --noEmit`
- Manual test: restart app and verify bookmarks/preferences remain.
- Manual test: offline mode with bundled data.
- Future migration tests for SQLite schema changes.

## Phase 8: i18n and RTL support

Files to create or modify:

- Future: `src/i18n/index.ts`
- Future: `src/i18n/locales/en.ts`
- Future: `src/i18n/locales/ar.ts`
- Future: `src/features/reader/ReaderTextBlock.tsx`
- `src/app/reader/[slug].tsx`
- `src/components/themed-text.tsx`
- `src/constants/theme.ts`

Risks:

- Arabic and English layout can conflict in mixed-direction text.
- Transliteration search needs normalization beyond simple lowercase matching.
- Font fallback may render Arabic poorly on some devices.
- App-wide RTL requires careful layout testing.

Acceptance criteria:

- Reader supports RTL Arabic text blocks.
- UI strings are ready to move out of components into locale files.
- Search strategy accounts for Arabic, English, and transliteration fields.
- Typography choices work for Arabic readability.

Tests/checks:

- Manual Arabic rendering review on iOS and Android.
- Manual dynamic type checks.
- Manual RTL layout pass once app-level locale switching is introduced.
- Future unit tests for search normalization.

## Phase 9: Testing and QA

Files to create or modify:

- `package.json` with the Expo-supported Jest preset
- `src/data/catalog.test.ts`
- `e2e/phase7-smoke.spec.ts`
- `playwright.config.ts`
- `src/features/errors/AppErrorBoundary.tsx`
- `.github/workflows/ci.yml`
- Existing app/data files as test coverage grows

Risks:

- Production behavior can regress without automated coverage.
- Native map/location behavior is hard to test only with unit tests.
- Religious content review needs human workflow checks in addition to automated checks.

Acceptance criteria:

- TypeScript and lint pass.
- Jest covers catalog logic, AuthContext, BusManagementContext, GroupCheckContext, QuestionRoundContext, persistent state, rendered route guards, offline provider startup and the global Error Boundary.
- Coverage gates require at least 50% global line coverage and 80% per auth/bus-management/group-check/question-round context.
- Seven local Playwright full-stack smokes cover registration/login, password recovery, the public offline guide, group check, question round, bus management and role changes.
- Unhandled React render errors show a local fallback without an external monitoring dependency.
- Manual QA checklist covers navigation, map, permissions, reader, search, bookmarks, offline behavior, dark mode, and accessibility.
- CI runs required checks before merging.

Tests/checks:

- `npx tsc --noEmit`
- `npm run lint`
- `npm test`
- `npm run test:coverage`
- `npm run test:e2e` with local Supabase and Chrome.
- Manual device QA on iOS and Android.

## Phase 10: App-store readiness

Files to create or modify:

- `app.json`
- `assets/images/*`
- `eas.json`
- Future: `store/metadata/*`
- Future: `privacy-policy.md`
- Future: `support.md`
- Future: `src/app/privacy.tsx`

Risks:

- Current starter assets are not final brand assets.
- Location permission copy must be accurate and minimal.
- Privacy disclosures must match real data collection.
- App-store screenshots must not imply verified religious content that is still pending review.
- Native dependency changes require development and production rebuilds.

Acceptance criteria:

- Final app icon, adaptive icon, splash screen, and brand assets are in place.
- iOS and Android bundle identifiers are configured.
- Privacy policy, support URL, content disclaimer, and source policy are ready.
- EAS Build profiles exist for development, preview, and production.
- Store metadata accurately describes placeholder/review status where relevant.

Tests/checks:

- `npx expo-doctor@latest`
- `eas build --profile preview --platform ios`
- `eas build --profile preview --platform android`
- Manual app-store metadata review.
- Manual TestFlight/internal testing pass.

## Phase 11: Bus management

Files to create or modify:

- `src/app/bus.tsx`
- `src/app/admin.tsx`
- `src/features/bus-management/*`
- `src/app/admin.tsx`
- `src/domain/database.ts`
- `supabase/migrations/20260827000000_add_bus_management.sql`
- `supabase/migrations/20260906000000_redesign_bus_trip_assignments.sql`
- `supabase/tests/database/phase8_bus_management*.test.sql`
- `e2e/phase7-smoke.spec.ts`

Acceptance criteria:

- Admins create one active intermediate trip within the overall pilgrimage and named buses; every newly created bus requires a registered leader.
- Admins assign either one registered person or an entire account family to a bus. After a family assignment, its members are not offered as individual choices.
- Since 19 October 2026, whole independent groups are the default assignment choice. Show existing groups without requiring search, include all current members and leaders, and resolve them atomically through `admin_assign_trip_group`. Existing participant IDs and family units are preserved; a group leader becomes bus leader as described below; reject conflicting leaders, family splits, ended trips and open boarding without partial writes. Later group edits require explicit reimport; existing trip copying retains the resulting participant snapshot.
- The active intermediate trip can be collapsed and ended. With none active, admins can start empty or copy buses, leaders and person/family assignments from an ended intermediate trip without copying boarding state.
- Participant records keep an internal legacy key for relational compatibility, but the current workflow neither asks for nor displays that key.
- Participants report `on_way`, `boarded` or `problem` only for their account-backed assignment.
- Admins see not-confirmed participants and may set any participant status manually.
- Realtime, focus and fallback refreshes retain the latest optimistic state and ignore stale reads.
- An expired authenticated session is refreshed once before retrying a participant or admin status mutation; final errors refresh the authoritative state and remain actionable in the UI.
- Concurrent response and close operations produce a fully ordered result without post-close writes.
- The public offline guide remains independent from Supabase and the bus route remains session-protected.

Tests/checks:

- Jest context/state and protected-route tests.
- Fresh local migration rebuild, DB lint and pgTAP RLS/RPC/concurrency tests.
- Existing Playwright smoke covers trip creation and assignment display. Boarding steps were removed on 19 October 2026.
- Web, iOS and Android JavaScript exports.

## Phase 12: Trip destinations and navigation

Since 13 October 2026, the current itinerary point, its admin editor, Home entry, `/guide` route, participant reports, problem acknowledgements and offline outbox are removed from the client. Historical migrations, database types, tables and RPCs remain for existing data and older clients.

Files:

- `src/features/trip-guidance/*` (the historical folder/provider name now covers navigation destinations only)
- `src/app/admin.tsx`
- `src/features/map/*`
- `src/features/i18n/i18n.tsx`
- `supabase/migrations/20260828120000_add_trip_navigation_destinations.sql`
- `supabase/migrations/20261007000000_separate_navigation_from_intermediate_trips.sql`
- `supabase/migrations/20261111030000_sync_navigation_destination_removals.sql`

Acceptance criteria:

- `Trips & buses` contains bus management and group/person/family assignments. Boarding is removed as of 19 October 2026.
- The admin dashboard exposes `Reiseziele auf Karte markieren` / `Mark trip destinations on the map` as its own section, with a corresponding Arabic label. Admins create, edit and archive multiple named destinations without an active intermediate trip and select coordinates on a platform-specific map or through one foreground location request.
- Every signed-in account sees active destinations as distinct map markers, can open their list and use external navigation. Destinations remain visible when an intermediate trip ends or is deleted.
- A validated user-scoped destination cache survives restart and initial read failures; a successful server response, including an empty list, replaces it authoritatively.
- The provider reads only active navigation destinations and subscribes to their authenticated-readable revision signal so archived rows need not remain readable. Subscription/reconnection, focus and staggered fallback refreshes reconcile missed events without trip or participant reads.
- The independent daily program remains available on Home and `/program`.

Tests/checks:

- Existing destination-cache, provider, navigation, admin destination editor and public offline-start tests.
- TypeScript, lint, Expo dependency alignment, Expo Doctor and web export.
- No database migration or new native dependency was required for the historical itinerary-client removal. Destination removal synchronization additionally requires the revision migration above before releasing the updated client.

## Phase 13: General alarm and escalation (historical boarding)

Boarding was removed on 19 October 2026; the criteria below document the retained legacy backend. The current client only retains notifications for independent wake-up calls and emergencies. See the retirement section below.

Files to create or modify:

- `src/app/bus.tsx`
- `src/features/bus-management/*`
- `src/features/general-alarm/*`
- `src/domain/database.ts`
- `src/features/i18n/i18n.tsx`
- `supabase/migrations/20260827130000_add_bus_boarding_read_status.sql`
- `supabase/migrations/20260827140000_add_general_alarm.sql`
- `supabase/migrations/20260827150000_enforce_general_alarm_status_order.sql`
- `supabase/functions/dispatch-general-alarm/*`
- `supabase/tests/database/phase10_general_alarm.test.sql`
- `docs/GENERAL_ALARM.md`

Acceptance criteria:

- Since 8 October 2026, the standalone `Wake-up call` dashboard section sends immediately or schedules multiple messages without a trip, bus or group dependency. As clarified on 14 October, date/time entry, editing and display use the sender's current device time zone, including the offset for the scheduled date. Scheduling still stores an absolute UTC instant; existing calls retain their activation time. Future calls can be edited or cancelled. The authenticated server scheduler activates due calls and captures recipients at activation. Users acknowledge once; admins see acknowledgement totals and close the call. The former departure alarm remains a separate boarding workflow under `Trips & buses`.
- Since 22 October 2026, immediate and scheduled wake-up pushes use the supplied `assets/sounds/weckruf.mp3` recording, converted in full to iOS-compatible PCM `weckruf.wav` and bundled through the notifications plugin. Match `sound: 'weckruf.wav'` and the new immutable Android channel `wake-up-calls-v1` in the client and shared dispatcher. Keep emergency sounds unchanged. Install and open new native builds before deploying both wake-up dispatcher Functions; old builds lack the new sound/channel. No schema, dependency or cron change. See `docs/GENERAL_ALARM.md` for conversion and rollout.
- Participants confirm `read`, `on_way` and `boarded` in sequence for their account-backed assignment; `problem` remains available as an exception path.
- A missing next stage becomes due after five minutes. Native clients reconcile bounded local reminders, while an idempotent server dispatcher claims at most one Expo push attempt per device, participant, stage and reminder window.
- Push tokens are never client-readable. Registration is profile-bound, dispatch requires a verified admin or scheduler secret, and privileged claims/completions are limited to `service_role`.
- The admin overview shows confirmed and missing totals, every outstanding participant, per-bus closure readiness, urgency near departure and an explicit manual escalation action.
- Expo ticket acceptance is not presented as guaranteed device delivery. UI and documentation preserve iOS, Android, Expo Go, user-setting and powered-off-device limitations.
- Web remains functional without importing the native notification module.

Tests/checks:

- Jest tests for stage order, reminder timing, bus closure summaries and dispatcher authorization/results.
- Fresh local migration, DB lint and pgTAP tests for token secrecy, grants, escalation, read acknowledgements and idempotent five-minute claims.
- Web/iOS/Android exports and a new native development build.
- Real-device push and weak-network test after EAS credentials, Remote migration, Edge Function and scheduler are explicitly deployed.

## Phase 14: Daily program

Files to create or modify:

- `src/features/daily-program/*`
- `src/app/admin.tsx`
- `src/app/(tabs)/index.tsx`
- `src/app/program.tsx`
- `src/app/_layout.tsx`
- `src/domain/database.ts`
- `src/features/i18n/i18n.tsx`
- `supabase/migrations/20260828130000_add_daily_program.sql`
- `supabase/migrations/20260922000000_separate_daily_program_from_intermediate_trips.sql`
- `supabase/migrations/20261022020000_allow_extensible_daily_program.sql`
- `supabase/migrations/20261029010000_schedule_daily_program_push.sql`
- `supabase/migrations/20261029170000_manage_daily_program_push.sql`
- `supabase/migrations/20261029180000_schedule_daily_program_items.sql`
- `supabase/tests/database/daily_program.test.sql`
- `supabase/tests/database/daily_program_push.test.sql`
- `supabase/functions/_shared/daily-program-dispatch/index.ts`
- `docs/DAILY_PROGRAM_PUSH.md`
- `e2e/phase7-smoke.spec.ts`

Acceptance criteria:

- Admins can publish one day or append any number of consecutive days with “Add another day”, preserving existing form entries. New planning starts after the latest published date, with an editable start date. A last added day can be deselected without deleting published data. Each date has an optional heading and a separate organizational program; saving remains atomic. The additive migration `20261022020000_allow_extensible_daily_program.sql` removes the former fourteen-day batch limit without changing authorization or existing rows.
- The daily program covers the complete pilgrimage and stays independent of the individual trips managed under Trips & buses.
- One row per calendar date is updated atomically through an authenticated admin RPC; direct client writes remain unavailable.
- Every signed-in account can read the whole-journey program without an active intermediate trip or bus assignment.
- Home shows a compact preview of today's program. Opening it shows today and all published upcoming days in chronological sections with structured agenda lines, without a seven- or fourteen-day display limit.
- The last validated per-user program snapshot is available immediately after restart while the server refresh continues in the background; an empty successful response remains authoritative.
- Realtime, app focus and staggered fallback refreshes retain the last visible data during background read failures.
- Calendar helpers use local dates and reject invalid ISO dates without shifting a day through UTC conversion.
- Since 29 October 2026, admins publish programs first and then open the overview from Home. Every persistent agenda subpoint has its own admin-only clock and independent push setting; the day heading has no clock. A compact card defaults to the current local date/time and follows the current minute until manual editing. Saved timestamps retain their exact instant. The current minute is valid through server `now()`, future local selections resolve their date-specific offset and store UTC. Persistent `daily_program_items` IDs distinguish duplicates, survive insertion/reordering of unchanged text, and cancel pushes when a line is removed or rewritten. Publishing creates no pushes; the item-specific scheduling RPC never overwrites content. The existing authorized minutely scheduler claims at most 100 devices per item once; the push body contains only the selected item and optional program heading. Apply all three daily-program push migrations, including `20261029180000_schedule_daily_program_items.sql`, and redeploy `dispatch-general-alarm` before client rollout. Legacy day-wide jobs are cancelled rather than assigned to an arbitrary item. No remote deployment was performed. See `docs/DAILY_PROGRAM_PUSH.md`.
- German, English and Arabic UI copy plus loading, empty, validation and sync-error states are present.

Tests/checks:

- Jest context and local-date helper tests plus the public offline-provider test.
- Local migration, DB lint and pgTAP tests for anonymous denial, authenticated reads, admin-only batch writes and same-date updates.
- Playwright full-stack smoke selectors reflect appending a second day and opening the full program. The full-stack suite was not run for the 22 October extension.
- TypeScript, lint, Expo Doctor and web export.

## Phase 15: Trip groups and consent-based leader location

Files to create or modify:

- `src/app/group.tsx`
- `src/app/admin.tsx`
- `src/app/(tabs)/index.tsx`
- `src/app/_layout.tsx`
- `src/features/trip-groups/*`
- `src/domain/database.ts`
- `src/features/i18n/i18n.tsx`
- `src/features/navigation/routes.ts`
- `supabase/migrations/20260830000000_add_trip_groups_and_location_requests.sql`
- `supabase/tests/database/trip_groups.test.sql`

Acceptance criteria:

- Admin `Groups & group leaders` creates, edits and deletes independent account groups without requiring an intermediate trip or bus. Admins add individuals or whole account families; family expansion and conflict detection are atomic. One account belongs to at most one group.
- Keep person/family search text and matching choices visible after selection so admins can select several results in succession. Preserve selections across search changes and save them together through the existing group RPC.
- Group names can be a single character, including a digit or Arabic letter. A name is still required, trimmed and limited to 80 characters. Migration `20261015000000_allow_short_organization_group_names.sql` updates both the table constraint and admin RPC without changing existing rows or authorization. Verify create/rename, boundaries and permission checks locally before remote rollout.
- Every group has one or more registered leaders who are also members. Group leadership does not grant global admin access.
- Any app role, including an admin, can be a member or leader directly through its registered account. Admins see only their own assignments on Home and `/group`, while `/admin` retains the complete overview.
- Admins can request only a selected group leader’s location. Each leader sees only their own request; ordinary members cannot be targeted. Re-requesting creates a fresh request ID and clears previously shared coordinates.
- Only the addressed current leader sees and answers the request. The leader can decline without granting device permission or explicitly share one foreground location.
- There is no background or continuous tracking. Shared coordinates are readable only by the leader and admins, expire from client access after fifteen minutes, and are removed when the group changes or is deleted.
- Group members can see their group and its member list but cannot read location requests or coordinates.
- Home highlights a pending request for the leader, and `/group` remains session-protected with a validated login return route.
- Realtime, app focus and a staggered fallback keep group state current. German, English and Arabic UI copy covers loading, empty, permission, decline, expiry and error states.

Tests/checks:

- Jest state, route and public offline-provider tests.
- Fresh local migration, DB lint and pgTAP tests for grants, role boundaries, unique membership, explicit sharing, overwrite and deletion.
- TypeScript, lint, Expo dependency alignment, Expo Doctor and web export.
- Manual iOS/Android checks for foreground permission grant/denial, Realtime delivery and fifteen-minute expiry on a signed build.

## Phase 16: Account families, luggage, and SIM-card counts

Files to create or modify:

- `src/features/account-families/*`
- `src/features/auth/*`
- `src/app/account.tsx`
- `src/app/admin.tsx`
- `src/domain/database.ts`
- `src/features/i18n/i18n.tsx`
- `supabase/migrations/20260830010000_add_account_families_and_luggage.sql`
- `supabase/migrations/20260902000000_add_profile_sim_card_count.sql`
- `supabase/tests/database/account_families_and_luggage.test.sql`
- `supabase/tests/database/profile_sim_card_count.test.sql`

Acceptance criteria:

- Since 24 October 2026, choosing family coverage requires a first name, last name and date of birth for every additional traveller without their own phone. Start with one member, add via a plus button, remove by stable ID down to one, and derive signup `party_size` from the list plus the owner. Validate 1–80 characters per trimmed name and at most 49 additional people; preserve drafts across coverage switches/errors and lock controls while submitting. Birth dates use DD.MM.YYYY with automatic separators, Arabic/Persian digit normalization, actual calendar/leap-year validation and future-date rejection; transmit/store YYYY-MM-DD without time-zone conversion. Send only an empty list for individual coverage. Supply DE/EN/AR copy, accessible labels, RTL name inputs and LTR date digits.
- Migration `20261024020000_capture_registration_family_members.sql` captures `family_members` in a private profile insert trigger within the existing signup transaction, including email confirmation, without replacing existing signup/name/age logic. Revalidate/normalize names and derive the count on the server. Keep existing profiles and older clients at `[]` without changing their party size. This registration snapshot is separate from admin-managed account families; later party-size/auth-metadata edits do not rewrite it. Existing profile read permissions/RLS apply, no new client write permission is granted, and owner deletion removes the names. The client currently has no later roster display/editing flow. Apply the migration before shipping the client; not applied locally in Supabase or remotely in this task.
- Follow-up migration `20261024030000_capture_family_birth_dates.sql` extends the existing private insert trigger to validate supplied ISO calendar dates, reject invalid/future dates and preserve them with their member. Retain existing snapshots and support older clients omitting birth dates; never infer dates from ages. New clients require a date for every additional member. Existing RLS/write permissions and deletion behavior apply. Both family migrations must be applied in order before shipping; neither was applied locally in Supabase or remotely in this task.
- Follow-up clarification, superseded on 29 October: require a birth date after the names for the registering owner in both individual and family coverage, and for every additional family member. Derive completed ages from dates instead of asking for age separately; retain the 0–120 range, birthday and leap-day boundaries. Reuse `BirthDateField`; preserve existing drafts, submit locks, multilingual accessibility and error handling. The existing registration E2E step includes the mandatory owner date and no longer enters an age; it was not executed.
- Migration `20261024040000_capture_birth_dates_and_ages.sql` adds nullable `profiles.birth_date` and captures the owner's supplied date atomically in a private insert trigger. Check the matching owner age with either numeric or historical text age columns. Preserve older age-only clients; a date-only signup can derive its age without inventing birth dates. Extend member capture to validate/persist supplied numeric ages and check them against supplied dates. Keep legacy member payloads and stored snapshots unchanged. No new client write permissions. Apply all three registration migrations in order before shipping; not applied locally in Supabase or remotely in this task.
- Registration validation after the clarification: 91 targeted Jest tests, TypeScript, lint (four existing warnings), web export and diff checks pass. Eighty committed SQL assertions (28 family, 20 birth-date and 32 combined date/age checks) pass for both numeric-age and existing text-age schemas in isolated PGlite PostgreSQL using actual migrations and local pgTAP assertion replacements, plus preservation of existing profiles/rosters with null owner dates and reapplication of the earlier birth-date migration. Offline Expo dependency check passes with its caveat; online Doctor retains the seven known SDK-57 patch mismatches (20/21). Manifest/lockfile unchanged; no dependency/native configuration change or extra development build, and no full Supabase/E2E/device run.
- Since 22 October 2026, registration requires separate first and last names, saved as `profiles.name` and `profiles.surname` by the auth signup trigger. Migration `20261022000000_add_registration_first_and_last_names.sql` supports both the legacy `display_name` schema and the supplied `name`/`surname` schema, retaining `display_name` for existing reads and RPCs. Preserve unsplit legacy names and nullable legacy surnames. Apply the migration before client rollout.
- Migration `20261022131422_allow_single_character_profile_names.sql` permits first names and display labels of 1–80 characters, rejects blank names, and preserves single-character first names during signup. Replace both profile name checks because the historical remote `profiles_display_name_check` targets `name`. Keep manual edits synchronized with `display_name`; align all three UI validation messages.
- Registration derives age in completed years (an integer from 0 to 120) from the required birth date. The separate migration `20261022010000_add_registration_age.sql` stores validated auth metadata in nullable `profiles.age`; preserve `null` for existing accounts and older clients without an age. This column records age at registration; the admin list now calculates current age from the stored birth date. Apply after the name migration.
- Registration requires a luggage count from `0` to `50`; the value covers every person represented by the account. Existing accounts default to `0`.
- Registration accepts a required SIM-card count from `0` to `50`; the value covers every person represented by the account. Existing accounts default to `0`.
- Signed-in users can update only their own luggage count from the account page reached through Settings.
- Signed-in users can update only their own SIM-card count from the account page reached through Settings.
- Admins can create, rename and delete named account families and assign registered user accounts to them.
- One account belongs to at most one account family. Assigning it elsewhere moves it atomically, while deleting a family preserves the accounts and clears their assignment.
- Account families remain separate from `party_size` and trip groups and can be selected as one bus-assignment unit.
- Direct family writes remain unavailable to clients. Minimal authenticated admin RPCs handle management, and RLS lets members read only their own family name without exposing other memberships.
- German, English and Arabic UI copy includes loading, validation, empty, move, success and error states.
- The admin people overview shows registered accounts, represented people, brother/sister account counts, legacy accounts without a member type, created families, total suitcases and total SIM cards. Per-account details show member type and SIM-card count.

Tests/checks:

- Jest tests for luggage and SIM-card parsing, registration metadata, own-account updates and admin summary totals.
- Additive local migration, DB lint and pgTAP tests for grants, RLS, admin-only family management, atomic moves and deletion.
- TypeScript, lint, coverage validation, Expo Doctor and web export.
- Manual iOS/Android/Web checks for registration, account updates, family moves, small widths, themes, languages and dynamic text.

## Phase 17: Video intro and language selection (updated 29 November 2026)

Files to create or modify:

- `src/app/onboarding.tsx`
- `src/app/(tabs)/_layout.tsx`
- `src/app/_layout.tsx`
- `src/features/onboarding/*`
- `src/features/auth/AuthFormScreen.tsx`
- `src/features/i18n/i18n.tsx`
- `src/features/navigation/routes.ts`
- `assets/videos/*`

Acceptance criteria:

- On Android and iOS, normal launches open the bundled introduction video after the native splash and the session check. Signed-out users complete the intro before the login or registration form. A direct registration link opens the registration form after the intro. Signed-in users continue to their authorized app screen. The web intro follows sign-in.
- Ask for a language only while no valid saved language exists. Show no Continue button on this first-run screen: tapping a language persists it and directly requests the transition. Disable language buttons and show the chosen language as busy while startup checks settle. Video end alone must not accept the default language. Existing saved languages count as completed selection.
- Later launches show only the video playing once and an immediately visible Continue button at the bottom. Automatically continue on `playToEnd`. Keep Continue outside all entrance animations and hide it during first-run language selection.
- Keep the video mounted while an end/skip request waits for initial authentication and mandatory-check loading. Then release the intro guard once, letting the navigator choose Home or a real check-in/profile-error screen directly. Avoid a redundant router replacement and the green startup fallback. Use the Home theme background beneath the normal video surface; retain the readable brand fallback on playback errors.
- A root-scoped provider remembers intro completion only for this launch. Do not read or write the old persisted completion flag; do not replay the intro on ordinary navigation or background resume in the same process.
- Registration offers account creation and sign-in for existing accounts. Since 2 November 2026, all guide content requires a verified account; no guest path is available.
- A video playback failure never blocks language selection or Continue.
- Login, registration, and password recovery are public. Direct password-recovery links and verified emergency deep links can open independently of the intro.

Tests/checks:

- Jest tests for per-launch intro state, restored-account startup and mandatory-check guards.
- Playwright smoke through first-run web language selection after sign-in. Reload shows the video with an immediate Continue button, and the video-ended event opens Home automatically.
- TypeScript, lint, Expo dependency alignment, Expo Doctor and web export.
- Manual iOS/Android/Web checks for fullscreen cropping, muted autoplay, small widths, themes, languages and Arabic text direction.

## 8 October 2026: Independent groups and wake-up calls

- Migration `20261008000000_independent_groups_and_wake_up_calls.sql` preserves legacy data and imports active group assignments without old location consent.
- `organization_group*` tables reference accounts directly. Family selections resolve current family accounts on save; later family edits do not silently change saved group memberships.
- The independent `wake_up_call*` tables persist recipients and acknowledgements. `dispatch-wake-up-call` verifies admin authorization and claims each registered device once. Notification taps open `/alarm`.
- The client retains boarding under `Fahrten & Busse`; its former alarm component is now `AdminBoardingPanel`.
- Validation is deliberately focused: TypeScript, lint, SDK checks, web export, existing group-state assertions and the new database authorization/lifecycle checks. No full coverage or end-to-end suite is required for this request.
- Migration is applied locally. Remote migration/function deployment and physical-device delivery verification remain pending.

### Scheduled wake-up calls

- `20261008010000_schedule_wake_up_calls.sql` adds absolute scheduled/activation timestamps, keeps existing calls and permits several planned or active calls. Normal users cannot see or acknowledge future calls.
- The existing minutely scheduler authenticates through `dispatch-general-alarm` and executes the shared wake-up dispatcher even without an active boarding or open app. No new secret or client background task is required.
- Due activation locks the same call row as edit/cancel operations. Cancelled and future calls are excluded. Each recipient/device is claimed once; accounts created after planning are included at activation.
- The admin form offers Now/Schedule, local device date/time (clarified on 14 October), an editable planned list and separate active calls. Nonexistent local times at a daylight-saving transition are rejected; repeated local times resolve to the first occurrence. The user panel acknowledges each active call independently.
- Only focused date/time, authorization and scheduling lifecycle checks are added. Both Functions must be deployed with the new migration; existing cron configuration must remain enabled.

## 13 October 2026: Scholar role and anonymous question management

- Add `scholar` to the app-role enum in its own migration before referencing it in the question-permissions migration. Admins assign it through the existing audited role RPC, preserving last-admin protection and the `user` signup default.
- Admins and scholars can read anonymous questions, check them off, and open or close rounds. Scope RLS and management RPCs through `can_manage_question_rounds`; preserve `is_admin` and all unrelated administrative boundaries.
- As clarified on 14 October, expose `/question-round-management` only in Settings for scholars, including when no round is open. Admins retain question management in the admin dashboard. Home has no management link. Retain the participant submission route, session/role guards and the normal non-admin mandatory-check flow.
- Preserve anonymous question rows, private submission counters, five-question limits and cleanup on closure. Provide German, English and Arabic role labels, management links and recipient explanations.
- Run required TypeScript, lint, SDK compatibility, Doctor and web-export checks plus focused role-authorization checks. No additional full coverage, E2E or device suite for this request.
- Both migrations are applied and tested locally; remote application and updated client delivery remain pending. No native configuration or dependency change requires a new development build.

## 15 October 2026: Clear group and trip labels

- Name the independent admin sections `Gruppen & Gruppenleitung` / `Groups & group leaders` and `Fahrten & Busse` / `Trips & buses`, with corresponding Arabic labels.
- Use the same trip terminology in creation, copy, archive, status and help text. Boarding instructions point directly to Trips & buses.
- Group editing, empty and deletion copy describes registered accounts and families without an active-trip prerequisite. Remove obsolete group/trip prerequisites from the dictionaries.
- Selected group leaders have a separate red X with a 44-point minimum touch target. Removing leadership requires confirmation on native and web; cancellation preserves the selection. The account remains selected as a member, and changes take effect when the group is saved. Leader search only adds leaders. Translate the confirmation and accessible button labels into all three languages.
- Preserve separate group memberships, leaders, bus assignments and bus leaders. Whole-group assignment is implemented by the 19 October extension below.
- Update README, context, boarding documentation and existing E2E selectors. This copy change requires no route, backend, dependency or native configuration changes and no new development build.

## 19 October 2026: Complete and delete emergencies

- Follow-up layout: use neutral cards, a narrow unread accent, compact header metadata/status and one wrapping row for Read/Complete/Delete. Add an optional compact button size with 44-point minimum targets; keep the default size elsewhere. Preserve confirmation, pending/error states and role enforcement. Translate short action labels in all three languages; no additional tests for this reversible layout adjustment.
- Medical and organization staff can complete their own team's emergencies; admins can complete either type. Only admins can permanently delete open or completed emergencies, with confirmation on native and web. Enforce current profile roles and team scope in authenticated RPCs; direct writes remain unavailable.
- Migration `20261019000000_manage_emergency_requests.sql` adds a shared completion timestamp and nullable actor reference, extends both read RPCs and preserves existing visibility. Completion is idempotent under a row lock; deletion cascades to recipients and private push logs. Personal read receipts remain independent.
- Expose actions and status in both emergency inbox screens, show completion to senders and exclude completed emergencies from unread Home alerts. Provide translated pending/error states and Realtime/focus/fallback refreshes with stale-read invalidation after successful writes.
- Apply and verify locally with focused authorization/lifecycle and action tests plus the required TypeScript, lint, SDK, Doctor and web checks. Per user request, no additional full coverage, E2E or device suite. Remote migration and client delivery remain required; no new native dependency or development build is needed.

## 19 October 2026: Assign existing groups to buses

- Default to whole groups from `Groups & group leaders` in the bus-assignment editor. Display leaders, account/person totals and the selected member list. Keep person and family assignment available, with German, English and Arabic loading, empty, error, boarding-lock and success states.
- Migration `20261019010000_assign_organization_groups_to_buses.sql` adds an authenticated admin RPC using the existing group/bus transaction locks and a trip row lock shared with boarding creation/archival. Resolve current registered members, reuse assignment IDs and family markers, and reject bus-leader conflicts and family splits atomically. Group membership and leadership remain unchanged; the result is an explicit snapshot, including when copied to the next trip.
- Run only focused assignment/authorization checks and the required TypeScript, lint, SDK, Doctor and web-export checks. Per user request, no extra coverage, full E2E or device suite. Apply locally; remote migration and client delivery remain pending. No native configuration or dependency change.

## 19 October 2026: Remove boarding

- Remove the admin boarding panel, participant status actions, countdowns and escalation UI. Home and `/bus` display bus assignments. Keep independent group import, wake-up calls and emergencies.
- The bus provider reads/subscribes only to trips, buses and participants; remove boarding response mutations. The notification provider no longer depends on bus state and cancels old local boarding reminders on startup/user changes. Preserve device registration and wake-up/emergency push navigation.
- Apply `20261019020000_retire_bus_boarding.sql` locally and before client rollout remotely. Close open boardings and revoke client execution of `admin_start_bus_boarding`, preserving historical data. The existing scheduler continues delivering independent wake-up calls without a Function redeploy.
- Adapt existing tests and E2E steps to assignment-only behavior; no new suites or full coverage/E2E/device run per user request. Run required TypeScript, lint, SDK/Doctor and web-export checks. No dependency or native configuration change.

## 19 October 2026: Group leader becomes bus leader

- Importing a group also sets its sole leader as the bus leader automatically. When several group leaders exist, require one explicit choice. Show the incoming leader before saving; replacing a bus leader retains the previous leader's participant assignment.
- Migration `20261019030000_use_group_leader_as_bus_leader.sql` adds a four-argument RPC that validates the current group leadership and saves membership assignments plus bus leadership atomically. Preserve admin checks, family units, participant IDs and conflicts with leaders of other buses. Keep the three-argument signature for older clients: infer only a sole leader and reject ambiguous choices. Existing trip copying preserves the assigned bus leader.
- Apply locally and before updated-client delivery remotely. Existing assignments are not changed retroactively. Provide German, English and Arabic selection/validation text and update the domain RPC arguments. Use only the existing focused UI/SQL suites and required project checks; no full coverage/E2E/device run. No native or dependency changes.

## 22 October 2026: Question rounds for brothers or sisters

- Require admins and scholars to select brothers or sisters explicitly before opening a round. Persist and display the audience. Home offers submission only to matching registered accounts; direct links show a clear denial for other accounts and accounts without a member type. Translate selection and participation states into German, English and Arabic.
- Add `20261022030000_target_question_rounds_by_member_type.sql`, domain types and selects together. The opening RPC requires `p_target_member_type`; its legacy no-argument signature rejects opening without a choice. Submission checks the current profile assignment on the server for every role, including admins and scholars. Management rights for both audiences remain unchanged.
- Preserve the single-open-round constraint, submission/closure row locking, five-question limit, anonymous question rows and private counter cleanup. Retain historical rounds with an unknown audience and deny further submissions until management closes and reopens them with a choice; never guess an audience or delete history.
- Run focused UI/context and database authorization/lifecycle checks plus required project checks. Apply the migration before updated-client delivery. No dependency or native configuration changes and no new development build required for this feature.
