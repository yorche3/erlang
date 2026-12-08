-module(efficient_sort_test).

-include_lib("eunit/include/eunit.hrl").

-define(SORTS, [
    {quick_sort, fun efficient_sort:quick_sort/1},
    {merge_sort, fun efficient_sort:merge_sort/1},
    {heap_sort, fun efficient_sort:heap_sort/1},
    {red_black_tree_sort, fun efficient_sort:red_black_tree_sort/1}
]).

sort_cases() ->
    [
        {"unordered sequence", [{[12, 11, 13, 5, 6, 7], [5, 6, 7, 11, 12, 13]}]},
        {"sequence with duplicates", [{[4, 10, 3, 5, 1, 4], [1, 3, 4, 4, 5, 10]}]},
        {"all equal", [{[5, 5, 5], [5, 5, 5]}]},
        {"ascending", [{[1, 2, 3, 4, 5], [1, 2, 3, 4, 5]}]},
        {"reverse-ordered sequence", [{[9, 8, 7, 6, 5, 4], [4, 5, 6, 7, 8, 9]}]},
        {"odd and even sized sequences", [
            {[3, 1, 2], [1, 2, 3]},
            {[4, 2, 1, 3], [1, 2, 3, 4]}
        ]},
        {"sequence with negatives", [{[0, -5, 7, -2, 3], [-5, -2, 0, 3, 7]}]},
        {"two elements", [
            {[2, 1], [1, 2]},
            {[1, 2], [1, 2]},
            {[1, 1], [1, 1]}
        ]},
        {"repeated negatives", [{[-1, 0, -1], [-1, -1, 0]}]},
        {"single element and empty", [{[1], [1]}, {[], []}]}
    ].

sorting_test_() ->
    [
        {lists:flatten(io_lib:format("~s: ~s", [Algo, Case])), fun() ->
            run_sort_case(Algo, Fun, Case, Pairs)
        end}
     || {Algo, Fun} <- ?SORTS, {Case, Pairs} <- sort_cases()
    ].

run_sort_case(Algo, Fun, Case, Pairs) ->
    lists:foreach(
        fun({StandardInput, StandardOutput}) ->
            Input = StandardInput,
            Actual = Fun(Input),
            ?assertEqual(
                StandardOutput,
                Actual,
                msg(Algo, Case, "should return the sorted sequence")
            ),
            ?assertEqual(
                length(StandardInput),
                length(Actual),
                msg(Algo, Case, "should preserve the length")
            ),
            ?assertEqual(
                lists:sort(StandardInput),
                lists:sort(Actual),
                msg(Algo, Case, "should preserve element frequencies")
            ),
            ?assertEqual(
                StandardInput,
                Input,
                msg(Algo, Case, "should leave the input unchanged")
            )
        end,
        Pairs
    ).

absent_test_() ->
    [
        {lists:flatten(io_lib:format("~s: absent input", [Algo])), fun() ->
            ?assertEqual(
                undefined,
                Fun(undefined),
                msg(Algo, "absent input", "should return absent")
            ),
            lists:foreach(
                fun(Present) ->
                    ?assertNotEqual(
                        undefined,
                        Fun(Present),
                        msg(Algo, "present input", "should be distinct from absent")
                    ),
                    ?assertEqual(
                        Present,
                        Fun(Present),
                        msg(Algo, "present input", "should return the same already sorted sequence")
                    )
                end,
                [[], [0], [-1]]
            )
        end}
     || {Algo, Fun} <- ?SORTS
    ].

%% Heap

heap_inputs() ->
    [
        {"unordered", [12, 11, 13, 5, 6, 7]},
        {"duplicates", [4, 10, 3, 5, 1, 4]},
        {"reverse even", [9, 8, 7, 6, 5, 4]},
        {"odd size (left-only child)", [3, 1, 2, 5, 4]},
        {"even size (left-only child)", [4, 2, 1, 3]},
        {"negatives", [0, -5, 7, -2, 3, -1, -1]},
        {"two elements", [1, 2]},
        {"single element", [1]},
        {"empty", []}
    ].

