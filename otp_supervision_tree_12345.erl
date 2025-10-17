%% @doc OTP Application with Supervision Tree
%% This module demonstrates a complete OTP application with a supervision tree
-module(otp_supervision_tree_12345).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor callbacks
-behaviour(supervisor).
-export([init/1]).

%% Gen Server Worker
-behaviour(gen_server).
-export([start_link/0, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

%% Internal state
-record(state, {counter = 0}).

%% Application API
start(_StartType, _StartArgs) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor API
init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        % First worker process
        #{id => worker_1,
          start => {?MODULE, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [?MODULE]},
        % Second worker process
        #{id => worker_2,
          start => {?MODULE, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [?MODULE]}
    ],
    
    % Supervisor strategy configuration
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
                 
    {ok, {SupFlags, ChildSpecs}}.

%% Gen Server API
start_link() ->
    gen_server:start_link(?MODULE, [], []).

%% Gen Server callbacks
init([]) ->
    {ok, #state{counter=0}}.

handle_call(get_counter, _From, State) ->
    {reply, {ok, State#state.counter}, State};
handle_call(increment_counter, _From, State=#state{counter=Counter}) ->
    NewState = State#state{counter=Counter+1},
    {reply, ok, NewState};
handle_call(_Request, _From, State) ->
    {reply, {error, unknown_call}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.