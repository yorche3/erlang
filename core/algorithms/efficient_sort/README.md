# Efficient Sort — Erlang

Implementación de la especificación [`08_Efficient_Sort.md`](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) en **Erlang**, con un enfoque manual y minimalista.

**ES:** Cuatro ordenaciones —quick, merge, heap y árbol rojo-negro— escritas a mano sobre listas inmutables y un max-heap plano sobre el módulo `array` de OTP. Se compila con rebar3 y se prueba con EUnit; no hay dependencias externas.

**EN:** Four sorts —quick, merge, heap and red-black tree— written by hand over immutable lists plus a flat max-heap built on OTP's `array` module. It builds with rebar3 and is tested with EUnit; there are no external dependencies.

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| `src/efficient_sort.erl` | Código fuente principal: las cuatro ordenaciones, el nodo rojo-negro propio y la superficie de prueba / Main source: the four sorts, the module's own red-black node and the test surface |
| `src/efficient_sort.app.src` | Metadatos de la aplicación OTP (`applications = [kernel, stdlib]`) / OTP application metadata |
| `test/efficient_sort_test.erl` | Suite EUnit: casos de ordenación, invariantes del heap e invariantes rojo-negro / EUnit suite: sorting cases, heap invariants and red-black invariants |
| `rebar.config` | Configuración de construcción y de pruebas (`{erl_opts, [debug_info]}`) / Build and test configuration |
| `rebar.lock` | Árbol de dependencias resuelto; está vacío porque no hay dependencias / Resolved dependency tree; empty because there are no dependencies |
| `.gitignore` | Archivos generados excluidos (`_build`, `*.beam`, `.rebar3`…) / Ignored generated files |
| `LICENSE.md` | Licencia del módulo / Module license |

**ES:** La especificación propone `src/efficient_sort.ext` y una carpeta de pruebas con un ejecutable `run_tests.ext`. En Erlang/OTP y rebar3 el layout canónico es `src/` para el código de la biblioteca y `test/` para la suite con sufijo `_test.erl`, que se ejecuta directamente con `rebar3 eunit`; no se crea un runner propio. La desviación queda registrada en _Adaptaciones idiomáticas_.

**EN:** The specification suggests `src/efficient_sort.ext` and a test folder with a `run_tests.ext` runner. In Erlang/OTP and rebar3 the canonical layout is `src/` for library code and `test/` for the suite with the `_test.erl` suffix, executed directly by `rebar3 eunit`; no custom runner is created. The deviation is recorded under _Idiomatic adaptations_.

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El módulo se creó con la plantilla de biblioteca de rebar3 (`rebar3 new lib efficient_sort`) y se aplanó en el directorio del módulo. No se usaron dependencias: sólo `kernel` y `stdlib`, que aportan `lists`, `array` y `eunit`. Como Erlang es un lenguaje funcional inmutable (variante V2 de la convención de pseudocódigo), ninguna operación escribe en la secuencia recibida: cada ordenación construye una lista nueva y comparte los valores inmutables con la entrada.

**EN:** The module was scaffolded with rebar3's library template (`rebar3 new lib efficient_sort`) and flattened into the module directory. No dependencies were added: only `kernel` and `stdlib`, which provide `lists`, `array` and `eunit`. Since Erlang is an immutable functional language (variant V2 of the pseudocode convention), no operation writes into the received sequence: each sort builds a new list and shares the immutable values with its input.

## 📄 Configuración clave / Key Configuration

**ES:** `rebar.config` sólo habilita `debug_info`, necesario para que EUnit pueda reportar línea y función de cada aserción. El manifiesto `src/efficient_sort.app.src` declara `kernel` y `stdlib` como aplicaciones requeridas y deja `modules` vacío para que rebar3 lo rellene al compilar. No hay perfiles, plugins ni overrides.

**EN:** `rebar.config` only enables `debug_info`, required for EUnit to report the line and function of each assertion. The `src/efficient_sort.app.src` manifest declares `kernel` and `stdlib` as required applications and leaves `modules` empty so rebar3 fills it in at compile time. There are no profiles, plugins or overrides.

## 🚀 Compilación y ejecución / Build & Run

```bash
rebar3 compile
rebar3 eunit
```

**Salida real / Actual output:**

```text
$ rebar3 compile
===> Verifying dependencies...
===> Analyzing applications...
===> Compiling efficient_sort
```

```text
$ rebar3 eunit
===> Verifying dependencies...
===> Analyzing applications...
===> Compiling efficient_sort
===> Performing EUnit tests...
.........................................................................
Finished in 0.227 seconds
73 tests, 0 failures
```

