# Erlang Core

> **Proyectos centrales de Erlang** — Implementaciones organizadas por nivel de dificultad.

Este directorio agrupa los proyectos implementados en **Erlang/OTP**, organizados según el temario del [repositorio principal](https://github.com/yorche3/programming_languages).

---

## 📂 Estructura

```text
erlang/core/
├── README.md              # Este archivo
├── foundations/           # Proyectos de fundamentos
│   ├── helloworld/        # 01_Hello_World
│   ├── hellouser/         # 02_Hello_User
│   ├── unit_test/
│   │   └── calculator/    # 03_Unit_Test_Calculator
│   └── numbers/           # 04_Numbers
└── algorithms/            # Algoritmos puros (Fase 1)
    ├── naive_sort/        # 05_Naive_Sort
    ├── data_structures_basics/    # 06_Data_Structures_Basics
    ├── data_structures_advanced/  # 07_Data_Structures_Advanced
    └── efficient_sort/            # 08_Efficient_Sort
```

---

## 📋 Proyectos

| # | Proyecto | Descripción | Herramientas |
|---|----------|-------------|--------------|
| [01](foundations/helloworld/) | Hello World | Imprimir un saludo en consola | `erlc`, `erl` |
| [02](foundations/hellouser/) | Hello User | Leer nombre y saludar personalizadamente | `erlc`, `erl` |
| [03](foundations/unit_test/calculator/) | Calculator | 5 operaciones con pruebas unitarias | `rebar3`, EUnit |
| [04](foundations/numbers/) | Numbers | Algoritmos matemáticos (rec y acc) | `rebar3`, EUnit |
| [05](algorithms/naive_sort/) | Naive Sort | Selection, Bubble e Insertion Sort ($O(n^2)$) | `rebar3`, EUnit |
| [06](algorithms/data_structures_basics/) | Data Structures Basics | `Node`, lista enlazada, pila y cola sobre celdas enlazadas inmutables | `rebar3`, EUnit |
| [07](algorithms/data_structures_advanced/) | Data Structures Advanced | `tree_node`, árbol binario de búsqueda (BST) y grafo dirigido con registro enlazado canónico | `rebar3`, EUnit |
| [08](algorithms/efficient_sort/) | Efficient Sort | Quick, merge, heap y árbol rojo-negro (LLRB) sobre listas inmutables; max-heap sobre `array` de OTP | `rebar3`, EUnit |

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|-------------|-----|
| **`erlc`** | Compilación de archivos `.erl` a `.beam` |
| **`erl`** | Ejecución en la BEAM VM |
| **`rebar3`** | Sistema de compilación para proyectos con tests |
| **EUnit** | Framework de testing integrado en OTP |

---

## 🌐 Enlaces

- [Fundamentos →](foundations/)
- [Algoritmos puros →](algorithms/)
- [Repositorio principal](https://github.com/yorche3/programming_languages)
- [GitHub Pages](https://yorche3.github.io/programming_languages/)

---

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
