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
% import org.allbinary.game.configuration.persistance.GamePersistanceStrings
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.game.input.mapping.PersistentInputMapping
% import org.allbinary.input.motion.button.BasicTouchInputFactory
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory

-module('MotionJ2MEDefaultGameInputMapping').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PersistentInputMapping']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PersistentInputMapping', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'PersistentInputMapping':'$init'(This, erlang:get({'GamePersistanceStrings':getInstance(), 'DEFAULT_INPUT_MAPPING_RECORD_ID'})),
        init_fields(This),
        InputToGameKeyMapping = (erlang:get({This, '$class'})):getInputMapping(This),
        GameKeyFactory = 'GameKeyFactory':getInstance(),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({GameKeyFactory, 'KEY_NUM2'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({GameKeyFactory, 'KEY_NUM4'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({GameKeyFactory, 'KEY_NUM6'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({GameKeyFactory, 'KEY_NUM8'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({GameKeyFactory, 'GAME_A'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM3'}), erlang:get({GameKeyFactory, 'GAME_B'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({GameKeyFactory, 'GAME_C'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({GameKeyFactory, 'GAME_D'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEVEL_DOWN'}), erlang:get({GameKeyFactory, 'LEVEL_DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEVEL_UP'}), erlang:get({GameKeyFactory, 'LEVEL_UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({GameKeyFactory, 'UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({GameKeyFactory, 'DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({GameKeyFactory, 'LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({GameKeyFactory, 'RIGHT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_POUND'}), erlang:get({GameKeyFactory, 'KEY_POUND'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_STAR'}), erlang:get({GameKeyFactory, 'KEY_STAR'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({GameKeyFactory, 'KEY_NUM1'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM3'}), erlang:get({GameKeyFactory, 'KEY_NUM3'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM5'}), erlang:get({GameKeyFactory, 'KEY_NUM5'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({GameKeyFactory, 'KEY_NUM7'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({GameKeyFactory, 'KEY_NUM9'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({GameKeyFactory, 'KEY_NUM0'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({GameKeyFactory, 'FIRE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({'TouchMotionGestureFactory':getInstance(), 'UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({'TouchMotionGestureFactory':getInstance(), 'DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({'TouchMotionGestureFactory':getInstance(), 'LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({'TouchMotionGestureFactory':getInstance(), 'RIGHT'})),
        BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({BasicTouchInputFactory, 'UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({BasicTouchInputFactory, 'LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({BasicTouchInputFactory, 'RIGHT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({BasicTouchInputFactory, 'DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FIVE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FOUR'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_THREE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_TWO'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM3'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_ONE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM2'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SIX'})).

