# Lesetexte importieren

## Wiederholte Titel und Typmetadaten im gesamten Katalog vom 24. November 2026

Nach dem Nutzerhinweis auf die Sharifa-Ziyarat ist die erste, auf sechs Dua-Datensätze beschränkte Titelbereinigung auf den gesamten Katalog mit 66 importierten Lesetexten erweitert. 47 Texte sind in einer Transaktion über `admin_save_reader_content` aktualisiert. 39 reine `Type: …`-Importblöcke und 49 wiederholte Titelblöcke sind entfernt. Bei einem weiteren Titelblock entfällt nur der Titelvorspann; die enthaltene Abschiedsanweisung bleibt wortgetreu als Hinweis bestehen. Insgesamt sind damit 50 Titelwiederholungen bereinigt.

Bei `reader-ziyarat-sharifa-bint-al-hasan` entfallen genau die ersten beiden Karten aus dem Nutzer-Screenshot: der zusätzliche englische Titel und `Type: ZIYARAT | Pilgrimage: Ziyarat`. Der Text enthält jetzt 23 statt 25 Abschnitte. Inhaltliche Einleitungen, Rezitationsblöcke und sinntragende Abschnittsüberschriften, beispielsweise die Sahlah-Vorzüge und die Hauptform der Mutlaqa-Ziyarat, bleiben erhalten.

Vorheriger Stand privat lokal gesichert. Erneutes vollständiges Lesen bestätigt alle geplanten Absätze und Volltexte, keine verbleibenden `Type: …`-Blöcke sowie unveränderte Rezitationskomponenten, Quellen, Veröffentlichungs-/Prüfstatus, private Originalimporte und offene Zuordnungen. 19 nicht bearbeitete Dokumente sind vollständig unverändert. Keine App-/Schemaänderung, Tests oder Builds; nach erneutem Öffnen werden die gespeicherten Texte geladen. Frühere Berichte unten nennen den damaligen Stand.

## Video-Hinweise und Basmala-Bereinigung vom 24. November 2026

Auf Nutzerwunsch sind alle 66 importierten Lesetexte einschließlich Entwürfen geprüft und 40 davon gemeinsam über `admin_save_reader_content` remote aktualisiert:

- Zehn reine Video-Hinweisblöcke sind entfernt: neun mit dem Text `Video` und einer mit dem entsprechend beschrifteten YouTube-Link in Ziyarat Jamia Saghira.
- Bei `reader-ziyarat-ashura-imam-hussain` ist die direkt vorangestellte alleinstehende Basmala entfernt. Die folgende vollständige Basmala mit Transliteration und englischer Übersetzung bleibt exakt erhalten. Die abweichende persische Yeh-Schreibweise wird beim Vergleich erkannt; am erhaltenen Text selbst wird nichts geändert.
- Die 37 übrigen alleinstehenden Basmalas mit Blockart **Einleitung** sind jetzt **Text**. Die zusätzliche Beschriftung „Einleitung“ entfällt. An getrennten Abschnittsanfängen bleiben Basmalas erhalten; weitere Gebetszeilen werden nicht entfernt.

Vorheriger Stand privat lokal gesichert. Ein erneuter vollständiger Abruf bestätigt alle geplanten Absatzänderungen, keine verbleibenden Video-Hinweise, keine aufeinanderfolgenden Basmala-Dubletten und keine alleinstehenden Basmalas mit Einleitungsbeschriftung. Metadaten, Quellenlinks, Veröffentlichungs-/Prüfstatus, private Originalimporte und offene Zuordnungen sowie die 26 nicht bearbeiteten Dokumente stimmen exakt mit dem Ausgangsstand überein. Keine App-/Schemaänderung, Tests oder Builds; die gespeicherten Inhalte erscheinen nach erneutem Öffnen der Texte. Frühere Importberichte unten dokumentieren den damaligen Stand.

## Quellenprüfung aller Lesetexte vom 24. November 2026

Alle 66 importierten Lesetexte einschließlich Entwürfen sind auf doppelte Quellen-IDs, identische URL-Quellentitel und Quellenhinweise im Text durchgesehen. Bei sieben Einträgen war der Quellentitel identisch mit dem Quellenlink. Dadurch erschien derselbe Link zweimal im Quellenbereich und Kopiertext. Die sieben Quellentitel sind atomar auf **Duas.org** gesetzt; die hinterlegten Links bleiben unverändert:

- „Um Erlaubnis fragen den Schrein betreten zu drüfen“ (`reader-mwf4zoul-ahj11n`)
- „Salawat auf Imam Hadi al Naqi (as.)“ (`reader-mwfe5rvl-ihat6c`)
- „Ziyara Imam Hadi al Naqi (as.)“ (`reader-mwfepwum-ymyfim`)
- „Ziyara Imam Hassan Al Askari (as.)“ (`reader-mwfflt9b-ckfydx`)
- „Ziyarat Sayida Nargis und Hakima Khatoon“ (`reader-mwffsdm3-i0j4u8`)
- „An der Haupttür“ (`reader-mwgy1a20-db5yhm`)
- „Am Eingang“ (`reader-mwgygn9w-r7asuh`)

Ein erneuter Abruf bestätigt alle sieben Änderungen. Alle Volltexte und Absatzdaten, Quellenlinks, privaten Originalimporte, offenen Zuordnungen, Veröffentlichungs-/Prüfstatus sowie 59 nicht bearbeitete Dokumente stimmen exakt mit dem gesicherten Ausgangsstand überein. Ergänzende Literaturangaben und beabsichtigte Wiederholungen von Gebetszeilen sind erhalten. Keine leeren Abschnitte oder unbekannten Blockarten gefunden. Die Metadatenkorrektur veröffentlicht keine Entwürfe und bestätigt keine offenen Abschnittszuordnungen. Kein App-Update, Schemaumbau oder Build erforderlich; keine Testläufe.

**Offene Quellenangaben:** Bei `reader-mwgrge43-57kjxx` (Eintrittserlaubnis am Schrein Sayyid Muhammad), `reader-mwgy04x5-uohzq4` (Ziyarat Sayyid Muhammad) und `reader-mwgyd6dz-44v5wj` (Erbeten der Erlaubnis einzutreten) fehlen weiterhin Quellentitel und Quellenlink. Der vorhandene offene Quellenhinweis `editorial-review-required` bleibt bestehen. Keine Quellen ergänzt oder erfunden. Die allgemeine Clientdarstellung bleibt unverändert: Falls bei einem späteren Import wieder eine URL als Quellentitel gespeichert wird, kann dort dieselbe Doppelanzeige entstehen.

