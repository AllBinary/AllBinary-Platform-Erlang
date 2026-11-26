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

-module('MotionLaptopDefaultGameInputMapping').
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
        PcKeyFactory = 'PCKeyFactory':getInstance(),
        InputToGameKeyMapping = (erlang:get({This, '$class'})):getInputMapping(This),
        GameKeyFactory = 'GameKeyFactory':getInstance(),
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        BasicTouchInputFactory = 'BasicTouchInputFactory':getInstance(),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'FIRE'}), erlang:get({PcKeyFactory, 'ENTER'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({PcKeyFactory, 'FOUR'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({PcKeyFactory, '_P'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({PcKeyFactory, p})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, 'DPAD_UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, 'DPAD_DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, 'DPAD_LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, 'DPAD_RIGHT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({PcKeyFactory, '_Y'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({PcKeyFactory, '_I'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, '_U'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, '_H'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, '_J'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, '_N'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM5'}), erlang:get({PcKeyFactory, '_M'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({PcKeyFactory, y})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({PcKeyFactory, i})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, u})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, h})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, j})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, n})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM5'}), erlang:get({PcKeyFactory, m})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({PcKeyFactory, '_Q'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({PcKeyFactory, '_E'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, '_W'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, '_A'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, '_D'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, '_S'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM5'}), erlang:get({PcKeyFactory, '_X'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({PcKeyFactory, q})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({PcKeyFactory, e})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({PcKeyFactory, w})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({PcKeyFactory, a})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({PcKeyFactory, d})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({PcKeyFactory, s})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM5'}), erlang:get({PcKeyFactory, x})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({TouchMotionGestureFactory, 'UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({TouchMotionGestureFactory, 'DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({TouchMotionGestureFactory, 'LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({TouchMotionGestureFactory, 'RIGHT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'UP'}), erlang:get({BasicTouchInputFactory, 'UP'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEFT'}), erlang:get({BasicTouchInputFactory, 'LEFT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'RIGHT'}), erlang:get({BasicTouchInputFactory, 'RIGHT'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'DOWN'}), erlang:get({BasicTouchInputFactory, 'DOWN'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FIVE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM7'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_FOUR'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM9'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_THREE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM1'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_TWO'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM3'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_ONE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM2'}), erlang:get({BasicTouchInputFactory, 'SPECIAL_BUTTON_SIX'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM3'}), erlang:get({PcKeyFactory, 'THREE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({PcKeyFactory, 'ZERO'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({PcKeyFactory, 'ONE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_NUM0'}), erlang:get({PcKeyFactory, 'SPACE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_POUND'}), erlang:get({PcKeyFactory, 'DEL'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_POUND'}), erlang:get({PcKeyFactory, 'TWO'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_STAR'}), erlang:get({PcKeyFactory, 'ESCAPE'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'KEY_STAR'}), erlang:get({PcKeyFactory, 'STAR'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEVEL_DOWN'}), erlang:get({PcKeyFactory, 'COMMA'})),
        (erlang:get({InputToGameKeyMapping, '$class'})):add(InputToGameKeyMapping, erlang:get({GameKeyFactory, 'LEVEL_UP'}), erlang:get({PcKeyFactory, 'PERIOD'})).

