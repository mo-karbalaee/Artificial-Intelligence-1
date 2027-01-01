/*
This is iteration over a list. There are no for or while loops 
in Prolog so we have to iterate over it recursively. 
It's refreshing to write code again. I just realized that no one 
had stopped me from doing this. This is so fabulous. We're back!
*/

/*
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

