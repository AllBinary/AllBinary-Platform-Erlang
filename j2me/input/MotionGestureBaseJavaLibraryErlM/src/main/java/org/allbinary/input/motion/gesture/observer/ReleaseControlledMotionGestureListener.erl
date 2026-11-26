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
% package org.allbinary.input.motion.gesture.observer
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('ReleaseControlledMotionGestureListener').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionGestureEventListener
-allbinary_implements(['MotionGestureEventListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, currentMotionGesture}, erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})),
    erlang:put({This, isMouseGestureOccurring}, false),
    erlang:put({This, motionGestureCollection}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, signed, undefined),
    ok.


new(Signed) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Signed),
    This.

'$init'(This, Signed) ->
    init_fields(This),
        (fun(Target_N66185) -> (erlang:get({Target_N66185, '$class'})):putF(Target_N66185, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, signed}, Signed).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This).

onUpMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDownMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalDownRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalDownLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalUpRightMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onDiagonalUpLeftMotionGestureEvent(This, Ev) ->
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onPressedMotionGestureEvent(This, Ev) ->
        erlang:put({This, isMouseGestureOccurring}, true),
        erlang:put({This, currentMotionGesture}, erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})),
        (erlang:get({This, '$class'})):onMotionGestureEvent(This, Ev).

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

released(This, Ev) ->
        try
        try
            case (erlang:get({This, isMouseGestureOccurring}) =:= false) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({This, isMouseGestureOccurring}, false),
            (fun(Target_N67340) -> (erlang:get({Target_N67340, '$class'})):onMotionGestureCompleted(Target_N67340, erlang:get({This, motionGestureCollection})) end)(erlang:get({This, signed})),
            (fun(Target_N67381) -> (erlang:get({Target_N67381, '$class'})):clear(Target_N67381) end)(erlang:get({This, motionGestureCollection}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67420) -> (erlang:get({Target_N67420, '$class'})):put(Target_N67420, (fun(Target_N67440) -> (erlang:get({Target_N67440, '$class'})):toString(Target_N67440) end)((fun(Target_N67447) -> (erlang:get({Target_N67447, '$class'})):append(Target_N67447, (fun(Target_N67498) -> (erlang:get({Target_N67498, '$class'})):toString(Target_N67498, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())) end)((fun(Target_N67454) -> (erlang:get({Target_N67454, '$class'})):append(Target_N67454, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, "release", E) end)(erlang:get({This, logUtil}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

onMotionGestureEvent(This, Ev) ->
        try
        case (erlang:get({This, isMouseGestureOccurring}) =:= false) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        MotionGestureInput = (erlang:get({Ev, '$class'})):getMotionGesture(Ev),
        case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'PRESSED'})) of
            true ->
            (erlang:get({This, '$class'})):onPressedMotionGestureEvent(This, Ev);
            false ->
            case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'RELEASED'})) of
            true ->
            (erlang:get({This, '$class'})):released(This, Ev);
            false ->
            case (erlang:get({This, currentMotionGesture}) =/= MotionGestureInput) of
                true ->
                erlang:put({This, currentMotionGesture}, MotionGestureInput),
                (fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):add(Target_N67862, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)(erlang:get({This, motionGestureCollection}));
                false -> ok
            end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

