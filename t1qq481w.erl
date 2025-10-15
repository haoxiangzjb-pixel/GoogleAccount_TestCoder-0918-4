%% Randomly named file containing OTP application supervision tree
%% This file contains the main supervisor for the OTP application

-module(t1qq481w).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process
        #{id => my_worker,
          start => {my_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]}
    ],
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.

%% The OTP application structure includes:
%% 1. Application behaviour module (my_app.erl)
%% 2. Supervisor behaviour module (this file)
%% 3. Worker/Gen_server processes (my_worker.erl)
%%
%% To start the application:
%%   my_app:start(normal, []).