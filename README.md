# Shia Ziyarah Iraq

Produktionsorientierte Expo-SDK-57-App für eine schiitische Ziyarah-Reise im Irak. Stand dieser Dokumentation: 2. November 2026.

Die gesamte App setzt eine gültige Anmeldung voraus. Ohne Anmeldung sind ausschließlich Login, Registrierung und Passwort-Recovery erreichbar. Die Orts-, Stadt-, Such-, Lesezeichen- und Readerinhalte bleiben lokal gebündelt; beim Start wird das gespeicherte Konto serverseitig geprüft. Konto-, Tagesprogramm-, Bus-, Reisegruppen-, Generalalarm-, Gruppencheck-, Fragerunden- und Administrationsfunktionen bleiben zusätzlich durch Row Level Security und serverseitig geprüfte RPCs geschützt.

## Dokumentation

- [`LLM_CONTEXT.md`](./LLM_CONTEXT.md): verbindlicher Ist-Zustand für LLMs und neue Mitwirkende
- [`AGENTS.md`](./AGENTS.md): Arbeits-, Sicherheits-, Qualitäts- und Inhaltsregeln
- [`docs/IMPLEMENTATION_PLAN.md`](./docs/IMPLEMENTATION_PLAN.md): ursprüngliche Roadmap; nicht ungeprüft als Ist-Zustand verwenden
- [`docs/GENERAL_ALARM.md`](./docs/GENERAL_ALARM.md): Push-/Scheduler-Aktivierung und verbindliche Plattformgrenzen
- [`docs/EMERGENCY_ALERTS.md`](./docs/EMERGENCY_ALERTS.md): Notfall-Empfänger, Push und produktive Bereitstellung
- [`docs/USER_ADMINISTRATION.md`](./docs/USER_ADMINISTRATION.md): Benutzer löschen, Anmeldung und Bereitstellung

## Aktuell umgesetzt

### Lokal gebündelter Guide mit Anmeldung

- Auf Android und iOS erscheint das Intro vor Anmeldung und Registrierung. Beim ersten Start legt die Sprachauswahl auch die Sprache der Anmeldeformulare fest. Start/Guide, native Karte beziehungsweise Web-Fallback, Suche, Lesezeichen, Einstellungen, Städte, Orte, Reader, About, Disclaimer und Quellen erfordern eine geprüfte Session.
- Orts-, Quellen- und Readerdaten sowie Bilder sind im App-Bundle enthalten. Bookmarks, Sprache, Theme, Reader-Einstellungen und Lesepositionen werden über einen race-sicheren AsyncStorage-Store lokal gespeichert.
- Supabase-Lesezugriffe besitzen einen 10-Sekunden-Timeout mit `AbortController`/`abortSignal`. Lade-, Offline-, Timeout- und Serverzustände werden getrennt behandelt.
- Geschützte Screens verwenden gezielte Route Guards und leiten ohne Session zum Login mit geprüftem internem Rücksprungziel weiter.

### Authentifizierung und Konten

- Der AuthContext trennt initiales Session-/Profil-Laden von Hintergrundrefreshes. App-Resume und Realtime-Rollenänderungen erhalten bestehendes Profil, Navigation und Screen-State; Logout oder ein echter Benutzerwechsel entfernt alte Profildaten sofort.
- Registrierung, Login und Kontoverwaltung unterstützen Anzeigename, `member_type`, `party_size`, E-Mail und Passwort. Bei der Registrierung und in den Kontoeinstellungen lassen sich Koffer und Handgepäck für alle vertretenen Personen angeben. Pro Person sind höchstens ein Koffer und ein Handgepäckstück erlaubt. Bei der Registrierung startet die Kofferanzahl bei null und die Handgepäckanzahl bei einem Stück pro Person. Profile können die Rollen `user`, `medical_staff`, `organization_team`, `scholar` (Gelehrter) und `admin` besitzen.
- Admins können eigenständige Benutzerkonten im Punkt **Familien** zu benannten Familien zusammenfassen. Ein Konto gehört höchstens einer Familie; eine neue Zuordnung verschiebt es atomar aus der bisherigen Familie. Diese Kontofamilien bleiben von `party_size` und Reisegruppen getrennt und können unter **Gruppen & Gruppenleitung** sowie **Fahrten & Busse** als Einheit ausgewählt werden.
- „Passwort vergessen“ sendet einen Link zu `/reset-password` beziehungsweise `ziyara:///reset-password`. Bei einem Verbindungsfehler kann die Prüfung wiederholt werden. Bei einem abgelaufenen oder bereits verwendeten Link lässt sich ein neuer anfordern. Nach erfolgreicher Passwortänderung ist eine erneute Anmeldung erforderlich.
- Nutzer löschen ihr eigenes Konto weiterhin über `supabase/functions/delete-account`. Zusätzlich können Admins unter **Benutzer → Details → Benutzer löschen** andere Konten nach Bestätigung endgültig entfernen. Die neue RPC `admin_delete_user` prüft die aktuelle Adminrolle und schützt das eigene Konto sowie den letzten Admin. Die Migration `20261102000000_allow_admin_user_deletion.sql` muss vor dem aktualisierten Client bereitgestellt werden.
- Gelöschte Konten verlieren ihre Sessions und Refresh-Tokens. Der Client prüft das Konto beim Start, bei App-Rückkehr und regelmäßig im Vordergrund; bestätigte Löschungen entfernen die lokale Anmeldung und öffnen Login.