heap_build_test_() ->
    [
        {"heap_build: " ++ Name, fun() ->
            Heap = efficient_sort:heap_build(Input),
            ?assert(is_list(Heap), "heap_build should return a sequence (" ++ Name ++ ")"),
            ?assertEqual(
                lists:sort(Input),
                lists:sort(Heap),
                "heap_build should permute the input (" ++ Name ++ ")"
            ),
            ?assert(
                is_max_heap(Heap, length(Heap)),
                "heap_build should satisfy parent >= children (" ++ Name ++ ")"
            )
        end}
     || {Name, Input} <- heap_inputs()
    ].

heap_absent_test() ->
    ?assertEqual(
        undefined,
        efficient_sort:heap_build(undefined),
        "heap_build should return absent for absent input"
    ),
    ?assertEqual(
        undefined,
        efficient_sort:sift_down(undefined, 0, 0),
        "sift_down should return absent for absent input"
    ).

heap_extraction_test_() ->
    [
        {"heap extraction: " ++ Name, fun() ->
            Heap = efficient_sort:heap_build(Input),
            ?assert(is_list(Heap), "heap_build should return a sequence (" ++ Name ++ ")"),
            extract(Name, Heap, length(Heap))
        end}
     || {Name, Input} <- heap_inputs()
    ].

extract(_Name, _Heap, 0) ->
    ok;
extract(Name, Heap, N) ->
    Last = N - 1,
    Swapped = swap(Heap, 0, Last),
    Next = efficient_sort:sift_down(Swapped, Last, 0),
    ?assert(is_list(Next), "sift_down should return a sequence (" ++ Name ++ ")"),
    ?assertEqual(length(Heap), length(Next), "sift_down should keep the length (" ++ Name ++ ")"),
    ?assert(is_max_heap(Next, Last), "prefix should be a heap after extraction (" ++ Name ++ ")"),
    {Prefix, Suffix} = lists:split(Last, Next),
    ?assertEqual(
        lists:nthtail(Last, Swapped),
        Suffix,
        "sift_down should not touch the suffix (" ++ Name ++ ")"
    ),
    ?assertEqual(
        lists:sort(lists:sublist(Swapped, Last)),
        lists:sort(Prefix),
        "sift_down should permute the prefix (" ++ Name ++ ")"
    ),
    ?assertEqual(lists:sort(Suffix), Suffix, "suffix should be sorted (" ++ Name ++ ")"),
    ?assert(
        Prefix =:= [] orelse Suffix =:= [] orelse lists:max(Prefix) =< hd(Suffix),
        "prefix values should be <= suffix values (" ++ Name ++ ")"
    ),
    extract(Name, Next, Last).

swap(List, I, I) ->
    List;
swap(List, I, J) ->
    VI = lists:nth(I + 1, List),
    VJ = lists:nth(J + 1, List),
    set(set(List, I, VJ), J, VI).

set(List, Index, Value) ->
    {Before, [_ | After]} = lists:split(Index, List),
    Before ++ [Value | After].

is_max_heap(Heap, N) ->
    Tuple = list_to_tuple(Heap),
    lists:all(
        fun(Parent) ->
            Value = element(Parent + 1, Tuple),
            Left = 2 * Parent + 1,
            Right = 2 * Parent + 2,
            (Left >= N orelse Value >= element(Left + 1, Tuple)) andalso
                (Right >= N orelse Value >= element(Right + 1, Tuple))
        end,
        lists:seq(0, N - 1)
    ).

%% Red-black tree

tree_cases() ->
    [
        {"left rotation", [1, 2]},
        {"right rotation and colors", [3, 2, 1]},
        {"combined rotations", [3, 1, 2]},
        {"propagation", [1, 2, 3, 4, 5, 6, 7]},
        {"reverse propagation", [7, 6, 5, 4, 3, 2, 1]},
        {"counters", [2, 2, 1, 3, 2]},
        {"negatives", [0, -5, 7, -2, 3, -5]},
        {"single element", [1]}
    ].

