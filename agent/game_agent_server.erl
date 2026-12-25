%%======================================================================
%% @author X-men
%% @doc @todo Add description to game_agent_server.
%%======================================================================
-module(game_agent_server).
-export([start/0]).
-compile([export_all]).
-include("common.hrl").


start( ) ->  
    inets:start(),
    ssl:start() ,   
    agent_server:start_link(). 

init_agent_server() ->  
  case config:get_server_type() of
      ?SERV_TYPE_SERVER ->
          agent_server:get_agent_server_pid(),
          io:format("start init_agent_server succ~n", []),
          ok;
      _ -> ok
  end.

%%======================================================================
%% Process Interface bengin
%%======================================================================
%% 启动进程
start_process(ModList)->
  [get_mod_pid(GlobalOrLocal, Mod, SupArgs, StartLinkArgs) || 
   {Mod, GlobalOrLocal, SupArgs, StartLinkArgs} <- ModList].

%%动态加载处理进程(如果没有其他会自动拉起来) Modle -> global,local
get_mod_pid(ModName) ->
    get_mod_pid(local,ModName).
get_mod_pid(Model, ModName)->
    get_mod_pid(Model, ModName, 1, {permanent, 5000, worker}, []).
get_mod_pid(Model, ModName, WorkerNum)->
    get_mod_pid(Model, ModName, WorkerNum, {permanent, 5000, worker}, []).
get_mod_pid(Model, ModName, SupArgs, StartLinkArgs)->
    get_mod_pid(Model, ModName, 1, SupArgs, StartLinkArgs).
get_mod_pid(Model, ModName, WorkerNum, SupArgs, StartLinkArgs) ->
    ProcessName = ?IF(Model == global, 
					  misc:create_process_name(ModName, [0]), 
                      misc:create_local_process_name(WorkerNum, ModName, [0])),
    case misc:whereis_name({Model, ProcessName}) of
        Pid when is_pid(Pid) ->
            case misc:is_process_alive(Pid) of
                true ->
                    case WorkerNum > 1 of
                      true-> 
                        WorkerId = random:uniform(WorkerNum),
                        ProcessNameCur = ?IF(Model == glocal, 
											 misc:create_process_name(ModName, [WorkerId]),
                                             misc:create_local_process_name(WorkerNum, ModName, [WorkerId])),
                        misc:whereis_name({Model, ProcessNameCur});
                      false-> Pid
                    end; 
                false -> 
                    start_mod_lock(Model, ProcessName, ModName, WorkerNum, SupArgs, StartLinkArgs)
            end;
        _ ->
            start_mod_lock(Model, ProcessName, ModName, WorkerNum, SupArgs, StartLinkArgs)
    end.

%%启动模块 (加锁保证全局唯一)
start_mod_lock(Model, ProcessName, ModName, WorkerNum, SupArgs, StartLinkArgs) ->
    ?IF(Model == global, global:set_lock({ProcessName, undefined})),
    ProcessPid =
        case misc:whereis_name({Model, ProcessName}) of
            Pid when is_pid(Pid) ->
                case misc:is_process_alive(Pid) of
                    true -> 
                      WorkerId = random:uniform(WorkerNum),
                      ProcessNameCur = 
						  ?IF(Model == glocal,  
							  misc:create_process_name(ModName, [WorkerId]),
                              misc:create_local_process_name(WorkerNum, ModName, [WorkerId])),
                      misc:whereis_name({Model, ProcessNameCur});        
                    false -> 
                      start_mod(ModName, SupArgs, StartLinkArgs)
                end;
            _ ->
                start_mod(ModName, SupArgs, StartLinkArgs)
        end,  
    ?IF(Model == global, global:del_lock({ProcessName, undefined})),
    ProcessPid.

%%启动模块
start_mod(ModName, {Type, Time, WorkerOrSuperviour}, StartLinkArgs) ->
    case supervisor:start_child(
           game_server_sup, 
		   {ModName,
           {ModName, start_link, StartLinkArgs},
           Type, Time, WorkerOrSuperviour, [ModName]}) of
        {ok, Pid} ->
            io:format("    Init ~p (~p)...~n",[ModName, Pid]),
            Pid;
        Res ->
            ?ERROR_MSG("  Error:start ~p ~p !~n", [ModName, Res]),
            undefined
    end.

%%======================================================================
%% Process Interface end!
%%======================================================================

%% 系统日志
start_sys_log(LogPath, LogLevel) ->
	case filelib:is_dir(LogPath) of
		true -> skip;
		false ->
			file:make_dir(LogPath)
	end,
    {ok,_} = supervisor:start_child(
               game_server_sup,
               {?LOGMODULE,
               {logger_h, start_link, [lists:concat([LogPath, "/log"]), LogLevel]},
               permanent, 5000, worker, dynamic}),
    ok.