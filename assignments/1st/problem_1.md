# AI-1 Homework: Problem 1 of 3

## Basic Prolog Functions

Implement the functions listed below in Prolog. Note that many of them are built-in, but we ask you create your own predicate.

### 1. A predicate reversing a list

Test case:

```prolog
?- myReverse([1,2,3,4,2,5],R).
R = [5, 2, 4, 3, 2, 1].
```

### 2. A predicate removing multiple occurrences of elements in a list

Test case:

```prolog
?- removeDuplicates([1,1,1,1,2,2,3,4,1,2,7],A).
A = [1, 2, 3, 4, 7].
```

*Hint (collapsed in the PDF)*

### 3. A predicate for zipping two lists

`zip` takes two lists and outputs a list of pairs (represented as 2-element lists) of elements at the same index in the two lists. If the lists do not have the same length, the zipped list contains only as many pairs as the shorter list.

Create a Prolog predicate with 3 arguments: the first two are the two lists to zip and the third one the result. For instance:

```prolog
?- zip([1,2,3],[4,5,6],L).
L = [[1, 4], [2, 5], [3, 6]].
```

```prolog
?- zip([1,2],[3,4,5],L).
L = [[1, 3], [2, 4]].
```

### 4. A predicate for computing permutations of a list

Try it out on paper first and understand why this is difficult.

Test case:

```prolog
?- myPermutations([1,2,3],P).
P = [1, 2, 3] ;
P = [2, 1, 3] ;
P = [2, 3, 1] ;
P = [1, 3, 2] ;
P = [3, 1, 2] ;
P = [3, 2, 1].
```

Note that there are two ways for specifying such a function:

- (a) return a list of all permutations
- (b) return a single permutation each time such that Prolog finds them one by one.

Here we are using the second way, i.e., `myPermutations(L,P)` must in particular be true if `P` is some permutation of `L`.
