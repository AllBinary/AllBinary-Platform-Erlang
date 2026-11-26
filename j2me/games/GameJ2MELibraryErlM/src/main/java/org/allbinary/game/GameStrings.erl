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

-module('GameStrings').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PROCESS_TICK'}, "processTick"),
    erlang:put({This, 'ON_GAME_INITIALIZED'}, "onGameInitialized"),
    erlang:put({This, 'UPDATESURFACE'}, "updateSurface"),
    erlang:put({This, 'ON_SET_DISPLAYABLE'}, "onSetDisplayable"),
    erlang:put({This, 'UNPAUSE'}, "unPause"),
    erlang:put({This, 'TOGGLE_MENU'}, "toggleMenu"),
    erlang:put({This, 'SET_GAME_OVER'}, "setGameOver"),
    erlang:put({This, 'GAME_STATE'}, "Game State: "),
    erlang:put({This, 'SET_GAME_STATE'}, "setGameState"),
    erlang:put({This, 'STOP_GAME_CANVAS_RUNNABLE_INTERFACE'}, "stopGameCanvasRunnableInterface"),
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
        erlang:get(allbinary_java:static_key('GameStrings', instance)).

