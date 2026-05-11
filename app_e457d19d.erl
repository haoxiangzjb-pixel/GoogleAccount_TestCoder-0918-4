-module(app_e457d19d).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    app_e457d19d_sup:start_link().

stop(_State) ->
    ok.
