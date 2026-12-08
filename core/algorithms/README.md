# Erlang Algorithms Pure

> **Proyectos de algoritmos puros de Erlang** — Fase 1 del [repositorio principal](https://github.com/yorche3/programming_languages).

Este directorio agrupa las implementaciones de **Erlang/OTP** de la Fase 1 — Algoritmos Puros. Los módulos trabajan sobre listas (`list()`), que en Erlang son inmutables: ningún algoritmo ordena *in-place*.

---

## 📂 Estructura

```text
erlang/core/algorithms/
├── README.md                         # Este archivo
├── naive_sort/                       # 05_Naive_Sort
│   ├── rebar.config
│   ├── src/
│   │   ├── naive_sort.erl
│   │   └── naive_sort.app.src
│   ├── test/
│   │   └── naive_sort_test.erl
│   └── README.md
├── data_structures_basics/           # 06_Data_Structures_Basics
│   ├── rebar.config
│   ├── src/
│   │   ├── data_structures_basics.erl
│   │   └── data_structures_basics.app.src
│   ├── test/
│   │   └── data_structures_basics_test.erl
│   └── README.md
├── data_structures_advanced/         # 07_Data_Structures_Advanced
│   ├── rebar.config
│   ├── src/
│   │   ├── data_structures_advanced.erl
│   │   └── data_structures_advanced.app.src
│   ├── test/
│   │   └── data_structures_advanced_test.erl
│   └── README.md
└── efficient_sort/                   # 08_Efficient_Sort
    ├── rebar.config
    ├── src/
    │   ├── efficient_sort.erl
    │   └── efficient_sort.app.src
    ├── test/
    │   └── efficient_sort_test.erl
    └── README.md
```

---

## 📋 Proyectos

| # | Proyecto | Descripción | Herramientas | Tests |
|---|----------|-------------|--------------|:-----:|
| [05](naive_sort/) | Naive Sort | Selection, Bubble e Insertion Sort ($O(n^2)$) | `rebar3`, EUnit | 21 |
| [06](data_structures_basics/) | Data Structures Basics | `Node`, lista enlazada, pila y cola sobre celdas enlazadas inmutables | `rebar3`, EUnit | 23 |
| [07](data_structures_advanced/) | Data Structures Advanced | `tree_node`, árbol binario de búsqueda (BST) y grafo dirigido con registro enlazado canónico | `rebar3`, EUnit | 24 |
| [08](efficient_sort/) | Efficient Sort | Quick, merge, heap y árbol rojo-negro (LLRB) sobre listas inmutables; max-heap plano sobre `array` de OTP | `rebar3`, EUnit | 73 |

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|-------------|-----|
| **`rebar3`** | Sistema de compilación y ejecución de tests |
| **EUnit** | Framework de testing integrado en OTP |
| **`erl`** | Ejecución en la BEAM VM |

---

## 🧭 Patrón común

| Característica | Descripción |
|---------------|-------------|
| **Estructura** | `src/` para el código, `test/` para las pruebas (`rebar3 new lib`) |
| **Módulo** | Un `.erl` por proyecto, con `-export/1` restringido a las funciones del contrato |
| **Tests** | `*_test.erl` con `-include_lib("eunit/include/eunit.hrl")` |
| **Generadores** | Funciones `*_test_()` que devuelven listas de tests con nombre |
| **Recursión** | Sustituye a los bucles; la BEAM garantiza TCO |
| **Inmutabilidad** | Ninguna función muta la lista recibida: devuelven una lista nueva |
| **Indicador de fallo** | En `naive_sort` no aplica: `list()` no admite entradas nulas. En `data_structures_basics` es `-1` en las operaciones que devuelven un entero y el átomo `empty` en la tupla cuando no hay estructura que devolver. En `efficient_sort` es `undefined` (ausente) frente a `[]` (presente y vacía) en las cuatro ordenaciones y en la superficie de prueba del heap / `undefined` (absent) versus `[]` (present and empty) in the four sorts and the heap test surface |

---

## 🚀 Compilación rápida

```bash
# Naive Sort Tests
cd naive_sort
rebar3 compile && rebar3 eunit

# Data Structures Basics Tests
cd ../data_structures_basics
rebar3 compile && rebar3 eunit

# Data Structures Advanced Tests
cd ../data_structures_advanced
rebar3 compile && rebar3 eunit

# Efficient Sort Tests
cd ../efficient_sort
rebar3 compile && rebar3 eunit
```

---

### 🌐 Otras implementaciones / Other implementations

Este proyecto también está implementado en otros lenguajes. Explora el [repositorio principal](https://github.com/yorche3/programming_languages) para ver todas las versiones.

---

## ▶️ Siguiente / Next

👉 Continúa con los módulos pendientes de esta fase en el [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).
👉 Continue with the pending modules of this phase in the [Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/).

---

*[← Volver a Erlang Core](../README.md)*

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
