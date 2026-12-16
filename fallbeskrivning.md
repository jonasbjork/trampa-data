# Fallbeskrivning: Trampa AB

I dag arbetar ni med ett påhittat företag, Trampa AB. Under dagen är ni företagets nystartade governance-avdelning och använder det ni har läst i kapitel 1, 2 och 3 i DAMA-DMBOK för att reda ut deras data.

I den här delen kommer ni:

- lära känna Trampa AB och deras system
- kartlägga företagets dataproblem på DAMA-hjulet
- granska en verklig (men påhittad) kundfil
- förbereda er för etikmötet och arbetet med governance-programmet

> [!NOTE]
> Trampa AB och alla personer i materialet är påhittade. Telefonnumren kommer från den serie som Post- och telestyrelsen har reserverat för fiktion och e-postadresserna använder påhittade domäner.

## Om Trampa AB

Trampa AB startade 2004 som en liten cykelverkstad i Uppsala. I dag är det en kedja med fem butiker i Stockholm, Göteborg, Malmö, Uppsala och Linköping. Sedan 2015 finns också en webbshop. Företaget har cirka 60 anställda och säljer cyklar, tillbehör och service.

Tillväxten har gått fort och varje ny del av verksamheten har fått sitt eget system. Ingen har haft ansvar för helheten, så samma kund kan finnas på flera ställen med olika uppgifter.

## Systemen

![alt text](i/diagram.svg)

Kassasystemet
: används i alla fem butiker. Personalen registrerar kunden vid köp om kunden vill vara med i kundklubben.

Webbshopen
: har ett eget kundregister. Kunderna skapar själva sina konton.

Verkstadens Excelark
: en fil på en dator i Uppsalabutiken som verkstadschefen har byggt upp sedan 2004. Den kopieras ibland till de andra butikerna via e-post.

Nyhetsbrevstjänsten
: en extern molntjänst. Här registrerar sig kunder själva via ett formulär på webben.

## Personerna

VD-Jonas
: grundade företaget och vill växa vidare. Han är otålig och vill se resultat i kronor och ören.

Marknadschef Robin Sjögren
: vill använda all kunddata för riktade erbjudanden och är övertygad om att det skulle öka försäljningen kraftigt.

Nyanställd CDO
: har fått uppdraget att "få ordning på datan". Det är ni.

IT-ansvarig Petra Lund
: ensam IT-person som sköter allt från kassor till webbshop. Hon tycker att datan är verksamhetens problem.

Verkstadschef Hassan Amini
: har koll på sina kunder och sitt Excelark och vill helst att ingen rör det.

Kundtjänstchef Elsa Nordin
: får alla klagomål när något blir fel, till exempel när en kund får tre likadana utskick.

## Problemen som har kommit fram

Under de första veckorna har CDO:n samlat ihop en lista med problem:

1. Samma kund finns ofta två eller tre gånger, med olika stavning och olika kundnummer.
2. Ingen kan svara på vad en "aktiv kund" är. Marknad, butikerna och ekonomi räknar på olika sätt.
3. Det finns kunder i registret som inte har handlat sedan 2009.
4. Verkstadens Excelark har ingen säkerhetskopia och ligger på en vanlig dator.
5. Butikspersonalen skriver fritt i ett anteckningsfält, bland annat om kunders hälsa.
6. Ingen vet säkert vilka kunder som har tackat ja till nyhetsbrevet.
7. Marknadsavdelningens rapporter visar olika siffror beroende på vem som har gjort dem.
8. Webbshopens leverantör sparar data i ett land utanför EU och ingen har läst avtalet.
9. Det finns ingen dokumentation över vilka system som skickar data till varandra.
10. När ett fel upptäcks vet ingen vem som ska rätta det.
11. Hela personalen kan se alla kunduppgifter i kassasystemet, även de som bara jobbar i lagret.
12. Det finns testposter och uppenbart felaktiga uppgifter i produktionsdatan.

## Dagens uppdrag

### Uppdrag 1: Kartlägg problemen på DAMA-hjulet (kapitel 1)

Ni placerar varje problem i listan på det kunskapsområde i DAMA-hjulet där det främst hör hemma. Många problem hör till flera områden och då skriver ni upp alla.

<img src="i/wheel.png" width="300" />

Därefter svarar ni på:

- Vilka kunskapsområden dyker upp oftast?
- Vilka problem handlar egentligen om att ingen har ansvar?
- Vilken data skulle vi kalla ROT-data (_Redundant, Obsolete, Trivial_)?
- Var i datans livscykel uppstår de flesta problemen?

### Uppdrag 2: Granska kundfilen (kapitel 1 och 3)

Ni öppnar filen `kunder_trampa.csv` i Excel, Numbers eller Google Sheets. Filen använder semikolon som avgränsare.

> [!TIP]
> Om alla uppgifter hamnar i en enda kolumn behöver ni importera filen och välja semikolon som avgränsare i stället för att bara dubbelklicka på den.

Filen är en sammanslagning av kunder från kassasystemet, webbshopen, verkstadens Excelark och nyhetsbrevet. Ni letar efter:

- dubbletter, både exakta och sådana där samma person har stavats på olika sätt
- saknade värden
- olika format för samma sorts uppgift, till exempel datum, telefonnummer och orter
- uppgifter som inte kan vara rätt
- uppgifter som är personuppgifter och sådana som är *känsliga personuppgifter* enligt GDPR
- uppgifter som Trampa troligen inte borde ha alls

För varje problem ni hittar skriver ni ner tre saker:

- **Vad** är fel?
- **Varför** har det troligen blivit så?
- **Vem** på Trampa borde ansvara för att rätta det och se till att det inte händer igen?

Till sist föreslår ni tre begrepp som Trampa behöver definiera i sin *business glossary*. Ett av dem ska vara "aktiv kund".

### Uppdrag 3: Etikmötet (kapitel 2)

Robin Sjögren vill dela in alla kunder i "lönsamma" och "olönsamma" med hjälp av köphistorik, bostadsort, ålder, verkstadsbesök och anteckningarna från butikerna. De lönsamma ska få erbjudanden och de olönsamma ska inte längre få några utskick alls.

Ni har ett möte där idén diskuteras. [Rollkorten finns här](03-rollkort.md) .

### Uppdrag 4: Governance-programmet (kapitel 3)

Ni tar fram ett utkast till *Data Governance Charter* för Trampa AB med hjälp av mallen [04-charter_mall.md](04-charter_mall.md).

### Uppdrag 5: Pitch inför styrgruppen

Ni har fem minuter på er att övertyga VD-Jonas om att Trampa ska satsa på ert program. Han vill veta vad det kostar, vad företaget får tillbaka och hur ni tänker mäta det.