### Gruppencheck und anonyme Fragerunde

- Gruppencheck-Antworten und Refreshes verwenden eine gemeinsame monotone State-Version, ignorieren veraltete Requests, zeigen erfolgreiche Mutationen optimistisch und laden danach den autoritativen Stand.
- Während das Rollenprofil lädt, entfernt die Pflichtabfrage keine Admin-Routen aus dem Navigationsstack. Nach einer gespeicherten Admin-Antwort führt ein eigener Button zuverlässig zurück in die App.
- Die Adminauswertung zeigt alle relevanten Profile als Ja, Nein oder Noch offen. Account-Anzahl und über `party_size` repräsentierte Personenzahl werden getrennt ausgewiesen.
- Rollenänderungen, Gruppencheck-Antwort gegen Schließen, das Fünf-Fragen-Limit und Account-Löschungen sind auch bei parallelen Transaktionen datenbankseitig abgesichert.
- Anonyme Fragen speichern keine User-/Profil-ID am Fragetext. Temporäre, für Clients nicht lesbare Limit-Zähler werden beim Schließen der Runde gelöscht.
- Admins und Gelehrte öffnen oder schließen Fragerunden, lesen Fragen und haken sie ab. Gelehrte finden **Fragerunden verwalten** ausschließlich in den Einstellungen; Admins nutzen die Fragenverwaltung im Admin-Dashboard. Beide Zugänge bleiben auch ohne offene Runde verfügbar. Die Rolle **Gelehrter** wird ausschließlich durch Admins vergeben und verleiht keine weiteren Adminrechte. Die beiden Migrationen `20261013000000` und `20261013010000` sind lokal angewandt; vor produktiver Nutzung müssen sie remote angewandt und der aktualisierte Client ausgeliefert werden.

### Notfallmeldungen

- Jede angemeldete Person kann einen Notfall an das medizinische Team oder das Organisationsteam senden. Eine verständliche Ortsangabe ist Pflicht; genaue Gerätekoordinaten bleiben freiwillig und werden nur nach ausdrücklicher Vordergrundfreigabe einmalig ermittelt.
- Alle Konten der passenden Teamrolle sowie alle Admins sind automatisch und dauerhaft im Dienst. Admins erhalten beide Notfallarten. Eine manuelle Diensteinteilung existiert im Adminbereich nicht, und historische Einteilungsdaten beeinflussen die Empfängerauswahl nicht.
- Die Meldung wird zuerst für jedes passende Teamkonto dauerhaft im Postfach gespeichert und danach bestmöglich per Push versucht. Push-Tokens und Versandprotokolle bleiben für Clients unlesbar.

### Fahrten & Busse

