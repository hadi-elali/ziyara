# Supabase-Ressourcenanalyse

**Stand 30.11.2026.** 100 Reisende, für den Realtime-Spitzenwert zusätzlich 5–15 gleichzeitig verbundene Mitarbeitende und Admins angenommen. GB und MB sind dezimal. Anwendungsaufrufe, interne SQL-Statements, Realtime-Berechtigungsprüfungen und abgerechneter Egress sind verschiedene Messgrößen.

## Gegenrechnung zur Freigabe

**1. Dezember 2026.** Vergleich mit Szenario C und den ursprünglichen Quellen unten. 100 gleichzeitig aktive Reisende werden mit je vier Vordergrundstunden an 14 Tagen angesetzt. Das ergibt 5.600 Gerätestunden. Der Stationswert umfasst einen regulären Reisenden auf Home. Start, Rejoins, weitere Tabs, manuelle Fachaktionen und Personal kommen hinzu. Bei kurzzeitig mehreren offenen Pflichtabläufen zeigt die zweite REST-Zeile die Obergröße des regelmäßigen Pollings.

| Messgröße | Vor den Änderungen | Freigabestand |
| --- | ---: | ---: |
| Data-API-Leseaufrufe je Gerätestunde, ruhiger Betrieb | 738 | ca. 533–537 |
| Data-API-Leseaufrufe je Gerätestunde mit aktiver Fahrt, Statusabfrage und Weckruf | 935 | ca. 638–642 |
| Data-API-Leseaufrufe in 5.600 Gerätestunden, ruhiger Betrieb | 4,13 Mio. | 2,98–3,01 Mio. |
| Auth-Validierungen in 5.600 Gerätestunden | ca. 0,67 Mio. | ca. 0,67 Mio. plus Start/Fachaktionen, überlappende Aufrufe werden geteilt |
| Programm-JSON durch regelmäßige Reads | ca. 2,00 GB | höchstens ca. 0,35 GB unter den Modellannahmen |
| Gesamt-Egress im 14-Tage-Modell inklusive Start und Basis-Fachbetrieb | 3,8–6,6 GB | ca. 2,2–5,1 GB |
| Gleichzeitige WebSockets, 100 Geräte plus Personal | ca. 105–115 | ca. 105–115 |
| Edge-Aufrufe des Minutenjobs pro 30 Tage | 43.200 | 43.200 |

**Rechenweg.** Bus und Reisegruppen prüfen im gesunden Vordergrund alle 15 Minuten plus bis zu 30 Sekunden Jitter. Home liest pro Buszyklus die aktive Fahrt und gegebenenfalls die eigene Zuordnung. Gruppen lesen die eigene Mitgliedschaft und gegebenenfalls einen Gruppenkopf. Bei Leitern fällt eine zusätzliche Standortabfrage an. Aus den früheren 737,5 REST-Reads pro Stunde entfallen 48 Bus-, 144 Gruppen- und 26,7 Programm-Reads. Neu hinzu kommen je ca. 3,9 für Fahrt und Mitgliedschaft, ggf. 3,9 für den Gruppenkopf und bis zu 6 Programm-Reads. Bei aktiver Fahrt kommt auf Home ein Bus-Zuordnungsread hinzu. Status und Weckruf addieren zusammen ca. 101 Reads pro Stunde, wenn beide aktiv sind. Diese Aufrufe schützen gegen verlorene Benachrichtigungen.

Das frühere Programm hatte im Audit 13.368 B JSON je Read mit rund 26,7 Reads pro Stunde. Die aktuelle Projektion ergibt in derselben Produktionsdatenbank selbst bei Einbeziehung aller 16 Tage und 71 Punkte nur 10.427 B SQL-serialisiertes JSON. Die normale Datumsauswahl kann das weiter verringern. 10.427 B × 6 × 5.600 ergeben 0,350 GB für den periodischen Abgleich. Für Programmänderungen und Rejoins enthält die Gesamtspanne zusätzlich bis zu 0,10 GB als Rechenreserve. Das Gesamtmodell ersetzt in der früheren Spanne den alten Programmanteil. Die Einsparung der kleineren Bus-/Gruppenantworten ist darin noch nicht eingerechnet. Netzqualität, häufige Rejoins, weitere Projekte und tatsächlich belegte Vordergrundstunden müssen anhand des Usage-Dashboards geprüft werden.

