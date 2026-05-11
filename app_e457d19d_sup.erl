-module(app_e457d19d_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    SupFlags = #{
        strategy => one_for_one,
        intensity => 5,
        period => 10
    },
    
    %% Example child specification
    %% ChildSpecs = [#{id => worker_id, start => {worker_module, start_link, []}, 
    %%                 restart => permanent, shutdown => 5000, type => worker, modules => [worker_module]}],
    ChildSpecs = [],
    
    {ok, {SupFlags, ChildSpecs}}.
