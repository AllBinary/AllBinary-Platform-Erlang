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
% package org.allbinary.game.input

-module('GameInputStrings').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameInputStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'PROCESS_INPUT'}, "processInput"),
    erlang:put({This, 'KEY_PRESSED'}, "keyPressed"),
    erlang:put({This, 'KEY_RELEASED'}, "keyReleased"),
    erlang:put({This, 'KEY_REPEATED'}, "keyRepeated"),
    erlang:put({This, 'ON_PRESS_GAME_KEY'}, "onPressGameKeyEvent"),
    erlang:put({This, 'ON_DOWN_GAME_KEY'}, "onDownGameKeyEvent"),
    erlang:put({This, 'ON_UP_GAME_KEY'}, "onUpGameKeyEvent"),
    erlang:put({This, 'NO_KEY'}, "Key Code Not Mapped For Game: "),
    erlang:put({This, 'ADD_KEY_EVENT'}, "addGameKeyEvent"),
    erlang:put({This, 'REMOVE_KEY_EVENT'}, "removeGameKeyEvent"),
    erlang:put({This, 'STRAFE_LEFT'}, "strafeLeft"),
    erlang:put({This, 'STRAFE_RIGHT'}, "strafeRight"),
    erlang:put({This, 'PROCESS_MOTION_INPUT'}, "processMotionInput"),
    erlang:put({This, 'UDPATE_CURRENT_TOUCH_INPUT_FACTORY'}, "updateCurrentTouchInputFactory"),
    erlang:put({This, 'ENABLE_PLAYER_GAME_INPUTS'}, "Enabling PlayerGameInputs: "),
    erlang:put({This, 'ENABLE_PLAYER_GAME_INPUT'}, "Enabling PlayerGameInput: "),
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
        erlang:get(allbinary_java:static_key('GameInputStrings', instance)).

