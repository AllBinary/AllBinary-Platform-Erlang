% Generated Code Do Not Modify
% package org.allbinary.game.midlet
% import org.allbinary.game.state.GameState
% import org.allbinary.game.state.GameStateFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels

-module('GameMidletStateFactory').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'INSTANCE'}, 'GameMidletStateFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, currentGameState}, erlang:get({'GameStateFactory':getInstance(), 'NO_GAME_STATE'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('GameMidletStateFactory', 'INSTANCE')).

getCurrentGameState(This) ->
        erlang:get({This, currentGameState}).

setCurrentGameState(This, CurrentGameState) ->
        (fun(Target_N66045) -> (erlang:get({Target_N66045, '$class'})):putF(Target_N66045, (fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):toString(Target_N66065) end)((fun(Target_N66072) -> (erlang:get({Target_N66072, '$class'})):append(Target_N66072, (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):toString(Target_N66143, CurrentGameState) end)('StringUtil':getInstance())) end)((fun(Target_N66079) -> (erlang:get({Target_N66079, '$class'})):append(Target_N66079, " GameState: ") end)((fun(Target_N66086) -> (erlang:get({Target_N66086, '$class'})):append(Target_N66086, erlang:get({'CommonLabels':getInstance(), 'CURRENT'})) end)('StringMaker':new())))), This, "setCurrentGameState") end)(erlang:get({This, logUtil})),
        erlang:put({This, currentGameState}, CurrentGameState).

