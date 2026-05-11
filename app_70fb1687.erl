-module(app_70fb1687).

-behaviour(application).

-export([start/2, stop/1]).
-export([init/1]).

%% =============================================================================
%% Application callbacks
%% =============================================================================

start(_StartType, _StartArgs) ->
    case app_70fb1687_sup:start_link() of
        {ok, Pid} ->
            {ok, Pid};
        Error ->
            Error
    end.

stop(_State) ->
    ok.

%% =============================================================================
%% Supervisor module
%% =============================================================================

-module(app_70fb1687_sup).

-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    SupFlags = #{
        strategy => one_for_one,
        intensity => 5,
        period => 10
    },

    %% Example child specification for a worker
    %% ChildSpecs = [
    %%     #{
    %%         id => example_worker,
    %%         start => {example_worker, start_link, []},
    %%         restart => permanent,
    %%         shutdown => 5000,
    %%         type => worker,
    %%         modules => [example_worker]
    %%     }
    %% ],

    ChildSpecs = [],
    {ok, {SupFlags, ChildSpecs}}.
