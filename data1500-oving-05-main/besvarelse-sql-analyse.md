# Besvarelse: SQL-Analyse

## Oppgave 1: Grunnleggende Spørringer

1.  `SELECT * FROM Vare;`
2.  `SELECT VNr, Betegnelse FROM Vare;`
3.  `SELECT DISTINCT KatNr FROM Vare;`
4.  `SELECT Fornavn, Etternavn, Stilling AS Jobbtittel FROM Ansatt;`

5.  **Forklaring:**
    vise meg alle rows og cloumns av table (vnr,betengelse,,pris,katnr,antall,hylle).

6.  **Forklaring:**
    - from vare ga oss alle informasjon table,men select gir oss bare columns vnr og betegnelse.

7.  **Forklaring:**
    vise at alle forskjelige kategorier i table uten gjentar

8.  **Forklaring:**
    gir fornavn, etternavn og bytte stilling til jobbtittel i resultat.

## Oppgave 2: WHERE-klausulen

1.  `SELECT * FROM Vare WHERE Pris > 500;`
2.  `SELECT * FROM Ansatt WHERE Stilling = 'Salgssjef' AND Årslønn > 600000;`
3.  `SELECT Fornavn, Etternavn FROM Kunde WHERE PostNr = '0001' OR PostNr = '0002';`
4.  `SELECT Betegnelse FROM Vare WHERE NOT KatNr = 1;

5.  **Forklaring:** ...
    gir oss alle varer som er over 500kr.
    og det ord WHERE som viser betegelse.

6.  **Forklaring:** ...
    gir at alle ansatt som jobber salgsjef og årslønn må være over 600000.
    ord and mener at må være riktig
    det er to betegnelser. and: må begge to er riktig.

7.  **Forklaring:** ...
    handler om table gir alle kunde: fornavn og etternavn med betengelse at postNr= 0001 eller 0002. en av dem må være riktig.

8.  **Forklaring:** ...
    alle varer som er ikke i nummer 1.
    not: mener motsatt betegnelse.

## Oppgave 3: Gruppering og Sortering

1.  `SELECT * FROM Vare ORDER BY Pris DESC;`
2.  `SELECT KatNr, COUNT(*) FROM Vare GROUP BY KatNr;`
3.  `SELECT Stilling, AVG(Årslønn) FROM Ansatt GROUP BY Stilling;`
4.  `SELECT KatNr, SUM(Antall) FROM Vare GROUP BY KatNr HAVING SUM(Antall) > 500;`

5.  **Forklaring:** ...
    alle varer order by pris synkende.
    DESC: MENER synkende.

6.  **Forklaring:** ...
    denne gir antall varer i hver kategori

7.  **Forklaring:** ...
    tilbake gjenomsnitt lønn i hvert stilling.
    avg: bereng gjenosnitt lønn.

8.  **Forklaring:** ...
    denne tilbake antall varer til hvert kategori slik at viser bare kategorier over 500kr.

## Oppgave 4: Spørringer mot Flere Tabeller

1.  `SELECT V.Betegnelse, K.Navn FROM Vare V JOIN Kategori K ON V.KatNr = K.KatNr;`
2.  `SELECT O.OrdreNr, K.Fornavn, K.Etternavn FROM Ordre O LEFT JOIN Kunde K ON O.KNr = K.KNr;`
3.  `SELECT A1.Fornavn, A2.Fornavn FROM Ansatt A1, Ansatt A2 WHERE A1.PostNr = A2.PostNr AND A1.AnsNr < A2.AnsNr;`
4.  `SELECT V.Betegnelse FROM Vare V WHERE V.VNr NOT IN (SELECT VNr FROM Ordrelinje);`

5.  **Forklaring:** ...
    denne gir navn vare og navn kategori.
    join: intgrer to table som nummer kategorier.

6.  **Forklaring:** ...
    viser alle ordre uansett hvis de har kunder eller ei med fornavn og etternavn.

7.  **Forklaring:** ...
    gir første navn og andre navn til alle ansett som har samme postNummer.

8.  **Forklaring:** ...
    det er varer som har ikke solgt ennå.

## Oppgave 5: NULL-verdier og Aggregeringsfunksjoner

Forklar hva følgende SQL-spørringer gjør, og hvorfor resultatene blir som de blir. Vær spesielt oppmerksom på hvordan `NULL` påvirker resultatet.

1.  **Spørring:**

    ```sql
    SELECT COUNT(*), COUNT(Bonus) FROM Ansatt;


    count(*): teller alle verdier uansett hvis null har eller ikke.
    count(bouns): teller verdier colums og unngår linje hvis null finnes.

    ```

2.  **Spørring:**

    ```sql
    SELECT AVG(Bonus) FROM Ansatt;


    det er avg(bouns) har null kommer ikke i average.

    ```

3.  **Spørring:**

    ```sql
    SELECT Fornavn, Etternavn, COALESCE(Bonus, 0) AS JustertBonus FROM Ansatt;

    denne spør gir fornavn og etter navn og denner coalesce()
    det er byttet null med 0.

    ```

4.  **Spørring:**
    ```sql
    SELECT Stilling, SUM(Årslønn + Bonus) FROM Ansatt GROUP BY Stilling;
    ```
    denne spøring gir årlønn med bouns til alle som gjelder stilling slik at den unngår null verdier.

## Oppgave 6: Tre-verdi Logikk (TRUE, FALSE, UNKNOWN)

SQLs logikk er ikke bare `TRUE` eller `FALSE`. Når `NULL` er involvert, får vi en tredje tilstand: `UNKNOWN`. Denne oppgaven utforsker hvordan dette påvirker `WHERE`-klausuler.

### Del 1: Forklar SQL-spørringene

Forklar resultatet av følgende SQL-spørringer. Hvorfor returnerer de det de gjør?

1.  **Spørring:**

    ```sql
    SELECT COUNT(*) FROM Ordre WHERE ErBetalt = TRUE;
    ```

    det teller bare de som er betalt = true.

2.  **Spørring:**

    ```sql
    SELECT COUNT(*) FROM Ordre WHERE ErBetalt = FALSE;
    ```

    det teller bare de som ikke er betalt = false.

3.  **Spørring:**

    ```sql
    SELECT COUNT(*) FROM Ordre WHERE ErBetalt = TRUE OR ErBetalt = FALSE;
    ```

    det teller alle som er betalt og ikke betalt og unngår null.

4.  **Spørring:**
    ```sql
    SELECT COUNT(*) FROM Ordre WHERE ErBetalt IS UNKNOWN;
    ```
    denne teller som de er ikke kjent.
