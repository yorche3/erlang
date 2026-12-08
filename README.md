# Erlang

> **Lenguaje de programación Erlang/OTP** — Implementaciones de proyectos educativos en la BEAM VM.

[Erlang](https://www.erlang.org/) es un lenguaje de programación funcional, concurrente y de tipado dinámico que se ejecuta sobre la máquina virtual **BEAM** (Bogdan/Björn's Erlang Abstract Machine). Fue desarrollado por Ericsson para sistemas de telecomunicaciones con requisitos de alta disponibilidad, concurrencia masiva y tolerancia a fallos.

---

## 📂 Estructura del repositorio

```text
erlang/
├── README.md              # Este archivo
├── LICENSE                # Licencia del proyecto
├── core/
│   ├── foundations/       # Proyectos de fundamentos (Core Foundations)
│   │   ├── helloworld/    # 01_Hello_World
│   │   ├── hellouser/     # 02_Hello_User
│   │   ├── unit_test/
│   │   │   └── calculator/  # 03_Unit_Test_Calculator
│   │   └── numbers/       # 04_Numbers
│   └── algorithms/        # Algoritmos puros (Fase 1)
│       ├── naive_sort/    # 05_Naive_Sort
│       ├── data_structures_basics/    # 06_Data_Structures_Basics
│       ├── data_structures_advanced/  # 07_Data_Structures_Advanced
│       └── efficient_sort/            # 08_Efficient_Sort
```

---

## 🧠 Características del lenguaje

| Característica | Descripción |
|----------------|-------------|
| **Paradigma** | Funcional, con estado inmutable (single assignment) |
| **Concurrencia** | Modelo de actores: procesos ligeros con paso de mensajes |
| **Tipado** | Dinámico, fuerte |
| **Compilación** | `erlc` → bytecode BEAM (`.beam`) |
| **Tail Call Optimization** | ✅ **Garantizado por la BEAM VM** |
| **Testing** | EUnit (integrado en OTP) |
| **Build system** | `rebar3` (estándar) |
| **Filosofía** | "Let it crash" — supervisión y tolerancia a fallos |

---

## 🚀 Herramientas

| Herramienta | Propósito |
|-------------|-----------|
| `erlc` | Compilador de Erlang a bytecode BEAM |
| `erl` | Shell interactivo y ejecutor de la BEAM VM |
| `rebar3` | Sistema de compilación, gestión de dependencias y ejecución de tests |

```bash
# Verificar instalación
erl -version
rebar3 --version
```

---

## ▶️ Comenzar / Getting Started

```bash
# Hello, World!
cd core/foundations/helloworld && erlc hello_world.erl && erl -noshell -s hello_world main -s init stop

# Numbers Tests
cd core/foundations/numbers && rebar3 eunit

# Naive Sort Tests
cd core/algorithms/naive_sort && rebar3 eunit

# Data Structures Basics Tests
cd core/algorithms/data_structures_basics && rebar3 eunit

# Data Structures Advanced Tests
cd core/algorithms/data_structures_advanced && rebar3 eunit

# Efficient Sort Tests
cd core/algorithms/efficient_sort && rebar3 compile && rebar3 eunit
```

---

## 📋 Proyectos implementados

| # | Proyecto | Enfoques | Testing |
|---|----------|----------|---------|
| [01](core/foundations/helloworld/) | Hello World | — | — |
| [02](core/foundations/hellouser/) | Hello User | — | — |
| [03](core/foundations/unit_test/calculator/) | Calculator | 5 operaciones aritméticas | EUnit (5 tests) |
| [04](core/foundations/numbers/) | Numbers | 5 algoritmos × 2 enfoques (rec, acc) | EUnit (10 tests) |
| [05](core/algorithms/naive_sort/) | Naive Sort | Selection, Bubble e Insertion Sort | EUnit (21 tests) |
| [06](core/algorithms/data_structures_basics/) | Data Structures Basics | `Node`, lista enlazada, pila y cola sobre celdas enlazadas inmutables | EUnit (23 tests) |
| [07](core/algorithms/data_structures_advanced/) | Data Structures Advanced | `tree_node`, BST (`binary_tree`) y grafo (`graph`) con registro canónico enlazado | EUnit (24 tests) |
| [08](core/algorithms/efficient_sort/) | Efficient Sort | Quick, merge, heap y árbol rojo-negro (LLRB) sobre listas inmutables | EUnit (73 tests) |

---

## 🌐 Más información

- [Sitio oficial de Erlang](https://www.erlang.org/)
- [Repositorio principal](https://github.com/yorche3/programming_languages)
- [GitHub Pages](https://yorche3.github.io/programming_languages/)

---

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*