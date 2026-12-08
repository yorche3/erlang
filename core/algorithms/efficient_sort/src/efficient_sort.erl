%%%-------------------------------------------------------------------
%%% @doc Modulo 08: ordenacion eficiente (quick, merge, heap y arbol
%%% rojo-negro) en Erlang.
%%%
%%% Contrato: las cuatro ordenaciones reciben `[integer()] | undefined` y
%%% devuelven una lista nueva; `undefined` es la secuencia ausente y `[]` la
%%% presente y vacia, de modo que se distinguen. Erlang no muta, asi que solo
%%% se verifica contenido.
%%%
%%% Superficie de prueba (Via B, no es API de dominio): `heap_build/1` y
%%% `sift_down/3` inspeccionan el heap plano, y `rb_empty/0`, `rb_insert/2`,
%%% `rb_to_sequence/1` y `rb_snapshot/1` el arbol LLRB.
%%%
%%% Coste del heap: el almacenamiento plano es el modulo `array` de OTP, con
%%% lecturas y escrituras O(log n), asi que un intercambio cuesta O(log n), un
%%% descenso O(log^2 n) y construir o extraer todo O(n log^2 n). Es el coste
%%% real de la adaptacion persistente; no se le atribuyen las cotas del array
%%% mutable de la especificacion.
%%% @end
%%%-------------------------------------------------------------------
-module(efficient_sort).

-export([
    quick_sort/1,
    merge_sort/1,
    heap_sort/1,
    red_black_tree_sort/1,
    heap_build/1,
    sift_down/3,
    rb_empty/0,
    rb_insert/2,
    rb_to_sequence/1,
    rb_snapshot/1
]).

-export_type([rb_tree/0, rb_snapshot/0]).

-record(rb_node, {
    key :: integer(),
    count :: pos_integer(),
    color :: red | black,
    left :: rb_tree(),
    right :: rb_tree()
}).

-opaque rb_tree() :: #rb_node{} | undefined.
-type rb_snapshot() ::
    nil | {red | black, integer(), pos_integer(), rb_snapshot(), rb_snapshot()}.

%% ------------------------------------------------------------------
%% Quick sort: pivote central y particion en tres grupos.
%% ------------------------------------------------------------------

-spec quick_sort([integer()] | undefined) -> [integer()] | undefined.
quick_sort(undefined) ->
    undefined;
quick_sort(List) ->
    quick_help(List).

%% Los iguales al pivote se agrupan, asi que una lista con muchas claves
%% repetidas cuesta O(n) y no se vuelve a comparar contra el pivote.
quick_help([]) ->
    [];
quick_help([Only]) ->
    [Only];
quick_help(List) ->
    Pivot = lists:nth((length(List) div 2) + 1, List),
    Less = [X || X <- List, X < Pivot],
    Equal = [X || X <- List, X =:= Pivot],
    Greater = [X || X <- List, X > Pivot],
    quick_help(Less) ++ Equal ++ quick_help(Greater).

%% ------------------------------------------------------------------
%% Merge sort estable: el tramo izquierdo gana los empates.
%% ------------------------------------------------------------------

merge([], Ys) ->
    Ys;
merge(Xs, []) ->
    Xs;
merge([X | Xs], [Y | Ys]) when X =< Y ->
    [X | merge(Xs, [Y | Ys])];
merge([X | Xs], [Y | Ys]) ->
    [Y | merge([X | Xs], Ys)].

-spec merge_sort([integer()] | undefined) -> [integer()] | undefined.
merge_sort(undefined) ->
    undefined;
merge_sort(List) ->
    merge_help(List).

merge_help([]) ->
    [];
merge_help([X]) ->
    [X];
merge_help(List) ->
    Half = length(List) div 2,
    Left = lists:sublist(List, Half),
    Right = lists:nthtail(Half, List),
    merge(merge_help(Left), merge_help(Right)).

%% ------------------------------------------------------------------
%% Heap plano sobre `array` (lecturas y escrituras O(log n)).
%% ------------------------------------------------------------------

swap(Storage, I, I) ->
    Storage;
swap(Storage, I, J) ->
    array:set(J, array:get(I, Storage), array:set(I, array:get(J, Storage), Storage)).

