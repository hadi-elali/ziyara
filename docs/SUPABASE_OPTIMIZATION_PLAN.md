# Priorisierter Supabase-Maßnahmenplan

**30.11.2026 · Entscheidungsgrundlage vor der Implementierungsfreigabe.** Produktionscode, Daten, Deployments und Zeitpläne wurden im Audit nicht verändert. Die angegebenen Aufwände gelten als Richtwerte für fokussierte Implementierung und Prüfung. Datenschutzentscheidungen und Datenbereinigung brauchen eine gesonderte Freigabe.

Der [Implementierungsstand vom 1. Dezember 2026](#lokale-abnahme-und-produktionsfreigabe) dokumentiert die in diesem Auftrag umgesetzten Teile.

## Unbedingt notwendige Änderungen · P0

### P0.1 · Standortbenachrichtigung und direkten Kontaktweg abnehmen

- **Problem und Beleg.** `dispatch-group-location` fehlt in der Live-Function-Liste. Der Client ruft die Function nach bereits gespeicherter Anfrage auf. Produktiv sind dauerhafte Gruppen laut Datenbankstatistik bisher leer, während historische Gruppen existieren. Ohne aktive dauerhafte Mitgliedschaften und entsprechenden Dispatcher fehlt der vorgesehene Hintergrundhinweis.
- **Umsetzung.** Betreiber bestätigt dauerhafte Gruppen und Leiter aus der tatsächlichen Reiseorganisation. Bestehende [Function](../supabase/functions/dispatch-group-location/index.ts) mit der unveränderten Claim-RPC deployen, Expo-Credentials abnehmen und bei fehlender Zustellung direkte Erreichbarkeit vereinbaren. [Client](../src/features/trip-groups/trip-group-context.tsx) · [SQL](../supabase/migrations/20261029190000_notify_group_location_requests.sql)
- **Wirkung und Aufwand.** Schließt bestätigte fehlende Produktionsfunktion. Nur bedarfsabhängige Edge-Kosten. Grob ein halber bis ein Tag plus Geräteslots.
- **Kompatibilität, Migration, Risiko.** Migration bereits live. App-Versionen ohne aktuellen Aufruf profitieren nicht vom Push, ihre bisherigen Lesepfade bleiben erhalten. Eine automatische Kopie fahrtbezogener Gruppen riskiert falsche Leiterzuordnungen.
- **Tests und Rückfall.** Zwei Rollen, Anfrage, Push-Tap, Ablehnung, einmalige Freigabe, Ablauf und Netzverlust. Bei problematischem Deploy ist die bereits gespeicherte Anfrage weiterhin aufrufbar, der operative Rückfall ist der direkte Anruf. Geräte-Push erst in ausdrücklich freigegebenem Test.

### P0.2 · Sofortversand und Storno des Tagesprogramms korrigieren

- **Problem und Beleg.** Das produktive Queueing lehnt `now()` ab, obwohl die aktuelle RPC es für „Sofort senden“ setzt. Beim Löschen verliert der Job durch den FK die Item-ID vor dem Remote-Storno. Beides in der isolierten Datenbank nachgestellt. Der produktive Claim überspringt abgetrennte Jobs und aktualisiert den vom Client abonnierten Tageskopf beim Versandstart nicht.
- **Umsetzung.** Kleine additive Korrekturmigration mit erlaubtem Sofortzeitpunkt, BEFORE-DELETE-Storno und konsistenter Programm-Invalidierung. Ältere zweiparametrige RPC und Kopfjobsemantik separat abgleichen. Bestehende [Unterpunktmigration](../supabase/migrations/20261029180000_schedule_daily_program_items.sql), [reparierte RPC](../supabase/migrations/20261104000000_restore_daily_program_item_push_rpc.sql), `daily_program_items`, `daily_program_push_jobs`, `queue_daily_program_item_push` und `claim_due_daily_program_notifications`.
- **Wirkung und Aufwand.** Stellt den Sofortversand her, verhindert liegen gebliebene Jobs und schafft reproduzierbare DDL. Kein primärer Egress-Effekt. Ungefähr ein Tag.
- **Kompatibilität, Migration, Risiko.** Kopfjob und Unterpunktjob getrennt kompatibel testen. Der produktive Claim verarbeitet aktuell nur Unterpunktjobs. Aktive oder historische Zeilen erst nach expliziter Datenfreigabe korrigieren. Race zwischen Claim und Storno definiert begrenzen, Expo-Annahme kann nicht rückgängig gemacht werden.
- **Tests und Rückfall.** Sofort senden, künftig fällige Jobs, Neuplanung, Löschen vor/nach Fälligkeit, FK-Kaskade, paralleler Claim und älterer Kopfjob. Alte DDL vor dem Eingriff sichern. Bei Fehler nur Tagesprogramm-Pushs im UI aussetzen, den gemeinsamen Minutenjob für Weckrufe beibehalten.

### P0.3 · Anmeldung, Recovery und Kontowechsel unter realen Bedingungen abnehmen

- **Problem und Beleg.** Auth meldet produktiv offene Self-Signup-Fähigkeit und E-Mail-Autoconfirm. Die serverseitige Registrierungssteuerung bleibt durch den Datenbanktrigger maßgeblich. 100 nahezu zeitgleiche Zugriffe können IP- oder SMTP-Grenzen erreichen. Produktive Recovery-Redirects und Mailzustellung sind ungeprüft. Der letzte Admin ist im SQL mit Sperre geschützt, die lokale Gesamttestsuite enthält Fixture-Fehler.
- **Umsetzung.** Tatsächliches Auth-Setup, Recovery-Allowlist, SMTP-Status und Provider-/Auth-Ratenlimits lesend abgleichen. Gestaffelte Registrierung vor der Reise über bestehende Verteilung, Login und Passwort-Recovery mit genehmigten Testkonten in signierten iOS-/Android-Builds. Registrierungsfenster gezielt öffnen und schließen, die Konten gegen die Reiseliste bestätigen und die Einstellung zur Mailverifikation bewusst wählen. Letzten Admin mit sauberen Rollen- und Löschfixtures in isolierter DB testen. [Auth-Client](../src/features/auth/auth-context.tsx) · [Löschfunction](../supabase/functions/delete-account/index.ts) · [Admin-Löschmigration](../supabase/migrations/20261102000000_allow_admin_user_deletion.sql)
- **Wirkung und Aufwand.** Zugang für die Reise und sichere Rollenänderung. Kein zusätzlicher regelmäßiger Verbrauch. Ungefähr ein Tag plus Mail-/Store-Abhängigkeiten.
- **Kompatibilität, Migration, Risiko.** Supabase-Free-SMTP-Grenzen unabhängig von der App. Custom SMTP nur, wenn im bestehenden kostenlosen Rahmen und für Recovery erforderlich, bestehende Zugangsdaten nur serverseitig. Keine DB-Migration für die Abnahme. Alte Deep-Link-Varianten bis zur Erfassung der Versionen berücksichtigen.
- **Tests und Rückfall.** Registrierung offen/geschlossen, WLAN/NAT, verifizierte Testempfänger, abgelaufener/erneuter Link, Rückkehr nach App-Stopp, abgemeldetes und gelöschtes Konto, letzter Admin. Alternative vorherige Registrierung und direkte operative Unterstützung, ohne Passwörter weiterzugeben.

### P0.4 · Kritische Push-Pfade und Wiederherstellung vor Abfahrt prüfen

- **Problem und Beleg.** Aktiver Minutenjob und Secret-Namen sind live bestätigt. 1.440 SQL-Joberfolge in 24 h und zwei aggregierte HTTP-Timeouts in drei Stunden beantworten die Zustellfrage nicht. Physische Geräteprüfungen und aktueller Backup-/Restore-Nachweis fehlen.
- **Umsetzung.** [Notfall](../src/app/emergency.tsx), sofortigen und geplanten [Weckruf](../src/features/wake-up-call/wake-up-call-context.tsx), Status-Push und [gemeinsamen Dispatcher](../supabase/functions/dispatch-general-alarm/index.ts) an genehmigten Geräten prüfen. Annahme, Receipt, Sichtbarkeit und Bestätigung getrennt protokollieren. Autorisierten verschlüsselten Free-Plan-Dump samt isolierter Restoreprobe und Zugriffsschutz einrichten. Rollen, Auth, RLS, Edge-Bundles, Cron und Notfallkontakt vor Reisebeginn abnehmen.
- **Wirkung und Aufwand.** Reduziert das Risiko unbemerkter Versand- und Wiederanlaufprobleme. Ein bis zwei Tage. Der bestehende Cronbedarf bleibt bei rund 43.200 Aufrufen in 30 Tagen.
- **Kompatibilität, Migration, Risiko.** Native Notification-Kanäle und APNs/FCM-Konfiguration unterscheiden sich nach Build. Abnahme zunächst ohne Schemaänderung. Datenexport nur im gesondert autorisierten, verschlüsselten Backup-Workflow.
- **Tests und Rückfall.** App aktiv, Hintergrund, Kaltstart, Benachrichtigungen gesperrt, fehlendes Internet, Neustart und Tokenwechsel. Mit Reiseleitung Telefonkette, bekannte Treffpunkte und manuelle Status-/Buskontrolle festlegen. Wiederherstellung aus dem letzten freigegebenen Sicherungspunkt in isolierter Umgebung erproben.

## Wichtige Optimierungen · P1

### P1.1 · Programm-Polling kürzen und vollständige Reads bündeln

- **Problem und Beleg.** [Programmprovider](../src/features/daily-program/daily-program-context.tsx) lädt alle Tage, doppelten Detailtext und Itemdaten alle 120–150 s trotz Subscription. 13.368 B im Produktionsbeispiel, rund 2,0 GB Response-Body in C allein dafür. Der Client hört keine Item-only Änderungen.
- **Umsetzung.** Vorhandenen Cache direkt zeigen. Im gesunden Vordergrund einmal zum Tageswechsel und nach Bedarf laden, passende Realtime-Invalidierung für Kopf und relevante Itemänderungen bündeln, zusätzlich beim Reconnect und nach definierter Cache-Frist. Deduplizierung und lokale Drosselung verwenden. Reguläre Reads auf Reisedatum und UI-Projektion beschränken, historische Adminansicht bei Bedarf.
- **Wirkung und Aufwand.** Ziel zwei Vollreads je Gerät/Tag plus tatsächliche Änderungen senkt C rechnerisch auf rund 37 MB ohne Editwellen. Weniger Zustandswechsel, etwa ein bis zwei Tage.
- **Kompatibilität, Migration, Risiko.** Erst Client-Query und optionales vorhandenes Item-Signal nutzen. `daily_programs` und `daily_program_items` samt Alt-RPCs bleiben kompatibel. Keine Spaltenentfernung. Prüfung der korrekten Reisereferenzzeit und Tagesumbruch.
- **Tests und Rückfall.** Kalter Offline-Start, gelöschter Unterpunkt, Startzeitänderung, Offline-Rejoin, zwei gleichzeitige Ansichten, Altclientvertrag. Voriger Client-Poll als zeitweilige Rückfalloption, Deployment unabhängig von Datenkorrektur.

### P1.2 · Kritische Prüfungen erhalten und Parallelabfragen begrenzen

- **Problem und Beleg.** [Auth](../src/features/auth/auth-context.tsx) erzeugt pro 30 s getrennte Auth-/Profil-Reads und prüft auch bei Focus, Web-Online, AppState und Tokenwechsel. [Home-Sperre](../src/features/home-lock/use-home-lock.ts) und [Boolean-Hook](../src/features/network/use-realtime-boolean-setting.ts) laden beim Mount und Join. Sequenznummern stoppen nur alte Zustandsupdates. `group_checks`, `lock_app`, `screen_capture_settings`, `registration_settings` sind fachlich getrennte Signale.
- **Umsetzung.** Laufende identische Reads pro Benutzer und Session-Verifikation teilen, einen Folgeabgleich bei neuer Session/Mutation/Rejoin zulassen. Bei schnellen Mehrfachtriggern kurz bündeln, beim erstmaligen Servercheck kein zusätzliches Warten. Sichtbarkeit für alle Timer prüfen. Kleine sicherheitsrelevante Fallback-Reads weiter ausführen. Kein Ersetzen der serverseitigen Auth-/RLS-Prüfung.
- **Wirkung und Aufwand.** Entfernt Start-/Focus-Duplikate und verhindert Requests mit überholter Session. Reine Baseline-Taktung kann zunächst bestehen bleiben. Ein bis zwei Tage mit Race-Tests.
- **Kompatibilität, Migration, Risiko.** Client-only, bisherige API für ältere Clients unverändert. Bei gesundem Vordergrund als Ziel maximal 30 s bis zur Profil-/Aufnahmeschutz-Reconciliation und ca. 40 s Home. Statusabfrage maximal 90 s bei gesundem Netz und ausgefallenem Realtime, ohne pauschale Offline-Zusage. Für Registrierungsfreigabe gilt die serverseitige Prüfung sofort. Neue Verbindungsfehler müssen Backoff mit Jitter begrenzen.
- **Tests und Rückfall.** Tokenwechsel während einer laufenden Prüfung, gelöschtes Konto, Rollenentzug, bekannte aktive und offline unbekannte Pflichtabfrage, verzögerte Antwort, Web-Fokus und native Rückkehr. Rollback pro Hook möglich.

### P1.3 · Nichtkritische Reads und Realtime-Fan-out reduzieren

- **Problem und Beleg.** [Gruppenprovider](../src/features/trip-groups/trip-group-context.tsx) hat drei Reads je Zyklus. [Busprovider](../src/features/bus-management/bus-management-context.tsx) und [Navigation](../src/features/trip-guidance/trip-guidance-context.tsx) erneuern ganze Snapshots. [Weckruf](../src/features/wake-up-call/wake-up-call-context.tsx) polled unabhängig vom Status und reagiert auf beide Tabellen. [Ortskatalog](../src/features/places/place-catalog.ts) prüft je fokussierter Ansicht. Der Root verursacht grob zehn Join-Vorgänge je Gerät.
- **Umsetzung.** Für Gruppenliste und Bus statische Daten nur bei Bedarf/Invalidierung neu laden. Reisender erhält nur aktive Fahrt und eigene Buszuordnung. Eigene Empfänger-/Zuordnungsänderungen so weit sinnvoll beschränken, Admin voller Überblick nur in zugehöriger Ansicht. Bei DELETE Reconciliation erhalten. Weckruf-/Notfall-Admin-Refetches während Wellen bündeln, sichtbaren Status- und Weckruf-Fallback auf höchstens 90 s bei funktionierendem Netz ausrichten. Orte mit vorhandener Cache-Instanz und kurzer Refresh-Frist teilen. Nichtkritische periodische Reads anhand Sichtbarkeit/Rejoin umstellen. Kleine Staff-Notfall-Hinweise mit sicherem Fallback erhalten.
- **Wirkung und Aufwand.** Keine neue Infrastruktur. Wegfall jedes dauerhaften Gruppenzyklus spart bis zu 144 Reads je Nutzerstunde. Weniger Vollsnapshots und Rejoin-Spitzen. Zwei bis vier Tage, in kleinen Schritten.
- **Kompatibilität, Migration, Risiko.** Anfangs Client-only. RLS-Publikation für Altclients weiter erhalten. Bei großen RLS-Fan-out Kosten neue Strategien erst nach Messung prüfen. Gruppeneinladung/Leitung ohne sichtbares Fenster darf nicht verloren gehen.
- **Tests und Rückfall.** 100 synthetische Teilnehmer in isolierter Umgebung, Volllast beim gleichzeitigen Start, parallele Buswahl und 100 eigene Status-/Weckrufantworten. Ziel Realtime-Joins und Zustellungen im zulässigen Projektprofil, APIs unter akzeptiertem P95 ohne Warteketten. Einzelne Provider lassen sich auf das vorherige Fallback zurückstellen.

### P1.4 · Minimaler Push-Diagnose- und Aufbewahrungsprozess

- **Problem und Beleg.** Die [Dispatcher](../supabase/functions/) verwenden eigene private Versuchstabellen mit Claims und Ticketstatus. Ungewisse Claims sind in verschiedenen Pfaden unvollständig sichtbar, keine allgemeine automatische Receipt-Auswertung und begrenzte Tokenpflege.
- **Umsetzung.** Für Notfall, Weckruf und Pflichtstatus festlegen, wie ungewisse, bestätigte und terminale Fehler unterscheidbar sind. Einfache begrenzte Receipt-Abfrage für kritische Tickets nur mit operativem Nutzen. Token nur bei eindeutigem Terminalbefund oder bestätigtem Alter deaktivieren. ID, Zeitpunkt, Fehlerklasse und Status protokollieren. Keine sensible Meldung in Push-/Fehlertexten. Opportunistische Wiederholung nur bei sicher dokumentiertem Nichtversand.
- **Wirkung und Aufwand.** Bessere Fehlerdiagnose, verhindert erneute sinnlose Expo-Zustellungen. Kleine zusätzliche HTTP-Kosten für Receipts, weniger Geräte-Versuche durch Pflege. Ein bis drei Tage.
- **Kompatibilität, Migration, Risiko.** Privilegierte Spalten oder RPCs bei Bedarf additiv. Gemeinsamer Minutenjob bleibt. Kein genereller Retry nach Timeout, wegen möglichem Doppel-Push. Altclients verwenden bestehende Antworten.
- **Tests und Rückfall.** Expo-Stub für akzeptiert, veraltet, ungültig, fehlendes Ticket, Prozessabbruch vor/nach Versand, doppelte Auslösung und Timeout. Automatische Auswertung abschaltbar, Versuche bis zur Freigabe erhalten.

### P1.5 · Datenminimierung nach Zweck und Kontolöschung

- **Problem und Beleg.** Auth-Metadaten enthalten bei allen 13 Konten einschlägige Felder. Vier abgeschlossene Notfälle bleiben ohne Profilbezug. RLS-Ablauf löscht Standorte nicht. Private Snapshot-Schlüssel bleiben nutzergebunden im Speicher. [Registrierung](../src/features/auth/auth-context.tsx) · [Pflege bei Kontolöschung](../supabase/migrations/20261110030000_remove_deleted_users_active_emergencies.sql) · [Standortschema](../supabase/migrations/20261008000000_independent_groups_and_wake_up_calls.sql)
- **Umsetzung.** Genehmigte Feldliste und Zwecke für Profil, Auth, Notfall, Standort und Audit erstellen. Neue Registrierungen nach atomarer Profilübernahme minimieren, alte Metadata nur nach Freigabe anfassen. Ablauf von Koordinaten mit realer Löschung verbinden. Personenbezogene lokale Snapshots beim Kontoabgang gezielt entfernen. Erforderliche historische Notfall- und Reiseinformationen definieren. Technische Fristvorschläge in [Hauptaudit](SUPABASE_PRODUCTION_AUDIT.md).
- **Wirkung und Aufwand.** Weniger wiederkehrende Auth-Payloads und weniger sensible Kopien, zwei bis drei Tage plus Freigaben. Datenbankgröße heute kein Treiber.
- **Kompatibilität, Migration, Risiko.** Andere Clients können Auth-Metadaten oder Legacy-Alter nutzen. Atomarität, ältere Anmeldung und Backups prüfen. Löschvorgänge getrennt freigeben. Additive Trigger-/Cleanup-Migration erst nach genehmigter Frist.
- **Tests und Rückfall.** Signup mit Familie, fehlendem Geburtsdatum historischer Konten, Nutzerwechsel und Löschung, notfallbezogene Rollen, abgelaufene Positionen. Vor Bereinigung rückspielbaren autorisierten Sicherungspunkt erstellen. Regeln zuerst im Prüfmodus auf aggregierten Counts anwenden.

### P1.6 · Reproduzierbare SQL- und Betriebsprüfung

- **Problem und Beleg.** Der frische SQL-Lauf war rot trotz grünem Client. Service-Role-Rechte auf `profiles` und `push_notification_devices` unterscheiden sich konkret. Concurrency-Fixtures referenzieren einen festen Docker-Namen. Alt-Fixtures beeinflussen Nachfolgetests. [CI](../.github/workflows/ci.yml) · [SQL-Suites](../supabase/tests/database/)
- **Umsetzung.** Tests mit sauberer DB und zuverlässiger Endpoint-Konfiguration wiederholbar machen. Frische effektive Grants auf minimal nötige Serviceoperationen abgleichen. Parent/Child-Trigger und freigegebene Remote-Differenzen mit klaren Migrationen dokumentieren. Geräte-/Usage-Pilot mit Dashboardwerten beider Projekte. Optional offline Staging der Reader-Datei durch tatsächliches einmaliges Öffnen.
- **Wirkung und Aufwand.** Verlässliche CI, reproduzierbare Wiederherstellung und überprüfbare 30–40 % Ressourcenzielreserve. Ein bis drei Tage. Keine laufenden Dienste nötig.
- **Kompatibilität, Migration, Risiko.** Test-/Config-Fix ohne Laufzeitwirkung. Neue Grants nur wenn vom normalen Servicepfad gebraucht. Freigabe der Live-Rollouts nach separatem Driftcheck. Dokumentation und Typen gemeinsam aktualisieren.
- **Tests und Rückfall.** PostgreSQL-Tests mit eindeutigen Fixtures, Rollen sowohl in frischer DB als auch als lesender Remote-Metadatenabgleich. Pilotziele max. 3 GB Organisations-Egress in C, maximal 130–140 Sockets für 30–35 % Reserve und messbarer Ressourcenverbrauch des zweiten Projekts. Bei verfehltem Ziel erst Lastprofile eingrenzen und die größten Reads weiter reduzieren.

## Sinnvolle Bereinigungen · P2

### P2.1 · Historische Domänen auslaufen lassen

- **Problem und Beleg.** Produktive Historie in Fahrtgruppen, Boarding und Reiseführung. Aktive alte Duty-Function, alte RPCs, Trigger und Realtime-Veröffentlichung. [Inventar](SUPABASE_DATABASE_INVENTORY.md)
- **Umsetzung.** Installierte Versionen und vertragliche Nutzerpfade erfassen. Nach Nutzungsnachweis zuerst alte UI-/Typ-/Testreferenzen und unbenutzte Realtime-Listeners identifizieren. Danach alte Schreibpfade stilllegen, Historie nur nach Freigabe archivieren, Funktions-/DDL-Reste später entfernen. Legacy-Boardingzweig erst isoliert vom weiter benötigten Scheduler kürzen.
- **Wirkung und Aufwand.** Weniger Wartung und potenziell ein leerer Claim pro Minute weniger. Zwei bis vier Tage, über getrennte Releases möglich. Keine wesentliche Platzersparnis.
- **Kompatibilität, Migration, Risiko.** Alte installierte Builds, Push-Tap-Routen und Supportabfragen können betroffen sein. Additive Stilllegung vor destruktivem Drop. Alte Daten und Abhängigkeiten zuerst prüfen.
- **Tests und Rückfall.** Alt-/Neubuild-Flows, Rollen, Scheduler ohne Boarding und spätere Wiederherstellung aus autorisiertem Backup. Kein Drop in Phase 1.

### P2.2 · Darstellungsfelder und einfache Kleinstoptimierungen

- **Problem und Beleg.** Duplizierte Namens-/Programm-/Reader-Darstellungen haben kompatible oder redaktionelle Funktionen. Angezeigtes Profilalter nutzt weiterhin historisches Text-Fallback. Ein unnötiger EXECUTE-Grant auf `handle_new_auth_user` und uneinheitliche ACL-Grantoren erhöhen Rauschen. [Inventar](SUPABASE_DATABASE_INVENTORY.md)
- **Umsetzung.** Explizite Projektion und klare Schreibquelle zuerst. Direkte alte Schreibpfade dokumentieren, Trigger-EXECUTE nach abgeschlossener Prüfung entziehen, ungenutzten Import bereinigen. Nur bei gesicherter Kompatibilität Datentypen oder redundante Speicherkopien anfassen.
- **Wirkung und Aufwand.** Vor allem Wartbarkeit. Kein relevanter Speicher- oder Egressgewinn jenseits bereits geplanter Programmprojektion. Ein halber bis zwei Tage.
- **Kompatibilität, Migration, Risiko.** Legacy-Login, Name, Geburtstagsberechnung und gespeicherte Snapshots erhalten. Alte direkte `display_name`-Schreibvorgänge treffen produktiv auf `surname NOT NULL`; diesen Konflikt vor einer zugesagten Unterstützung dieser Builds klären. Schemaänderung nur als kompatible Migration, falls überhaupt erforderlich.
- **Tests und Rückfall.** Alte Registrierungsquellen und aktuelle Schreibpfade, maximale Namenslänge, exportierte Legacy-RPCs, bestehende Reader-Redaktion. Direkten Altvertrag bis zur bestätigten Abschaltung wiederherstellbar halten.

## Bewusst nicht empfohlene Änderungen · P3

- **Reader-Delta, neue CDN-/Storage-Pipeline.** Ein Vollkatalog ist rund 0,93 MB je Gerät und Aktualisierung. Das vorhandene Versions-/Dateiverfahren spart alle wiederkehrenden Vollreads. Delta-Protokoll und neue Infrastruktur kosten Implementierung, Tests und Offline-Kompatibilität.
- **Generische Push-Plattform, Redis, externe Queue, eigenes Realtime oder weiteres Backend.** Das bestehende Postgres-Claim-Modell und ein Minutenjob decken das Volumen bereits. Die aktuellen Probleme betreffen Zustandsanzeige, Deployments, Retention und Deduplizierung.
- **Tabellen-/ID-Umbau, Partitionierung, zusätzliche Indizes auf Verdacht.** Gemessen knapp 5,1 MB Anwendungsrelationen. Die aktuellen Constraints schlagen mehrere fachliche Risiken einfach ab. Späterer EXPLAIN erst bei beobachtetem Engpass. Das Entfernen kleiner Legacy-Tabellen hat vor der Reise keinen nennenswerten Ressourcenwert.

**Reihenfolge zur Freigabe.** P0.1 und P0.2 funktionsseitig klären, Auth und Push auf signierten Geräten plus Wiederanlauf nachweisen, danach P1.1–P1.3 und den Pilot durchführen. P1.4–P1.6 direkt einplanen, damit Diagnose, Wiederholung und Datenhandhabung den Reisebetrieb tragen. P2 erst nach Bestands- und Versionsabnahme. [Hauptaudit](SUPABASE_PRODUCTION_AUDIT.md) · [Ressourcenrechnung](SUPABASE_RESOURCE_ANALYSIS.md)


## Lokale Abnahme und Produktionsfreigabe

Dieser Abschnitt dokumentiert die ursprüngliche lokale Abnahme. Für den aktuellen Zielstand gilt die [abschließende Freigabeprüfung](#abschließende-freigabeprüfung).

Der lesende Produktionsabgleich bestätigte den Migrationsstand bis `20261129000000`, die aktive Function `dispatch-general-alarm` v8 und den Job `dispatch-general-alarm-every-minute` im Minutentakt. `dispatch-group-location` war in der Produktionsliste nicht vorhanden. Das beobachtete produktive Trigger- und RPC-Schema wurde lokal nachgebildet. Die Korrekturmigration lief sowohl auf diesem Schema als auch nach einem vollständigen Neuaufbau mit allen 90 Migrationen.

Die App zeigt „Push-Versand gestartet“, sobald der Minutenjob mit der Verarbeitung beginnt. Expo-Tickets werden wie bisher in den privaten Versuchstabellen erfasst. Nach dem Storno kann ein bereits beanspruchter Batch noch eintreffen. Standort-Pushs haben ein Versandfenster von 15 Minuten ab Anfragestellung. Die Anfrage selbst kann danach beantwortet werden.

### Lokale Prüfungen

- Gezieltes pgTAP mit 153 erfolgreichen Assertions zum Tagesprogramm, Standort-Push und geplanten Weckruf. Der Programmtest deckt auch die Batchgrenze mit 102 synthetischen Geräten ab.
- Die Function-Smokeprüfung nutzt GoTrue, PostgREST und die echte SQL-Queue auf einer frisch aufgebauten lokalen Instanz. Der Expo-Aufruf wird im Testprozess durch eine simulierte HTTP-Antwort ersetzt. Synthetische Konten prüfen Zielgruppe, fehlende Berechtigung, Ablauf, Ersatz, beide Programm-RPCs, Storno, parallelen Claim und den gemeinsamen Minutenjob. Über einen echten lokalen Realtime-Kanal wurden Löschung, Versandstart und der erneute Abruf nach Verbindungswechsel bestätigt.
- 822 Jest-Tests in 82 Suites, TypeScript, Web-Export und die Deno-Typprüfung beider Function-Einstiege bestanden. Lint meldete eine bestehende Warnung. Die Jest-Fälle prüfen unter anderem Offline-Cache, Item-Änderungen, Wiederverbindung, Mitternacht und parallele Profil-/Gruppenlesevorgänge.

Den Function-Smoke mit `supabase/tests/local-push-smoke.mjs` gegen eine separate, frisch aufgebaute Instanz mit Auth, REST und Realtime ausführen. Die Variablen `SUPABASE_URL`, `SUPABASE_ANON_KEY` und `SUPABASE_SERVICE_ROLE_KEY` erhalten die lokalen Werte aus `npx supabase status`. `TEST_DB_CONTAINER` ist der Docker-Name des Testcontainers (`supabase_db_<project_id>`). Für `GENERAL_ALARM_CRON_SECRET` genügt ein beliebiger lokaler Testwert. Für Port 54321 lautet der Aufruf:

```bash
deno run --node-modules-dir=manual --no-lock --allow-read --allow-env --allow-net=127.0.0.1:54321 --allow-run=docker supabase/tests/local-push-smoke.mjs
```

Der Smoke hinterlässt die synthetischen Fixtures in dieser Instanz.

### Bereits bestehende Prüffehler

- Die vollständige pgTAP-Suite mit 44 Dateien war vor der Änderung mit 1.095 Assertions rot. Nach dem frischen Neuaufbau lief sie mit denselben Fehlern und 1.101 Assertions. `admin_push_audience` und `admin_push_broadcasts` stoßen auf fehlende lokale Service-Role-Grants für `profiles` bzw. `push_notification_devices`. `emergency_send_restrictions` sucht `public.is(jsonb,jsonb,unknown)`. Die Concurrency-Suites der Phasen 5, 6 und 8 verwenden einen fest codierten Docker-Host. `phase5_security_and_limits` und `phase6_account_deletion` kollidieren mit der bereits aktiven Fragerunde. Weitere bestehende TAP- oder Assertionfehler betreffen `admin_user_deletion`, `phase9_trip_guidance`, `question_round_audience` und `trip_groups`.
- Lint meldet den ungenutzten `AsyncStorage`-Import in Home. Der Online-SDK-Abgleich und Expo Doctor melden die neun vorhandenen Expo-SDK-57-Patchabweichungen. Doctor besteht 20 von 21 Prüfpunkten.

### Reihenfolge nach separater Produktionsfreigabe

1. Im verknüpften Zielprojekt mit `npx supabase db push --dry-run` prüfen, dass ausschließlich `20261130000000_reconcile_travel_push.sql` ansteht. Die bestätigte Migration mit `npx supabase db push` anwenden und die RPCs, den Löschtrigger, die Realtime-Publikation sowie den aktiven Minutenjob lesend kontrollieren.
2. `npx supabase functions deploy dispatch-group-location --project-ref <projekt-ref> --no-verify-jwt` ausführen. GoTrue und die Admin-RPC prüfen die Berechtigung am Function-Einstieg. Den vorhandenen Expo-Zugang für das Projekt prüfen. Der laufende Dispatcher v8 verarbeitet Tagesprogramm und Weckruf bereits.
3. Den aktualisierten Client verteilen. Mit separat genehmigten Geräten und Konten Sofortversand, Storno, Standortanfrage am vorgesehenen Leiter und Wiederverbindung abnehmen. Verbrauch und Realtime-Verbindungen beim Reisepilot mit den Free-Plan-Grenzen abgleichen.


## Abschließende Freigabeprüfung

**Stand 1. Dezember 2026.** Produktion wurde lesend geprüft. `20261130000000_reconcile_travel_push.sql` ist bereits angewandt und `dispatch-group-location` v1 ist aktiv. Die verglichenen Definitionen für beide Item-RPCs, den Queueing-Trigger und die Claims für Tagesprogramm, Standort, Pflichtstatus und Notfall stimmen mit dem lokalen Stand überein. Das produktive Lösch-Storno nutzt `BEFORE DELETE`. Die geprüften Push-Tabellen sind für Clientrollen gesperrt. Alle 54 Anwendungstabellen verwenden RLS. Es gab keine verwaisten Programm-Unterpunkte oder offenen abgetrennten Programmjobs. Die einzige `NOT VALID`-Constraint ist die Kontrolle des historischen Profilalters. Eine Zählung anhand desselben Prädikats fand keine ungültigen Werte. Der Minutenjob ist aktiv und meldete in 24 Stunden 1.440 erfolgreiche SQL-Aufrufe. Die Secret-Namen für Cron und Expo liegen vor. Zustellung auf einem Gerät ist ein eigener Abnahmeschritt.

### SQL-Fehler und notwendige Korrekturen

| Befund | Einordnung und Ergebnis |
| --- | --- |
| `admin_push_audience`, `admin_push_broadcasts` | Tests lasen Profile oder änderten Geräte-Fixtures unter der Service-Rolle. Testaufbau und Inspektion der synthetischen Daten laufen jetzt unter der Test-Owner-Rolle, die Claims weiterhin unter der Service-Rolle. Dafür wurden keine Rechte auf Push-Token-Tabellen erweitert. |
| Profilabfrage der Functions für Pflichtstatus, Buswahl und Fragerunden | Echter Wiederherstellungsfehler. Frisch angewandte Migrationen erlaubten der Service-Rolle die zwei benötigten Spalten nicht, obwohl Produktion diese Rechte hat. `20261201000000_grant_dispatch_profile_lookup.sql` dokumentiert und reproduziert nur dieses Spaltenrecht. |
| `phase5_concurrency`, `phase6_account_deletion_concurrency`, `phase8_bus_management_concurrency` | Ein fest codierter Docker-Hostname blockierte die zweiten Verbindungen und hinterließ aktive Fixtures. Die Tests verbinden sich jetzt zur laufenden TCP-Testdatenbank und räumen ihre Daten auf. Die Folgefehler in Phase 5, bei Kontolöschung, historischer Reiseführung und Legacy-Gruppen waren dadurch reproduzierbar behoben. Der Schutz des letzten Admins hielt auch unter parallelen Löschversuchen. |
| `emergency_send_restrictions`, `admin_user_deletion` | pgTAP-Resultate mehrerer Rollen wurden in einer Mehrspalten-Zeile ausgegeben und fehlten im TAP-Runner. Die betreffenden Rechteprüfungen laufen einzeln als `authenticated`. Der Test für Notfall-Sperrdetails prüft außerdem das strukturierte Fehlerdetail. |
| `question_round_audience` | Der SQLSTATE für eine fehlende Zielgruppe war korrekt. Der Test erwartete einen veralteten Meldungstext vor Einführung von „alle“. |

Auf einem frischen lokalen Supabase-Aufbau mit 91 Migrationen bestanden **1.203 SQL-Assertions in 44 Dateien** und **823 App-Tests**. TypeScript, Deno-Typprüfung und Web-Export bestanden. Lint meldet eine bestehende Warnung. Expo Doctor meldet 20 von 21 Prüfpunkten mit neun bestehenden Paketabweichungen. Der SQL-Linter meldet drei Hinweise in bestehenden RPCs für Navigation und Bus. Die Hinweise betreffen einen aus Kompatibilitätsgründen mitgeführten Parameter, eine implizite Initialisierung eines leeren Arrays und eine ungenutzte Variable. Die zugehörigen SQL-Funktionstests bestanden. Der simulierte Versand über die Function-Einstiegspunkte prüfte Notfall-Empfänger und private Inhalte, Pflichtstatus inklusive Rollenprüfung und bereits beantworteter Abfragen, Admin-Push und Wiederholung, Weckruf, Standort, Sofortversand, Storno und Realtime-Rejoin.

### Polling und Kompatibilität

Nur das Tagesprogramm wurde nachgeschärft. Reguläre Item-Mutationen und Versandstart aktualisieren den Programmtag. Der neue Client abonniert deshalb dessen Kopfereignisse. Verpasste Meldungen werden im sichtbaren Vordergrund bei brauchbarer Verbindung nach zehn Minuten plus bis zu 90 Sekunden Timer-Abstand abgeglichen. Der laufende Profilcheck und die kleinen Fallbacks für Notfall, Weckruf und Status bleiben für verlässliche Rechte- und Zustandsanzeige erforderlich. Gesunde Bus- und Gruppenverbindungen prüfen alle rund 15 Minuten, ausgefallene Verbindungen alle 60 bis 90 Sekunden. Start-/Fokus-Duplikate an anderen Stellen und Abfragewellen in Adminansichten sind im Vergleich kleinere Beiträge. Zur Freigabe zählt der gemessene Pilotwert. [Ressourcenvergleich und Berechnung](SUPABASE_RESOURCE_ANALYSIS.md#gegenrechnung-zur-freigabe)

Builds mit der Zwei- oder Drei-Parameter-Unterpunkt-RPC behalten ihren Vertrag. Clients mit Tageskopf-Abonnement erhalten weitere Änderungen und Versandstart. Historische Tageskopf-Pushs ohne Item-ID bleiben im bereits zuvor stillgelegten Pfad. Die auf Geräten installierten Build-Revisionen müssen anhand des Verteilkanals oder direkt auf den Geräten abgeglichen werden. Der Produktions-Dry-Run zeigt ausschließlich `20261201000000_grant_dispatch_profile_lookup.sql`.

### Backup und Wiederherstellung

Vor der Freigabe legt der Betreiber auf einem zugriffsbeschränkten, verschlüsselten Laufwerk einen Sicherungsordner an. Der **verlinkte Produktionsstand**, die Git-Revision mit Migrationen und Functions, die Migrationsliste und das Datum gehören zum Sicherungspunkt. Aus dem geprüften Repository exportieren:

```bash
umask 077
npx supabase migration list --linked > "$BACKUP_DIR/migrations.txt"
npx supabase db dump --linked --schema public -f "$BACKUP_DIR/public-schema.sql"
npx supabase db dump --linked --schema public,auth --data-only \
  --use-copy --exclude auth.schema_migrations -f "$BACKUP_DIR/data.sql"
(cd "$BACKUP_DIR" && shasum -a 256 data.sql > data.sha256)
```

Der Dump enthält personenbezogene Inhalte einschließlich Auth-Daten. Er gehört in den verschlüsselten Sicherungsordner außerhalb des Repositories. Auth-Weiterleitungen, SMTP, Function-Secrets, Vault und der Cronjob sind getrennte Konfiguration. Die Werte kommen aus der geschützten Projektverwaltung. In Produktion waren beim Abgleich keine Storage-Buckets vorhanden. [Supabase CLI-Backup und Restore](https://supabase.com/docs/guides/platform/migrating-within-supabase/backup-restore)

Zum Wiederherstellen eine **neue, isolierte Supabase-Instanz** mit PostgreSQL 17 und den Migrationen der gesicherten Revision aufbauen. Vor dem Einspielen die Prüfsumme verifizieren und sicherstellen, dass dort nur die per Migration angelegten Startzeilen existieren. Diese sechs Tabellen werden in der Restore-Transaktion aus dem Dump neu befüllt. Der folgende Befehl gilt für das isolierte Ziel:

```bash
(cd "$BACKUP_DIR" && shasum -a 256 -c data.sha256)
psql "$RESTORE_DB_URL" -X --single-transaction --set ON_ERROR_STOP=1 \
  --command '
    set session_replication_role = replica;
    delete from public.lock_app;
    delete from public.reader_catalog_version;
    delete from public.registration_settings;
    delete from public.religious_contents;
    delete from public.screen_capture_settings;
    delete from public.trip_navigation_state;
  ' --file "$BACKUP_DIR/data.sql"
```

Eine separate Testinstanz darf beim Restore keinen produktiven Scheduler oder produktiven Push-Zugang verwenden. Danach Anzahl und Beziehung von Auth-Konten und Profilen, Adminrechte, RLS für fremde Daten, Programm- und Push-Historie, Anmeldbarkeit, Realtime-Publikation und Sequenzen prüfen. Erst beim vorgesehenen Wechsel Auth-Weiterleitungen, SMTP, Secrets, Vault und Cron für das Ziel aus den gesicherten Einstellungen einrichten. Ausstehende und bereits beanspruchte Push-Jobs vor Aktivierung prüfen. Die lokale Restore-Probe mit synthetischen Konten, Rollen, Programm, Notfall, Pflichtstatus und Push-Versuchen bestand. Die Auth- und Profilfingerabdrücke, Zeilenzahlen und Sequenz stimmten mit der Quelle überein. Die Benutzerrolle sah nur das eigene Profil. Clientzugriffe auf private Push-Geräte und Claims blieben gesperrt.

### Freigabe-Checkliste

1. **Backup.** Verschlüsselten Produktions-Dump mit Prüfsumme erstellen. Zielanbindung und Wiederherstellung durch den zuständigen Betreiber bestätigen.
2. **Schema.** Nach separater Freigabe den verlinkten Dry-Run mit `--skip-vault` wiederholen. Er soll nur `20261201000000_grant_dispatch_profile_lookup.sql` zeigen. Diese Migration anwenden. Tagesprogrammkorrektur, Standort-Function und Minutenjob sind bereits vorhanden.
3. **Geräte.** Auf signierten iOS- und Android-Builds einmal die älteste noch verteilte Version und den neuen Stand abnehmen. Mit separater Push-Freigabe Notfall für beide Teamrollen, Pflichtstatus unter Netzunterbrechung, Sofort- und Plan-Weckruf, gezielten Standort und Tagesprogramm-Storno prüfen. Allgemeine Nachrichten erreichen den adressierten produktiven Empfängerkreis. Telefon- und Vor-Ort-Kontaktwege für Notfälle vorab verfügbar machen.
4. **Free Plan.** Im Pilot Ladezeit, Join-Fehler, Realtime-Spitze und Organisations-Egress inklusive weiterer Projekte messen. Die 100 Reisenden gestaffelt anmelden und auch den Wiederanlauf nach Netzverlust üben. Das 14-Tage-Modell liegt bei 2,2–5,1 GB und kann die 5-GB-Grenze erreichen. Breite Freigabe nach ausreichender gemessener Reserve.
