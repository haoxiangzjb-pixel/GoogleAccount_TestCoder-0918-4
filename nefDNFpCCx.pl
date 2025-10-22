% Prolog predicate to check if a number is even
% is_even/1 - succeeds if the number is even
is_even(X) :-
    integer(X),           % Ensure X is an integer
    X mod 2 =:= 0.        % Check if remainder when divided by 2 is 0

% Alternative version that works with both positive and negative numbers
% is_even/1 - succeeds if the number is even (including negative even numbers)
% is_even(X) :-
%     integer(X),
%     abs(X) mod 2 =:= 0.