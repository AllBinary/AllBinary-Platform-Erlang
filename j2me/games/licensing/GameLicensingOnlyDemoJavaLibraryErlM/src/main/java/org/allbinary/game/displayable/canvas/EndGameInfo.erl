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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.game.GameInfo
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.string.StringUtil

-module('EndGameInfo').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'NORMAL_GAME_OVER_WIN'}, "You Won"),
    erlang:put({This, 'TEASER_DEMO_GAME_END_LAST_LEVEL'}, "End of Demo."),
    erlang:put({This, 'TEASER_DEMO_GAME_END'}, "Demo Game Over."),
    erlang:put({This, gameOverStr}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, winStr}, erlang:get({This, gameOverStr})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


update(This, GameInfo, MyCanvas) ->
        case (erlang:get({GameInfo, '$class'})):isLastLevel(GameInfo) of
            true ->
            (erlang:get({This, '$class'})):setWinStr(This, erlang:get({This, 'TEASER_DEMO_GAME_END_LAST_LEVEL'})),
            (erlang:get({This, '$class'})):setGameOverStr(This, erlang:get({This, 'TEASER_DEMO_GAME_END_LAST_LEVEL'}));
            false ->
            (erlang:get({This, '$class'})):setWinStr(This, erlang:get({This, 'NORMAL_GAME_OVER_WIN'})),
            (erlang:get({This, '$class'})):setGameOverStr(This, erlang:get({This, 'TEASER_DEMO_GAME_END'}))
        end.

getGameOverStr(This) ->
        erlang:get({This, gameOverStr}).

setGameOverStr(This, GameOverStr) when (is_list(GameOverStr) orelse GameOverStr =:= undefined) ->
        erlang:put({This, gameOverStr}, GameOverStr).

getWinStr(This) ->
        erlang:get({This, winStr}).

setWinStr(This, WinStr) when (is_list(WinStr) orelse WinStr =:= undefined) ->
        erlang:put({This, winStr}, WinStr).