- Unter **Fahrten & Busse** werden einzelne Fahrten innerhalb der gesamten Ziyara verwaltet, zum Beispiel `Hotel → Karbala`.
- Es kann eine Fahrt gleichzeitig aktiv sein, mit mehreren benannten Bussen. Für jeden neuen Bus ist eine registrierte Person als Busführer erforderlich; Personen und Familien erscheinen in den Auswahlfeldern erst nach einer Suche.
- Vorhandene Gruppen einschließlich aller Leiter und Mitglieder können gemeinsam einem Bus zugeordnet werden. Einzelne registrierte Konten und ganze Kontofamilien bleiben zusätzlich auswählbar. Sobald eine Familie zugeordnet ist, werden ihre Mitglieder nicht zusätzlich als Einzelpersonen angeboten.
- Eine aktive Fahrt lässt sich einklappen und beenden. Danach kann eine leere Fahrt erstellt oder die komplette Busanordnung einschließlich Führung und Personen-/Familienzuordnung aus einer beendeten Fahrt übernommen werden; alte Boardingstände werden nicht kopiert. Das Tagesprogramm bleibt davon unberührt.
- Unter **Fahrten & Busse** werden Fahrten-, Bus- und Teilnehmerzuordnung und Gruppenübernahme verwaltet.
- Realtime, App-Fokus und ein gestaffelter Fallback-Refresh halten die Übersicht aktuell. Monotone Request-Versionen verhindern, dass ältere Abfragen einen neueren Stand zurücksetzen.

### Gruppen & Gruppenleitung

- Ein einzelner Buchstabe oder eine Ziffer genügt als Gruppenname. Der Name bleibt ein Pflichtfeld mit höchstens 80 Zeichen. Dafür muss die Migration `20261015000000_allow_short_organization_group_names.sql` auch remote angewandt werden.
- Unter **Gruppen & Gruppenleitung** erstellen, bearbeiten und löschen Admins Gruppen direkt aus registrierten Personen oder ganzen Kontofamilien. Die Gruppen bleiben bei wechselnden Fahrten bestehen und können ohne aktive Fahrt oder Buszuordnung angelegt werden. Jede Person gehört höchstens einer Gruppe; jede Gruppe erhält einen oder mehrere Leiter, die selbst Mitglieder sind.
- Familien werden beim Speichern atomar in ihre aktuellen Konten aufgelöst; spätere Familienänderungen verändern gespeicherte Gruppenmitgliedschaften nicht automatisch. Ein Konflikt mit einer anderen Gruppe verhindert die gesamte Speicherung.
- Unter **Fahrten & Busse** lassen sich vorhandene Gruppen samt sämtlichen aktuellen Mitgliedern und Leitern gemeinsam einem Bus zuordnen. Die Gruppe wird ohne erneutes Hinzufügen der einzelnen Personen übernommen; spätere Gruppenänderungen werden durch erneutes Zuordnen übernommen. Die Gruppenleitung übernimmt dabei automatisch die Busführung; bei mehreren Gruppenleitern wird einer ausgewählt. Der bisherige Busführer bleibt Mitreisender. Dafür müssen `20261019010000_assign_organization_groups_to_buses.sql` und `20261019030000_use_group_leader_as_bus_leader.sql` auch remote angewandt werden.
- Auch ein Admin kann Mitglied oder Anführer sein. Auf Home und unter `/group` sieht er nur seine eigenen Gruppenzuordnungen; die vollständige Gruppenverwaltung bleibt im Adminbereich.
- Der Admin kann den Anführer in der App nach seinem Standort fragen. Der Anführer sieht die Anfrage auf Home und entscheidet ausdrücklich zwischen einer einmaligen Freigabe und Ablehnung; erst nach Zustimmung wird die Vordergrund-Standortberechtigung angefragt.
- Ein freigegebener Anführerstandort erscheint im Adminbereich auf einer kleinen Karte. Der Admin kann seinen eigenen aktuellen Standort nach separater Zustimmung lokal als zweiten Marker einblenden; diese Adminposition wird weder gespeichert noch geteilt.
- Es gibt kein Live- oder Hintergrundtracking. Geteilte Koordinaten sind per RLS nur für Anführer und Admins und höchstens 15 Minuten lesbar; erneute Anfragen sowie Gruppenänderung oder -löschung entfernen die zuvor gespeicherte Position.
- Gruppen, Mitgliedschaften und Standortanfragen werden per Realtime, App-Fokus und gestaffeltem Fallback aktualisiert. Alle Mutationen laufen über serverseitig authentifizierte RPCs.

### Boarding entfernt

