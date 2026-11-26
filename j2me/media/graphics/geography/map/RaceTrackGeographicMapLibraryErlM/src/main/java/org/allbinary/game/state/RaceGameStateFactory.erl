% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.state
% import org.allbinary.logic.NullUtil

-module('RaceGameStateFactory').
-allbinary_package('org.allbinary.game.state').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'START_GAME_STATE'}, (fun(Target_N65848) -> (erlang:get({Target_N65848, '$class'})):createGameState(Target_N65848, "START_GAME_STATE") end)('GameStateFactory':getInstance())),
    erlang:put({This, 'YELLOW_LIGHT_GAME_STATE'}, (fun(Target_N65913) -> (erlang:get({Target_N65913, '$class'})):createGameState(Target_N65913, "YELLOW_LIGHT_GAME_STATE") end)('GameStateFactory':getInstance())),
    erlang:put({This, 'RED_LIGHT_GAME_STATE'}, (fun(Target_N65978) -> (erlang:get({Target_N65978, '$class'})):createGameState(Target_N65978, "RED_LIGHT_GAME_STATE") end)('GameStateFactory':getInstance())),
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
        case (erlang:get(allbinary_java:static_key('RaceGameStateFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('RaceGameStateFactory', instance), 'RaceGameStateFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('RaceGameStateFactory', instance)).

