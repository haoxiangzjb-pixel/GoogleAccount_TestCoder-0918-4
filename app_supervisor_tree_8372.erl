%% 这个文件展示了完整的OTP应用监督树结构
%% 包括应用回调、监督者和工作进程

-module(app_supervisor_tree_8372).
-behaviour(application).

%% 应用回调
-export([start/2, stop/1]).

%% 监督者回调
-behaviour(supervisor).
-export([start_link/0, init/1]).

%% API
-export([start_worker/0, get_workers/0]).

%% 应用启动
start(_StartType, _StartArgs) ->
    start_link().

%% 应用停止
stop(_State) ->
    ok.

%% 启动监督者
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% 监督者初始化
init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        % 示例工作进程
        #{id => example_worker,
          start => {example_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [example_worker]},
        % 可以添加更多子进程...
        #{id => second_worker,
          start => {example_worker, start_link, []},
          restart => temporary,
          shutdown => 2000,
          type => worker,
          modules => [example_worker]}
    ],
    % 定义监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.

%% 辅助函数
start_worker() ->
    supervisor:start_child(?MODULE, #{id => dynamic_worker,
                                      start => {example_worker, start_link, []},
                                      restart => temporary,
                                      shutdown => 2000,
                                      type => worker,
                                      modules => [example_worker]}).

get_workers() ->
    supervisor:which_children(?MODULE).

%% 示例工作进程模块（简化版）
-module(example_worker).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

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