- Seit 19. Oktober 2026 enthält die App keine Boarding-Eröffnung, Teilnehmerstatus, Countdowns, Eskalationen oder Boarding-Erinnerungen. Home und **Mein Bus** zeigen die aktuelle Buszuordnung; **Weckruf** und Notfälle bleiben verfügbar.
- `20261019020000_retire_bus_boarding.sql` schließt vorhandene offene Runden und entzieht Clients das Startrecht. Die Migration ist lokal angewandt und muss vor Auslieferung remote angewandt werden, damit keine alten Runden Busänderungen sperren oder weiter Push auslösen. Historische Daten bleiben erhalten.
- Der vorhandene Minutenscheduler bleibt für geplante Weckrufe aktiv; alte lokale Boarding-Erinnerungen werden beim App-Start entfernt. Die Änderung benötigt keinen neuen Development Build.

### Tagesprogramm

- Das **Tagesprogramm** ist von Gruppen und Fahrten unabhängig und gilt für die gesamte Ziyara. Es kann auch ohne aktive Fahrt geplant und gelesen werden.
- Admins ergänzen im eigenen Punkt **Tagesprogramm** über **Weiteren Tag hinzufügen** beliebig viele aufeinanderfolgende Tage. Neue Planungen beginnen nach dem letzten veröffentlichten Tag; das Startdatum bleibt frei wählbar. Beim Ergänzen bleiben vorhandene Eingaben erhalten.
- Jeder Tag erhält eine optionale Überschrift und einen freien organisatorischen Ablauf. Alle ausgewählten Tage werden atomar gespeichert; ein bereits veröffentlichter Tag kann später geändert werden.
- Angemeldete Nutzer sehen das heutige Programm kompakt im grünen Home-Bereich. Ein Tipp öffnet das geschützte Tagesprogramm mit heute und allen veröffentlichten kommenden Tagen, getrennten Tageskarten und gegliederten Ablaufpunkten. Der letzte erfolgreiche, benutzergebundene Stand wird lokal gespeichert und beim nächsten Start sofort angezeigt. Realtime für Programmtage, Wiederverbindung, Tageswechsel und manuelles Neuladen gleichen ihn ab. Auch bei gesund gemeldetem Kanal wird ein mindestens zehn Minuten alter Stand im Vordergrund erneut gelesen.
- RLS gibt das reiseweite Programm allen angemeldeten Konten frei, auch wenn keine aktive Fahrt besteht oder das Konto keinem Bus zugeordnet ist. Veröffentlichen ist ausschließlich über die serverseitig geprüfte Admin-RPC möglich. Die additive Migration `20261022020000_allow_extensible_daily_program.sql` hebt die bisherige Batchgrenze von 14 Tagen auf und muss vor Auslieferung remote angewandt werden.

### Reiseziele auf Karte markieren

- Unter **Reiseziele auf Karte markieren** legen Admins unabhängig von Fahrten mehrere benannte Ziele an, setzen deren Standort per Karte, verschiebbarem Marker oder aktuellem Gerätestandort und bearbeiten oder entfernen sie später.
- Alle aktiven Reiseziele erscheinen angemeldeten Nutzern als rote Marker auf der nativen und der Webkarte und sind einzeln über externe Navigation erreichbar. Verknüpfte Katalogorte bleiben separat sichtbar.
- Ein validierter, benutzergebundener AsyncStorage-Cache hält den letzten erfolgreichen Reisezielstand über App-Neustarts hinweg sichtbar, falls der erste Serverabruf fehlschlägt; ein erfolgreicher Supabase-Abruf bleibt maßgeblich und entfernt überholte Ziele.
- Historische Programmpunktdaten und ihre RPCs bleiben zur Kompatibilität mit älteren Clients erhalten. Der aktuelle Client liest sie nicht und sendet keine vorgemerkten Treffpunktmeldungen mehr.

### Fehlerbehandlung und Monitoring

- Eine globale `AppErrorBoundary` zeigt bei unbehandelten React-Renderfehlern einen verständlichen lokalen Fallback mit Retry.
- Sentry und sonstiges externes Crash-Reporting wurden vollständig entfernt. Es gibt keine Sentry-Abhängigkeit, keine DSN-Konfiguration und keine Übertragung von Namen, E-Mails, Fragetexten, Tokens oder anderen personenbezogenen Daten an einen Monitoringdienst.

## Stack

