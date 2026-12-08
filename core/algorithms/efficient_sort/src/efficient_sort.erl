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

-spec quick_sort([integer()] | undefined) -> [integer()] | undefined.
quick_sort(_Arr) ->
    undefined.

-spec merge_sort([integer()] | undefined) -> [integer()] | undefined.
merge_sort(_Arr) ->
    undefined.

-spec heap_sort([integer()] | undefined) -> [integer()] | undefined.
heap_sort(_Arr) ->
    undefined.

-spec red_black_tree_sort([integer()] | undefined) -> [integer()] | undefined.
red_black_tree_sort(_Arr) ->
    undefined.

%% Test surface: sift_down requires 0 =< Root < N =< length(Arr).
-spec heap_build([integer()] | undefined) -> [integer()] | undefined.
heap_build(_Arr) ->
    undefined.

-spec sift_down([integer()] | undefined, integer(), integer()) ->
    [integer()] | undefined.
sift_down(_Arr, _N, _Root) ->
    undefined.

-spec rb_empty() -> rb_tree().
rb_empty() ->
    undefined.

-spec rb_insert(rb_tree(), integer()) -> rb_tree().
rb_insert(_Tree, _Value) ->
    undefined.

-spec rb_to_sequence(rb_tree()) -> [integer()].
rb_to_sequence(_Tree) ->
    undefined.

-spec rb_snapshot(rb_tree()) -> rb_snapshot().
rb_snapshot(_Tree) ->
    undefined.
