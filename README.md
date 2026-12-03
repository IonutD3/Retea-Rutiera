
# Retea Rutiera | Road Network

---

# 🇷🇴 Română

## Descriere

Retea Rutiera este un proiect realizat in Prolog care modeleaza o retea de drumuri intre mai multe localitati din Romania.

Aplicatia permite identificarea traseelor dintre doua localitati, calcularea distantelor, determinarea celui mai scurt traseu si estimarea costului combustibilului.

Proiectul implementeaza si compara doi algoritmi de cautare a drumului optim: Dijkstra si A*.

## Functionalitati

- Reprezentarea unei retele rutiere folosind fapte Prolog.
- Identificarea tuturor traseelor posibile intre doua localitati.
- Calcularea distantei totale a unui traseu.
- Calcularea numarului de opriri.
- Tratarea cazului in care plecarea si destinatia sunt aceeasi localitate.
- Validarea localitatilor si a distantelor introduse.
- Determinarea celui mai scurt traseu folosind algoritmul Dijkstra.
- Determinarea celui mai scurt traseu folosind algoritmul A*.
- Calcularea distantei geografice cu formula Haversine.
- Compararea rezultatelor si a timpilor de executie pentru Dijkstra si A*.
- Estimarea consumului si a costului combustibilului.
- Testare automata folosind PlUnit.

## Tehnologii

- Prolog
- SWI-Prolog
- PlUnit

## Structura proiectului

```text
Retea-Rutiera/
├── src/
│   ├── baza_date.pl
│   ├── conexiuni.pl
│   ├── trasee.pl
│   ├── dijkstra.pl
│   ├── a_star.pl
│   ├── comparare.pl
│   └── costuri.pl
├── teste/
│   ├── test_trasee.pl
│   ├── test_dijkstra.pl
│   ├── test_a_star.pl
│   ├── test_validare.pl
│   └── test_comparare.pl
├── main.pl
└── README.md
```

## Instalare si rulare

1. Instaleaza SWI-Prolog.
2. Descarca sau cloneaza repository-ul.
3. Deschide terminalul in directorul proiectului.
4. Porneste SWI-Prolog si incarca fisierul principal:

```prolog
?- [main].
```

## Exemple de utilizare

Afisarea localitatilor:

```prolog
?- afiseaza_orase.
```

Gasirea tuturor traseelor dintre doua localitati:

```prolog
?- afiseaza_trasee(bucuresti, brasov).
```

Determinarea celui mai scurt traseu folosind Dijkstra:

```prolog
?- afiseaza_traseul_optim(bucuresti, cluj).
```

Determinarea celui mai scurt traseu folosind A*:

```prolog
?- afiseaza_traseul_a_star(bucuresti, cluj).
```

Compararea algoritmilor:

```prolog
?- compara_trasee(bucuresti, cluj).
```

Calcularea costului combustibilului pentru un traseu de 430 km, la un consum de 7 litri/100 km si un pret de 7.5 lei/litru:

```prolog
?- afiseaza_cost(430, 7, 7.5).
```

Verificarea bazei de date:

```prolog
?- verifica_date.
```

Verificarea euristicii A*:

```prolog
?- verifica_euristica.
```

Calcularea numarului de opriri:

```prolog
?- trasee:numar_opriri(bucuresti, brasov, N).
```

Pentru aceeasi localitate:

```prolog
?- trasee:numar_opriri(bucuresti, bucuresti, N).
```

## Testare

Testele sunt organizate in directorul `teste/`.

Pentru rularea tuturor testelor, din directorul principal al proiectului:

```prolog
?- ['teste/test_trasee'].
?- ['teste/test_dijkstra'].
?- ['teste/test_a_star'].
?- ['teste/test_validare'].
?- ['teste/test_comparare'].
?- run_tests.
```

## Observatii tehnice

- Distantele si coordonatele geografice incluse sunt demonstrative si nu reprezinta o baza de date rutiera oficiala.
- A* foloseste distanta geografica in linie dreapta ca euristica.
- Pentru pastrarea garantiei de optimalitate, proiectul verifica daca fiecare drum are un cost cel putin egal cu distanta geografica dintre capetele sale.
- Dijkstra si A* folosesc o lista sortata pentru selectarea urmatoarei prioritati. Pentru retele mari, o coada de prioritati bazata pe heap ar fi mai eficienta.

## Scop educational

Proiectul demonstreaza utilizarea programarii logice, a recursivitatii, a cautarii in grafuri, a algoritmilor de drum minim, a validarii datelor si a testarii automate.

---

# 🇬🇧 English

## Description

Road Network is a Prolog project that models a road network connecting several cities in Romania.

The application can find routes between cities, calculate route distances, determine shortest paths and estimate fuel costs.

It implements and compares two shortest-path algorithms: Dijkstra and A*.

## Features

- Road network representation using Prolog facts.
- Finding all possible routes between two cities.
- Calculating total route distance.
- Counting intermediate stops.
- Handling identical starting and destination cities.
- Validating cities and road distances.
- Shortest path calculation using Dijkstra.
- Shortest path calculation using A*.
- Geographic distance calculation using the Haversine formula.
- Comparing Dijkstra and A* results and execution times.
- Fuel consumption and cost estimation.
- Automated testing with PlUnit.

## Technologies

- Prolog
- SWI-Prolog
- PlUnit

## Project Structure

```text
Retea-Rutiera/
├── src/
│   ├── baza_date.pl
│   ├── conexiuni.pl
│   ├── trasee.pl
│   ├── dijkstra.pl
│   ├── a_star.pl
│   ├── comparare.pl
│   └── costuri.pl
├── teste/
│   ├── test_trasee.pl
│   ├── test_dijkstra.pl
│   ├── test_a_star.pl
│   ├── test_validare.pl
│   └── test_comparare.pl
├── main.pl
└── README.md
```

## Installation and Usage

1. Install SWI-Prolog.
2. Clone or download this repository.
3. Open a terminal in the project directory.
4. Start SWI-Prolog and load the main file:

```prolog
?- [main].
```

## Examples

List available cities:

```prolog
?- afiseaza_orase.
```

Find all routes:

```prolog
?- afiseaza_trasee(bucuresti, brasov).
```

Find the shortest route using Dijkstra:

```prolog
?- afiseaza_traseul_optim(bucuresti, cluj).
```

Find the shortest route using A*:

```prolog
?- afiseaza_traseul_a_star(bucuresti, cluj).
```

Compare both algorithms:

```prolog
?- compara_trasee(bucuresti, cluj).
```

Estimate fuel costs:

```prolog
?- afiseaza_cost(430, 7, 7.5).
```

Run the automated tests:

```prolog
?- ['teste/test_trasee'].
?- ['teste/test_dijkstra'].
?- ['teste/test_a_star'].
?- ['teste/test_validare'].
?- ['teste/test_comparare'].
?- run_tests.
```

## Technical Notes

- Road distances and geographic coordinates are illustrative and are not an official road database.
- A* uses straight-line geographic distance as its heuristic.
- The implementation checks the edge-cost condition required for the heuristic to remain consistent.
- Both algorithms use a sorted list as a priority queue. A heap-based priority queue would be more efficient for larger networks.

## Educational Purpose

This project demonstrates logic programming, recursion, graph search, shortest-path algorithms, data validation and automated testing.

---

## 👤 Autor / Author

**IonutD**