**ES:** Salida copiada de la última ejecución real; el acta de evidencia del sprint está en [`docs/evidence/algorithms/efficient_sort/erlang.md`](https://github.com/yorche3/programming_languages/blob/main/docs/evidence/algorithms/efficient_sort/erlang.md). No hay comando de ejecución interactiva porque el módulo es una biblioteca: se usa desde la consola de Erlang o desde la suite.

**EN:** Output copied from the last real run; the sprint evidence record is at [`docs/evidence/algorithms/efficient_sort/erlang.md`](https://github.com/yorche3/programming_languages/blob/main/docs/evidence/algorithms/efficient_sort/erlang.md). There is no interactive run command because the module is a library: it is used from the Erlang shell or from the suite.

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `quick_sort/1` | `[integer()] \| undefined` → `[integer()] \| undefined` | O(n log n) promedio, O(n²) peor / average, worst | Partición en tres grupos sobre lista nueva; pila O(n) peor; los duplicados se agrupan y cuestan O(n) / Three-group partition into a new list; worst-case O(n) stack; duplicates are grouped and cost O(n) |
| `merge_sort/1` | `[integer()] \| undefined` → `[integer()] \| undefined` | O(n log n) peor / worst | Top-down estable; nueva lista; pila O(n) en la fusión / Stable top-down; new list; O(n) stack inside the merge |
| `heap_sort/1` | `[integer()] \| undefined` → `[integer()] \| undefined` | O(n log² n) peor / worst | Max-heap plano sobre `array` de OTP: lectura/escritura O(log n); descenso O(log² n) con pila O(1) / Flat max-heap on OTP `array`: O(log n) read/write; O(log² n) descent with O(1) stack |
| `red_black_tree_sort/1` | `[integer()] \| undefined` → `[integer()] \| undefined` | O(n log d) inserción + O(n) emisión / insertion + emission | LLRB persistente con contador de duplicados; `d` claves distintas / Persistent LLRB with duplicate counter; `d` distinct keys |
| `heap_build/1` | `[integer()] \| undefined` → `[integer()] \| undefined` | O(n log² n) peor / worst | Superficie de prueba (Vía B): construcción bottom-up / Test surface (Path B): bottom-up build |
| `sift_down/3` | `([integer()] \| undefined, integer(), integer())` → `[integer()] \| undefined` | O(log² n) peor / worst | Superficie de prueba (Vía B): descenso tail-recursivo de una posición / Test surface (Path B): tail-recursive descent of one position |
| `rb_empty/0` | `()` → `rb_tree()` | O(1) | Árbol vacío (`undefined`), hoja conceptual negra / Empty tree (`undefined`), conceptual black leaf |
| `rb_insert/2` | `(rb_tree(), integer())` → `rb_tree()` | O(log d) | Inserción completa: repara y ennegrece la raíz / Complete insertion: repairs and blackens the root |
| `rb_to_sequence/1` | `rb_tree()` → `[integer()]` | O(n) | Recorrido in-order; cada clave repetida `count` veces / In-order traversal; each key repeated `count` times |
| `rb_snapshot/1` | `rb_tree()` → `rb_snapshot()` | O(d) | Vista de solo lectura para que `test/` verifique invariantes / Read-only view so `test/` can verify invariants |

### Quick sort: tres grupos sobre una lista inmutable / Quick sort: three groups over an immutable list

**ES:** La idea es elegir un elemento existente como pivote y separar el resto en menores, iguales y mayores. En Erlang no hay buffer mutable ni intercambios in-place, así que la implementación no reproduce Hoare ni Lomuto: recorre la lista tres veces con comprensiones, construye tres listas nuevas y concatena `quick_help(Less) ++ Equal ++ quick_help(Greater)`. El pivote se toma por recorrido, `lists:nth((length(List) div 2) + 1, List)`, porque una lista enlazada no ofrece acceso O(1).

**EN:** The idea is to pick an existing element as pivot and split the rest into smaller, equal and greater. Erlang has no mutable buffer or in-place swaps, so the implementation does not reproduce Hoare or Lomuto: it walks the list three times with comprehensions, builds three new lists and concatenates `quick_help(Less) ++ Equal ++ quick_help(Greater)`. The pivot is reached by traversal, `lists:nth((length(List) div 2) + 1, List)`, because a linked list offers no O(1) access.

**ES:** El invariante es que todo valor de `Less` es estrictamente menor que el pivote, todo valor de `Equal` es igual y todo valor de `Greater` es estrictamente mayor; por eso los tres tramos ya ordenados se pueden concatenar sin comparar de nuevo. El grupo `Equal` no se ordena recursivamente y conserva **todas** las apariciones. La terminación está garantizada porque `Less` y `Greater` son estrictamente más cortos que la entrada: el pivote queda fuera de ambos. El coste promedio es O(n log n) con particiones equilibradas; el peor caso es O(n²) cuando el pivote elegido deja un grupo de tamaño n−1 en cada paso. `++` copia su operando izquierdo, así que se contabiliza en cada nivel, y las dos llamadas recursivas no son de cola: la pila puede llegar a O(n).

**EN:** The invariant is that every value in `Less` is strictly smaller than the pivot, every value in `Equal` is equal and every value in `Greater` is strictly greater; therefore the three already sorted segments concatenate without new comparisons. The `Equal` group is not sorted recursively and keeps **all** occurrences. Termination is guaranteed because `Less` and `Greater` are strictly shorter than the input: the pivot is in neither. Average cost is O(n log n) with balanced partitions; the worst case is O(n²) when the chosen pivot leaves a group of size n−1 at each step. `++` copies its left operand, so it is counted at every level, and neither recursive call is in tail position: the stack can reach O(n).

**ES:** Ejemplo razonado: `quick_sort([12, 11, 13, 5, 6, 7])` toma el pivote en la posición central, `13`; quedan `Less = [12, 11, 5, 6, 7]`, `Equal = [13]`, `Greater = []`, y el resultado real es `[5, 6, 7, 11, 12, 13]`. Con `[5, 5, 5]` el pivote es `5`, `Less` y `Greater` quedan vacíos y una sola partición lineal resuelve la lista, de ahí que los duplicados no degraden el caso.

**EN:** Worked example: `quick_sort([12, 11, 13, 5, 6, 7])` picks the middle element `13` as pivot; this leaves `Less = [12, 11, 5, 6, 7]`, `Equal = [13]`, `Greater = []`, and the real result is `[5, 6, 7, 11, 12, 13]`. With `[5, 5, 5]` the pivot is `5`, `Less` and `Greater` are empty, and a single linear partition resolves the list, which is why duplicates do not degrade that case.

### Merge sort: fusión estable / Merge sort: stable merging

**ES:** Un merge top-down divide la lista a la mitad hasta tener tramos de longitud uno, que ya están ordenados, y los fusiona de dos en dos. `merge_help/1` obtiene `Half = length(List) div 2` y corta con `lists:sublist/2` y `lists:nthtail/2`; `merge/2` consume dos tramos ordenados y prefiere el elemento izquierdo en los empates (`X =< Y`), lo que hace la fusión **estable**: los valores iguales mantienen el orden relativo de la entrada.

**EN:** A top-down merge splits the list in half until the segments have length one, which are already sorted, and merges them pairwise. `merge_help/1` computes `Half = length(List) div 2` and splits with `lists:sublist/2` and `lists:nthtail/2`; `merge/2` consumes two sorted runs and prefers the left element on ties (`X =< Y`), which makes the merge **stable**: equal values keep their relative input order.

**ES:** El invariante es que en cada llamada `merge(Xs, Ys)` ambos argumentos están ordenados y el resultado contiene exactamente sus elementos, en orden. La terminación viene de que cada llamada recursiva consume una cabeza de un tramo. La recurrencia `T(n) = 2T(n/2) + O(n)` da O(n log n) en todos los casos. `merge/2` no es tail-recursiva: construye con cons y deja pendiente la llamada del otro tramo, así que la pila llega a O(n) en la fusión; como todo es inmutable, no hay escritura que ahorrar.

**EN:** The invariant is that in every call `merge(Xs, Ys)` both arguments are sorted and the result contains exactly their elements, in order. Termination follows from each recursive call consuming one head of one run. The recurrence `T(n) = 2T(n/2) + O(n)` gives O(n log n) in every case. `merge/2` is not tail-recursive: it builds with cons and leaves the other run's call pending, so the stack reaches O(n) inside the merge; since everything is immutable, there is no write to save.

**ES:** Ejemplo razonado: `merge_sort([4, 1, 3, 2])` parte en `[4, 1]` y `[3, 2]`, que se fusionan a `[1, 4]` y `[2, 3]`, y la fusión final compara `1 =< 2`, `4 =< 2` falso, `4 =< 3` falso, y produce `[1, 2, 3, 4]`. La entrada `[4, 1, 3, 2]` sigue intacta después de la llamada.

**EN:** Worked example: `merge_sort([4, 1, 3, 2])` splits into `[4, 1]` and `[3, 2]`, merged into `[1, 4]` and `[2, 3]`, and the final merge compares `1 =< 2`, then `4 =< 2` false, `4 =< 3` false, producing `[1, 2, 3, 4]`. The input `[4, 1, 3, 2]` is still intact after the call.

### Heap sort: max-heap plano y sufijo ordenado / Heap sort: flat max-heap and sorted suffix

**ES:** Un heap es una estructura que sirve por **prioridad**, no por llegada: aquí un max-heap binario plano donde la posición `i` domina a sus hijos `2i + 1` y `2i + 2`. La forma del árbol vive en los índices, no en punteros, así que no hace falta un tipo enlazado. Erlang no tiene arrays mutables, pero `array` de OTP ofrece un vector persistente con lectura y escritura O(log n): la implementación lo usa como almacén plano e intercambia valores con `swap/3`, que hace dos `array:get` y dos `array:set`.

**EN:** A heap is a structure that serves by **priority**, not by arrival: here a flat binary max-heap where position `i` dominates its children `2i + 1` and `2i + 2`. The tree's shape lives in the indices, not in pointers, so no linked type is needed. Erlang has no mutable arrays, but OTP's `array` provides a persistent vector with O(log n) reads and writes: the implementation uses it as flat storage and exchanges values with `swap/3`, which performs two `array:get` and two `array:set` calls.

**ES:** La construcción es bottom-up: `build_storage/2` recorre las raíces desde `(N div 2) - 1` hasta `0` y aplica `sift_impl/3`, que desciende por el hijo mayor mientras el padre sea menor. El invariante es que tras cada `sift_impl` el prefijo `[0, N)` es un max-heap: el nodo visitado es mayor o igual que sus dos hijos, y los subárboles hijos ya lo eran antes de empezar. La extracción intercambia la raíz con la última posición activa, reduce `N` en uno y vuelve a bajar la raíz: el sufijo `[N, tamaño)` queda con los mayores ya colocados en orden creciente, y por eso `heap_sort/1` devuelve una lista ordenada. La terminación viene de que `sift_impl/3` es tail-recursiva y sólo se recurre hacia abajo con un índice estrictamente mayor, mientras `extract_all/2` decrece `N` en cada paso.

**EN:** The build is bottom-up: `build_storage/2` walks the roots from `(N div 2) - 1` down to `0` and applies `sift_impl/3`, which descends into the larger child while the parent is smaller. The invariant is that after each `sift_impl` the prefix `[0, N)` is a max-heap: the visited node is greater than or equal to both children, and the child subtrees already were before it started. Extraction swaps the root with the last active position, decreases `N` by one and sifts the root down again: the suffix `[N, size)` keeps the largest values already placed in increasing order, which is why `heap_sort/1` returns a sorted list. Termination follows because `sift_impl/3` is tail-recursive and only recurses downwards with a strictly greater index, while `extract_all/2` decreases `N` at each step.

**ES:** El coste real no es el del array mutable de la especificación: cada intercambio cuesta O(log n), cada descenso de O(log n) intercambios cuesta O(log² n), la construcción O(n log² n) y la ordenación completa O(n log² n). La pila auxiliar se mantiene en O(1) porque el descenso es de cola. `heap_build/1` y `sift_down/3` existen como superficie de prueba de la Vía B para que la suite compruebe `padre >= hijos`, `prefijo <= sufijo` y sufijo ordenado tras construir y tras cada extracción; no son una cola de prioridad pública.

**EN:** The actual cost is not the mutable array's from the specification: each swap costs O(log n), each descent of O(log n) swaps costs O(log² n), the build O(n log² n) and the whole sort O(n log² n). The auxiliary stack stays O(1) because descent is tail-recursive. `heap_build/1` and `sift_down/3` exist as the Path B test surface so the suite can check `parent >= children`, `prefix <= suffix` and a sorted suffix after building and after each extraction; they are not a public priority queue.

**ES:** Ejemplo razonado: `heap_build([2, 1, 3])` devuelve `[3, 1, 2]` —la raíz `2` se intercambia con su hijo `3`, y el prefijo completo ya cumple `3 >= 1` y `3 >= 2`—. En `sift_down([1, 2], 1, 0)` el único descendiente activo es `1`, que ya cumple la propiedad, y la lista se devuelve sin cambios. Aplicado a `[12, 11, 13, 5, 6, 7]`, `heap_sort/1` devuelve `[5, 6, 7, 11, 12, 13]`.

**EN:** Worked example: `heap_build([2, 1, 3])` returns `[3, 1, 2]` —the root `2` is swapped with its child `3`, and the whole prefix already satisfies `3 >= 1` and `3 >= 2`—. In `sift_down([1, 2], 1, 0)` the only active descendant is `1`, which already satisfies the property, and the list comes back unchanged. Applied to `[12, 11, 13, 5, 6, 7]`, `heap_sort/1` returns `[5, 6, 7, 11, 12, 13]`.

### Árbol rojo-negro LLRB: orden, balance y duplicados / LLRB red-black tree: order, balance and duplicates

**ES:** Un árbol rojo-negro mantiene a la vez el orden de un ABB y un balance garantizado, para que la búsqueda, la inserción y el recorrido no degraden a lista. La variante elegida es **LLRB 2-3** (enlaces rojos) con un nodo propio `#rb_node{key, count, color, left, right}`: el color describe el enlace entrante, `red | black`, y `undefined` es la hoja conceptual negra. `rb_insert/2` inserta recursivamente creando nodos nuevos por el camino —el árbol es **persistente**— y aplica `repair/1`, que encadena las tres reglas locales de LLRB: rotación izquierda si hay un enlace rojo derecho, rotación derecha si hay dos enlaces rojos seguidos a la izquierda y cambio de color si ambos hijos son rojos. Después ennegrece la raíz.

**EN:** A red-black tree maintains BST ordering and guaranteed balance at the same time, so search, insertion and traversal do not degrade into a list. The chosen variant is **LLRB 2-3** (red links) with the module's own node `#rb_node{key, count, color, left, right}`: the colour describes the incoming link, `red | black`, and `undefined` is the conceptual black leaf. `rb_insert/2` inserts recursively, creating new nodes along the path —the tree is **persistent**— and applies `repair/1`, which chains the three local LLRB rules: left rotation when there is a red right link, right rotation when two red links lean left in a row, and colour flip when both children are red. It then blackens the root.

**ES:** El invariante, verificado por la suite tras cada inserción, es cuádruple: recorrido in-order ordenado con las repeticiones de `count`; orden ABB respetado con las cotas de los ancestros; raíz negra y sin par rojo-rojo; la misma altura negra en todas las ramas y ningún enlace rojo derecho. Los duplicados no crean nodos nuevos: incrementan `count`, y `rb_to_sequence/1` emite cada clave `count` veces con `lists:duplicate/2`. La terminación viene de que `insert/2` desciende un nivel en cada llamada hasta `undefined`; el coste es O(log d) por inserción con `d` claves distintas y O(n) para la emisión completa.

**EN:** The invariant, checked by the suite after every insertion, has four parts: in-order traversal sorted with `count` repetitions; BST ordering respected with ancestor bounds; black root and no red-red pair; equal black height on every branch and no right-leaning red link. Duplicates create no new nodes: they increase `count`, and `rb_to_sequence/1` emits each key `count` times with `lists:duplicate/2`. Termination follows because `insert/2` descends one level per call until `undefined`; the cost is O(log d) per insertion with `d` distinct keys and O(n) for the full emission.

**ES:** Ejemplo razonado: insertar `[3, 1, 2]` produce el snapshot real `{black, 2, 1, {black, 1, 1, nil, nil}, {black, 3, 1, nil, nil}}`: la raíz `2` es negra, los dos hijos son negros y la altura negra es la misma en ambos lados. Con `[2, 2, 1, 3, 2]` el snapshot es `{black, 2, 3, {black, 1, 1, nil, nil}, {black, 3, 1, nil, nil}}` y `red_black_tree_sort/1` devuelve `[1, 2, 2, 2, 3]`: el nodo `2` guarda `count = 3` en lugar de tres nodos distintos.

**EN:** Worked example: inserting `[3, 1, 2]` produces the real snapshot `{black, 2, 1, {black, 1, 1, nil, nil}, {black, 3, 1, nil, nil}}`: root `2` is black, both children are black and black height matches on both sides. With `[2, 2, 1, 3, 2]` the snapshot is `{black, 2, 3, {black, 1, 1, nil, nil}, {black, 3, 1, nil, nil}}` and `red_black_tree_sort/1` returns `[1, 2, 2, 2, 3]`: node `2` stores `count = 3` instead of three distinct nodes.

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Quick con pivote central y tres grupos (`Less`/`Equal`/`Greater`) | Hoare o Lomuto sobre un buffer mutable | Sin buffer mutable, la partición en tres grupos es la que la guía por familias desarrolla para listas inmutables; agrupa duplicados y evita volver a compararlos contra el pivote / With no mutable buffer, the three-group partition is the one the family guide develops for immutable lists; it groups duplicates and avoids comparing them against the pivot again |
| Heap sobre el módulo `array` de OTP | Lista indexada por recorrido o tupla copiada completa | `array` es un vector plano persistente con acceso O(log n), mucho mejor que el O(n) de recorrer una lista; conserva la forma teórica del heap / `array` is a flat persistent vector with O(log n) access, far better than the O(n) of walking a list; it keeps the heap's theoretical shape |
| LLRB persistente con nodo propio | Árbol rojo-negro convencional con puntero al padre, u Okasaki | LLRB necesita las tres reparaciones locales y ningún `parent`; construir nodos nuevos en lugar de mutarlos encaja con la inmutabilidad de Erlang / LLRB needs the three local repairs and no `parent`; building new nodes instead of mutating them fits Erlang's immutability |
| Duplicados por contador `count` en el nodo | Un nodo por aparición | Mantiene O(d) nodos en vez de O(n), y la emisión repite la clave con `lists:duplicate/2` sin recorrer más nodos / Keeps O(d) nodes instead of O(n), and emission repeats the key with `lists:duplicate/2` without walking more nodes |
| Cuatro exportaciones de dominio más la superficie de prueba | Exportar también la partición, la fusión o inspectores de campos | La especificación sólo exige `quick_sort`, `merge_sort`, `heap_sort` y `red_black_tree_sort`; los helpers de Vía B son la superficie mínima que `test/` necesita / The specification requires only `quick_sort`, `merge_sort`, `heap_sort` and `red_black_tree_sort`; the Path B helpers are the minimum surface `test/` needs |

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| Quick y heap in-place (V1); la entrada se modifica / Quick and heap in-place (V1); the input is modified | V2: cada ordenación devuelve una lista nueva y la entrada queda intacta / V2: each sort returns a new list and the input is left untouched | Erlang no permite escribir en una estructura ya construida; compartir valores inmutables es seguro y la suite verifica que la entrada no cambia / Erlang cannot write into an already built structure; sharing immutable values is safe and the suite verifies that the input is unchanged |
| Partición de Hoare o Lomuto con buffer mutable / Hoare or Lomuto partition with a mutable buffer | Partición en tres grupos sobre listas nuevas / Three-group partition over new lists | Es la adaptación que la guía por familias describe para listas inmutables: un recorrido lineal por grupo, pivote por recorrido y concatenación de tramos ya ordenados / It is the adaptation the family guide describes for immutable lists: one linear pass per group, pivot by traversal, and concatenation of already sorted segments |
| `heap_sort` con array mutable: intercambio O(1), total O(n log n), O(1) auxiliar / `heap_sort` with a mutable array: O(1) swap, O(n log n) total, O(1) auxiliary | Max-heap plano sobre `array` de OTP: intercambio O(log n) y descenso O(log² n), total O(n log² n); pila O(1) porque el descenso es de cola / Flat max-heap on OTP `array`: O(log n) swap and O(log² n) descent, O(n log² n) total; O(1) stack because descent is tail-recursive | §5.3 de la guía por familias admite un heap plano con vector persistente O(log n) siempre que se declare el coste real; no se sustituye por un heap enlazado ni por un ADT de biblioteca / §5.3 of the family guide allows a flat heap with an O(log n) persistent vector as long as the real cost is declared; it is not replaced by a linked heap or a library ADT |
| `absent` como valor canónico de ausencia / `absent` as the canonical absence value | `undefined`: `[integer()] \| undefined`, con `[]` para la secuencia presente y vacía / `undefined`: `[integer()] \| undefined`, with `[]` for the present empty sequence | `undefined` es el átomo idiomático de ausencia en Erlang y no colisiona con `[]`; no hace falta `Option`/`Maybe` porque ambos valores se distinguen dentro del mismo tipo / `undefined` is Erlang's idiomatic absence atom and does not collide with `[]`; no `Option`/`Maybe` is needed because both values are distinguishable inside the same type |
| `sift_down` requiere `0 <= root < n <= size(arr)` y una llamada pública inválida devuelve `absent` / `sift_down` requires `0 <= root < n <= size(arr)` and an invalid public call returns `absent` | `sift_down(Arr, 0, _Root)` con una lista devuelve la lista sin cambios en vez de `undefined` / `sift_down(Arr, 0, _Root)` with a list returns the list unchanged instead of `undefined` | La suite extrae sobre un heap de un elemento y llega con `N = 0`; tratar ese caso como ausencia abortaría una extracción válida. Las demás cotas inválidas (`N < 0`, `N > length(Arr)`, `Root < 0`, `Root >= N`) sí devuelven `undefined` / The suite extracts from a one-element heap and arrives with `N = 0`; treating that case as absence would abort a valid extraction. Every other invalid bound (`N < 0`, `N > length(Arr)`, `Root < 0`, `Root >= N`) does return `undefined` |
| Ubicación esperada `src/efficient_sort.ext` y runner `run_tests.ext` / Expected location `src/efficient_sort.ext` and `run_tests.ext` runner | `src/efficient_sort.erl`, `src/efficient_sort.app.src` y `test/efficient_sort_test.erl`; runner `rebar3 eunit` / `src/efficient_sort.erl`, `src/efficient_sort.app.src` and `test/efficient_sort_test.erl`; runner `rebar3 eunit` | Es el layout canónico de rebar3 y el runner que descubre todos los grupos `*_test_/0` y `*_test/0` y propaga cualquier fallo al proceso / It is rebar3's canonical layout and the runner that discovers every `*_test_/0` and `*_test/0` group and propagates any failure to the process |
| Representación oculta del nodo rojo-negro / Hidden red-black node representation | `-opaque rb_tree()` con `#rb_node{}` privado y snapshot `nil \| {Color, Key, Count, Left, Right}` / `-opaque rb_tree()` with a private `#rb_node{}` and a `nil \| {Color, Key, Count, Left, Right}` snapshot | El record no se exporta; `rb_snapshot/1` y `rb_to_sequence/1` son los inspectores de solo lectura que la especificación autoriza como Vía B, y no cuentan como desviación C6 / The record is not exported; `rb_snapshot/1` and `rb_to_sequence/1` are the read-only inspectors the specification authorises as Path B, and they do not count as a C6 deviation |

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quick_sort/1` | Entrada ausente / Absent input | `undefined` | `quick_sort(undefined) -> undefined` |
| `merge_sort/1` | Entrada ausente / Absent input | `undefined` | `merge_sort(undefined) -> undefined` |
| `heap_sort/1` | Entrada ausente / Absent input | `undefined` | `heap_sort(undefined) -> undefined` |
| `red_black_tree_sort/1` | Entrada ausente / Absent input | `undefined` | `red_black_tree_sort(undefined) -> undefined` |
| `heap_build/1` | Entrada ausente / Absent input | `undefined` | `heap_build(undefined) -> undefined` |
| `sift_down/3` | Entrada ausente o cotas inválidas / Absent input or invalid bounds | `undefined` | `sift_down(undefined, 0, 0) -> undefined`; `sift_down([1, 2], 3, 0) -> undefined` |
| `rb_insert/2`, `rb_empty/0` | No falla: `undefined` es el árbol vacío / Does not fail: `undefined` is the empty tree | No aplica / Not applicable | `rb_insert(rb_empty(), 1)` inserta en el árbol vacío / inserts into the empty tree |
| `rb_to_sequence/1`, `rb_snapshot/1` | Árbol vacío / Empty tree | `[]` y `nil` / `[]` and `nil` | `rb_to_sequence(undefined) -> []`; `rb_snapshot(undefined) -> nil` |
| Caso ausente / Absent case | `undefined` frente a `[]` / `undefined` versus `[]` | `undefined` (ausente) y `[]` (presente y vacía) / `undefined` (absent) and `[]` (present and empty) | `quick_sort(undefined) -> undefined`; `quick_sort([]) -> []` |

**ES:** `undefined` es el único indicador de ausencia y no colisiona con ningún resultado válido: `[]` es una lista ordenada presente y `[0]` o `[-1]` son listas de un elemento. No se usa `Option`/`Maybe`, excepción ni código numérico.

**EN:** `undefined` is the only absence indicator and never collides with a valid result: `[]` is a present sorted list and `[0]` or `[-1]` are one-element lists. No `Option`/`Maybe`, exception or numeric code is used.

## ✅ Cobertura de pruebas / Test coverage

**ES:** La suite en `test/efficient_sort_test.erl` ejecuta **73 pruebas** con EUnit (`rebar3 eunit`). El mapa de trazabilidad es: cuatro ordenaciones V2 → los once casos de la tabla de la especificación más el caso ausente → grupos `sorting_test_/0` y `absent_test_/0`; heap `heap_build/1` y `sift_down/3` → invariantes del heap y ausencia → grupos `heap_build_test_/0`, `heap_extraction_test_/0` y `heap_absent_test/0`; árbol LLRB `rb_empty/0`/`rb_insert/2`/`rb_to_sequence/1`/`rb_snapshot/1` → invariantes tras cada inserción → grupos `tree_invariants_test_/0`, `tree_empty_test/0` y `tree_persistence_test/0`. Todos los grupos viven en el mismo archivo y los descubre y ejecuta el mismo runner.

**EN:** The suite in `test/efficient_sort_test.erl` runs **73 tests** with EUnit (`rebar3 eunit`). The traceability map is: four V2 sorts → the eleven cases of the specification table plus the absent case → `sorting_test_/0` and `absent_test_/0` groups; heap `heap_build/1` and `sift_down/3` → heap invariants and absence → `heap_build_test_/0`, `heap_extraction_test_/0` and `heap_absent_test/0` groups; LLRB tree `rb_empty/0`/`rb_insert/2`/`rb_to_sequence/1`/`rb_snapshot/1` → invariants after every insertion → `tree_invariants_test_/0`, `tree_empty_test/0` and `tree_persistence_test/0` groups. Every group lives in the same file and the same runner discovers and executes them.

### Casos de la especificación / Specification cases

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada `[12, 11, 13, 5, 6, 7]` / Unordered sequence | Sí / Yes | `sorting_test_/0` (`unordered`), `heap_build_test_/0`, `heap_extraction_test_/0` | Los cuatro algoritmos comprueban orden, longitud, frecuencias y entrada intacta / All four algorithms check order, length, frequencies and untouched input |
| Duplicados `[4, 10, 3, 5, 1, 4]` / Duplicates | Sí / Yes | `sorting_test_/0` (`duplicates`), `heap_build_test_/0`, `heap_extraction_test_/0` | Verifica que las apariciones se conservan / Checks that occurrences are preserved |
| Todos iguales `[5, 5, 5]` / All equal | Sí / Yes | `sorting_test_/0` (`all equal`) | Quick termina en una partición lineal; el árbol agrupa por `count` / Quick ends in one linear partition; the tree groups by `count` |
| Orden ascendente `[1, 2, 3, 4, 5]` / Ascending order | Sí / Yes | `sorting_test_/0` (`ascending`) | — |
| Orden inverso `[9, 8, 7, 6, 5, 4]` / Reverse order | Sí / Yes | `sorting_test_/0` (`reverse`), `heap_build_test_/0`, `heap_extraction_test_/0`, `tree_invariants_test_/0` | El árbol se prueba también con la inserción inversa / The tree is also exercised with reverse insertion |
| Tamaño impar y par `[3, 1, 2]` y `[4, 2, 1, 3]` / Odd and even size | Sí / Yes | `sorting_test_/0` (`odd size`, `even size`), `heap_extraction_test_/0` | El heap cubre el hijo sólo izquierdo en ambos tamaños / The heap covers the left-only child at both sizes |
| Negativos `[0, -5, 7, -2, 3]` / Negatives | Sí / Yes | `sorting_test_/0` (`negatives`) | — |
| Dos elementos `[2, 1]`, `[1, 2]`, `[1, 1]` / Two elements | Sí / Yes | `sorting_test_/0` (`two elements`), `heap_build_test_/0` (`two elements`) | Cubre el par desordenado, ordenado e igual / Covers the unordered, ordered and equal pair |
| Negativos repetidos `[-1, 0, -1]` / Repeated negatives | Sí / Yes | `sorting_test_/0` (`repeated negatives`) | — |
| Un elemento y vacía `[1]`, `[]` / Singleton and empty | Sí / Yes | `sorting_test_/0` (`single element`, `empty`), `heap_build_test_/0` (`single element`, `empty`), `tree_empty_test/0` | `[]` es presente y vacía, no ausente / `[]` is present and empty, not absent |
| Entrada ausente `undefined` / Absent input | Sí / Yes | `absent_test_/0`, `heap_absent_test/0` | Las cuatro ordenaciones y `heap_build/1`/`sift_down/3` devuelven `undefined` / All four sorts and `heap_build/1`/`sift_down/3` return `undefined` |

### Grupos por unidad y variante / Groups by unit and variant

| Unidad / Unit | Grupo lógico / Logical group | Casos / Cases | Archivo → runner / File → runner |
|---|---|---|---|
| Quick, merge, heap y árbol (contrato de ordenación, V2) / Quick, merge, heap and tree (sorting contract, V2) | `sorting_test_/0` | 4 algoritmos × 10 entradas = 40 pruebas / 40 tests | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| Contrato de ausencia de las cuatro ordenaciones / Absence contract of the four sorts | `absent_test_/0` | 4 pruebas / 4 tests | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| `heap_build/1` (construcción bottom-up) / `heap_build/1` (bottom-up build) | `heap_build_test_/0` | 9 entradas / 9 inputs | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| `sift_down/3` (un paso de extracción) / `sift_down/3` (one extraction step) | `heap_extraction_test_/0` | 9 entradas, extracción completa / 9 inputs, full extraction | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| Ausencia del heap / Heap absence | `heap_absent_test/0` | 1 prueba / 1 test | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| Invariantes rojo-negro tras cada inserción / Red-black invariants after each insertion | `tree_invariants_test_/0` | 8 entradas / 8 inputs | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| Árbol vacío / Empty tree | `tree_empty_test/0` | 1 prueba / 1 test | `test/efficient_sort_test.erl` → `rebar3 eunit` |
| Persistencia del árbol / Tree persistence | `tree_persistence_test/0` | 1 prueba / 1 test | `test/efficient_sort_test.erl` → `rebar3 eunit` |

**ES:** Cada caso crea su propio estado dentro de su función de prueba, así que no hay estado compartido entre grupos. Las aserciones de invariantes viven en `test/`: `is_max_heap/2`, `insert_checked/3` y los helpers de orden, color y altura negra leen los valores devueltos por `sift_down/3` y `rb_snapshot/1`; `src/` no contiene ningún `is_valid()` opaco.

**EN:** Every case creates its own state inside its test function, so no state is shared between groups. Invariant assertions live in `test/`: `is_max_heap/2`, `insert_checked/3` and the order, colour and black-height helpers read the values returned by `sift_down/3` and `rb_snapshot/1`; `src/` contains no opaque `is_valid()`.

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| `heap_sort/1` cuesta O(n log² n) en vez de O(n log n) / `heap_sort/1` costs O(n log² n) instead of O(n log n) | Llamadores con listas muy grandes pagan un factor logarítmico adicional / Callers with very large lists pay one extra logarithmic factor | Es el coste del vector persistente que la guía por familias admite; un array mutable de otro lenguaje sí alcanza O(n log n) / It is the cost of the persistent vector the family guide allows; a mutable array in another language does reach O(n log n) |
| Quick y merge no son tail-recursivos en sus llamadas principales / Quick and merge are not tail-recursive in their main calls | Pila O(n) en el peor caso de quick y dentro de cada fusión de merge / O(n) stack in quick's worst case and inside each merge | Se documenta el coste real; una pila explícita de tareas lo acotaría, pero no forma parte del contrato de este módulo / The real cost is documented; an explicit task stack would bound it, but it is not part of this module's contract |
| `rb_to_sequence/1` no es completamente tail-recursiva / `rb_to_sequence/1` is not fully tail-recursive | Pila O(log d) por el recorrido in-order / O(log d) stack for the in-order traversal | La emisión total sigue siendo O(n) en tiempo, que es la cota del contrato / The full emission is still O(n) in time, which is the contract's bound |
| `heap_build/1`, `sift_down/3` y los `rb_*` son superficie de prueba, no API de dominio / `heap_build/1`, `sift_down/3` and the `rb_*` functions are a test surface, not a domain API | No existe búsqueda, borrado, cola de prioridad ni ordenación por lotes sobre el árbol / There is no search, deletion, priority queue or batched tree sorting | La especificación sólo exige las cuatro ordenaciones; ampliar la API sería otro contrato / The specification requires only the four sorts; extending the API would be another contract |
| `sift_down/3` tolera `N = 0` / `sift_down/3` tolerates `N = 0` | Una llamada trivial de la superficie de prueba no devuelve `undefined` / A trivial test-surface call does not return `undefined` | Está declarado en _Adaptaciones idiomáticas_; las demás cotas inválidas sí devuelven `undefined` / It is declared under _Idiomatic adaptations_; every other invalid bound does return `undefined` |

## 📝 Notas de implementación / Implementation Notes

### 🔁 Recursión y TCO / Recursion and TCO

**ES:** Erlang garantiza optimización de llamada de cola, y la implementación la aprovecha donde el coste importa: `sift_impl/3` y `extract_all/2` son de cola, de modo que el descenso del heap usa pila O(1) y la extracción completa también. `merge/2`, `merge_help/1`, `quick_help/1` e `insert/2` **no** son de cola: construyen el resultado con cons o dejan pendiente la segunda llamada, y por eso su pila se declara arriba (O(n) en merge y en el peor caso de quick, O(log d) en el árbol). Añadir un acumulador aquí no reduciría el coste total, porque el trabajo pendiente sigue siendo el mismo.

**EN:** Erlang guarantees tail-call optimisation, and the implementation uses it where cost matters: `sift_impl/3` and `extract_all/2` are tail-recursive, so heap descent uses an O(1) stack and so does the full extraction. `merge/2`, `merge_help/1`, `quick_help/1` and `insert/2` are **not** tail-recursive: they build the result with cons or leave the second call pending, which is why their stack is declared above (O(n) in merge and in quick's worst case, O(log d) in the tree). Adding an accumulator here would not reduce total cost, because the pending work stays the same.

### 🧱 Inmutabilidad, propiedad y copias / Immutability, ownership and copies

**ES:** Ninguna función escribe en su argumento: `quick_sort/1`, `merge_sort/1`, `heap_sort/1` y `red_black_tree_sort/1` construyen estructuras nuevas y comparten los enteros y los subárboles que no cambian. `array:from_list/1` y `array:to_list/1` copian la secuencia al entrar y al salir del heap, y ese coste está incluido en las cotas declaradas. El árbol es persistente: tras `rb_insert/2` la versión anterior sigue siendo válida y utilizable, algo que `tree_persistence_test/0` comprueba.

**EN:** No function writes into its argument: `quick_sort/1`, `merge_sort/1`, `heap_sort/1` and `red_black_tree_sort/1` build new structures and share the integers and subtrees that do not change. `array:from_list/1` and `array:to_list/1` copy the sequence on the way in and out of the heap, and that cost is included in the declared bounds. The tree is persistent: after `rb_insert/2` the previous version is still valid and usable, which `tree_persistence_test/0` checks.

### 🧪 Superficie de prueba y organización de la suite / Test surface and suite organisation

**ES:** `heap_build/1`, `sift_down/3`, `rb_empty/0`, `rb_insert/2`, `rb_to_sequence/1` y `rb_snapshot/1` son la superficie mínima de la Vía B que la especificación autoriza para que `test/` verifique invariantes internas; no amplían el contrato de dominio ni exponen el record `#rb_node{}`, que queda opaco. `lists:sort/1` aparece únicamente en `test/`, como oráculo para comparar frecuencias; `src/` no delega ninguna ordenación en la biblioteca.

**EN:** `heap_build/1`, `sift_down/3`, `rb_empty/0`, `rb_insert/2`, `rb_to_sequence/1` and `rb_snapshot/1` are the minimum Path B surface the specification authorises so `test/` can verify internal invariants; they do not extend the domain contract and they do not expose the `#rb_node{}` record, which stays opaque. `lists:sort/1` appears only in `test/`, as an oracle for comparing frequencies; `src/` never delegates any sort to the standard library.

### 🌐 Otras implementaciones / Other implementations

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el [repositorio principal](https://github.com/yorche3/programming_languages) para ver todas las versiones.

**EN:** This project is also implemented in other languages. Explore the [main repository](https://github.com/yorche3/programming_languages) to see all the versions.

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado cuando el módulo pertenece a Core. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example for Core modules.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_ (o `Omitido` con razón). / **EN:** Every specification case has its row in _Test coverage_ (or `Omitted` with a reason).
- [x] **ES:** Cada desviación del pseudocódigo, representación (incluyendo `Option`/`Maybe` por restricción para `absent`) o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation (including `Option`/`Maybe` by restriction for `absent`), or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y coste real/mutabilidad está en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and actual cost/mutability is in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) |
| Guía por familias / Family guide | [`08_Efficient_Sort.md`](https://yorche3.github.io/programming_languages/implementations/08_Efficient_Sort/) |
| Acta de evidencia / Evidence record | [`docs/evidence/algorithms/efficient_sort/erlang.md`](https://github.com/yorche3/programming_languages/blob/main/docs/evidence/algorithms/efficient_sort/erlang.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`../data_structures_basics/README.md`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`../../foundations/numbers/README.md`](../../foundations/numbers/README.md) |
| Guía de inicialización / Initialisation guide | [`core/00_Project_Initialization_Guide.md`](https://yorche3.github.io/programming_languages/core/00_Project_Initialization_Guide/) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](https://yorche3.github.io/programming_languages/AGENT_Template/) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](https://yorche3.github.io/programming_languages/WORKFLOW/) |
| Plantilla del README / README template | [`README_Template.md`](https://yorche3.github.io/programming_languages/README_Template/) |
| Documentación oficial del lenguaje / Language official docs | [Erlang/OTP Documentation](https://www.erlang.org/doc/) · [Rebar3 Documentation](https://rebar3.org/docs/) |

---

*[← Volver al Roadmap](https://yorche3.github.io/programming_languages/ROADMAP/)*

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*
