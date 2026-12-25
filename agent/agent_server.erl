%%%------------------------------------
%%% @Module  : agent_server
%%% %% @Author  :    
%%%------------------------------------
-module(agent_server).
-behaviour(gen_server).

-include("common.hrl").
-include("record.hrl").

-define(SCAN_TIME, (30)).
-define(CHECK_TIME, (30)).
%-define(SERVER, ?MODULE).
 

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

-export([
        start_link/0,
        stop/0,
        get_agent_server_pid/0,
        start_agent_server/1,
        start_agent/0]).

-export([
        rpc_call_player/1, 
        rpc_get_player/1,
        rpc_cast_player/1,
        get_player_info/1,        
        rpc_get_player_ddz/1,
                
        rpc_get_acc_sys_time/1,
        rpc_cast_acc_sys_time/1,
                
        cast_recharge/1,
        rpc_cast_pay/1
        ]).


rpc_cast_pay(Info) ->
	gen_server:cast(?MODULE, {rpc_cast_pay,Info}). 
	
cast_recharge({OrderID,Uid,Money}) ->
	case misc:whereis_name({global, agent_server_process}) of
	Pid when is_pid(Pid) ->
		case misc:is_process_alive(Pid) of
			true ->
				rpc:cast(node(Pid), ?MODULE , rpc_cast_pay, [{OrderID,Uid,Money}] );
			false ->
				error
			end;
	_ ->
		error
	end. 
	
	
rpc_call_player({Node,AccID}) ->
	rpc:call(Node, ?MODULE , rpc_call_player, [AccID] ).
	
rpc_get_player(AccID) ->
	gen_server:call(?MODULE, {rpc_get_player,AccID}). 

rpc_get_acc_sys_time(PlayerId) ->
	gen_server:call(?MODULE, {rpc_get_acc_sys_times,PlayerId}).	

rpc_get_player_ddz(P) ->
	gen_server:call(?MODULE, {rpc_call_player,P}). 
	
get_player_info(P) ->
	case misc:whereis_name({global, agent_server_process}) of
	Pid when is_pid(Pid) ->
		case misc:is_process_alive(Pid) of
			true ->  
				rpc:call(node(Pid), ?MODULE , rpc_get_player_ddz, [P] );
			false ->
				P
			end;
	_ ->
		P
	end. 
	
rpc_cast_player(Info) ->
	gen_server:cast(?MODULE, {rpc_update_player,Info}). 

rpc_cast_acc_sys_time({PlayerId,Times}) ->
	gen_server:cast(?MODULE, {rpc_update_acc_sys_time,{PlayerId,Times}}). 

		
%%---------------------------------------------------
start_link() ->
	gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

stop() ->
	gen_server:call(?MODULE, stop).
 
get_agent_server_pid() ->
  ProcessName = agent_server_process, 
  case misc:whereis_name({global, ProcessName}) of
    Pid when is_pid(Pid) -> 
      case misc:is_process_alive(Pid) of
        true ->
        	case application:get_env(game_agent,center_node) of
					{_,[N]} ->
						net_kernel:connect(N);
					_ -> skip
					end,
					Pid;
        false ->
			    start_agent_server(ProcessName)
      end;
    _ ->
			start_agent_server(ProcessName)
  end.

start_agent_server(ProcessName) -> 
	global:set_lock({ProcessName, undefined}),
	ProcessPid =
    case misc:whereis_name({global, ProcessName}) of
      Pid when is_pid(Pid) ->
        case misc:is_process_alive(Pid) of
          true ->
          	case application:get_env(game_agent,center_node) of
          	{_,[N]} ->
          		net_kernel:connect(N);
          	_ -> skip
          	end,
						Pid;
          false ->
						start_agent()
        end;
      _ ->
				start_agent()
    end, 
	global:del_lock({ProcessName, undefined}), 
	ProcessPid.
 
start_agent() -> 
	case supervisor:start_child(
		game_server_sup,
		{agent_server,
	    {agent_server, start_link, []},
	     permanent, infinity, worker, [agent_server]}) of
  {ok, Pid} ->
		Pid;
  {error, _R} ->
		undefined
	end.

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================
 
init([]) ->
  process_flag(trap_exit, true), 
  erlang:send_after(?SCAN_TIME * 1000, self(), {'scan_time'}), 
  erlang:send_after(?CHECK_TIME * 1000, self(), {'check_node'}),   
  ProcessName = agent_server_process,
  misc:register(global, ProcessName, self()), 
 	 
  misc_reloader:start(),
  misc:write_monitor_pid(self(),?MODULE, {}), 
  get_agent_server_pid(),
  lib_agent:init({}, [] ).  
  
