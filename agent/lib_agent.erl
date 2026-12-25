%%%------------------------------------
%%% @Module  : lib_agent
%%% %% @Author  :
%%%------------------------------------
-module(lib_agent).  

-include("record.hrl").

-export([
        init/2,
        re_init/2,
        unload/1,
        scan_time/1, 
        init_send/1
    ]).

-export([ 
		init_ets/0,
		update_player_info/1,
		get_player_info/1,
		
		get_by_node/0,
		test_pay/1
	]).

-define(CAST_NODE, 'xmen_s1@192.168.50.215').
%-define(CAST_NODE, 'xmen_s0@192.168.60.148').

-record(ets_agent_data,{
			id = 0,                                 %% 
      nick = "",                              %% 
      server_id = 0,                          %% 
      account_id = <<"0">>,                   %% 
      account_name = "",                      %% 
      account_type = "",                      %% 
      channel_id = <<"0">>,                   %% 
      platform = "",                          %% 
      device = "",                            %% 
      did = "",                               %% 
      signature = "",                         %% 
      reg_name = "",                          %% 
      reg_code = "",                          %% 
      phone = "",                             %% 
      type = 1,                               %% 
      facelook = "",                          %% 
      reg_time = 0,                           %% 
      online_time = 0,                        %% 
      last_logout_time = 0,                   %% 
      last_login_time = 0,                    %% 
      last_login_ip = "",                     %% 
      gender = 1,                             %% 
      career = 0,                             %% 
      gold = 0,                               %% 
      coin = 0,                               %% 
      red_bean = 0,                           %% 
      bank_coin = 0,                          %% 
      bank_pwd = "",                          %% 
      bank_expiration_time = 0,               %% 
      red_card = 0,                           %% 
      vip = 0,                                %% 
      vip_gift_list = [],                     %% 
      vip_gift_num = 0,                       %% 
      vip_expire_time = 0,                    %% 
      vip_gold = 0,                           %% 
      vip_send_coin = 0,                      %% 
      vip_reward_list = [],                   %% 
      vip_send_goods_time = 0,                %% 
      vip_coin_double_num = 0,                %% 
      day_first_pay = 0,                      %% 
      cell_num = 0,                           %% 
      storage_num = 0,                        %% 
      last_reset_time = 0,                    %% 
      super_double_time = 0,                  %% 
      level = 1,                              %% 
      exp = 0,                                %% 
      online_flag = 0,                        %% 
      win_num = 0,                            %% 
      lose_num = 0,                           %% 
      winning = 0,                            %% 
      losing = 0,                             %% 
      last_pay_count = 0,                     %% 
      after_pay_num = 0,                      %% 
      skin = 0,                               %% 
      match_ranks = [],                       %% 
      is_first_login = 1,                     %% 
      system_id = 0,                          %% 
      lot_win_num = 0,                        %% 
      lot_lose_num = 0,                       %% 
      pool_value = 0,                         %% 
      left_goods_value = 0,                   %% 
      left_goods_num = 0,                     %% 
      send_goods_value = 0,                   %% 
      receive_goods_value = 0,                %% 
      profit_percent = 0,                     %% 
      reset_profit_percent_time = 0,          %% 
      profit_value = 0,                       %% 
      table_attr = [],                        %% 
      other = 0,                              %% 
      total_recharge_rmb = 0,                 %% 
      newbie_guide_finish_time = 0,           %% 
      newbie_guide_status = 0,                %% 
      activity_red_point = 0,                 %% 
      exchange_red_point = 0,                 %% 
      clicked_acty_list = [],                 %% 
      ver_update_reward_time = 0,             %% 
      open_system_list = [],                  %% 
      clicked_btn_list = [],                  %% 
      lucky_value = 0,                        %% 
      exchange_value = 0,                     %% 
      open_box_value = 0,                     %% 
      is_syn_to_pay_server = 0,               %% 
      is_merchant = 0,                        %% 
      change_nick_times = 0,                  %% 
      hundred_douniu_guide = 0,               %% 
      client_version = []                     %% 
    }).	

get_by_node() ->
	case application:get_env(game_agent,by_node) of
	{_,[Node]} -> Node;
	_ -> ?CAST_NODE
	end.
	
case_bank_by(Pid) -> 
%	Node = ?CAST_NODE,
	Node = get_by_node(),
	case net_adm:ping(Node) of
	pong ->
		Ret1 =  
		case rpc:cast(Node, serv_role_mgr , rpc_cast_player_down, [Pid] ) of	
		error -> skip;
		Ret ->
			Ret
		end, 
		Ret1;
	pang ->
		io:format("--- --can_not_connect--~n")
	end.

test_pay({Chargeid,Pid,Money}) ->
%	Node = ?CAST_NODE,
%	Node = 'xmen_s0@192.168.60.148',
	Node = get_by_node(),
	case net_adm:ping(Node) of
	pong ->
		Ret1 =  
		case rpc:cast(Node, serv_role_mgr , rpc_call_pay, [{Pid,"111",Chargeid,Money}] ) of	
		error -> skip;
		Ret ->
			Ret
		end, 
		Ret1;
	pang ->
		io:format("--- --can_not_connect--~n")
	end.

get_player_info(PlayerInfo) ->
%	io:format("---  --get_player_info--~p~n",[PlayerInfo]),
	Pid = PlayerInfo#player.id, 
	case ets:lookup(ets_agent_data,Pid) of
	[] -> 
			catch case_bank_by(PlayerInfo#player.account_id),
			{old,PlayerInfo};
	[Inf] -> 
			NewCoin = Inf#ets_agent_data.coin,
			TolRmb = Inf#ets_agent_data.total_recharge_rmb,
			NewP = PlayerInfo#player{coin = NewCoin , total_recharge_rmb = TolRmb},
			ets:delete(ets_agent_data,Pid),
	%		case_bank_by(Pid),
			case_bank_by(Inf#ets_agent_data.account_id),
			{NewCoin,NewP}
	end.


update_player_info(Info) -> 
	[_|RetLst] = tuple_to_list(Info),		
	PInfo = list_to_tuple([ets_agent_data|RetLst]), 
	ets:insert(ets_agent_data,PInfo), 
	ok.	



init_ets() ->	
 	 ets:new(ets_agent_data, [{keypos, #ets_agent_data.id}, named_table, public, set]).
 	 
init(State, _Params) ->  
 	 ets:new(ets_agent_data, [{keypos, #ets_agent_data.id}, named_table, public, set]), 
%   init_ets(),
   {ok, State}.

re_init(_State, _Params) ->
    {error}.

unload(State) -> 
    {ok, State}. 

scan_time(State) ->       
%	io:format("agnet....scan_time....~n"),	
	{noreply, State}.

init_send(State) ->
    {ok, State}.

%%----------------------------------------------------- 
 