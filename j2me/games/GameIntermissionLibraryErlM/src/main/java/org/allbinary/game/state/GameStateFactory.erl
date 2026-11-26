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
% package org.allbinary.game.state
% import org.allbinary.logic.NullUtil

-module('GameStateFactory').
-allbinary_package('org.allbinary.game.state').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, index}, 0),
    erlang:put({This, 'NO_GAME_STATE'}, (erlang:get({This, '$class'})):createGameState(This, "NO_GAME_STATE")),
    erlang:put({This, 'PLAYING_GAME_STATE'}, (erlang:get({This, '$class'})):createGameState(This, "PLAYING_GAME_STATE")),
    erlang:put({This, 'SHOW_END_RESULT_GAME_STATE'}, (erlang:get({This, '$class'})):createGameState(This, "SHOW_END_RESULT_GAME_STATE")),
    erlang:put({This, 'SHOW_HIGH_SCORE_GAME_STATE'}, (erlang:get({This, '$class'})):createGameState(This, "SHOW_HIGH_SCORE_GAME_STATE")),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameStateFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameStateFactory', instance), 'GameStateFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameStateFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

createGameState(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'GameState':new(Name, allbinary_java:first(erlang:get({This, index}), erlang:put({This, index}, erlang:get({This, index}) + 1))).