handle_call({rpc_get_player,AccID}, _From, State) -> 
%	io:format("=======rpc_get_player====....:~p~n",[AccID]),
	Ret = 
	case db_agent_player:get_playerinfo_by_accountid(AccID) of
	[] -> error;
	[PlayerId, _Nick, _Acn, _Level] ->
		case db_agent_player:get_info_by_id(PlayerId) of
      #player{} = Player ->
          Player;
      _Error ->
          error
     end
	end,
	{reply, Ret, State};
	
handle_call({rpc_get_acc_sys_times,PlayerId}, _From, State) -> 
	Ret = db_agent_award:get_player_acc_sys_times(PlayerId),
	{reply, Ret, State};

handle_call({rpc_get_player_ex,AccID}, _From, State) ->
	Ret = 
	case db_agent_player:get_playerinfo_by_accountid(AccID) of
	[] -> error;
	[PlayerId, _Nick, _Acn, _Level] ->
		case db_agent_player:get_info_by_id(PlayerId) of
      #player{} = Player ->
          Player;
      _Error ->
          error
     end
	end,
	{reply, Ret, State};	

handle_call({rpc_call_player,P}, _From, State) ->
	try
		{IsCoin,Ret} = lib_agent:get_player_info(P),
		case IsCoin of
		old -> skip;
		_ ->
			db_agent_player:save_player_table(Ret#player.id, [coin,total_recharge_rmb], [IsCoin,Ret#player.total_recharge_rmb])
		end,
		{reply, Ret, State}
	catch
    ExType:ExPattern ->
      ?ERROR_MSG("ExType: ~p,ExPattern: ~p,Msg:~p",[ExType,ExPattern, 'rpc_call_player' ]),
      ?ERROR_MSG("StackTrace:~p",[erlang:get_stacktrace()]),
			{noreply, State}
  end;
	
handle_call(_Info, _From, State) -> 
	{reply, ok, State}.  

handle_cast({rpc_cast_pay,{Chargeid,Pid,Money}},State) ->
	try
		lib_agent:test_pay({Chargeid,Pid,Money})
	catch
    _:_ ->  
      ?ERROR_MSG("StackTrace:~p",[erlang:get_stacktrace()])
  end,
%	io:format("=========== rpc cast pay====111=======~p~n",[{Chargeid,Pid,Money}]),
	{noreply, State};
	
handle_cast({rpc_update_player, Player } , State) ->  
	try
		lib_agent:update_player_info(Player)
	catch
    _:_ -> 
    	?ERROR_MSG("StackTrace:~p",[erlang:get_stacktrace()])
  end,
	{noreply, State};
	
handle_cast({rpc_update_acc_sys_time, {PlayerId,Times} } , State) ->  
	catch db_agent_award:update_player_acc_sys_times(PlayerId,Times),
	{noreply, State};

handle_cast(_Info, State) -> 
	{noreply, State}. 

  
handle_info({'scan_time'}, State) ->
	erlang:send_after(?SCAN_TIME  * 1000, self(), {'scan_time'}),
	lib_agent:scan_time(State);
	
	
handle_info({'band_player',Accid,Pid}, State) ->
	try
		lib_agent:band_player(State,Accid,Pid),	
		{noreply, State}
	catch
      ExType:ExPattern ->
      ?ERROR_MSG("ExType: ~p,ExPattern: ~p,Msg:~p",[ExType,ExPattern,{'band_player',Accid,Pid}]),
      ?ERROR_MSG("StackTrace:~p",[erlang:get_stacktrace()]),
      {noreply, State}
  end;
	
handle_info({'check_node'}, State) ->
	try
		erlang:send_after(?CHECK_TIME  * 1000, self(), {'check_node'}),
		case nodes() of
		[] ->	
			case application:get_env(game_agent,center_node) of
	  	{_,[N]} ->
	  		net_kernel:connect(N);
	  	_ -> skip
	  	end;
		_ -> skip
		end,
		{noreply, State}
	catch
      ExType:ExPattern ->
      ?ERROR_MSG("ExType: ~p,ExPattern: ~p,Msg:~p",[ExType,ExPattern,check_node]),
      ?ERROR_MSG("StackTrace:~p",[erlang:get_stacktrace()]),
      {noreply, State}
  end;
 	 
handle_info(_Info, State) ->  
	{noreply, State}.

terminate(_Reason, State) -> 
	lib_agent:unload(State).
 
code_change(_OldVsn, State, _Extra) ->
    {ok, State}.

 