## Dua-Bereinigung vom 24. November 2026

Auf Nutzerwunsch sind alle sechs importierten Texte mit `content_type = 'dua'` durchgesehen und fünf atomar über `admin_save_reader_content` remote aktualisiert. 14 doppelte Titel- und Importmetadatenblöcke sind entfernt, darunter die `Type: …`-Zeilen. Vier alleinstehende Basmalas haben nun die Blockart **Text**; dadurch entfällt dort die Beschriftung **Einleitung**, die Basmala selbst bleibt unverändert. Beim Hujjat-Text entfallen außerdem der doppelte Urdu-Titel sowie reine Sprach-/Schriftinstallationshinweise aus der PDF.

| Dua (ID jeweils `reader-` plus Slug) | Slug | Abschnitte vorher → nachher |
| --- | --- | ---: |
| Dua an Dakkat al-Miraj | `dua-dakkat-al-miraj-kufa` | 18 → 16 |
| Eintritt in Masjid al-Sahlah – Dua und Hinweise | `dua-eintritt-masjid-sahlah` | 52 → 49 |
| Dua Hujjat für Imam Mahdi (atfs) | `dua-hujjat-imam-mahdi` | 27 → 23 |
| Dua nach der Ziyarat von Imam Ali (a.) in Najaf | `dua-nach-ziyarat-imam-ali-najaf` | 67 → 64 |
| Dua nach Ziyarat Warith | `dua-nach-ziyarat-warith` | 18 → 16 |
| Dua nach der Ziyarat von Hazrat Abbas (a.) | `dua-nach-ziyarat-hazrat-abbas` | 15 → 15 |

Inhaltliche Einleitungen, Gebetsanweisungen, sinntragende Abschnittsüberschriften und Urdu-Übersetzungsblöcke bleiben erhalten. Ein erneuter Abruf nach dem Commit bestätigt die exakten Änderungen sowie unveränderte Rezitationskomponenten, private Originalimporte, Metadaten und alle 61 nicht bearbeiteten Dokumente. Vorheriger Stand lokal privat gesichert; Titel, Slugs, Quellen, Ortszuordnungen und Veröffentlichungs-/Prüfstatus unverändert. Keine Tests oder Builds; reine Inhaltsbereinigung ohne App- oder Schemaänderung. Die folgenden älteren Importberichte dokumentieren die damaligen Abschnittszahlen.

## Inhaltsimport vom 23. November 2026: Acht getrennte Texte für Masjid al-Sahlah

