%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.game
% import org.allbinary.game.state.GameState
% import org.allbinary.game.state.GameStateFactory

-module('IntermissionFactory').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'IntermissionFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'START_LEVEL_INTERMISSION_GAME_STATE'}, (fun(Target_N65761) -> (erlang:get({Target_N65761, '$class'})):createGameState(Target_N65761, "START_LEVEL_INTERMISSION_GAME_STATE") end)('GameStateFactory':getInstance())),
    erlang:put({This, 'WAIT_LEVEL_INTERMISSION_GAME_STATE'}, (fun(Target_N65826) -> (erlang:get({Target_N65826, '$class'})):createGameState(Target_N65826, "WAIT_LEVEL_INTERMISSION_GAME_STATE") end)('GameStateFactory':getInstance())),
    erlang:put({This, 'SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE'}, (fun(Target_N65891) -> (erlang:get({Target_N65891, '$class'})):createGameState(Target_N65891, "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE") end)('GameStateFactory':getInstance())),
    erlang:put({This, 'SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE'}, (fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):createGameState(Target_N65956, "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE") end)('GameStateFactory':getInstance())),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('IntermissionFactory', instance)).