%% Indice del hijo mayor entre Root y sus dos hijos dentro de [0, N).
largest_of(Storage, N, Root) ->
    Left = (2 * Root) + 1,
    Right = Left + 1,
    Acc =
        case Left < N andalso array:get(Left, Storage) > array:get(Root, Storage) of
            true -> Left;
            false -> Root
        end,
    case Right < N andalso array:get(Right, Storage) > array:get(Acc, Storage) of
        true -> Right;
        false -> Acc
    end.

sift_impl(Storage, N, Root) ->
    Largest = largest_of(Storage, N, Root),
    case Largest =:= Root of
        true -> Storage;
        false -> sift_impl(swap(Storage, Root, Largest), N, Largest)
    end.

%% @doc Restaura la propiedad de max-heap en las N primeras posiciones desde
%% Root y devuelve una lista nueva. Devuelve `undefined` sin tocar la secuencia
%% si la entrada es ausencia o si las cotas son invalidas (`N < 0`,
%% `N > length(Arr)`, `Root < 0` o `Root >= N`).
%%
%% Con `N = 0` no hay heap activo y se devuelve la lista sin cambios: la suite
%% extrae sobre un heap de un elemento y llega aqui con `N = 0`, asi que se
%% tolera esa llamada trivial (C2 del README) en vez de tratarla como invalida.
-spec sift_down([integer()] | undefined, integer(), integer()) ->
    [integer()] | undefined.
sift_down(undefined, _N, _Root) ->
    undefined;
sift_down(Arr, 0, _Root) when is_list(Arr) ->
    Arr;
sift_down(Arr, N, Root) when
    is_list(Arr), N > 0, N =< length(Arr), Root >= 0, Root < N
->
    array:to_list(sift_impl(array:from_list(Arr), N, Root));
sift_down(_Arr, _N, _Root) ->
    undefined.

%% @doc Construye un max-heap bottom-up, de `div(N, 2) - 1` hasta 0. Una
%% secuencia de longitud menor o igual a 1 ya es un heap valido.
-spec heap_build([integer()] | undefined) -> [integer()] | undefined.
heap_build(undefined) ->
    undefined;
heap_build([]) ->
    [];
heap_build([Only]) ->
    [Only];
heap_build(Arr) ->
    N = length(Arr),
    array:to_list(build_storage(array:from_list(Arr), N)).

build_storage(Storage, N) ->
    lists:foldl(
        fun(Root, Acc) -> sift_impl(Acc, N, Root) end,
        Storage,
        lists:seq((N div 2) - 1, 0, -1)
    ).

extract_all(Storage, N) when N =< 1 ->
    Storage;
extract_all(Storage, N) ->
    Last = N - 1,
    Swapped = swap(Storage, 0, Last),
    extract_all(sift_impl(Swapped, Last, 0), Last).

-spec heap_sort([integer()] | undefined) -> [integer()] | undefined.
heap_sort(undefined) ->
    undefined;
heap_sort(List) ->
    N = length(List),
    case N =< 1 of
        true ->
            List;
        false ->
            Built = build_storage(array:from_list(List), N),
            array:to_list(extract_all(Built, N))
    end.

%% ------------------------------------------------------------------
%% Arbol rojo-negro LLRB 2-3: el color describe el enlace entrante. Las
%% reparaciones construyen nodos nuevos, asi que el arbol es persistente.
%% ------------------------------------------------------------------

-spec rb_empty() -> rb_tree().
rb_empty() ->
    undefined.

%% @doc Insercion completa: repara el arbol por el camino recorrido y pinta la
%% raiz de negro. Un duplicado solo incrementa el contador del nodo.
-spec rb_insert(rb_tree(), integer()) -> rb_tree().
rb_insert(Tree, Value) ->
    blacken(insert(Value, Tree)).

insert(Value, undefined) ->
    #rb_node{
        key = Value,
        count = 1,
        color = red,
        left = undefined,
        right = undefined
    };
