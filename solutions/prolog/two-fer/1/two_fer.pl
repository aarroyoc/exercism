two_fer(Name, Dialogue) :-
    string_concat("One for ", Name, X),
    string_concat(X, ", one for me.", Dialogue).
    

two_fer(Dialogue) :-
    Dialogue ="One for you, one for me.".
