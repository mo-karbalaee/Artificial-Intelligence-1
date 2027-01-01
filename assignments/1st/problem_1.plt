% Test suite for AI-1 Homework, Problem 1: Basic Prolog Functions
%
% Put your own predicates in homework.pl, in the same folder. Then run:
%   swipl -g run_tests -t halt homework.plt
%
% set(X == Expected) collects every solution found by backtracking and ignores
% order and repeats, so a wrong extra answer makes the test fail.

:- use_module(library(plunit)).
:- consult(homework).


% ---------- 1. myReverse(List, Reversed) ----------

:- begin_tests(my_reverse).

test(example_from_sheet, set(R == [[5,2,4,3,2,1]])) :-
    myReverse([1,2,3,4,2,5], R).

test(empty_list, set(R == [[]])) :-
    myReverse([], R).

test(single_element, set(R == [[a]])) :-
    myReverse([a], R).

test(two_elements, set(R == [[b,a]])) :-
    myReverse([a,b], R).

test(palindrome_is_unchanged, set(R == [[1,2,1]])) :-
    myReverse([1,2,1], R).

test(nested_lists_are_not_reversed_inside, set(R == [[[3,4],[1,2]]])) :-
    myReverse([[1,2],[3,4]], R).

test(reversing_twice_gives_original, set(R == [[1,2,3,4]])) :-
    myReverse([1,2,3,4], Reversed),
    myReverse(Reversed, R).

test(rejects_wrong_result, [fail]) :-
    myReverse([1,2,3], [1,2,3]).

:- end_tests(my_reverse).


% ---------- 2. removeDuplicates(List, Unique) ----------

:- begin_tests(remove_duplicates).

test(example_from_sheet, set(A == [[1,2,3,4,7]])) :-
    removeDuplicates([1,1,1,1,2,2,3,4,1,2,7], A).

test(empty_list, set(A == [[]])) :-
    removeDuplicates([], A).

test(single_element, set(A == [[a]])) :-
    removeDuplicates([a], A).

test(no_duplicates_is_unchanged, set(A == [[1,2,3]])) :-
    removeDuplicates([1,2,3], A).

test(all_elements_equal, set(A == [[x]])) :-
    removeDuplicates([x,x,x,x], A).

test(non_adjacent_duplicates, set(A == [[1,2]])) :-
    removeDuplicates([1,2,1,2], A).

test(keeps_order_of_first_occurrence, set(A == [[3,1,2]])) :-
    removeDuplicates([3,1,3,2,1], A).

test(duplicate_nested_lists, set(A == [[[1],[2]]])) :-
    removeDuplicates([[1],[2],[1]], A).

:- end_tests(remove_duplicates).


% ---------- 3. zip(List1, List2, Pairs) ----------

:- begin_tests(zip).

test(example_equal_length, set(L == [[[1,4],[2,5],[3,6]]])) :-
    zip([1,2,3], [4,5,6], L).

test(example_first_list_shorter, set(L == [[[1,3],[2,4]]])) :-
    zip([1,2], [3,4,5], L).

test(second_list_shorter, set(L == [[[1,4],[2,5]]])) :-
    zip([1,2,3], [4,5], L).

test(both_lists_empty, set(L == [[]])) :-
    zip([], [], L).

test(first_list_empty, set(L == [[]])) :-
    zip([], [1,2], L).

test(second_list_empty, set(L == [[]])) :-
    zip([1,2], [], L).

test(single_elements, set(L == [[[a,b]]])) :-
    zip([a], [b], L).

test(repeated_elements_are_kept, set(L == [[[1,2],[1,2]]])) :-
    zip([1,1], [2,2], L).

:- end_tests(zip).


% ---------- 4. myPermutations(List, Permutation) ----------

:- begin_tests(my_permutations).

test(example_from_sheet,
     set(P == [[1,2,3],[2,1,3],[2,3,1],[1,3,2],[3,1,2],[3,2,1]])) :-
    myPermutations([1,2,3], P).

test(empty_list, set(P == [[]])) :-
    myPermutations([], P).

test(single_element, set(P == [[a]])) :-
    myPermutations([a], P).

test(two_elements, set(P == [[a,b],[b,a]])) :-
    myPermutations([a,b], P).

test(repeated_elements, set(P == [[1,1,2],[1,2,1],[2,1,1]])) :-
    myPermutations([1,1,2], P).

test(three_elements_give_each_permutation_once, N == 6) :-
    findall(P, myPermutations([1,2,3], P), Ps),
    length(Ps, N).

test(four_distinct_elements_give_24_permutations, N == 24) :-
    findall(P, myPermutations([1,2,3,4], P), Ps),
    sort(Ps, Distinct),
    length(Distinct, N).

test(accepts_valid_permutation, [nondet]) :-
    myPermutations([1,2,3], [3,1,2]).

test(rejects_wrong_elements, [fail]) :-
    myPermutations([1,2,3], [1,2,2]).

test(rejects_shorter_list, [fail]) :-
    myPermutations([1,2,3], [1,2]).

test(rejects_longer_list, [fail]) :-
    myPermutations([1,2,3], [1,2,3,3]).

:- end_tests(my_permutations).