Die Nutzervorlage **SEHLA MOSQUE - AMAAL AND DUA** ist über `admin_save_reader_content` in einer Transaktion als acht eigene, bearbeitbare Lesetexte remote veröffentlicht. Alle sind ausschließlich `place-masjid-sahlah` zugeordnet und erscheinen unter **Empfohlene Handlungen**. Die Moschee von Zayd ibn Sawhan erhält einen eigenen benannten Lesetext beim Sahlah-Komplex: Laut [Verwaltungsbericht von al-Sahlah](https://alsahla.org/reconstructionactivities/251) gehört sie zum angrenzenden Hof von Sayyida Nargis. Kein neuer Ort wurde angelegt.

| Lesetext | Slug (ID jeweils `reader-` plus Slug) | Abschnitte | Textgruppen |
| --- | --- | ---: | ---: |
| Eintritt in Masjid al-Sahlah – Dua und Hinweise | `dua-eintritt-masjid-sahlah` | 52 | 41 |
| Amaal im Zentrum von Masjid al-Sahlah | `amaal-zentrum-masjid-sahlah` | 35 | 29 |
| Amaal am Maqam Ibrahim in Masjid al-Sahlah | `amaal-maqam-ibrahim-sahlah` | 15 | 11 |
| Amaal am Maqam Idris in Masjid al-Sahlah | `amaal-maqam-idris-sahlah` | 12 | 8 |
| Amaal am Maqam Khidr in Masjid al-Sahlah | `amaal-maqam-khidr-sahlah` | 17 | 13 |
| Amaal am Maqam der Propheten und Rechtschaffenen | `amaal-maqam-anbiya-salihin-sahlah` | 23 | 19 |
| Amaal am Maqam Imam Zain al-Abidin in Masjid al-Sahlah | `amaal-maqam-imam-zainul-abidin-sahlah` | 68 | 59 |
| Amaal in der Moschee von Zayd ibn Sawhan | `amaal-moschee-zayd-ibn-sawhan` | 43 | 39 |

Zusammen 265 Abschnitte mit 219 arabisch/transliteriert/englischen Textgruppen und acht alleinstehenden Basmalas. Einleitende Vorzüge und Besuchszeiten bleiben beim Eintrittstext. Einleitungen, Metadaten, Gebetsanweisungen, Wiederholungen und Varianten sind unverändert erhalten, einschließlich der doppelten Einleitung für die Zayd-Moschee. Die alleinstehenden Verweise „Isteghasa at Maqam Imam Mehdi (atfs)“ und „Salaat Imam Mehdi“ bleiben beim Zain-al-Abidin-Text; keine nicht mitgelieferten Volltexte ergänzt. Deutsch bleibt leer. Die Originaldatei ist an den acht Inhaltsüberschriften aufgeteilt vollständig privat gespeichert. Quellenlink: [Duas.org: Masjid Sehla – Amaal and Dua](https://www.duas.org/masjid-e-sahela.html). Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Die Speicherantwort bestätigt alle acht Veröffentlichungen, Abschnittszahlen und Ortszuordnungen. Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Zwölf getrennte Amaal-Texte der Kufa-Moschee

Die Nutzervorlage **Masjid Kufa - Aamal and Duas** ist über `admin_save_reader_content` in einer Transaktion als zwölf eigene, bearbeitbare Lesetexte remote veröffentlicht. Alle sind ausschließlich `place-masjid-kufa` zugeordnet und erscheinen unter **Empfohlene Handlungen**. Die vorherigen Lesetexte für Muslim ibn Aqeel und Hani ibn Urwa bleiben erhalten.

| Lesetext | Slug (ID jeweils `reader-` plus Slug) | Abschnitte | Textgruppen |
| --- | --- | ---: | ---: |
| Eintritt in die Kufa-Moschee – Amaal und Duas | `amaal-eintritt-masjid-kufa` | 66 | 59 |
| Amaal am Maqam Ibrahim und Khidr | `amaal-maqam-ibrahim-khidr-kufa` | 57 | 48 |
| Amaal an Dakkat al-Qaza und Bayt al-Tasht | `amaal-dakkat-al-qaza-kufa` | 40 | 31 |
| Dua an Dakkat al-Miraj | `dua-dakkat-al-miraj-kufa` | 18 | 11 |
| Amaal am Maqam Adam | `amaal-maqam-adam-kufa` | 128 | 117 |
| Amaal am Maqam Jibril | `amaal-maqam-jibril-kufa` | 43 | 32 |
| Amaal am Maqam Imam Sajjad | `amaal-maqam-imam-sajjad-kufa` | 57 | 46 |
| Amaal im Innenhof der Kufa-Moschee | `amaal-innenhof-masjid-kufa` | 34 | 25 |
| Amaal am Maqam Nuh | `amaal-maqam-nuh-kufa` | 121 | 108 |
| Amaal am Mihrab von Imam Ali | `amaal-mihrab-imam-ali-kufa` | 21 | 14 |
| Amaal am Maqam Imam Sadiq | `amaal-maqam-imam-sadiq-kufa` | 19 | 14 |
| Salat Hajat in der Kufa-Moschee | `salat-hajat-masjid-kufa` | 6 | 0 |

Zusammen 610 Abschnitte mit 505 arabisch/transliteriert/englischen Textgruppen und elf alleinstehenden Basmalas. Einleitungen, Metadaten, Gebetsanweisungen, Wiederholungsangaben, Varianten, Erläuterungen und gekürzte Auszüge sind im jeweiligen Zusammenhang unverändert übernommen. Salat Hajat enthält die mitgelieferten Anweisungen; keine Suren ergänzt. Der alleinstehende Verweis „Munajat of Imam Ali“ bleibt beim Mihrab-Text, ohne erfundenen Volltext. Deutsch bleibt leer.

Die Originaldatei ist an den zwölf Inhaltsüberschriften aufgeteilt vollständig privat gespeichert; vorgeschaltete Webseiten-Navigation erscheint nur im Original. Als Quelle dient die Nutzervorlage; kein Quellenlink ergänzt. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum. Die Speicherantwort bestätigt alle zwölf Veröffentlichungen, Abschnittszahlen und Ortszuordnungen. Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Sharifa bint al-Hasan am eigenen Schrein in Hilla

Der fehlende **Schrein von Sharifa bint al-Hasan** und **Ziyarat von Sharifa bint al-Hasan (a.)** sind gemeinsam in einer Transaktion über `admin_create_shrine` und `admin_save_reader_content` remote gespeichert. Ort: `custom-sharifa-bint-al-hasan-hilla`, Slug `schrein-custom-sharifa-bint-al-hasan-hilla`, Stadt Hilla, Provinz Babil. Der vorläufige Kartenpunkt `32.4662573, 44.344124` stammt aus dem [Ortsverzeichnis](https://prayertimes.date/mosque/10600); andere Verzeichnisse enthalten abweichende benachbarte Punkte. Historische Zuschreibung und genaue Position bleiben in der Ortsbeschreibung ausdrücklich offen. Kein Bild ergänzt; Ortsstatus `needs_review`.

Der veröffentlichte Lesetext hat die ID `reader-ziyarat-sharifa-bint-al-hasan` und den Slug `ziyarat-sharifa-bint-al-hasan` und ist ausschließlich diesem Schrein zugeordnet. 25 Abschnitte enthalten Titel, Metadaten, biografische Einleitung, alleinstehende Basmala und alle 21 arabisch/transliteriert/englischen Textgruppen unverändert aus der Vorlage. Die Einleitung über Fatima bint al-Imam al-Hasan bleibt Vorlagentext und bestätigt keine geprüfte Identifizierung der am Schrein verehrten Person. Deutsch bleibt leer; die Originaldatei ist vollständig privat gespeichert. Quelle als Nutzervorlage benannt, kein nicht mitgelieferter Volltext-Quellenlink ergänzt. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Die Speicherantwort bestätigt Veröffentlichung, 25 Abschnitte und Zuordnung zum eigenen Schrein in Hilla. Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Ziyarat Jamia Saghira an vier Imam-Schreinen

**Ziyarat Jamia Saghira** ist über `admin_save_reader_content` remote veröffentlicht: ID `reader-ziyarat-jamia-saghira`, Slug `ziyarat-jamia-saghira`. Der Nutzer hat ausdrücklich die vier Imam-Schreine ausgewählt: `place-imam-ali`, `place-imam-hussain`, `place-kadhimayn` und `place-askari`. Ein gemeinsamer Lesetext erscheint bei allen vier Orten unter **Empfohlene Handlungen** und bleibt im bestehenden Editor bearbeitbar.

31 Abschnitte erhalten alle 24 arabisch/transliteriert/englischen Textgruppen, Titel, zwei Einleitungen, den Videolink, zwei abschließende Anweisungen und den Link zu Salwaat Zarrab Isfahani. Dessen Volltext sowie eine Basmala waren nicht Teil der Vorlage und wurden nicht ergänzt. Webseitenreiter, Trennlinien und Darstellungsartefakte entfallen im Lesetext; Aussprache-Backticks sind ohne Markdown-Escapezeichen erhalten. Die Vorlage ist privat gespeichert; Deutsch bleibt leer. Quelle: [Duas.org: Ziyarat Jamia Saghira](https://www.duas.org/mobile/ziyarat-jamia-saghira.html), mit dem in der Vorlage genannten Werk Man La Yahdharul Faqih von Shaykh al-Saduq in der Quellenangabe. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Die Speicherantwort bestätigt Veröffentlichung, 31 Abschnitte und alle vier Ortszuordnungen. Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Maytham al-Tammar am eigenen Schrein

Nach erneuter Nutzerfreigabe sind der fehlende **Schrein von Maytham al-Tammar** und **Ziyarat von Maytham al-Tammar** gemeinsam in einer Transaktion über `admin_create_shrine` und `admin_save_reader_content` remote gespeichert. Der Ort hat die ID `custom-maytham-al-tammar` und den Slug `schrein-custom-maytham-al-tammar`, Stadt Kufa, Provinz Najaf. Koordinaten `32.02647495, 44.39522271` und kurze Lagebeschreibung stammen aus der [Ortsquelle](https://islamicpedia.org/shrines/irq-0115?lang=en). Kein Bild ergänzt; der Ort bleibt `needs_review`.

Der veröffentlichte Lesetext hat die ID `reader-ziyarat-maytham-al-tammar` und den Slug `ziyarat-maytham-al-tammar` und ist ausschließlich dem eigenen Schrein zugeordnet. 13 Abschnitte enthalten Titel, Metadaten, alleinstehende Basmala und zehn arabisch/transliteriert/englische Textgruppen. Deutsch bleibt leer. Markdown-Umhüllung und Escapezeichen der Transliteration sind entfernt; der letzte englische Satz endet unverändert wie in der Vorlage mit `marty`. Keine zusätzliche Handlungsanweisung aus der Webquelle ergänzt. Die bereitgestellte Eingabe ist privat gespeichert. Quellenlink: [Duas.org: Ziyarah Maytham al-Tammār](https://www.duas.org/mobile/ziyarat-maitham-tammar.html). Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Die Speicherantwort bestätigt Veröffentlichung, 13 Abschnitte und Zuordnung zum eigenen Schrein in Kufa. Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Muslim ibn Aqeel und Hani ibn Urwa getrennt in Kufa

Die Nutzervorlage ist auf ausdrücklichen Wunsch als drei eigenständige, bearbeitbare Lesetexte in einer Transaktion über `admin_save_reader_content` remote veröffentlicht. Alle sind ausschließlich `place-masjid-kufa` zugeordnet. Für Muslim ibn Aqeel und Hani ibn Urwa waren keine separaten Ortsseiten im gebündelten oder zusätzlichen Ortskatalog vorhanden.

- **Ziyarat von Muslim ibn Aqeel**: ID `reader-ziyarat-muslim-ibn-aqeel`, Slug `ziyarat-muslim-ibn-aqeel`; 71 Abschnitte mit 66 Textgruppen.
- **Ziyarat von Hani ibn Urwa**: ID `reader-ziyarat-hani-ibn-urwa`, Slug `ziyarat-hani-ibn-urwa`; 21 Abschnitte mit 18 Textgruppen.
- **Eintrittsziyarat am Schrein von Muslim ibn Aqeel**: ID `reader-eintrittsziyarat-muslim-ibn-aqeel`, Slug `eintrittsziyarat-muslim-ibn-aqeel`; 43 Abschnitte mit 38 Textgruppen, einschließlich der beiden abschließenden Gruppen des unvollständigen Dua-Auszuges.

Arabisch, Transliteration und Englisch einschließlich Metadaten, Einleitungen, aller drei Basmalas, Video-Hinweis und Gebetsanweisung bleiben unverändert. Der abschließende Dua-Auszug ist mit seinen Auslassungszeichen beim Eintrittstext erhalten und nicht vervollständigt. Deutsch bleibt leer. Die Originalvorlage ist entlang der Inhaltsabschnitte aufgeteilt vollständig privat gespeichert; vorgeschaltete Webseiten-Navigation erscheint nur im Original. Als Quelle dient die Nutzervorlage, beim Eintrittstext zusätzlich das darin genannte al-Mazar al-Kabir. Kein Quellenlink erfunden. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Die atomare Veröffentlichung ist erfolgreich abgeschlossen. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Dua Hujjat in Samarra

**Dua Hujjat für Imam Mahdi (atfs)** ist über `admin_save_reader_content` remote veröffentlicht, ausschließlich für `place-askari` in Samarra. ID: `reader-dua-hujjat-imam-mahdi`; Slug: `dua-hujjat-imam-mahdi`. Der bestehende Editor kann den Text bearbeiten; er erscheint unter **Empfohlene Handlungen**.

27 Blöcke enthalten elf arabisch/transliteriert/englische Textgruppen einschließlich Salawat am Anfang und Ende sowie Basmala, elf zugehörige Urdu-Hinweise und fünf Titel-/Einleitungs-/Hinweisblöcke. Arabische PDF-Extraktionsfehler sind anhand der [Duas.org-Webfassung](https://www.duas.org/Allahumma.htm) korrigiert. Die [passende PDF](https://www.duas.org/ppt/Dua_Hujjat_Eng_Urdu.pdf) ist als Quellenlink gespeichert und belegt auch das abschließende `muhammadin` statt des abgeschnittenen `muhammadi` der Nutzereingabe. Wiederkehrende PDF-Kopfzeilen und Markdown-Artefakte entfallen im Lesetext. Die Urdu-Zeilen bleiben unverändert als Hinweisblöcke erhalten; kein neues Übersetzungsfeld oder Schema eingeführt. Die ursprüngliche Eingabe bleibt privat gespeichert; Deutsch leer. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Gemäß fortgeltendem Nutzerwunsch keine Tests, Probeläufe oder Builds ausgeführt. Die Speicherantwort bestätigt Veröffentlichung, 27 Abschnitte und Zuordnung zu Samarra. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 23. November 2026: Imam Mahdi in Samarra

**Ziyarat Aal e Yaseen für Imam Mahdi (atfs)** ist über `admin_save_reader_content` remote veröffentlicht, ausschließlich für `place-askari` in Samarra. ID: `reader-ziyarat-aal-e-yaseen-imam-mahdi`; Slug: `ziyarat-aal-e-yaseen-imam-mahdi`. Der Text erscheint unter **Empfohlene Handlungen** und bleibt im bestehenden Editor bearbeitbar.

84 Abschnitte übernehmen alle 77 arabisch/transliteriert/englischen Textgruppen und die Begleittexte unverändert: Titel, Metadaten, Einleitung, Video-Hinweis, alleinstehende Basmala sowie abschließende Überschrift und Erläuterungen. Deutsch bleibt leer. Die Originaleingabe ist vollständig privat gespeichert; als Quelle dient die Nutzervorlage mit den darin genannten Werken Mafatih al-Jinan und al-Ihtijaj. Kein Quellenlink ergänzt. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Auf ausdrücklichen Nutzerwunsch keine Tests, Probeläufe oder Builds durchgeführt. Die Speicherantwort bestätigt Veröffentlichung, 84 Abschnitte und die Zuordnung zu Samarra. Keine App-, Schema-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 14. November 2026: Ziyarat Warith und Dua

Auf ausdrücklichen Wunsch sind beide Texte der nächsten Vorlage getrennt veröffentlicht, jeweils ausschließlich für `place-imam-hussain`: **Ziyarat Warith für Imam Hussain (a.)** (`reader-ziyarat-warith`, Slug `ziyarat-warith`) und **Dua nach Ziyarat Warith** (`reader-dua-nach-ziyarat-warith`, Slug `dua-nach-ziyarat-warith`). Quelle: [Duas.org, Ziyarat Warith und anschließende Dua](https://www.duas.org/ziyarat-waritha-imam-husain.html).

Die Ziyarat umfasst 104 Blöcke: 94 Textgruppen, fünf Überschriften, zwei Einleitungen und drei Hinweise. Ali ibn al-Husayn, alle Märtyrer, al-Abbas sowie „Salat-ul-Ziyarat“ und die Gebetsanweisung sind enthalten. Die Dua umfasst 18 Blöcke: 15 Textgruppen, eine Überschrift und zwei Einleitungen. Die Trennung erfolgt unmittelbar vor „Dua after Ziyarat Warith“; beide Originaleingaben zusammen entsprechen exakt der vollständigen Vorlage. Beide Basmalas sowie Arabisch, Transliteration, Englisch und Hinweise bleiben unverändert; fehlende Übersetzungen wurden nicht ergänzt. Prüfstatus `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Vollständiger Textvergleich, App-Mapping, alle sichtbaren Blöcke, EN-Fallback und Kopiertext bestehen. Zurückgerollte Probe und atomare Veröffentlichung beider Texte prüfen Leserechte, geschützte Originale und unveränderte Prüfsummen sämtlicher bisheriger Einträge. Keine Schema-, App-Code-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 14. November 2026: Abschiedsziyarat (Wida)

**Abschiedsziyarat (Wida) für Imam Hussain (a.)** ist über die vorhandene Admin-RPC remote veröffentlicht und ausschließlich `place-imam-hussain` zugeordnet. ID: `reader-abschiedsziyarat-wida-imam-hussain`; Slug: `abschiedsziyarat-wida-imam-hussain`. Quelle: [Duas.org, Abschnitt Farewell (wida) Ziyarat](https://www.duas.org/imam-husain-shrine-karbala-ziyarat.html).

147 Blöcke enthalten 137 vollständige Textgruppen, zwei Überschriften, zwei Einleitungen und sechs Hinweise. Alle Fassungen, Metadaten, die Basmala, der arabische Hinweis `وتقول:` und die letzte Anweisung bleiben in ursprünglicher Reihenfolge erhalten. Die alleinstehende Basmala erhält keine erfundene Transliteration oder Übersetzung. Arabisch, Transliteration und Englisch sind unverändert, Deutsch bleibt leer; die Originaleingabe ist exakt gespeichert. Prüfstatus weiterhin `needs_review` / `pending_rights_review`, ohne Prüfperson/-datum.

Vollständiger Textvergleich und App-Mapping einschließlich EN-Fallback, aller sichtbaren Blöcke und Kopiertext bestehen. Zurückgerollte Probe und atomare Veröffentlichung bestätigen normale Leserechte, geschützte Originale und unveränderte Prüfsummen aller vorherigen Einträge. Keine Schema-, App-Code-, Paket- oder native Änderung und kein neuer Clientbuild.

## Inhaltsimport vom 14. November 2026: Imam-Hussain-Schrein

Der vom Projektinhaber bereitgestellte vollständige Text **Ziyarat von Imam Hussain (a.) am Schrein in Karbala** ist remote über `admin_save_reader_content` veröffentlicht und ausschließlich `place-imam-hussain` zugeordnet. ID: `reader-ziyarat-warith-imam-hussain`; Slug: `ziyarat-imam-hussain-schrein-karbala`. Der bestehende Editor kann ihn weiter bearbeiten; die Ortsseite zeigt ihn unter **Empfohlene Handlungen**.

115 geordnete Blöcke enthalten alle 103 Textgruppen, fünf Überschriften und sieben Hinweise. Das Gebet nach der Ziyarat, Ali al-Akbar, die Märtyrer von Karbala und die abschließenden Anweisungen samt Kommentar bleiben erhalten. Arabisch, Transliteration und englische Übersetzung sind unverändert übernommen; eine deutsche Übersetzung wurde nicht ergänzt. Die Originaleingabe ist zusätzlich exakt gespeichert. Quelle: [Duas.org](https://www.duas.org/imam-husain-shrine-karbala-ziyarat.html), ergänzend [Karbala-Ziyarat-PDF](https://www.duas.org/downloads/ziarat-kerbala-shrines.pdf). Veröffentlichungsstatus und fachliche/rechtliche Prüfung bleiben getrennt: `needs_review` / `pending_rights_review`, ohne Prüfperson oder Prüfdatum.

Der Textvergleich und die bestehenden App-Funktionen für Dokumentmapping, EN-Fallback und Kopieren bestätigen die vollständige Übernahme. Eine vollständig zurückgerollte Probe ging dem atomaren Import voraus; beide prüfen normale Leserechte, geschützte Originaleingaben und unveränderte Prüfsummen aller vorhandenen Einträge. Keine Schema-, App-Code-, Paket- oder native Änderung und kein neuer Clientbuild für diesen Inhaltsimport.

## Eingabe und Vorschau

Unter **Admin → Lesetexte → Neuen Text anlegen** Titel und Stadt/Orte angeben; Quellenlinks sind optional. Eine Unterscheidung nach Ziyara, Dua, Salawat oder anderen Inhaltsarten gibt es in der Oberfläche nicht. Ein Text kann mehreren Orten und Städten zugeordnet werden. Die Stadtauswahl schränkt lediglich die angezeigten Orte ein; sie entfernt keine bereits ausgewählten Orte.

Auf dem **Admin-Dashboard** aktiviert der Schalter **Abschnittsweise bearbeiten** den Modus für das angemeldete Admin-Konto auf diesem Gerät. In **Admin → Lesetexte** öffnet **Bearbeiten** dann bei jedem gespeicherten Import den ersten Abschnitt. Bei ausgeschaltetem Modus öffnet **Bearbeiten** das vollständige Formular mit Titel, Ortszuordnung und Originaltext.

Im Reader öffnet **Text bearbeiten** die Abschnittsübersicht eines veröffentlichten Imports. Direkt unter dem Titel steht das Feld **Quellenlinks**. Admins können pro Zeile eine HTTP- oder HTTPS-Adresse eintragen und die Links über **Änderungen veröffentlichen** speichern. Bei aktivem Modus öffnet **Abschnitt N bearbeiten** den gewählten Abschnitt direkt im Reader oder aus der Übersicht.

Der Editor zeigt nur die Felder des gewählten Abschnitts. Über **Vorheriger Abschnitt** und **Nächster Abschnitt** lassen sich die Abschnitte nacheinander bearbeiten. Beim Wechsel bleiben ungespeicherte Eingaben erhalten. **Entwurf speichern** speichert Änderungen an einem Entwurf. **Änderungen veröffentlichen** speichert Änderungen an einem veröffentlichten Text und aktualisiert den Lesetext-Katalog. Der Abschnittseditor bleibt beim Speichern geöffnet.

Admins können einen importierten Entwurf oder veröffentlichten Lesetext in der Liste unter **Admin → Lesetexte** oder in seiner Abschnittsübersicht über **Ganzen Lesetext löschen** endgültig entfernen. Nach Bestätigung löscht die Datenbank den Lesetext einschließlich aller Abschnitte und des privaten Originals. Reisende sehen die Änderung, sobald ihr Lesetext-Katalog abgeglichen ist.

Den vollständigen Quelltext unverändert in **Vollständigen Text einfügen** kopieren. **Vorschau erstellen** ist optional: Beim ersten **Entwurf speichern** oder **Veröffentlichen** werden die Abschnitte automatisch erstellt. Arabisch, Transliteration und Englisch oder Deutsch stehen jeweils in einer neuen Zeile; zusätzliche Markierungen oder Trennzeichen sind nicht nötig. Beispiel mit ausschließlich synthetischen Daten:

```text
نص تجريبي أول
latin sample one
English sample one

نص تجريبي ثان
latin sample two
English sample two
```

- Aufeinanderfolgende arabische Zeilen bilden den arabischen Text. Die direkt folgende lateinische Zeile wird zur Transliteration, die danach folgenden Zeilen zur ausgewählten Übersetzung (standardmäßig Englisch, wahlweise Deutsch). Die nächste arabische Zeile beginnt einen neuen Abschnitt. Leerzeilen zwischen den Abschnitten sind optional; innerhalb einer unformatierten Dreierfolge stehen die Komponenten direkt untereinander.
- Bestehende Markdown-Quellen mit `*Transliteration*` bleiben unterstützt; dort kann Englisch auch direkt hinter dem schließenden Sternchen stehen. Echte Zeilenumbrüche, CRLF, `<br>` und numerische HTML-Zeichenreferenzen werden weiterhin verarbeitet. `######` vor einer markierten Transliteration gilt als Formatierung der Quelle. Andere Markdown-Überschriften werden zu Überschriftblöcken; `>` erzeugt Hinweise.
- Der Import übersetzt und ergänzt keine Inhalte. Nicht eindeutig zuordenbare Zeilen werden vollständig als vorläufige Hinweise übernommen und mit **Zuordnung prüfen** markiert. Fehlende Transliteration sowie unvollständige unformatierte Dreierfolgen werden ebenfalls markiert. Die ausdrückliche Auswahl von **Einleitung**, **Hinweis** oder **Überschrift** unter **Bearbeiten** bestätigt die Zuordnung dieses Abschnitts. Alternativ kann **Zuordnung geprüft** bestätigt werden.
- **Einleitung ergänzen**, **Textabschnitt ergänzen** und **Hinweis danach einfügen** erstellen zusätzliche Blöcke. Unter **Bearbeiten** können Blockart, alle vier Textkomponenten, Reihenfolge sowie Fett/Kursiv geändert werden. Einleitungen und Hinweise können ausschließlich aus übersetztem Text bestehen. Leere Blöcke vor dem Speichern ausfüllen oder entfernen.
- Nach **Vorschau erstellen**, bestätigtem **Abschnitte neu erstellen** oder dem Hinzufügen eines Abschnitts klappt der Eingabetext automatisch ein und die Tastatur wird geschlossen. Dasselbe gilt beim automatischen Erstimport während Speichern/Veröffentlichen. Der Originaltext bleibt über **Eingabetext ausklappen** erreichbar.
- **Abschnitt entfernen** ist in der Übersicht und beim Bearbeiten eines gespeicherten Abschnitts verfügbar. Damit können auch neu hinzugefügte leere Einleitungen, Textabschnitte und Hinweise sofort wieder entfernt werden.
- Eingabetext und Vorschau lassen sich unabhängig ein- und ausklappen; alle Eingaben und Abschnittsbearbeitungen bleiben dabei erhalten. Speichern ist auch bei eingeklappten Bereichen möglich. Die Vorschau zeigt zehn Blöcke pro Seite. **Vorherige Abschnitte** und **Weitere Abschnitte** stehen ober- und unterhalb der Blöcke.
- Sobald eine Vorschau oder manuelle Abschnitte existieren, speichern **Entwurf speichern** und **Veröffentlichen** genau die bearbeiteten Abschnitte. Auch spätere Änderungen der Originaleingabe lösen keinen neuen Import aus. Nur **Abschnitte neu erstellen** liest die Eingabe nach ausdrücklicher Bestätigung neu ein und ersetzt bisherige Bearbeitungen. Gelöschte Abschnitte werden beim Speichern ebenfalls nicht automatisch wiederhergestellt. Offene Zuordnungen werden bei einem Veröffentlichungsversuch mit einer konkreten Meldung und der passenden Vorschauseite angezeigt; bestehende Änderungen bleiben erhalten.

Deutsch ist optional. Für Texte mit englischer Übersetzung bleibt **English** als Eingabesprache ausgewählt; eine deutsche Fassung ist zum Speichern und Veröffentlichen nicht erforderlich. Bei einem Volltext mit deutscher statt englischer Übersetzung vorher **Deutsch** als Sprache der eingefügten Übersetzung wählen. Eine zusätzliche deutsche Fassung lässt sich weiterhin direkt im jeweiligen Abschnitt unter **Bearbeiten → Deutsch** ergänzen. Ein separates deutsches Volltextfeld und eine automatische Absatzzuordnung gibt es im Editor nicht mehr.

## Speichern und Veröffentlichung

**Entwurf speichern** speichert Metadaten, Originaleingaben, noch unklare Blocknummern und bearbeitete Blöcke gemeinsam auf dem Server. Die Daten stehen Admins nach erneutem Öffnen oder App-Neustart zur Verfügung. Der Linkname ist nach dem ersten Speichern unveränderlich, damit Lesezeichen gültig bleiben. Nach erfolgreichem Speichern oder Veröffentlichen erscheint ein leeres Formular mit neuer interner Kennung für den nächsten Text; Titel, Orte, Quellenlinks und Text werden zurückgesetzt, die Tastatur geschlossen und die Seite nach oben gescrollt. Bei Validierungs- oder Speicherfehlern bleiben die Eingaben erhalten und können erneut gespeichert werden.

Punkte und Klammern im Titel sind erlaubt; beispielsweise bleibt ein Zusatz `(as.)` erhalten. Der automatisch erzeugte Linkname verwendet dagegen Kleinbuchstaben, Ziffern und Bindestriche. Speicherfehler benennen die konkrete fehlende oder ungültige Angabe, etwa einen nicht ausgewählten Ort (die Stadt allein reicht nicht) oder einen leeren Abschnitt mit seiner Nummer. Ein vorheriger Klick auf **Vorschau erstellen** ist keine Speicherbedingung mehr. Eingabeänderungen löschen veraltete Meldungen. Automatischer Erstimport, Erhalt bearbeiteter Einleitungen/Hinweise und akzeptierter Zuordnungen, Klappbereiche, Formularreset und Fehlerwiederholung sind einschließlich automatischer Einklappung und direkt sichtbarem Entfernen mit 57 gezielten Editor-/Validierungs-/Importtests, TypeScript, Lint (nur der bestehende Home-Hinweis) und Diffprüfung abgedeckt; praktische Geräteprüfung steht aus.

**Veröffentlichen** stellt den Text den Lesern bereit, sobald die markierten Abschnittszuordnungen geklärt sind. Zusätzliche Schalter für Inhalts- oder Rechteprüfung gibt es nicht. Speichern und Veröffentlichen erzeugen daher keinen Prüfnachweis: Importierte Texte bleiben `needs_review` / `pending_rights_review`, ohne `reviewed_by` oder `reviewed_at`. Auch Prüf-Flags älterer Clients werden ignoriert. Leser sehen den tatsächlichen Status „Zu prüfen“ in Suche und Merkliste. In der Leseansicht sowie auf der Ortsseite bei Lesetexten und empfohlenen Handlungen werden auf Nutzerwunsch keine Prüfstatus-Kennzeichnungen angezeigt.

Der Editor enthält keinen zusätzlichen Knopf „Zur Textübersicht“, keinen Quellentitel, keine Quellen-/Inhaltshinweise, keinen deutschen Volltextimport und keine Prüf-Schalter. Über den normalen Zurück-Knopf lässt sich die Seite verlassen; ungespeicherte Änderungen bleiben vor versehentlichem Verlassen geschützt. Bereits gespeicherte Quellenangaben, Hinweise und deutsche Originaleingaben bleiben bei einer Bearbeitung erhalten. Ein fehlender Quellenlink wird nicht durch eine erfundene Quelle ersetzt; die Daten führen dann `editorial-review-required` als offenen Quellenhinweis, und die Quellenansicht zeigt fehlende Quellen an.

Veröffentlichte Importe erscheinen auf allen zugeordneten Ortsseiten gemeinsam mit den bestehenden Einträgen unter **Empfohlene Handlungen**, außerdem in der Suche und in der Merkliste. Eine separate Rubrik „Lesetexte zu diesem Ort“ gibt es nicht. Die Suche berücksichtigt Titel, Orts-/Stadtnamen, Quellen und bereits geladene Textkomponenten. **Als Entwurf zurücknehmen** entfernt den Eintrag aus dem Online-Katalog. Bestehende gebündelte Inhalte wie Ziyarat Ashura werden weiter über die Quelldateien verwaltet und erscheinen nicht als bearbeitbare Importe.

Der Reader bietet unter Anzeigeeinstellungen Deutsch, Englisch oder beide Übersetzungen an. Fehlt die ausgewählte Übersetzung, wird die vorhandene mit DE-/EN-Kennzeichnung angezeigt. Arabisch, Transliteration und Übersetzung behalten getrennte Sichtbarkeit und Schriftgrößen. Kopieren berücksichtigt die sichtbaren Komponenten. Bereits verwendete Backticks in Transliterationen bleiben Aussprachezeichen und werden nicht als Codeformatierung interpretiert.

Redaktionelle Importnotizen aus den Metadaten erscheinen weder im Reader noch auf importierten Ortskarten oder im Kopiertext. Einleitungen und Hinweise innerhalb des Lesetextes bleiben sichtbar. Quellenlisten zeigen standardmäßig keinen Rechteprüfstatus. Antippbare Links erscheinen unter **Quellenangaben** am Ende des Lesetexts und werden beim Kopieren des Texts mit ausgegeben.

## Speicherung und Zugriff

- `religious_contents`: **ein Datensatz pro vollständigem Lesetext**. `body` enthält den gesamten lesbaren Text. Für einen direkt eingefügten Volltext reicht dieses Feld; `translation_language` ist standardmäßig `en`, für deutsche Übersetzungen `de`. Titel, Orte, Quellen und Prüfstatus stehen im selben Datensatz. Die Migration `20261218000000_add_reader_source_links.sql` ergänzt `additional_source_urls` für weitere Links. Der erste Link steht in `source_url`; ältere Editoren können dieses Feld weiterhin speichern und behalten die weiteren Links.
- `reader_blocks` ist ein optionales geordnetes JSON-Feld innerhalb dieses Datensatzes. Es erhält exakte redaktionelle Bearbeitungen, Einleitungen/Hinweise, Formatierungen und gegebenenfalls beide Übersetzungen. Es muss beim Einfügen eines Volltexts nicht ausgefüllt werden. Beim Speichern erstellt die RPC `body` aus den bearbeiteten Abschnitten, nicht aus dem privaten Original. Direkte Änderungen an `body` oder `translation_language` entfernen alte Abschnittszuordnungen automatisch; die App verarbeitet anschließend den neuen Text. Metadatenänderungen lassen Bearbeitungen bestehen.
- `religious_text_paragraphs` entfällt durch `20261114000000_store_reader_documents.sql`. Die Migration übernimmt vorher alle vorhandenen Komponenten in ihrer bisherigen Reihenfolge und prüft die Vollständigkeit. Reader und Editor benötigen keine zusätzlichen Absatzabfragen; Die Entwurfsübersicht lädt ausschließlich Metadaten. Der öffentliche Katalog liefert bearbeitete Abschnitte oder den einfachen Volltext mit seiner Übersetzungssprache.
- `religious_content_imports`: private Originaleingaben und offene Zuordnungen, ausschließlich für Admins lesbar.
- `admin_save_reader_content` prüft Adminrolle, Inhalt, offene Abschnittszuordnungen und den erwarteten `updated_at`-Stand. Die RPC ersetzt Metadaten, Blöcke und Originale atomar. `admin_delete_reader_content` prüft ebenfalls die Adminrolle und den erwarteten Stand und löscht importierte Dokumente mitsamt Original. Bei veröffentlichten Texten erhöht der Löschtrigger die Katalogversion. Direkte Tabellen-Schreibrechte bleiben entzogen.
- Leser erhalten veröffentlichte importierte Texte auch mit offenem Prüfstatus; die bisherigen Regeln für geprüfte gebündelte Inhalte gelten weiter. Nicht veröffentlichte Entwürfe bleiben ausschließlich für Admins sichtbar. Originalimporte werden auch nach Veröffentlichung nicht für Leser freigegeben. Zurückgewiesene Einträge bleiben gesperrt.
- Die Migration `20261128000000_version_published_reader_catalog.sql` ist auf Supabase eingespielt. `reader_catalog_version` zählt Änderungen an veröffentlichten Texten einschließlich Veröffentlichungen, Rücknahmen und Löschungen. Beim App-Start fragt der Client die Versionsnummer ab. Stimmt sie mit dem lokalen Stand überein, endet der Abgleich. Beim Erststart und nach Änderungen lädt er alle veröffentlichten Dokumente aus `published_reader_documents` in Seiten, kontrolliert die Version erneut und ersetzt den gesamten Stand nach erfolgreicher Speicherung.
- Auf iOS und Android liegen die Texte im Dokumentverzeichnis der App. Ein kleiner AsyncStorage-Eintrag verweist auf die vollständig geschriebene Datei. Im Web liegen Texte und Version gemeinsam in IndexedDB. Bereits vorhandene Einträge aus `ziyara.published-reader.v1` bleiben während des Umstiegs lesbar. Der erste erfolgreiche Vollabgleich ersetzt diesen älteren Teilbestand.
- Bei einer fehlgeschlagenen Profil- oder Statusprüfung wegen Verbindungsproblemen können angemeldete Reisende über **Gespeicherte Lesetexte** im Check-in auch zuvor ungeöffnete Volltexte lesen. Eine bekannte aktive Pflichtabfrage behält Vorrang.

Der Reader baut lange Texte als Liste nach Bedarf auf; zunächst werden sechs Absatzkarten erzeugt. Arabisch, Transliteration, Übersetzungen, Darstellungseinstellungen und Kopieren behalten ihr Verhalten. Der Kopiertext wird erst beim Antippen erzeugt und enthält auch noch nicht gerenderte Absätze. Praktische Prüfung von Scrollen und Positionswiederherstellung auf Geräten steht aus.

Ortsseiten, Suche, Merkliste und Reader lesen aus demselben lokalen Katalog. Das Öffnen eines Textes oder der Wechsel zwischen diesen Seiten löst keine weitere Abfrage für Lesetexte aus. Nach dem Veröffentlichen oder Zurücknehmen eines Textes im eigenen Editor aktualisiert die App den Katalog über denselben Versionsabgleich.

Diese Navigationskorrektur ist durch 20 gezielte Katalog-/Ortskarten-/Reader-/Persistenztests, TypeScript, Diffprüfung und iOS-/Android-Exporte geprüft. Lint enthält nur den bestehenden Home-AsyncStorage-Hinweis; der lokale Expo-Abgleich besteht mit Offline-Hinweis. Eine praktische Geräteprüfung steht aus.

## Bereitstellung und Prüfungen

Für die Löschfunktion zuerst `20261208000000_delete_imported_reader_content.sql` anwenden und dann den aktualisierten Client ausliefern.

1. `20261113000000_reader_content_import.sql`, `20261113010000_simplify_reader_content_editor.sql` und anschließend `20261114000000_store_reader_documents.sql` anwenden (bereits angewendete Migrationen auslassen). Migration und aktualisierten Client zusammen ausliefern: Alte Clients mit Abfragen auf die entfernte Absatztabelle sind danach inkompatibel. Der Dokumentumbau wurde am **14. November 2026 auf Supabase angewendet**. Sieben vollständige Lesetexte mit 680 bisherigen Absätzen sind übernommen; Text-, Metadaten- und Originalimport-Prüfsummen stimmen vor und nach der Änderung exakt überein. Die App-Schnittstelle liefert die neuen Felder für sechs veröffentlichte Texte mit 491 Karten; der Entwurf bleibt verborgen. Die zunächst ausgelassene Schreinmigration wurde anschließend am selben Tag nach geprüftem Probelauf mit `--include-all` nachgezogen. Ein normaler `db push --linked --dry-run` benötigt dieses Flag nun nicht mehr und meldet einen aktuellen Stand. Lokale SQL-Prüfungen wurden vollständig zurückgerollt.
2. `react-native-enriched-markdown` 1.2.0 von Software Mansion ist in Manifest und Lockfile eingebunden. Vorschau und Reader verwenden `EnrichedMarkdownText`, die Abschnittsbearbeitung `EnrichedMarkdownTextInput`. Codehervorhebung, Mathematik und Video sind in `package.json` deaktiviert.
3. **Neuen nativen Development-/Release-Build erstellen.** Ein JavaScript-/OTA-Update allein ergänzt die nativen Komponenten nicht. Noch kein nativer Build und keine Prüfung auf Geräten. Native Tastatur, RTL, Schriftgrößen und Auswahl-/Formatierungswerkzeuge auf iOS und Android praktisch prüfen.

Prüfstand des Dokumentumbaus: 75 gezielte Jest-Tests in sechs Suites, 65 pgTAP-Assertions in vollständig zurückgerollter lokaler Transaktion, exakter Migrationsvergleich, TypeScript, Diffprüfung und iOS-/Android-Exporte bestehen. Lint hat nur den vorhandenen Home-AsyncStorage-Hinweis; der lokale Expo-Paketabgleich besteht mit Offline-Hinweis. Online-Doctor besteht 20/21 Checks und meldet neun bekannte SDK-57-Patchabweichungen. Keine Browser-/Geräteprüfung und kein nativer Build; Paketstand unverändert.

Die Tests prüfen den reduzierten Editor, vollständigen Klartextimport, Speichern/Veröffentlichen ohne Quellentitel oder Prüf-Schalter, Erhalt älterer Metadaten und deutscher Fassungen, tatsächliche Prüfstatus im Reader/Cache sowie Berechtigungen und Atomarität. Datenbanktests nutzen ausschließlich synthetische Inhalte. Es wurden keine religiösen Volltexte neu aufgenommen oder als geprüft bestätigt. Native Geräteprüfung und Auslieferung des aktualisierten Clients stehen aus; die Datenbankmigration ist bereits remote angewendet.

Bibliothek und SDK: [Software Mansion](https://github.com/software-mansion/enriched-markdown/tree/main/packages/react-native-enriched-markdown), [Expo SDK 57](https://docs.expo.dev/versions/v57.0.0/).