tree_invariants_test_() ->
    [
        {"red-black tree: " ++ Name, fun() ->
            insert_checked(Name, efficient_sort:rb_empty(), [], Values)
        end}
     || {Name, Values} <- tree_cases()
    ].

insert_checked(_Name, _Tree, _Done, []) ->
    ok;
insert_checked(Name, Tree, Done, [Value | Rest]) ->
    Next = efficient_sort:rb_insert(Tree, Value),
    Inserted = Done ++ [Value],
    Snapshot = efficient_sort:rb_snapshot(Next),
    Ctx = lists:flatten(io_lib:format("~s after inserting ~p", [Name, Inserted])),
    ?assertEqual(
        lists:sort(Inserted),
        efficient_sort:rb_to_sequence(Next),
        "in-order sequence should be sorted with repetitions (" ++ Ctx ++ ")"
    ),
    ?assert(bst_ok(Snapshot, neg_inf, pos_inf), "should keep BST order (" ++ Ctx ++ ")"),
    ?assert(black_root(Snapshot), "root should be black (" ++ Ctx ++ ")"),
    ?assertNot(red_red(Snapshot), "should have no red-red link (" ++ Ctx ++ ")"),
    ?assertNot(red_right(Snapshot), "should have no red right link (" ++ Ctx ++ ")"),
    ?assertMatch({ok, _}, black_height(Snapshot), "should have equal black height (" ++ Ctx ++ ")"),
    ?assertEqual(
        length(Inserted),
        count_sum(Snapshot),
        "counters should sum to insertions (" ++ Ctx ++ ")"
    ),
    ?assert(counts_positive(Snapshot), "counters should be positive (" ++ Ctx ++ ")"),
    insert_checked(Name, Next, Inserted, Rest).

tree_empty_test() ->
    Empty = efficient_sort:rb_empty(),
    ?assertEqual(nil, efficient_sort:rb_snapshot(Empty), "empty tree should have a nil snapshot"),
    ?assertEqual([], efficient_sort:rb_to_sequence(Empty), "empty tree should yield an empty sequence").

tree_persistence_test() ->
    Base = efficient_sort:rb_insert(efficient_sort:rb_empty(), 1),
    Before = efficient_sort:rb_snapshot(Base),
    _ = efficient_sort:rb_insert(Base, 2),
    ?assertEqual(Before, efficient_sort:rb_snapshot(Base), "insert should not alter the previous tree").

bst_ok(nil, _Lo, _Hi) ->
    true;
bst_ok({_C, K, _N, L, R}, Lo, Hi) ->
    above(K, Lo) andalso below(K, Hi) andalso bst_ok(L, Lo, K) andalso bst_ok(R, K, Hi).

above(_K, neg_inf) -> true;
above(K, Lo) -> K > Lo.

below(_K, pos_inf) -> true;
below(K, Hi) -> K < Hi.

black_root(nil) -> true;
black_root({black, _, _, _, _}) -> true;
black_root(_) -> false.

red_red(nil) ->
    false;
red_red({Color, _, _, L, R}) ->
    (Color =:= red andalso (color(L) =:= red orelse color(R) =:= red)) orelse
        red_red(L) orelse red_red(R).

red_right(nil) -> false;
red_right({_, _, _, L, R}) -> color(R) =:= red orelse red_right(L) orelse red_right(R).

color(nil) -> black;
color({C, _, _, _, _}) -> C.

black_height(nil) ->
    {ok, 1};
black_height({C, _, _, L, R}) ->
    case {black_height(L), black_height(R)} of
        {{ok, H}, {ok, H}} when C =:= black -> {ok, H + 1};
        {{ok, H}, {ok, H}} -> {ok, H};
        _ -> unbalanced
    end.

count_sum(nil) -> 0;
count_sum({_, _, N, L, R}) -> N + count_sum(L) + count_sum(R).

counts_positive(nil) -> true;
counts_positive({_, _, N, L, R}) -> N > 0 andalso counts_positive(L) andalso counts_positive(R).

msg(Algo, Case, Expected) ->
    lists:flatten(io_lib:format("~s (~s) ~s", [Algo, Case, Expected])).
