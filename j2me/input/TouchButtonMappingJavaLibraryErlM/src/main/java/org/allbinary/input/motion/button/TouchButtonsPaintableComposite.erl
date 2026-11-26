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
% package org.allbinary.input.motion.button
% import org.allbinary.game.input.CompleteMotionGestureInputEvent
% import org.allbinary.game.input.CompleteMotionGestureInputEventHandler
% import org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.mapping.InputMappingInterface
% import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.paint.ProcessPaintable
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('TouchButtonsPaintableComposite').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CompleteMotionGestureInputEventListenerInterface
-allbinary_super(['ProcessPaintable']).
-allbinary_implements(['CompleteMotionGestureInputEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProcessPaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, inputMappingInterface, undefined),
    allbinary_java:init_field(This, touchButtonsPaintable, undefined),
    erlang:put({This, timeHelper}, 'TimeDelayHelper':new(250)),
    erlang:put({This, released}, true),
    erlang:put({This, 'METHOD_NAME'}, "onCompleteMotionGestureInputEvent"),
    erlang:put({This, 'RELEASE'}, "Ignoring: MotionGestureInput Release"),
    erlang:put({This, 'FAST_REPEAT'}, "Ignoring: MotionGestureInput Repeated To Quickly"),
    erlang:put({This, 'IGNORE'}, "Ignoring: Until Released"),
    ok.


new(InputMappingInterface, BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputMappingInterface, BasicColor),
    This.

'$init'(This, InputMappingInterface, BasicColor) ->
    'ProcessPaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, inputMappingInterface}, InputMappingInterface),
        (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):addListenerInterface(Target_N66467, This) end)('CompleteMotionGestureInputEventHandler':getInstance()),
        erlang:put({This, touchButtonsPaintable}, 'TouchButtonsMappingPaintable':new(BasicColor)).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onCompleteMotionGestureInputEvent(This, CompleteMotionGestureInputEvent) ->
        try
        try
            (fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):putF(Target_N66890, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onCompleteMotionGestureInputEvent") end)(erlang:get({This, logUtil})),
            TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
            GameKeyCompleteMotionGestureInputEvent = CompleteMotionGestureInputEvent,
            GameKey = (erlang:get({GameKeyCompleteMotionGestureInputEvent, '$class'})):getGameKey(GameKeyCompleteMotionGestureInputEvent),
            MotionGestureInput = (erlang:get({CompleteMotionGestureInputEvent, '$class'})):getMotionGestureInput(CompleteMotionGestureInputEvent),
            case (MotionGestureInput =:= erlang:get({TouchMotionGestureFactory, 'RELEASED'})) of
                true ->
                (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):putF(Target_N67183, erlang:get({This, 'RELEASE'}), This, erlang:get({This, 'METHOD_NAME'})) end)(erlang:get({This, logUtil})),
                erlang:put({This, released}, true),
                throw({'$return', ok});
                false -> ok
            end,
            case ((MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})) andalso (not (fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):isTimeTNT(Target_N67313) end)(erlang:get({This, timeHelper})))) of
                true ->
                (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):putF(Target_N67342, erlang:get({This, 'FAST_REPEAT'}), This, erlang:get({This, 'METHOD_NAME'})) end)(erlang:get({This, logUtil})),
                throw({'$return', ok});
                false -> ok
            end,
            case (not erlang:get({This, released})) of
                true ->
                (fun(Target_N67427) -> (erlang:get({Target_N67427, '$class'})):putF(Target_N67427, erlang:get({This, 'IGNORE'}), This, erlang:get({This, 'METHOD_NAME'})) end)(erlang:get({This, logUtil})),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({This, released}, false),
            (fun(Target_N67512) -> (erlang:get({Target_N67512, '$class'})):putF(Target_N67512, (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):toString(Target_N67532) end)((fun(Target_N67539) -> (erlang:get({Target_N67539, '$class'})):append(Target_N67539, (fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):toString(Target_N67636, MotionGestureInput) end)('StringUtil':getInstance())) end)((fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):append(Target_N67546, " MotionGestureInput: ") end)((fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):append(Target_N67553, (fun(Target_N67589) -> (erlang:get({Target_N67589, '$class'})):toString(Target_N67589, GameKey) end)('StringUtil':getInstance())) end)((fun(Target_N67560) -> (erlang:get({Target_N67560, '$class'})):append(Target_N67560, "GameKey: ") end)('StringMaker':new()))))), This, erlang:get({This, 'METHOD_NAME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):processInputMapping(Target_N67694, GameKey, MotionGestureInput) end)(erlang:get({This, inputMappingInterface}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67748) -> (erlang:get({Target_N67748, '$class'})):put(Target_N67748, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({This, 'METHOD_NAME'}), E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

process(This) ->
        (fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):removeListener(Target_N67900, This) end)('CompleteMotionGestureInputEventHandler':getInstance()).

