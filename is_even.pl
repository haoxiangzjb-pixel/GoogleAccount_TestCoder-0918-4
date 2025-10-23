% Prolog predicate to check if a number is even
% is_even(Number) succeeds if Number is even

is_even(Number) :-
    Number mod 2 =:= 0.