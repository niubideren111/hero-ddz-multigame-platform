%% ====================================================================
%% @author X-men
%% @doc @todo Add description to game_agent_app.
%% ====================================================================
-module(game_agent_app).
-behaviour(application).
-include("common.hrl").
%% ====================================================================
%% API functions
%% ====================================================================
-export([start/2, prep_stop/1,stop/1]).

%% ====================================================================
%% Behavioural functions
%% ====================================================================

%% start/2
%% ====================================================================
%% @doc <a href="http://www.erlang.org/doc/apps/kernel/application.html#Module:start-2">application:start/2</a>
-spec start(Type :: normal | {takeover, Node} | {failover, Node}, Args :: term()) ->
	{ok, Pid :: pid()}
	| {ok, Pid :: pid(), State :: term()}
	| {error, Reason :: term()}.
%% ====================================================================
start(normal, []) -> 
	ets:new(?ETS_SYSTEM_INFO, [set, public, named_table]),
 	ets:new(?ETS_MONITOR_PID, [set, public, named_table]),
  main:init_db(game_agent), 
	agent_server:start_link().
%	try	
%	ets:new(?ETS_SYSTEM_INFO, [set, public, named_table]),
%	ets:new(?ETS_MONITOR_PID, [set, public, named_table]),
%    
%    %%平台号定义改为base_platform.csv配置
%    {ok, SupPid} = game_server_sup:start_link(),		%%启动应用的总监控树
%	game_timer:start(game_server_sup),					%%启动公共时间处理进
%    
%	LogLevel = config:get_log_level(game_agent),
%	LogPath  = config:get_log_path(game_agent),
%	Level    = tool:to_integer(LogLevel),
%	loglevel:set(Level),
%	game_agent_server:start([LogPath,Level]),
%    {ok, SupPid}
%    catch 
%    	T:R->
%    		throw({T,R,erlang:get_stacktrace()})
%    end.

%% stop/1
%% ====================================================================
%% @doc <a href="http://www.erlang.org/doc/apps/kernel/application.html#Module:stop-1">application:stop/1</a>
-spec stop(State :: term()) ->  Any :: term().
%% ====================================================================
stop(State) ->
    ok.


%% prep_stop/1
%% ====================================================================
%% @doc <a href="http://www.erlang.org/doc/apps/kernel/application.html#Module:stop-1">application:stop/1</a>
-spec prep_stop(State :: term()) ->  Any :: term().
%% ====================================================================
prep_stop(State) ->
%% 	   catch mod_node_interface:close_service(),  %% 关闭服务
%%     catch mod_login:stop_all(),				  %% 玩家下线处理
%%     catch main:wait_player(300), 			  %% 等待玩家下线处理完毕
%%     catch lru_cache:unload(),                  %% 玩家离线缓存入库
    State.




