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
% package org.allbinary.input
% import org.allbinary.android.input.motion.AnalogLocationInputProcessor
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.analog.AnalogLocationInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.graphics.CustomGPoint
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('DirectionalAnalogLocationInputProcessor').
-allbinary_package('org.allbinary.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameKeyEventSourceInterface
-allbinary_super(['AnalogLocationInputProcessor']).
-allbinary_implements(['GameKeyEventSourceInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AnalogLocationInputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, inputProcessorArray, undefined),
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    erlang:put({This, leftGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    erlang:put({This, rightGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    erlang:put({This, upGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    erlang:put({This, downGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    erlang:put({This, leftTriggerGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    erlang:put({This, rightTriggerGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    ok.


new(InputProcessorArray) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputProcessorArray),
    This.

'$init'(This, InputProcessorArray) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
    'AnalogLocationInputProcessor':'$init'(This),
    init_fields(This),
        erlang:put({This, inputProcessorArray}, InputProcessorArray),
        try
            erlang:put({This, leftGameKeyEvent}, (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):getInstanceForInput(Target_N66417, This, erlang:get({erlang:get({This, gameKeyFactory}), 'LEFT'})) end)('GameKeyEventFactory':getInstance())),
            erlang:put({This, rightGameKeyEvent}, (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):getInstanceForInput(Target_N66486, This, erlang:get({erlang:get({This, gameKeyFactory}), 'RIGHT'})) end)('GameKeyEventFactory':getInstance())),
            erlang:put({This, upGameKeyEvent}, (fun(Target_N66555) -> (erlang:get({Target_N66555, '$class'})):getInstanceForInput(Target_N66555, This, erlang:get({erlang:get({This, gameKeyFactory}), 'UP'})) end)('GameKeyEventFactory':getInstance())),
            erlang:put({This, downGameKeyEvent}, (fun(Target_N66624) -> (erlang:get({Target_N66624, '$class'})):getInstanceForInput(Target_N66624, This, erlang:get({erlang:get({This, gameKeyFactory}), 'DOWN'})) end)('GameKeyEventFactory':getInstance())),
            erlang:put({This, leftTriggerGameKeyEvent}, (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):getInstanceForInput(Target_N66693, This, erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM0'})) end)('GameKeyEventFactory':getInstance())),
            erlang:put({This, rightTriggerGameKeyEvent}, (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):getInstanceForInput(Target_N66762, This, erlang:get({erlang:get({This, gameKeyFactory}), 'KEY_NUM5'})) end)('GameKeyEventFactory':getInstance()))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):put(Target_N66878, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

process(This, AllbinaryLayerManager, AnalogLocationInput) ->
        try
            erlang:put({local, ?MODULE, 'N67005', customGPoint}, undefined),
            erlang:put({local, ?MODULE, 'N67005', customGPoint}, (erlang:get({AnalogLocationInput, '$class'})):getCustomGPoint(AnalogLocationInput)),
            X = (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):getX(Target_N67092) end)(erlang:get({local, ?MODULE, 'N67005', customGPoint})),
            Y = (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):getY(Target_N67131) end)(erlang:get({local, ?MODULE, 'N67005', customGPoint})),
            LeftTrigger = (erlang:get({AnalogLocationInput, '$class'})):getLeftTrigger(AnalogLocationInput),
            RightTrigger = (erlang:get({AnalogLocationInput, '$class'})):getRightTrigger(AnalogLocationInput),
            case (X < 0) of
                true ->
                (fun(Target_N67369) -> (erlang:get({Target_N67369, '$class'})):processAnalog(Target_N67369, AllbinaryLayerManager, erlang:get({This, leftGameKeyEvent}), X) end)(array:get((fun(Target_N67379) -> (erlang:get({Target_N67379, '$class'})):getKey(Target_N67379) end)(erlang:get({This, leftGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false ->
                case (X > 0) of
                true ->
                (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):processAnalog(Target_N67285, AllbinaryLayerManager, erlang:get({This, rightGameKeyEvent}), X) end)(array:get((fun(Target_N67295) -> (erlang:get({Target_N67295, '$class'})):getKey(Target_N67295) end)(erlang:get({This, rightGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false -> ok
            end
            end,
            case (Y < 0) of
                true ->
                (fun(Target_N67577) -> (erlang:get({Target_N67577, '$class'})):processAnalog(Target_N67577, AllbinaryLayerManager, erlang:get({This, downGameKeyEvent}), Y) end)(array:get((fun(Target_N67587) -> (erlang:get({Target_N67587, '$class'})):getKey(Target_N67587) end)(erlang:get({This, downGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false ->
                case (Y > 0) of
                true ->
                (fun(Target_N67493) -> (erlang:get({Target_N67493, '$class'})):processAnalog(Target_N67493, AllbinaryLayerManager, erlang:get({This, upGameKeyEvent}), Y) end)(array:get((fun(Target_N67503) -> (erlang:get({Target_N67503, '$class'})):getKey(Target_N67503) end)(erlang:get({This, upGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false -> ok
            end
            end,
            case (LeftTrigger > 0) of
                true ->
                (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):processAnalog(Target_N67681, AllbinaryLayerManager, erlang:get({This, leftTriggerGameKeyEvent}), LeftTrigger) end)(array:get((fun(Target_N67691) -> (erlang:get({Target_N67691, '$class'})):getKey(Target_N67691) end)(erlang:get({This, leftTriggerGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false -> ok
            end,
            case (RightTrigger > 0) of
                true ->
                (fun(Target_N67789) -> (erlang:get({Target_N67789, '$class'})):processAnalog(Target_N67789, AllbinaryLayerManager, erlang:get({This, rightTriggerGameKeyEvent}), RightTrigger) end)(array:get((fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):getKey(Target_N67799) end)(erlang:get({This, rightTriggerGameKeyEvent})), erlang:get({This, inputProcessorArray})));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67930) -> (erlang:get({Target_N67930, '$class'})):put(Target_N67930, "Unable to process analog input", This, erlang:get({CommonStrings, 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

getSourceId(This) ->
        0.

