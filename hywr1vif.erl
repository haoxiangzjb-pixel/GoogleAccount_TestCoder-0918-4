%% OTP Application Supervisor Tree
%% Random filename: hywr1vif.erl
%% This module implements a complete OTP application with supervisor tree

-module(hywr1vif).
-behaviour(application).
-behaviour(supervisor).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-export([init/1]).

%% Helper functions
-export([start_link/0]).

%%%===================================================================
%%% Application callbacks
%%%===================================================================

start(_StartType, _StartArgs) ->
    hywr1vif:start_link().

stop(_State) ->
    ok.

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

init([]) ->
    RestartStrategy = one_for_one,
    MaxRestarts = 5,
    MaxTime = 60,
    
    ChildSpecs = [
        {worker1, 
         {gen_server, start_link, [hywr1vif_worker, [], []]}, 
         permanent, 
         5000, 
         worker, 
         [hywr1vif_worker]}
    ],
    
    {ok, {{RestartStrategy, MaxRestarts, MaxTime}, ChildSpecs}}.

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%%%===================================================================
%%% Internal functions
%%%===================================================================

%% A simple worker process for the supervision tree
-module(hywr1vif_worker).
-behaviour(gen_server).

%% Gen server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3, start_link/0]).

-record(state, {}).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

init([]) ->
    {ok, #state{}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.