Etwa zehn Realtime-Kanäle je eingeloggtem App-Prozess nutzen zusammen einen WebSocket. Ein gleichzeitiger Start von 100 Geräten kann rund 1.000 Joins auslösen. Der Free Plan begrenzt Joins und Nachrichten auf je 100 pro Sekunde. Eine Kopfänderung an 100 Empfänger kann diese Nachrichtenrate in einer kurzen Welle bereits erreichen. Der Tagesprogramm-Client bezieht dafür nur die Kopfereignisse. Eine Veröffentlichung mit fünf Punkten erzeugt auf 100 Geräten damit rechnerisch rund 100 Zustellungen statt rund 600 bei zusätzlichem Item-Abonnement. Das monatliche Realtime-Nachrichtenmodell aus Szenario C bleibt die Größenordnung für den normalen Betrieb. Verbrauch, Join-/Rate-Limit-Fehler und Wiederanlauf in einem Reisepilot messen. [Realtime-Limits](https://supabase.com/docs/guides/realtime/limits) · [Free-Plan-Kontingente](https://supabase.com/docs/guides/platform/billing-on-supabase)

Der lesende Abgleich meldete rund 86,7 MB produktive Datenbankgröße. Das frühere Wachstumsmodell von 4–12 MB während der Reise liegt mit diesem Bestand deutlich unter der Free-Plan-Datenbankquote. Egress und Lastspitzen bestimmen die Freigabeentscheidung. Die obere Verbrauchsspanne liegt bereits knapp über 5 GB, selbst vor Verbrauch weiterer Projekte im Abrechnungsmonat. [Free-Plan-Kontingente](https://supabase.com/docs/guides/platform/billing-on-supabase)

## Free Plan und Messstand

| Ressource | Offizielle Grenze | Ziyara und Folgerung |
|---|---:|---|
| PostgreSQL | 500 MB je Projekt | Remote `pg_database_size` 85.748.883 B, rund 17 % des Limits als Näherung. 5.128.192 B in den App-Tabellen inkl. Indizes und TOAST. Das Dashboard kann nach anderer Methodik abrechnen. |
| Storage | 1 GB | Keine Buckets und App-Storage-Aufrufe. Kartenkacheln, gebündelte Assets und Expo-Push sind keine Supabase-Storage-Downloads. |
| Egress | 5 GB uncached und separat 5 GB cached | PostgreSQL-API, Auth, Realtime und Functions berücksichtigen. Cached Egress betrifft Treffer des Storage-CDN und bietet dem Reader über PostgREST keine zweite Quote. |
| Auth | 50.000 MAU | 100 Reisende plus Mitarbeitende passen mit mehr als 99 % isolierter Reserve. Das Massen-Onboarding hängt von IP-, Mail- und SMTP-Limits ab. |
| Realtime | 2 Mio. Nachrichten pro Abrechnungsmonat und 200 Peak-Verbindungen | 105–115 Verbindungen bei einem aktiven Gerät je Person, rund 42–48 % Verbindungsreserve. Eine App-Instanz pro Gerät bzw. Browsertab. Zweitgeräte und das andere Projekt aus der Organisationsansicht berücksichtigen. |
| Realtime-Durchsatz | 100 Nachrichten/s, 100 Channel-Joins/s, 100 Channels je Verbindung | Rund zehn Join-Vorgänge je eingeloggter Instanz. Ein Ereignis an 100 Empfänger kann in einer Sekunde den Nachrichtenwert alleine erreichen. Dieser Spitzenwert ist unabhängig vom Monatsbudget. |
| Edge Functions | 500.000 Invocations | Ein aktiver Minutenjob ergibt 43.200 Aufrufe in 30 Tagen (44.640 in 31 Tagen), ungefähr 9 % der Quote. Die verbleibende Reserve gilt vor zusätzlicher Organisationsnutzung. |
| Compute und Verbindungen | Nano, Shared CPU, bis 0,5 GB RAM, 60 DB-Verbindungen, 200 Pooler-Clients, Standardpool 15 | Momentaufnahme 13 Client-Backends einschließlich 1 aktiv, `max_connections = 60`. Mobilgeräte öffnen HTTPS- und Realtime-Verbindungen und besitzen keine dedizierten DB-Verbindungen. CPU, RAM, Realtime-Lag und Latenzen unter Last sind ungemessen. |
| Auth-Limits | Eingebauter Mailversand 2/h und nur Teamadressen. Custom SMTP initial 30/h. IP-begrenzte Endpunkte standardmäßig 30/5 min mit Burst 30 gemäß Auth-Doku | Remote ist E-Mail-Autobestätigung aktiv. SMTP, Recovery, tatsächliche IP- und Providergrenzen sowie Redirects im Zielprojekt prüfen. Passwort-Login, Signup und Refresh nach konkretem API-Pfad bewerten. 100 Zugriffe hinter demselben WLAN/NAT vermeiden eine Pilotfreigabe ohne Messung. |
| Pausierung | Nach etwa 7 Tagen niedriger bzw. fehlender Aktivität möglich | Vor und nach Reisepausen Projektzustand und Wiederanlauf des Jobs prüfen. Der beobachtete Cronjob ist kein Nachweis einer vertraglichen Nichtpausierung. |
| Backup | Kein automatisches Free-Backup und kein PITR | Regelmäßiger logisch verschlüsselter Export mit Wiederherstellungsprobe erforderlich. Artefakt dieses Audits enthält nur DDL. |

Tarifgrundlagen und produktbezogene Limits geprüft anhand von [Supabase Pricing](https://supabase.com/pricing), [Billing](https://supabase.com/docs/guides/platform/billing-on-supabase), [Egress](https://supabase.com/docs/guides/platform/manage-your-usage/egress), [Realtime Limits](https://supabase.com/docs/guides/realtime/limits), [Realtime-Abrechnung](https://supabase.com/docs/guides/platform/manage-your-usage/realtime-messages), [Compute](https://supabase.com/docs/guides/platform/compute-and-disk), [Auth Rate Limits](https://supabase.com/docs/guides/auth/rate-limits), [SMTP](https://supabase.com/docs/guides/auth/auth-smtp) und [Backups](https://supabase.com/docs/guides/platform/backups).

**Organisationsanteil.** Die CLI listet zwei aktive Projekte in derselben Organisation. Nur Ziyara wurde abgefragt. Der Auslastungsanteil des anderen Projekts, tatsächlicher Tarifstatus im Billing-Dashboard und die aktuellen Abrechnungswerte sind offen. Die Live-Datenbankmaße und Projektliste ersetzen den Usage-Bericht nicht. Aus jeder Modellreserve sind überlappende Organisationsverbräuche abzuziehen.

**Remote gemessen.** 66 veröffentlichte Reader-Dokumente mit 3.374 gespeicherten Abschnitten. Gesamtes aus der produktiven View aggregiertes JSON 925.877 B, größtes einzelnes Dokument 56.053 B. SQL-serialisiertes JSON ist eine annähernde Größe des unkomprimierten Response-Body. Auf dem Netz können Kompression, JSON-Format und Header abweichen. Für 100 Kaltstarts mit leerem Reader-Speicher entspricht dies rund 92,6 MB oder 1,85 % der uncached Monatsquote pro Vollversion. Programm mit verschachtelten Unterpunkten 13.368 B bei 15 Programmen (exakte Zählung in der Größenabfrage). Ein aktives Navigationsziel 287 B. Die öffentlich relevanten Fahrten in der Größenabfrage ergaben 251 B bei einem sichtbaren Kandidaten. Größen dieser Beispielantworten schwanken mit Bestand, Rolle und Sendeaktivität.

**Aus Code ermittelt.** Die Reader-Abfrage holt maximal 12 Dokumente pro Seite, prüft die Version davor und danach und endet mit einer leeren Seite. 66 Texte bedeuten sechs Datenseiten, eine leere Seite und zwei Versionsabfragen, zusammen 9 Reads. Bei gleicher Version bleibt 1 Read. Ändert sich die Version mittendrin, ist ein zweiter Durchlauf innerhalb desselben Versuchs erlaubt. Teilseiten werden erst nach erfolgreichem Abschluss gespeichert. Es gibt weder periodischen Reader-Poll noch Tab-bedingte Volltextabrufe. [Reader-Sync](../src/features/reader/reader-catalog-sync.ts) und [Provider](../src/features/reader/reader-catalog.tsx)

## Auslöser und Größen im Normalbetrieb

Frequenzen stehen für eine lange, sichtbare, angemeldete Sitzung. Timer mit Jitter sind Erwartungswerte bei schnellen Antworten. Zusätzliche Netzereignisse, Fokus, manuelle Aktionen und tababhängige Abfragen kommen hinzu. Viele Provider besitzen Sequenznummern gegen veraltete Antworten. Das vermeidet falsche UI-Zustände, lässt schon gesendete Requests jedoch laufen. Übliche Read-Timeouts sind 10 s mit AbortSignal, beim Reader bis 60 s pro Seite.

| Bereich und Quelle | Start, Fokus und Frequenz | Antwort und Cache | Realtime, Fehler und parallele Ansichten |
|---|---|---|---|
| [Auth](../src/features/auth/auth-context.tsx) und [Client](../src/features/auth/supabase.ts) | Session lokal/SDK-Refresh, dann `getUser` und Profil. Identischer Prüfpfad auch bei Tokenwechsel, Vordergrund, Web-Online, Sichtbarkeit, Fokus und 30-s-Timer | 2 HTTP-Reads je Profilprüfung, davon einer Data API. Profil explizit projiziert. Auth liefert User-Metadaten erneut. Bestehendes Profil kann bei einem vorübergehenden Fehler erhalten bleiben. | Profil-UPDATE nach User-ID, DELETE mit Vergleich der alten PK im Client. Auth-only-Prüfclient ohne Socket je Verifikation. Keine gemeinsame In-flight-Deduplizierung. |
| [Home-Sperre](../src/features/home-lock/use-home-lock.ts) | Vor Login und angemeldet. Start, Subscribe/Rejoin, Fokus und 30–40 s bei aktivem AppState | Ein Flag, letzter Wert in persistentem Speicher | Singleton-Event löst Read aus. Fehlertoleranz behält bestätigten Wert, frische Installation verwendet Standardwert. |
| [Bildschirmaufnahme](../src/features/privacy/screen-capture-context.tsx) und [Registrierung](../src/features/auth/use-registration-availability.ts) | Start + Subscribe, Sichtbarkeit/Fokus, je nach gemounteter Ansicht alle 30 s | Je ein Boolean. Screenshot-Fehler führt zu Standardschutz, Registrierung bleibt serverseitig geprüft. Gemeinsame Hook-Logik, getrennte Instanzen je Aufrufer. | Ein Kanal je Hook. Login/Register und Adminansicht können denselben Wert separat anfragen. Kein Backoff und keine In-flight-Deduplizierung. |
| [Statusabfrage](../src/features/group-check/group-check-context.tsx) | Start, native Rückkehr, 60–90 s, Ereignis und eigene Aktionen | Ein aktueller Abfragekopf, bei aktiver Abfrage zweiter Read der eigenen Antwort; nur Arbeitsspeicher | Teilnehmer erhalten Änderungen von `group_checks`. Admin-Ergebnisansicht separat auf `group_check_responses` mit Check-ID und 250-ms-Bündelung. Bekannter Check bleibt bei Fehler relevant. |
| [Fragerunde](../src/features/question-round/question-round-context.tsx) | Start, native Rückkehr, 120–150 s und Realtime. Einreichung per RPC | Kopf mit Status/Zielgruppe; höchstens eine offene Runde | `question_rounds`, Admin zusätzlich eigene Fragen-Subscription pro Runde mit 250-ms-Bündelung. Kein globaler Teilnehmerversand der Fragen. |
| [Bus](../src/features/bus-management/bus-management-context.tsx) | Start, zusätzlicher Read bei Join, 60–90 s und Vordergrund. Pro Zyklus 1 Read der Fahrten; mit aktiver Fahrt +2 für Busse und eigene Zuweisung, Admin +1 Roster | Projektionsliste und Memory-Snapshot, aktive Fahrt clientseitig gewählt; Admin braucht Vorlagen und Roster nur im Fachkontext | Ein Channel auf `trips`, `trip_buses` und `trip_participants`. RLS schützt Fremdzuordnungen. Jede sichtbare Mutation kann den Zyklus wiederholen. Eigene Mutation aktualisiert manuell zusätzlich. |
| [Reisegruppen](../src/features/trip-groups/trip-group-context.tsx) | Start, Vordergrund, 60–90 s und Realtime, 3 Reads parallel pro Zyklus | Gruppen, Mitgliedszusammenfassung, offene bzw. gültige Standortanfragen. Rollen/RLS begrenzen Antwort. In-Memory und Ablauf-Timer. | Ein Channel auf drei `organization_group*` Tabellen. Immer Polling. Wiederholung auch bei Nichtmitgliedern und bei leerer Standortansicht. Mutationen aktualisieren zusätzlich. |
| [Tagesprogramm](../src/features/daily-program/daily-program-context.tsx) | Start, Vordergrund und 120–150 s auch bei stabiler Verbindung | 13.368 B im untersuchten Bestand, gesamtes Programm, Agenda-Volltext und eingebettete Unterpunkte. Pro Nutzer gespeicherter Snapshot | Client hört `daily_programs`. Remote ist auch `daily_program_items` publiziert, für den Root-Provider fehlt darauf ein Listener. Item-only Änderungen können bis zum nächsten Snapshot verzögert erscheinen. |
| [Navigation](../src/features/trip-guidance/trip-guidance-context.tsx) | Start, Subscribe/Rejoin, Vordergrund und 60–90 s | Aktive Ziele ohne Archiv, 287 B für ein Ziel gemessen, nutzerbezogener Cache | Öffentliches Änderungssignal im Scope der App über `trip_navigation_state`. Bei Ausfall bleibt Cache sichtbar. Karte hat zusätzlich lokalen Standort/Fokus. |
| [Weckruf](../src/features/wake-up-call/wake-up-call-context.tsx) | Start, Fokus/AppState, festes periodisches 60–75-s-Intervall und zwei Event-Handler | `SELECT *` offene Calls, zusätzlich Empfängerseiten zu aktiven Calls. Normalnutzer eigene Empfängerzeile, Admin bis 1.000 pro Seite. Memory-Snapshot | Zwei Tabellen auf einem Kanal. Keine ausdrückliche Sichtbarkeitssperre im Intervall und keine Join-Reconciliation. Große Empfängerwelle erzeugt beim Admin viele Refreshes. |
| [Notfall](../src/app/emergency.tsx), [Inbox-Hinweis](../src/features/emergency/use-emergency-inbox-alert.ts) und [Dashboard](../src/app/emergency-dashboard.tsx) | Hinweis für berechtigte Rollen auf Home. Je Screen initial, bei Events/Vordergrund und 60–90 s. Absendersperre auf Notfallseite alle 30 s | Je nach Pfad ein boolescher/kleiner Hinweis oder RPC-Liste mit Notfalldetails. Keine persistente Inbox. Rollenabhängige Private Reads bleiben getrennt. | Home, Notfallseite und Dashboard besitzen separate Channels und Timer. Bei zugleich gemounteten Ansichten kann dieselbe Änderung mehrere Reads auslösen. Bei schwacher Verbindung muss Speicherung vor Push abgewartet werden. |
| [Ortskatalog](../src/features/places/place-catalog.ts) und Reader | Ortsliste auf Fokus von Home, Karte, Suche, Merkliste, Ort, Stadt und Editor. Reader auf Mount, nach Veröffentlichung, manuell | Orte in Seiten zu 200 und gemeinsame persistente Daten. Requests sind pro Hook. Reader-Daten gemeinsam pro Provider | Ortsdaten bleiben bei Fehler verfügbar. Für den Reader gibt es eine gemeinsam genutzte laufende Anfrage, Versionsprüfung und vollständige Offline-Datei/IndexedDB. |
| Admin-Ansichten und Redaktionseditor | Klick, Einstieg/Fokus, nach Mutation, punktuell Realtime oder Timer | Adminlisten/Roster mit operativ benötigten Daten, zehn Rundnachrichten, redaktionelle Metadaten, Einzeldokument bei Auswahl | Fokusabhängige Benutzerliste kann auch im Dashboard mehrfach abgerufen werden. Keine zusätzlichen Listen für Reisende erforderlich. Tick-Timer im Editor oder Weckruf-Formular aktualisieren nur die UI. |

## Szenarien und Rechenweg

Das stationäre Basismodell zählt pro Geräte-Vordergrundstunde ungefähr 737 Data-API-Reads plus 120 Auth-Validierungen. Aufteilung der Data-API-Reads pro Stunde ist 120 Profil, 103 Home-Sperre, 120 Screenshot-Schutz, 48 Buskopf, 144 Gruppen, 27 Programm, 53 Weckrufkopf, 48 Navigation, 48 Statuskopf, 27 Fragekopf. Der Login-/Register-Screen und optionale Adminansichten sind separat. Aktive Fahrt, Abfrage und Weckruf addieren ungefähr 197 Reads pro Stunde, wenn alle drei gleichzeitig laufen. Timer mit Antwort- und Hintergrundzeit können die tatsächliche Frequenz reduzieren. Jeder Kalt- oder Vordergrundstart bringt zusätzlich grob 14–20 Requests einschließlich Auth-Verifikation und Katalogversion. In Nachberechnungen zählen Start und der erste Timer nicht doppelt.

Für die Egress-Spanne des Status quo werden 0,65–0,85 MB modellierte unkomprimierte Response-Bodies pro Nutzerstunde angesetzt. Davon sind 0,356 MB/h direkt aus der Programmgröße und Taktung abgeleitet. Kleine Rest- und Auth-Payloads sind modelliert, unter anderem 1,5–2 KB je Auth-Verifikation und 0,35 KB je Profil. Auth ist wegen der Metadaten kontoabhängig. Für HTTP-/Realtime-Overhead, Start und aktiven Betrieb enthält die Tabelle eine breite Modellspanne. Keine Summenzeile ist ein Dashboardwert. Monatswerte sind dezimale GB, die reine Reader-Kaltladung von rund 0,093 GB ist in den relevanten Spannen mit enthalten.

| Szenario | Data API / Auth / DB-Arbeit | Egress Modell | Realtime Nachrichten / Peak | Edge-Aufrufe | Zusätzliches DB-Wachstum Modell |
|---|---|---:|---|---|---:|
| A · 100 Registrierungen in kurzer Zeit | 100 Signup-Aufrufe plus 100 Auth- und Profil-Folgereads, nach Einstieg ungefähr 1.400–2.000 Anwendungsrequests. Signup-Trigger erzeugt bis zu 100 Profile. IP und E-Mail bestimmen die Durchsatzgrenze. | Grob 2–10 MB; bei vollständigem Reader auf jedem Gerät zusätzlich 92,6 MB | 0–500 Datenereignisse bei meist gestaffelter Registrierung. 100–115 Verbindungen, 300 bis rund 1.000 Joins bei synchronem Wechsel | Keine App-Function für Signup; Minutenjob 60/h | Ca. 0,5–2 MB für Auth, Profile, ggf. Geräte und Indizes |
| B · 100 × 2 h × 10 Tage | 1,47 Mio. REST + 0,24 Mio. Auth, plus Start/Fachaktionen und ca. 43.200 Basisscheduler-RPCs | Rund 1,4–2,5 GB | 5.000–30.000 im Beispiel mit Einzelantworten und gemeinsam sichtbaren Kopfereignissen; bis 105–115 Sockets | 14.400 Cron plus ca. 40–120 manuell | Ca. 3–8 MB |
| C · 100 × 4 h × 14 Tage | 4,13 Mio. REST + 0,67 Mio. Auth, plus Start/Fachaktionen und ca. 60.480 Basisscheduler-RPCs | Rund 3,8–6,6 GB | 7.000–45.000 im selben Modell. Bis 105–115 Sockets | 20.160 Cron plus ca. 56–168 manuell | Ca. 4–12 MB |
| D · 100 × 4 h × 30 Tage | 8,84 Mio. REST + 1,44 Mio. Auth, plus Start/Fachaktionen und ca. 129.600 Basisscheduler-RPCs | Rund 7,9–14 GB | 15.000–100.000 im selben Modell. Bis 105–115 Sockets | 43.200 Cron plus ca. 120–360 manuell | Ca. 8–25 MB |
| E · C mit schlechtem Netz | Rechenbeispiel Faktor 1,25–1,6 auf erreichte Requests, also etwa 6–7,7 Mio. REST + Auth zusammen, plus vergebliche Onlineversuche. Ein zusätzlicher vollständiger Reader-Download aller Geräte rund 93 MB. | Grob 4,8–10,6 GB im oberen Szenario. Vollständige Ausfälle übertragen weniger und verschlechtern Erreichbarkeit. | Monatsmenge 7.000–60.000 angenommen. Gleichzeitige Rejoins sind das Risiko. 105–115 normale Sockets, kurzzeitige Überlappung und zusätzliche Tabs messen. | Ca. 20.216–20.328 plus ungewisse manuelle Wiederholungen. Cron läuft unabhängig vom Handy. | Ähnlich C bei idempotenten Fachmutationen; bei neuen manuellen Aktionen mehr |
| F · gleichzeitiger Start, Reader, Status, Bus, Weckruf und Push | 1.400–2.000 Startup-Requests, 800 zusätzliche Reader-Reads gegenüber dem Versionscheck, 300 Nutzer-RPCs plus eigene Reconciliation und Admin-Refresh. Innerhalb kurzer Wellen mehrere tausend HTTP-Anfragen einschließlich Fan-out. | Rund 95–115 MB, davon 92,6 MB Reader-JSON vor Kompression. | Grob 400–1.200 über die Gesamtwelle bei wenigen Admins mit geöffneten Auswertungen. 100–115 Sockets und grob 1.000 Channel-Joins. Das Projektlimit von 100/s kann in den kurzen Wellen erreicht werden. | Etwa 3–8 aktionsbezogen plus Cron je Minute. Je Push-Batch bis 100 Expo-Nachrichten als externer Request. | Ca. 0,3–1,5 MB für Antworten, Empfänger, Versuche und Indizes |

Die Nachrichtenannahmen setzen pro Tag 1–3 breit sichtbare fachliche Status-/Programm-/Fahrtänderungen, individuelle Antworten und wenige Admins voraus. Pro zugestelltem Postgres-Change wird je empfangendem Client gezählt. Eine neue Pflichtabfrage plus Schließung ergibt bei 100 Clients etwa 200 Zustellungen; die 100 Antworten gehen weiterhin nur an Admin-Auswertungen. Bei Weckruf-Empfängeränderungen ist eine Adminauswertung potenziell pro Antwort beteiligt. SQL-Autorisierung kann zusätzliche Arbeit auslösen, auch wenn wenige Clients ein Ereignis erhalten. Supabase verarbeitet Postgres-Changes für die Reihenfolge seriell. [Postgres Changes](https://supabase.com/docs/guides/realtime/postgres-changes), [Realtime-Abrechnung](https://supabase.com/docs/guides/platform/manage-your-usage/realtime-messages)

DB-Wachstum ist ein Modell aus etwa 0,5–1,5 KiB pro zusätzlicher operativer Zeile einschließlich anteiliger Index-/TOAST-Beiträge. Ein Gruppencheck und Weckruf je Tag erzeugen für 100 Personen bereits ungefähr 200 Antwort-/Empfängerzeilen; Geräteversuche von Pushs kommen hinzu. Physischer Platz wächst in Seiten, kann wiederverwendet werden und umfasst auch Auth- und Cron-Historie. Das Datenbankstatistik-Sample enthielt knapp 5,88 Mio. Commits und 84 Tsd. Rollbacks ohne rückwirkend verlässliches Abrechnungsfenster. Daraus lässt sich keine monatliche App-Requestzahl ableiten.

**Reiseziel nach Optimierung.** Wird das Tagesprogramm im Normalfall höchstens zweimal je Nutzer und Tag vollständig abgeholt, sinkt dessen Response-Anteil in C von rund 2,00 GB auf rund 37 MB. Dazu kommen vereinzelte sichtbare Bearbeitungen. Reduziert man Auth-Fan-out und Poll-Takte und hält die kleinen Sicherheitsreads aufrecht, ist für C ein Zielbudget von höchstens 3 GB Organisations-Egress mit 40 % Reserve plausibel. Es ist erst mit Dashboardwerten des zweiten Projekts und einem kontrollierten Pilot sicher nachweisbar. D bleibt ein eigener Abrechnungsmonatstest. Vorbereitung der Reader-Daten auf Geräten vor der Reise verschiebt ca. 93 MB aus der Startwelle und reduziert die Wartezeit. Eine Delta-Synchronisierung ist bei dieser Menge unökonomisch.

## Einzelne Netzwerk- und Lebenszyklus-Aufrufstellen

Die folgenden statischen Aufrufstellen ergänzen die Frequenz- und Cache-Matrix. Ein einziger Request-Builder kann innerhalb einer Seite, eines Cron-Batches oder eines Wiederholungsloops mehrfach ausgeführt werden. Zeilennummern beziehen sich auf den auditierten Arbeitsbaum. UI-Timer und plattformspezifische Listener sind zur Abgrenzung aufgenommen. Zustandsabhängige SDK-Netzzugriffe und interne PostgreSQL-Statements sind keine zusätzlichen statischen Client-Aufrufstellen.

### [src/app/check-in.tsx](../src/app/check-in.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 62 | `CheckInContent` | `useFocusEffect` | — |

### [src/app/emergency-dashboard.tsx](../src/app/emergency-dashboard.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 58 | `dashboardResult` | `rpc 'list_emergency_dashboard'` | — |
| 79 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 82 | `channel` | `Realtime { event: '*', schema: 'public', table: 'emergency_requests' }` | — |
| 82 | `channel` | `channel &#96;emergency-dashboard:${userId}&#96;` | — |
| 94 | `appStateSubscription` | `addEventListener 'change'` | — |
| 103 | `scheduleRefresh` | `setTimeout 60_000 + Math.random() * 30_000` | — |

### [src/app/emergency.tsx](../src/app/emergency.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 67 | `timeoutResult` | `setTimeout pushDispatchTimeoutMs` | — |
| 72 | `dispatchEmergencyPush` | `invoke "dispatch-emergency-alert"` | — |
| 142 | `refresh` | `rpc "list_my_emergency_messages"` | — |
| 145 | `refresh` | `from "emergency_requests"` | `select(requestSelect)`, `eq("requester_profile_id")`, `limit(50)` |
| 177 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 180 | `channel` | `Realtime { event: "*", schema: "public", table: "emergency_request_recipients" }` | — |
| 180 | `channel` | `Realtime { event: "*", schema: "public", table: "emergency_requests" }` | — |
| 180 | `channel` | `channel &#96;emergency-messages:${userId}&#96;` | — |
| 197 | `appStateSubscription` | `addEventListener "change"` | — |
| 205 | `scheduleRefresh` | `setTimeout 60_000 + Math.random() * 30_000` | — |
| 289 | `submit` | `rpc "submit_emergency_request"` | — |
| 344 | `markRead` | `rpc "mark_emergency_request_read"` | — |

### [src/features/account-families/AdminAccountFamilyPanel.tsx](../src/features/account-families/AdminAccountFamilyPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 103 | `saveFamily` | `rpc 'admin_upsert_account_family'` | — |
| 134 | `deleteFamily` | `rpc 'admin_delete_account_family'` | — |

### [src/features/admin/AdminDashboard.tsx](../src/features/admin/AdminDashboard.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 79 | `fetchAllAdminUsers` | `rpc 'admin_list_users'` | — |
| 100 | `fetchAdminFamilies` | `rpc 'admin_list_account_families'` | — |
| 234 | `assignRole` | `rpc 'admin_set_user_role'` | — |
| 278 | `toggleUserStatus` | `rpc 'admin_set_user_sick'` | — |
| 279 | `toggleUserStatus` | `rpc 'admin_set_user_battery_empty'` | — |
| 317 | `deleteUser` | `rpc 'admin_delete_user'` | — |
| 357 | `AdminDashboard` | `useFocusEffect` | — |
| 358 | `initialLoadTimeout` | `setTimeout 0` | — |

### [src/features/admin/AdminPushHistory.tsx](../src/features/admin/AdminPushHistory.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 43 | `result` | `rpc 'admin_list_push_messages'` | — |
| 59 | `subscription` | `addEventListener 'change'` | — |

### [src/features/admin/AdminPushPanel.tsx](../src/features/admin/AdminPushPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 58 | `result` | `rpc 'admin_prepare_push_message'` | — |
| 69 | `send` | `invoke 'dispatch-admin-push'` | — |

### [src/features/admin/AdminRegistrationPanel.tsx](../src/features/admin/AdminRegistrationPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 27 | `save` | `rpc 'admin_set_registration_enabled'` | — |

### [src/features/admin/AdminScreenCapturePanel.tsx](../src/features/admin/AdminScreenCapturePanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 34 | `save` | `rpc 'admin_set_screen_capture_allowed'` | — |

### [src/features/auth/auth-context.tsx](../src/features/auth/auth-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 216 | `cleanup` | `auth.signOut` | — |
| 255 | `result` | `auth.setSession` | — |
| 260 | `result` | `auth.exchangeCodeForSession` | — |
| 264 | `result` | `auth.verifyOtp` | — |
| 295 | `AuthProvider` | `auth.onAuthStateChange` | — |
| 323 | `AuthProvider` | `auth.getSession` | — |
| 357 | `appStateSubscription` | `addEventListener 'change'` | — |
| 359 | `appStateSubscription` | `auth.startAutoRefresh` | — |
| 361 | `appStateSubscription` | `auth.stopAutoRefresh` | — |
| 366 | `AuthProvider` | `auth.startAutoRefresh` | — |
| 375 | `AuthProvider` | `auth.stopAutoRefresh` | — |
| 468 | `refreshProfile` | `from 'profiles'` | `select('id, user_id, display_name, member_type, party_size, luggage_count, sim_card_count, family_id, role, is_sick, is_battery_empty, created_at, updated_at')`, `eq('user_id')`, `maybeSingle` |
| 528 | `profileLoadTimeout` | `setTimeout 0` | — |
| 543 | `channel` | `Realtime { event: 'DELETE', schema: 'public', table: 'profiles' }` | — |
| 543 | `channel` | `Realtime { event: 'UPDATE', filter: &#96;user_id=eq.${userId}&#96;, schema: 'public', table: 'profiles', }` | — |
| 543 | `channel` | `channel &#96;own-profile:${userId}&#96;` | — |
| 567 | `appStateSubscription` | `addEventListener 'change'` | — |
| 579 | `refreshInterval` | `setInterval 30_000` | — |
| 582 | `AuthProvider` | `addEventListener 'focus'` | — |
| 583 | `AuthProvider` | `addEventListener 'online'` | — |
| 584 | `AuthProvider` | `addEventListener 'visibilitychange'` | — |
| 601 | `signIn` | `auth.signInWithPassword` | — |
| 620 | `signUp` | `auth.signUp` | — |
| 648 | `signOut` | `auth.signOut` | — |
| 663 | `verifyCurrentPassword` | `auth.signInWithPassword` | — |
| 685 | `changeEmail` | `auth.updateUser` | — |
| 703 | `changePassword` | `auth.updateUser` | — |
| 710 | `requestPasswordReset` | `auth.resetPasswordForEmail` | — |
| 722 | `completePasswordRecovery` | `auth.updateUser` | — |
| 731 | `completePasswordRecovery` | `auth.signOut` | — |
| 750 | `deleteAccount` | `invoke 'delete-account'` | — |
| 772 | `deleteAccount` | `auth.signOut` | — |
| 789 | `updatePartySize` | `from 'profiles'` | `update`, `eq('user_id')`, `select('id, user_id, display_name, member_type, party_size, luggage_count, sim_card_count, family_id, role, is_sick, is_battery_empty, created_at, updated_at')`, `single` |
| 818 | `updateLuggageCount` | `from 'profiles'` | `update`, `eq('user_id')`, `select('id, user_id, display_name, member_type, party_size, luggage_count, sim_card_count, family_id, role, is_sick, is_battery_empty, created_at, updated_at')`, `single` |
| 847 | `updateSimCardCount` | `from 'profiles'` | `update`, `eq('user_id')`, `select('id, user_id, display_name, member_type, party_size, luggage_count, sim_card_count, family_id, role, is_sick, is_battery_empty, created_at, updated_at')`, `single` |

### [src/features/auth/supabase.ts](../src/features/auth/supabase.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 35 | `fetch` | `fetch URL über Aufrufer` | — |
| 39 | `verifySessionUser` | `auth.getUser` | — |
| 41 | `verifySessionUser` | `auth.dispose` | — |
| 60 | `supabase` | `createClient` | — |

### [src/features/auth/use-registration-availability.ts](../src/features/auth/use-registration-availability.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 5 | `readRegistrationAvailability` | `rpc 'get_registration_enabled'` | — |

### [src/features/bus-management/AdminBusManagementPanel.tsx](../src/features/bus-management/AdminBusManagementPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 156 | `refreshedSession` | `auth.refreshSession` | — |
| 182 | `dispatchBusSelectionPush` | `invoke 'dispatch-bus-selection'` | — |
| 230 | `onPress` | `rpc 'admin_delete_trip_bus_setup'` | — |
| 245 | `action` | `rpc 'admin_create_trip'` | — |
| 247 | `action` | `rpc 'admin_copy_trip_bus_setup'` | — |
| 263 | `createBus` | `rpc 'admin_create_trip_bus_with_leader'` | — |
| 267 | `createBus` | `rpc 'admin_create_trip_bus'` | — |
| 283 | `startBusSelection` | `rpc 'admin_start_trip_bus_selection'` | — |
| 292 | `saveBusLeader` | `rpc 'admin_set_trip_bus_leader'` | — |
| 307 | `removeBusLeader` | `rpc 'admin_remove_trip_bus_leader'` | — |
| 324 | `action` | `rpc 'admin_assign_trip_group'` | — |
| 332 | `action` | `rpc 'admin_move_trip_person'` | — |
| 338 | `action` | `rpc 'admin_assign_trip_family'` | — |
| 360 | `onPress` | `rpc 'admin_archive_trip'` | — |
| 527 | `AdminBusManagementPanel` | `rpc 'admin_move_trip_person'` | — |

### [src/features/bus-management/bus-management-context.tsx](../src/features/bus-management/bus-management-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 120 | `refresh` | `from 'trips'` | `select('id, name, created_by_profile_id, created_at, archived_at, bus_setup_deleted_at, bus_selection_started_at')` |
| 148 | `refresh` | `from 'trip_buses'` | `select('id, trip_id, name, sort_order, leader_participant_id, created_at')`, `eq('trip_id')` |
| 156 | `refresh` | `from 'trip_participants'` | `select('id, trip_id, bus_id, profile_id, assignment_family_id, participant_code, display_name, is_on_bus, created_at, updated_at')`, `eq('trip_id')` |
| 167 | `refresh` | `rpc 'admin_trip_bus_roster'` | — |
| 206 | `action` | `rpc 'select_trip_bus'` | — |
| 207 | `action` | `rpc 'set_trip_bus_presence'` | — |
| 211 | `renewed` | `auth.refreshSession` | — |
| 245 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 254 | `channel` | `channel &#96;bus-management-state:${userId}&#96;` | — |
| 261 | `BusManagementProvider` | `Realtime { event: '*', schema: 'public', table }` | — |
| 270 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 277 | `appStateSubscription` | `addEventListener 'change'` | — |
| 281 | `BusManagementProvider` | `addEventListener 'focus'` | — |

### [src/features/content-import/AdminContentImportPanel.tsx](../src/features/content-import/AdminContentImportPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 122 | `AdminContentImportPanel` | `useFocusEffect` | — |

### [src/features/content-import/reader-content-admin.ts](../src/features/content-import/reader-content-admin.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 30 | `listReaderDrafts` | `from 'religious_contents'` | `select(religiousContentMetadataColumns)`, `eq('is_imported')`, `range(from)` |
| 39 | `readReaderDraft` | `from 'religious_contents'` | `select('*')`, `eq('id')`, `single` |
| 42 | `readReaderDraft` | `from 'religious_content_imports'` | `select('*')`, `eq('content_id')`, `maybeSingle` |
| 57 | `saveReaderDraft` | `rpc 'admin_save_reader_content'` | — |

### [src/features/daily-program/AdminDailyProgramPanel.tsx](../src/features/daily-program/AdminDailyProgramPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 54 | `syncTimeout` | `setTimeout 0` | — |
| 135 | `savePrograms` | `rpc 'admin_upsert_daily_programs'` | — |

### [src/features/daily-program/AdminDailyProgramPushEditor.tsx](../src/features/daily-program/AdminDailyProgramPushEditor.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 35 | `interval` | `setInterval 1000` | — |
| 70 | `save` | `rpc 'admin_schedule_daily_program_item_push'` | — |

### [src/features/daily-program/daily-program-context.tsx](../src/features/daily-program/daily-program-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 85 | `refresh` | `from 'daily_programs'` | `select('id, program_date, title, details, published_by_profile_id, push_scheduled_at, push_started_at, created_at, updated_at, items:daily_program_items(id, program…)` |
| 116 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 125 | `channel` | `Realtime { event: '*', schema: 'public', table: 'daily_programs' }` | — |
| 125 | `channel` | `channel &#96;daily-program-state:${userId}&#96;` | — |
| 139 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 146 | `appStateSubscription` | `addEventListener 'change'` | — |

### [src/features/emergency/AdminEmergencySendRestriction.tsx](../src/features/emergency/AdminEmergencySendRestriction.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 45 | `refresh` | `rpc 'admin_get_emergency_send_restriction'` | — |
| 67 | `initial` | `setTimeout 0` | — |
| 68 | `poll` | `setInterval 30_000` | — |
| 72 | `subscription` | `addEventListener 'change'` | — |
| 75 | `RestrictionEditor` | `addEventListener 'focus'` | — |
| 98 | `mutate` | `rpc 'admin_revoke_emergency_send_restriction'` | — |
| 104 | `mutate` | `rpc 'admin_restrict_emergency_sender'` | — |

### [src/features/emergency/EmergencyRequestActions.tsx](../src/features/emergency/EmergencyRequestActions.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 70 | `runAction` | `rpc 'complete_emergency_request'` | — |
| 77 | `runAction` | `rpc 'admin_delete_emergency_request'` | — |

### [src/features/emergency/use-emergency-inbox-alert.ts](../src/features/emergency/use-emergency-inbox-alert.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 43 | `refresh` | `from 'emergency_request_recipients'` | `select('request_id, emergency_requests!inner(completed_at)')`, `is('read_at')`, `is('emergency_requests.completed_at')`, `limit(1)` |
| 73 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 77 | `channel` | `Realtime { event: '*', schema: 'public', table: 'emergency_request_recipients' }` | — |
| 77 | `channel` | `Realtime { event: '*', schema: 'public', table: 'emergency_requests' }` | — |
| 77 | `channel` | `channel &#96;emergency-inbox-alert:${scope}:${++nextChannelId}&#96;` | — |
| 96 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 103 | `appStateSubscription` | `addEventListener 'change'` | — |

### [src/features/emergency/use-emergency-send-restriction.ts](../src/features/emergency/use-emergency-send-restriction.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 42 | `refresh` | `rpc 'get_my_emergency_send_restriction'` | — |
| 67 | `initial` | `setTimeout 0` | — |
| 68 | `poll` | `setInterval 30_000` | — |
| 72 | `subscription` | `addEventListener 'change'` | — |
| 75 | `useEmergencySendRestriction` | `addEventListener 'focus'` | — |
| 88 | `expiry` | `setTimeout Math.max(0, Date.parse(until) - Date.now())` | — |

### [src/features/general-alarm/AdminGeneralAlarmPanel.tsx](../src/features/general-alarm/AdminGeneralAlarmPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 53 | `interval` | `setInterval 30_000` | — |

### [src/features/general-alarm/general-alarm-notifications.ts](../src/features/general-alarm/general-alarm-notifications.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 176 | `registerGeneralAlarmNotifications` | `rpc 'register_push_notification_device'` | — |
| 183 | `registerGeneralAlarmNotifications` | `rpc 'register_push_notification_device'` | — |
| 203 | `unregisterGeneralAlarmNotifications` | `rpc 'unregister_push_notification_device'` | — |

### [src/features/group-check/AdminGroupCheckPanel.tsx](../src/features/group-check/AdminGroupCheckPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 67 | `loadResults` | `rpc 'admin_group_check_results'` | — |
| 104 | `initialLoadTimeout` | `setTimeout 0` | — |
| 107 | `channel` | `Realtime { event: '*', filter: &#96;check_id=eq.${checkId}&#96;, schema: 'public', table: 'group_check_responses', }` | — |
| 107 | `channel` | `Realtime { event: 'UPDATE', schema: 'public', table: 'profiles' }` | — |
| 107 | `channel` | `channel &#96;admin-group-check-results:${checkId}&#96;` | — |
| 114 | `channel` | `setTimeout 250` | — |
| 130 | `channel` | `setTimeout 250` | — |

### [src/features/group-check/group-check-context.tsx](../src/features/group-check/group-check-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 92 | `refresh` | `from 'group_checks'` | `select('id, question, created_by_profile_id, created_at, closed_at')`, `is('closed_at')`, `maybeSingle` |
| 109 | `refresh` | `from 'group_check_responses'` | `select('answer')`, `eq('check_id')`, `eq('profile_id')`, `maybeSingle` |
| 148 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 157 | `channel` | `Realtime { event: '*', schema: 'public', table: 'group_checks' }` | — |
| 157 | `channel` | `channel &#96;group-check-state:${userId}&#96;` | — |
| 174 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 182 | `appStateSubscription` | `addEventListener 'change'` | — |
| 218 | `startCheck` | `rpc 'start_group_check'` | — |
| 245 | `closeCheck` | `rpc 'close_group_check'` | — |
| 270 | `respond` | `rpc 'respond_to_group_check'` | — |

### [src/features/group-check/group-check-push.ts](../src/features/group-check/group-check-push.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 5 | `dispatchGroupCheckPush` | `invoke 'dispatch-group-check'` | — |

### [src/features/home-lock/use-home-lock.ts](../src/features/home-lock/use-home-lock.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 28 | `refresh` | `from 'lock_app'` | `select('lock')`, `eq('id')`, `maybeSingle` |
| 48 | `channel` | `Realtime { event: '*', schema: 'public', table: 'lock_app' }` | — |
| 48 | `channel` | `channel 'home-lock'` | — |
| 62 | `schedulePoll` | `setTimeout 30_000 + Math.random() * 10_000` | — |
| 71 | `appStateSubscription` | `addEventListener 'change'` | — |
| 74 | `useHomeLock` | `addEventListener 'focus'` | — |

### [src/features/map/MapScreen.tsx](../src/features/map/MapScreen.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 67 | `MapExperience` | `useFocusEffect` | — |

### [src/features/network/supabase-read.ts](../src/features/network/supabase-read.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 23 | `timeoutPromise` | `setTimeout timeoutMs` | — |

### [src/features/network/use-realtime-boolean-setting.ts](../src/features/network/use-realtime-boolean-setting.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 46 | `channel` | `Realtime { event: '*', schema: 'public', table }` | — |
| 46 | `channel` | `channel &#96;${table}:${channelId}&#96;` | — |
| 53 | `poll` | `setInterval 30_000` | — |
| 57 | `subscription` | `addEventListener 'change'` | — |
| 61 | `useRealtimeBooleanSetting` | `addEventListener 'focus'` | — |
| 62 | `useRealtimeBooleanSetting` | `addEventListener 'visibilitychange'` | — |

### [src/features/places/place-catalog.ts](../src/features/places/place-catalog.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 17 | `createShrine` | `rpc 'admin_create_shrine'` | — |
| 40 | `refresh` | `from 'shrine_places'` | `select('*')`, `range(from)` |
| 54 | `usePlaceCatalog` | `useFocusEffect` | — |

### [src/features/privacy/screen-capture-context.tsx](../src/features/privacy/screen-capture-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 9 | `readScreenCaptureSetting` | `from 'screen_capture_settings'` | `select('allowed')`, `eq('id')`, `single` |

### [src/features/question-round/AdminQuestionRoundPanel.tsx](../src/features/question-round/AdminQuestionRoundPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 55 | `loadLatestRound` | `from 'question_rounds'` | `select('id, created_at, closed_at, target_member_type')`, `limit(1)`, `maybeSingle` |
| 97 | `loadQuestions` | `from 'anonymous_questions'` | `select('id, round_id, question, is_checked, created_at, checked_at')`, `eq('round_id')` |
| 126 | `initialLoadTimeout` | `setTimeout 0` | — |
| 127 | `channel` | `Realtime { event: '*', schema: 'public', table: 'question_rounds' }` | — |
| 127 | `channel` | `channel 'admin-question-rounds'` | — |
| 148 | `initialLoadTimeout` | `setTimeout 0` | — |
| 150 | `channel` | `Realtime { event: '*', filter: &#96;round_id=eq.${roundId}&#96;, schema: 'public', table: 'anonymous_questions', }` | — |
| 150 | `channel` | `channel &#96;admin-anonymous-questions:${roundId}&#96;` | — |
| 165 | `channel` | `setTimeout 250` | — |
| 182 | `dispatchRoundPush` | `invoke 'dispatch-question-round'` | — |
| 217 | `openRound` | `rpc 'open_question_round'` | — |
| 247 | `closeRound` | `rpc 'close_question_round'` | — |
| 275 | `toggleQuestion` | `rpc 'set_anonymous_question_checked'` | — |

### [src/features/question-round/question-round-context.tsx](../src/features/question-round/question-round-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 70 | `refresh` | `from 'question_rounds'` | `select('id, created_at, closed_at, target_member_type')`, `is('closed_at')`, `maybeSingle` |
| 104 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 110 | `channel` | `Realtime { event: '*', schema: 'public', table: 'question_rounds' }` | — |
| 110 | `channel` | `channel &#96;question-round-state:${userId}&#96;` | — |
| 127 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 135 | `appStateSubscription` | `addEventListener 'change'` | — |
| 153 | `submitQuestion` | `rpc 'submit_anonymous_question'` | — |

### [src/features/reader/reader-catalog-sync.ts](../src/features/reader/reader-catalog-sync.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 8 | `readVersion` | `from 'reader_catalog_version'` | `select('version')`, `eq('id')`, `single` |
| 20 | `query` | `from 'published_reader_documents'` | `select('*')`, `limit(12)` |

### [src/features/reader/useReaderScrollPosition.ts](../src/features/reader/useReaderScrollPosition.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 40 | `restoreTimeout` | `setTimeout 0` | — |
| 60 | `onScroll` | `setTimeout 500` | — |
| 76 | `subscription` | `addEventListener 'change'` | — |

### [src/features/trip-groups/trip-group-context.tsx](../src/features/trip-groups/trip-group-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 131 | `refresh` | `from 'organization_groups'` | `select('id, name, created_at, updated_at')` |
| 140 | `refresh` | `rpc 'get_organization_group_members'` | — |
| 143 | `refresh` | `from 'organization_group_location_requests'` | `select('id, group_id, leader_user_id, status, requested_at, responded_at, latitude, longitude, accuracy_meters, location_expires_at')` |
| 187 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 192 | `channel` | `channel &#96;trip-groups:${scope}&#96;` | — |
| 200 | `TripGroupProvider` | `Realtime { event: '*', schema: 'public', table }` | — |
| 214 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 223 | `appStateSubscription` | `addEventListener 'change'` | — |
| 244 | `timeout` | `setTimeout Math.max(0, Math.min(...deadlines) - Date.now())` | — |
| 265 | `refreshedSession` | `auth.refreshSession` | — |
| 287 | `saveGroup` | `rpc 'admin_save_organization_group'` | — |
| 302 | `deleteGroup` | `rpc 'admin_delete_organization_group'` | — |
| 311 | `saved` | `rpc 'admin_request_organization_group_location'` | — |
| 325 | `push` | `invoke 'dispatch-group-location'` | — |
| 342 | `respondToLocationRequest` | `rpc 'respond_to_organization_group_location'` | — |

### [src/features/trip-guidance/AdminMeetingPointPanel.tsx](../src/features/trip-guidance/AdminMeetingPointPanel.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 160 | `save` | `rpc 'admin_upsert_trip_navigation_destination'` | — |
| 190 | `archive` | `rpc 'admin_archive_trip_navigation_destination'` | — |

### [src/features/trip-guidance/trip-guidance-context.tsx](../src/features/trip-guidance/trip-guidance-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 93 | `refresh` | `from 'trip_navigation_destinations'` | `select('id, trip_id, name, details, latitude, longitude, sort_order, created_by_profile_id, created_at, updated_at, archived_at')`, `is('archived_at')` |
| 129 | `initialRefreshTimeout` | `setTimeout 0` | — |
| 142 | `channel` | `channel &#96;trip-guidance-state:${userId}&#96;` | — |
| 143 | `TripGuidanceProvider` | `Realtime { event: 'UPDATE', schema: 'public', table: 'trip_navigation_state' }` | — |
| 158 | `scheduleFallbackRefresh` | `setTimeout delay` | — |
| 168 | `appStateSubscription` | `addEventListener 'change'` | — |
| 176 | `TripGuidanceProvider` | `addEventListener 'focus'` | — |
| 177 | `TripGuidanceProvider` | `addEventListener 'visibilitychange'` | — |

### [src/features/wake-up-call/wake-up-call-context.tsx](../src/features/wake-up-call/wake-up-call-context.tsx)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 63 | `result` | `from 'wake_up_calls'` | `select('*')`, `is('closed_at')` |
| 74 | `page` | `from 'wake_up_call_recipients'` | `select('*')`, `in('call_id')`, `range(from)` |
| 101 | `initial` | `setTimeout 0` | — |
| 111 | `channel` | `Realtime { event: '*', schema: 'public', table: 'wake_up_call_recipients', }` | — |
| 111 | `channel` | `Realtime { event: '*', schema: 'public', table: 'wake_up_calls', }` | — |
| 111 | `channel` | `channel &#96;wake-up:${userId}:${isAdmin}&#96;` | — |
| 123 | `interval` | `setInterval 60_000 + Math.random() * 15_000` | — |
| 129 | `focus` | `addEventListener 'change'` | — |
| 133 | `WakeUpCallProvider` | `addEventListener 'focus'` | — |
| 146 | `result` | `rpc 'admin_start_wake_up_call'` | — |
| 152 | `dispatch` | `invoke 'dispatch-wake-up-call'` | — |
| 200 | `schedule` | `rpc 'admin_schedule_wake_up_call'` | — |
| 208 | `close` | `rpc 'admin_close_wake_up_call'` | — |
| 212 | `acknowledge` | `rpc 'acknowledge_wake_up_call'` | — |

### [supabase/functions/_shared/daily-program-dispatch/index.ts](../supabase/functions/_shared/daily-program-dispatch/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 52 | `claimNotifications` | `rpc 'claim_due_daily_program_notifications'` | — |
| 56 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 66 | `completeAttempt` | `from 'daily_program_push_attempts'` | `update`, `eq('id')` |

### [supabase/functions/_shared/wake-up-dispatch/index.ts](../supabase/functions/_shared/wake-up-dispatch/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 11 | `claimNotifications` | `rpc 'claim_due_wake_up_notifications'` | — |
| 18 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 30 | `completed` | `from 'wake_up_notification_attempts'` | `update`, `eq('id')` |

### [supabase/functions/delete-account/index.ts](../supabase/functions/delete-account/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 57 | `adminClient` | `createClient` | — |
| 70 | `canDeleteCurrentUser` | `rpc 'can_delete_account'` | — |
| 81 | `deleteCurrentUser` | `auth.deleteUser` | — |
| 97 | `getAuthenticatedUserId` | `auth.getUser` | — |

### [supabase/functions/dispatch-admin-push/index.ts](../supabase/functions/dispatch-admin-push/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 18 | `client` | `createClient` | — |
| 26 | `getAuthenticatedAdminId` | `auth.getUser` | — |
| 28 | `authorized` | `rpc 'can_dispatch_general_alarm'` | — |
| 32 | `claimNotifications` | `rpc 'claim_admin_push_notifications'` | — |
| 38 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 48 | `completeAttempt` | `from 'admin_push_notification_attempts'` | `update`, `eq('id')` |

### [supabase/functions/dispatch-bus-selection/index.ts](../supabase/functions/dispatch-bus-selection/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 25 | `client` | `createClient` | — |
| 29 | `Modul` | `auth.getUser` | — |
| 32 | `profile` | `from 'profiles'` | `select('role')`, `eq('user_id')`, `maybeSingle` |
| 46 | `result` | `rpc 'claim_bus_selection_notifications'` | — |
| 52 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 65 | `completed` | `from 'bus_selection_push_attempts'` | `update`, `eq('id')`, `eq('trip_id')` |
| 77 | `Modul` | `from 'bus_selection_push_attempts'` | `select('id')`, `eq('trip_id')`, `eq('accepted')`, `limit(1)` |
| 80 | `Modul` | `from 'bus_selection_push_attempts'` | `select('id')`, `eq('trip_id')`, `is('completed_at')`, `limit(1)` |

### [supabase/functions/dispatch-emergency-alert/index.ts](../supabase/functions/dispatch-emergency-alert/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 115 | `adminClient` | `createClient` | — |
| 120 | `Modul` | `auth.getUser` | — |
| 129 | `Modul` | `rpc 'claim_emergency_notification_attempts'` | — |
| 144 | `response` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 170 | `Modul` | `rpc 'complete_emergency_notification_attempt'` | — |

### [supabase/functions/dispatch-emergency-duty/index.ts](../supabase/functions/dispatch-emergency-duty/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 117 | `adminClient` | `createClient` | — |
| 122 | `Modul` | `auth.getUser` | — |
| 131 | `Modul` | `rpc 'claim_emergency_duty_notification_attempts'` | — |
| 149 | `response` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 175 | `Modul` | `rpc 'complete_emergency_duty_notification_attempt'` | — |

### [supabase/functions/dispatch-general-alarm/index.ts](../supabase/functions/dispatch-general-alarm/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 102 | `response` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 167 | `adminClient` | `createClient` | — |
| 180 | `claimDueNotifications` | `rpc 'claim_due_general_alarm_notifications'` | — |
| 187 | `completeAttempts` | `rpc 'complete_general_alarm_notification_attempts'` | — |
| 198 | `getAuthenticatedUserId` | `auth.getUser` | — |
| 202 | `isAdminUser` | `rpc 'can_dispatch_general_alarm'` | — |

### [supabase/functions/dispatch-group-check/index.ts](../supabase/functions/dispatch-group-check/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 26 | `client` | `createClient` | — |
| 35 | `getUserId` | `auth.getUser` | — |
| 39 | `result` | `from 'profiles'` | `select('role')`, `eq('user_id')`, `maybeSingle` |
| 47 | `result` | `rpc 'claim_group_check_notifications'` | — |
| 53 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 65 | `result` | `from 'group_check_push_attempts'` | `update`, `eq('id')`, `eq('check_id')` |
| 77 | `dispatch` | `from 'group_check_push_attempts'` | `select('id')`, `eq('check_id')`, `eq('accepted')`, `not('error_code')`, `limit(1)` |
| 79 | `dispatch` | `from 'group_check_push_attempts'` | `select('id')`, `eq('check_id')`, `is('completed_at')`, `limit(1)` |

### [supabase/functions/dispatch-group-location/index.ts](../supabase/functions/dispatch-group-location/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 25 | `client` | `createClient` | — |
| 29 | `Modul` | `auth.getUser` | — |
| 32 | `authorized` | `rpc 'can_dispatch_general_alarm'` | — |
| 44 | `result` | `rpc 'claim_group_location_notifications'` | — |
| 50 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 63 | `completed` | `from 'group_location_push_attempts'` | `update`, `eq('id')`, `eq('request_id')` |
| 75 | `Modul` | `from 'group_location_push_attempts'` | `select('id')`, `eq('request_id')`, `eq('accepted')`, `limit(1)` |
| 78 | `Modul` | `from 'group_location_push_attempts'` | `select('id')`, `eq('request_id')`, `is('completed_at')`, `limit(1)` |

### [supabase/functions/dispatch-question-round/index.ts](../supabase/functions/dispatch-question-round/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 25 | `client` | `createClient` | — |
| 29 | `Modul` | `auth.getUser` | — |
| 32 | `profile` | `from 'profiles'` | `select('role')`, `eq('user_id')`, `maybeSingle` |
| 49 | `result` | `rpc 'claim_question_round_notifications'` | — |
| 55 | `sendNotifications` | `fetch 'https://exp.host/--/api/v2/push/send'` | — |
| 68 | `completed` | `from 'question_round_push_attempts'` | `update`, `eq('id')`, `eq('round_id')` |
| 82 | `Modul` | `from 'question_round_push_attempts'` | `select('id')`, `eq('round_id')`, `eq('accepted')`, `not('error_code')`, `limit(1)` |
| 85 | `Modul` | `from 'question_round_push_attempts'` | `select('id')`, `eq('round_id')`, `is('completed_at')`, `limit(1)` |

### [supabase/functions/dispatch-wake-up-call/index.ts](../supabase/functions/dispatch-wake-up-call/index.ts)

| Zeile | Aufrufort | Zugriff / Ereignis | Projektion / Filter |
|---:|---|---|---|
| 28 | `client` | `createClient` | — |
| 32 | `Modul` | `auth.getUser` | — |
| 36 | `authorized` | `rpc 'can_dispatch_general_alarm'` | — |