- Node `22.13.0` aus `.nvmrc`
- Expo SDK `57` (`expo ~57.0.24`)
- React Native `0.86.3`, React `19.2.3`, TypeScript `~6.0.3` im Strict Mode
- Expo Router mit typed routes und nativen Tabs
- Supabase JS `^2.112.3` für Auth, Postgres, RPC und Realtime
- AsyncStorage, React Native Maps auf iOS, Leaflet/OpenStreetMap in `react-native-webview` auf Android sowie Expo Location, Notifications, Device, Image, Clipboard und Linking
- Jest/Jest Expo, pgTAP und Playwright

Expo-/React-Native-Abhängigkeiten nur mit `npx expo install` auf SDK-57-kompatible Versionen bringen. React Native nicht isoliert aktualisieren und kein `npm audit fix --force` verwenden.

## Lokale Entwicklung

```bash
nvm use
npm install
npx expo start
```

Die `.env` bleibt ignoriert. Für den Client werden nur die Supabase-Werte benötigt:

```dotenv
EXPO_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
EXPO_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

iOS verwendet weiterhin Apple Maps über `react-native-maps`; unnötige Gebäude-, Indoor-, POI- und Verkehrsebenen sind deaktiviert, die Kartenmitte bleibt im Irak und die kleinen Stadtvorschauen sind statisch. Android verwendet Leaflet direkt in `react-native-webview` mit OpenStreetMap-Kacheln und benötigt weder Expo DOM noch einen Google-Maps-Schlüssel oder hinterlegte Zahlungsdaten. Leaflet-JavaScript und -CSS liegen lokal im App-Bundle; aus dem Internet werden nur sichtbare OSM-Kacheln geladen. Die Android-Karte ist auf den Irak begrenzt, lädt keine Kacheln vorab und nutzt den normalen persistenten HTTP-Cache der WebView sowie einen kleinen Leaflet-Arbeitsspeicherpuffer. Web verwendet weiterhin die schematische Offlinekarte.

Für die erwartete geschlossene Reisegruppe von knapp 100 Teilnehmern sind die öffentlichen OSM-Kacheln für normale, interaktiv geöffnete Kartenansichten freigegeben. Die Implementierung erfüllt die wesentlichen Vorgaben der [OpenStreetMap Tile Usage Policy](https://operations.osmfoundation.org/policies/tiles/): HTTPS-Standard-URL, sichtbare Attribution, App-Kennung `Ziyara/1.0`, HTTP-Cache und weder Vorabladen noch Offline-Massendownload. Diese Freigabe gilt nur, solange die Karte eine ergänzende Komfortfunktion bleibt. Der OSM-Dienst bietet kein SLA und kann Zugriffe ohne Vorankündigung begrenzen. Vor der Reise muss deshalb der sichtbare Fehlerzustand auf einem aktuellen Android-Build geprüft werden; bei Blockierungen, regelmäßig hoher gleichzeitiger Nutzung oder einer betrieblichen Verfügbarkeitsanforderung ist auf einen kommerziellen OSM-basierten Tile-Provider mit SLA und austauschbarer URL zu wechseln. Ein eigener Tile-Server ist für etwa 100 Teilnehmer derzeit nicht gerechtfertigt. Gegen `tile.openstreetmap.org` darf kein synthetischer Lasttest mit simulierten Geräten laufen.

Auf Android werden `react-native-maps` und die ungenutzte `@expo/dom-webview`-Native-View vom Autolinking ausgeschlossen; auf iOS bleiben `react-native-webview` und `@expo/dom-webview` ausgeschlossen. Dadurch bleibt je Plattform nur der tatsächlich verwendete Kartenpfad im nativen Build. Diese Plattformtrennung erfordert einen neuen nativen Android-Development-/Produktionsbuild.

Keine Service-Role-Keys, unbeschränkten API-Schlüssel, personenbezogenen Daten oder Monitoring-DSNs in Appcode, Dokumentation oder Git aufnehmen.

## Prüfungen

```bash
npm run validate
npx expo-doctor@latest
npx expo export --platform web
npx expo export --platform ios
npx expo export --platform android
npm audit
```

`npm run validate` umfasst TypeScript, Lint, Jest mit Coverage-Gates und den Expo-Abhängigkeitscheck. Die Gates verlangen mindestens 50 % globale Line Coverage sowie jeweils 80 % für Auth-, Busmanagement-, Reiseziel-, Gruppencheck- und Fragerunden-Kontext.

Gezielte Produktionsprüfung vom 21. September 2026 auf Commit `aabf955`:

- TypeScript: bestanden
- Lint: keine Fehler; drei unbenutzte Imports in `src/app/(tabs)/bookmarks.tsx`
- Jest: 176/176 Tests in 36 Suites bestanden; Coverage wurde in diesem Durchlauf nicht erneut erhoben
- Web-, iOS- und Android-Export: bestanden
- Expo Doctor: 20/21 Checks bestanden; sechs SDK-57-Pakete liegen jeweils eine erwartete Patchversion zurück
- Expo-Abhängigkeitscheck: fehlgeschlagen wegen derselben sechs Patchabweichungen
- `npm audit --omit=dev`: 0 Critical, 7 High, 15 Moderate
- lokale Docker-/pgTAP-/Playwright-Suiten: in diesem gezielten Durchlauf nicht erneut ausgeführt

Der letzte vollständige pgTAP- und Playwright-Stand bleibt der 14. September 2026. Im aktuellen Worktree sind die Expo-Patchversionen SDK-konform ausgerichtet; Expo Doctor besteht 21/21 Checks. Vor dem nächsten nativen Release muss CI auf dem finalen Commit vollständig grün ausgeführt werden. Keinen `npm audit fix --force` verwenden, weil vorgeschlagene erzwungene Reparaturen inkompatible Expo-Versionen installieren können.

## Lokale Supabase-Abnahme

Docker muss laufen. Diese Befehle dürfen nur gegen die lokale Instanz verwendet werden:

```bash
npx supabase start
npx supabase db reset --local
npx supabase db lint --local --level warning
npx supabase test db --local
npm run test:e2e
```

`db reset --local` löscht ausschließlich die lokale Supabase-Datenbank und baut das Schema vollständig aus unveränderten, vorwärtsgerichteten Migrationen neu auf. Die E2E-Smokes verwenden synthetische `example.invalid`-Konten und dürfen nicht gegen das Remote-Projekt ausgeführt werden.

## Remote-Backend-Stand

Der aktuelle Abgleich für Tagesprogramm, Minutenjob und Standort-Push sowie die Schritte zur Freigabe stehen im [Supabase-Maßnahmenplan](docs/SUPABASE_OPTIMIZATION_PLAN.md#abschließende-freigabeprüfung).

Am 9. Oktober 2026 wurden lokale und verknüpfte Remote-Migrationsliste erneut gelesen. Alle 39 Migrationen stimmen bis einschließlich `20261008010000` überein; damit sind auch die unabhängigen Kartenorte, Gruppen und geplanten Weckrufe remote bereitgestellt. Keine bestehende Migration wurde verändert, gelöscht oder zusammengefasst.

Die Edge Functions `delete-account`, `dispatch-general-alarm`, `dispatch-wake-up-call`, `dispatch-emergency-alert` und `dispatch-emergency-duty` sind remote aktiv. `dispatch-general-alarm` v4 und `dispatch-wake-up-call` v2 stimmen einschließlich des gemeinsamen Dispatchers mit dem Repository überein; der minütliche Scheduler läuft erfolgreich. Der aktuelle Client verwendet `dispatch-emergency-duty` nicht mehr. `verify_jwt = false` schaltet nur die vorgeschaltete Legacy-JWT-Prüfung aus; die Functions prüfen ihre jeweilige Berechtigung weiterhin selbst.

Für Push ist das EAS-Projekt `@hadi_ea/al-batoul` mit dem nativen Identifier `de.albatoul.ziyara` verbunden. APNs und FCM V1 sind hinterlegt. Das Generalalarm-Scheduler-Secret liegt als Function-Secret und geschützt im Supabase Vault; `dispatch-general-alarm-every-minute` läuft jede Minute und antwortete bei der Einrichtung mehrfach mit HTTP 200. Die vier Edge Functions sind am 21. September 2026 remote als `ACTIVE` bestätigt. iOS- und Android-Preview-Build vom 14. September 2026 sind erfolgreich abgeschlossen, enthalten aber nur Commit `2df176f`; der geprüfte Stand `aabf955` liegt acht Commits weiter und benötigt neue native Builds. Ein realer Push ist weiterhin nicht nachgewiesen. Die Remote-Auth-Redirect-Allowlist wurde im Rahmen dieser Prüfung nicht verändert.

## CI

`.github/workflows/ci.yml` verwendet `.nvmrc`, installiert reproduzierbar mit `npm ci` und führt App-Validierung, Expo Doctor, Web-/iOS-/Android-Exports sowie einen Critical-Audit-Gate aus. Ein getrennter Datenbankjob startet Supabase lokal, prüft den 401-Auth-Gate der Löschfunktion, führt DB-Lint und SQL-Tests sowie danach die Playwright-Smokes aus.

Die CI startet automatisch für jeden Pull Request und nach jedem Push auf `main`. Der finale Commit ist genau der Git-Stand, aus dem anschließend der native Release gebaut wird. Vor dem Merge müssen im Pull Request die Jobs `validate` und `database` grün sein; nach dem Merge wird derselbe Schutz auf `main` erneut ausgeführt. Ein bloßer Push auf einen Feature-Branch ohne Pull Request startet diesen Workflow nicht.

## Release-Status

Die Kernarchitektur und die automatisierten lokalen Prüfungen sind stabil, die App ist aber noch nicht vollständig store-releasefähig. Verbleibende Release-Blocker:

- `ziyara:///reset-password` und `ziyara://reset-password` unter [Supabase → Authentication → URL Configuration](https://supabase.com/dashboard/project/nqaptsodtvqtonkwuizl/auth/url-configuration) in **Redirect URLs** ergänzen, bestehende URLs beibehalten und Recovery auf signierten iOS-/Android-Builds testen. Der aktuelle CLI-Zugang erhält beim Lesen der Auth-Konfiguration HTTP 403 wegen fehlender Rechte; eine Remote-Änderung konnte deshalb am 9. Oktober nicht erfolgen.
- Account-Löschung auf einem signierten Build mit einem freigegebenen Testkonto end-to-end prüfen
- konfigurierte Bundle-Identifier und Markenassets in aktuellen signierten iOS-/Android-Builds visuell prüfen
- veröffentlichungsfertige Datenschutz-, Support- und Store-Metadaten erstellen
- religiöse, historische und ortsbezogene Inhalte fachlich und rechtlich freigeben
- native Karte, RTL, dynamische Schrift und alle drei Sprachen auf Zielgeräten prüfen
- realen Last-/Mobilfunktest für Bus-, Realtime- und Gruppenfunktionen mit der erwarteten Reisegruppengröße durchführen
- aktualisierten Client verteilen und Tagesprogramm-Realtime/Zeitzone auf kleinen Zielgeräten prüfen
- Registrierung, Kofferänderung und Familienverwaltung mit mehreren Testkonten auf dem aktuellen Client prüfen; die zugehörigen Migrationen sind bereits remote vorhanden
- Wegen der angepassten iOS-Berechtigungsbeschreibung einen neuen nativen Build erstellen und Reisegruppen einschließlich Adminmitgliedschaft, Anfrage, Ablehnung, einmaliger Standortfreigabe sowie 15-Minuten-Ablauf auf echten iOS-/Android-Geräten prüfen
- aktuelle iOS-/Android-Preview-Builds aus Commit `aabf955` oder neuer erstellen und installieren, Push in der App aktivieren und Weckrufe sowie beide Notfallwege auf echten Geräten unter Vordergrund, Hintergrund, Gerätesperre und schwachem Netz prüfen
- die vollständige CI auf dem finalen Commit erfolgreich ausführen
- SDK-kompatible Fixes für die verbleibenden High-/Moderate-Auditmeldungen übernehmen, sobald Expo/Metro sie bereitstellt

## Inhaltsregel

Keine Duas, Ziyarat, arabischen Texte, Transliterationen, Übersetzungen, Hadithe, historischen oder religiösen Aussagen ohne Quellenangaben und qualifizierte Inhaltsprüfung hinzufügen. Bis Inhalte fachlich und rechtlich freigegeben sind, den vorhandenen Prüfstatus und den Platzhalter `Volltext wird nach Rechte- und Inhaltsprüfung ergänzt. Quelle siehe unten.` beibehalten.