insert(Value, #rb_node{key = Key, count = Count, left = Left, right = Right} = Node) ->
    Grown =
        if
            Value < Key ->
                Node#rb_node{left = insert(Value, Left)};
            Value > Key ->
                Node#rb_node{right = insert(Value, Right)};
            true ->
                Node#rb_node{count = Count + 1}
        end,
    repair(Grown).

%% Las tres reglas se aplican en orden, porque una rotacion puede exponer la
%% siguiente; cada una inspecciona el nodo que devolvio la anterior.
repair(Node) ->
    flip_if_needed(rotate_right_if_needed(rotate_left_if_needed(Node))).

is_red(undefined) ->
    false;
is_red(#rb_node{color = red}) ->
    true;
is_red(#rb_node{color = black}) ->
    false.

opposite(red) ->
    black;
opposite(black) ->
    red.

blacken(#rb_node{} = Node) ->
    Node#rb_node{color = black}.

left_of(#rb_node{left = Left}) ->
    Left.

rotate_left_if_needed(#rb_node{left = Left, right = Right} = Node) ->
    case is_red(Right) andalso not is_red(Left) of
        true -> rotate_left(Node);
        false -> Node
    end.

rotate_right_if_needed(#rb_node{left = #rb_node{} = Left} = Node) ->
    case is_red(Left) andalso is_red(left_of(Left)) of
        true -> rotate_right(Node);
        false -> Node
    end;
rotate_right_if_needed(Node) ->
    Node.

flip_if_needed(#rb_node{left = #rb_node{} = Left, right = #rb_node{} = Right} = Node) ->
    case is_red(Left) andalso is_red(Right) of
        true -> flip_colors(Node);
        false -> Node
    end;
flip_if_needed(Node) ->
    Node.

%% llrb_rotate_left: child = node.right; node.right = child.left;
%% child.left = node; child.color = node.color; node.color = red.
rotate_left(
    #rb_node{
        color = Color,
        key = Key,
        count = Count,
        left = Left,
        right = Child
    }
) ->
    #rb_node{
        key = ChildKey,
        count = ChildCount,
        left = ChildLeft,
        right = ChildRight
    } = Child,
    #rb_node{
        key = ChildKey,
        count = ChildCount,
        color = Color,
        left = #rb_node{
            key = Key,
            count = Count,
            color = red,
            left = Left,
            right = ChildLeft
        },
        right = ChildRight
    }.

%% llrb_rotate_right: espejo de la rotacion izquierda.
rotate_right(
    #rb_node{
        color = Color,
        key = Key,
        count = Count,
        left = Child,
        right = Right
    }
) ->
    #rb_node{
        key = ChildKey,
        count = ChildCount,
        left = ChildLeft,
        right = ChildRight
    } = Child,
    #rb_node{
        key = ChildKey,
        count = ChildCount,
        color = Color,
        left = ChildLeft,
        right = #rb_node{
            key = Key,
            count = Count,
            color = red,
            left = ChildRight,
            right = Right
        }
    }.

%% llrb_flip_colors: el nodo y sus dos hijos alternan color.
flip_colors(
    #rb_node{
        color = Color,
        key = Key,
        count = Count,
        left = Left,
        right = Right
    }
) ->
    #rb_node{
        key = Key,
        count = Count,
        color = opposite(Color),
        left = recolor(Left),
        right = recolor(Right)
    }.

recolor(#rb_node{color = Color} = Node) ->
    Node#rb_node{color = opposite(Color)}.

%% @doc Emite las claves en orden, cada una repetida `count` veces; O(n).
-spec rb_to_sequence(rb_tree()) -> [integer()].
rb_to_sequence(Tree) ->
    emit(Tree, []).

emit(undefined, Acc) ->
    Acc;
emit(#rb_node{key = Key, count = Count, left = Left, right = Right}, Acc) ->
    emit(Left, lists:duplicate(Count, Key) ++ emit(Right, Acc)).

%% @doc Vista de solo lectura de la raiz y sus descendientes.
-spec rb_snapshot(rb_tree()) -> rb_snapshot().
rb_snapshot(undefined) ->
    nil;
rb_snapshot(#rb_node{color = Color, key = Key, count = Count, left = Left, right = Right}) ->
    {Color, Key, Count, rb_snapshot(Left), rb_snapshot(Right)}.

-spec red_black_tree_sort([integer()] | undefined) -> [integer()] | undefined.
red_black_tree_sort(undefined) ->
    undefined;
red_black_tree_sort(List) ->
    Tree = lists:foldl(fun(Value, Acc) -> rb_insert(Acc, Value) end, rb_empty(), List),
    rb_to_sequence(Tree).
