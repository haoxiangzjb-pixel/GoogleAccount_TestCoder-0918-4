-module(power_calc).
-export([pow/2]).

%% Función recursiva para calcular la potencia: Base^Exponente
%% Caso base: cualquier número elevado a 0 es 1
pow(_Base, 0) ->
    1;

%% Caso recursivo: Base^Exponente = Base * Base^(Exponente-1)
%% Solo para exponentes no negativos
pow(Base, Exponent) when Exponent > 0 ->
    Base * pow(Base, Exponent - 1).
