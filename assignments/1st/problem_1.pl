/*
This is iteration over a list. There are no for or while loops 
in Prolog so we have to iterate over it recursively. 
It's refreshing to write code again. I just realized that no one 
had stopped me from doing this. This is so fabulous. We're back!
The line above works like a base case for our recursive function. 
I'll tell you how. 
*/
print_list([]).

/*
Head and Tail are two keywords in prolog which are essential to 
list processing. This is how this recursive function works. When a list 
is passed to this predicate, it divides it to its head and tail. For example:
- List [1, 2, 3]
- Head 1
- Tail [2, 3]
So the head of a list is the first item in that list and the tail is the remaining 
sub-list. Our predicate says:
Divide the list into Head and tail if, the head is printed, newline is printed, 
the Tail list has been printed. To understand how this works, take [1,2] as the input list:
?- print_list([1,2]).
Prints 1 then runs print_list([2])
Prints 2 then runs print_list([])
Then we have reached the base case and our recursion stops here. 
Prolog unifies that empty list statement with the first line of our program and 
returns true. 
*/
print_list([Head|Tail]):-
    write(Head),
    nl,
    print_list(Tail).


/*
This predicate takes a list and removes the last item from it.
The append predicate, which is a built-in predicate of Prolog,
has this syntax:
    - append(List1, List2, Result).
Result is List1 + List2.

That's not the only use case though. You can treat any argument 
as missing when the other two are known. Here in this predicate we 
have made use of this. We know the input list and we know the we want a list,
namely the result list, which by only adding one item to it, we reach the input list. 
We have denoted that by using [_]. 
Then prolog finds ResultList and returns it. 
*/
listPop(InputList, ResultList):-
    append(ResultList, [_], InputList).

myReverse([], _).

myReverse(InputList, ResultList):-
    last(InputList, LastItem),
    append(ResultList, [LastItem], NewList),
    write(is_list(NewList)),
    listPop(InputList, TruncatedList),
    myReverse(TruncatedList, NewList).
    