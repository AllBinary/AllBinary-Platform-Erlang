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

-module('GameMotionGestureListener').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MotionGestureEventListener
-allbinary_implements(['MotionGestureEventListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, motionGestureCollection}, 'BasicArrayListD':new()),
    erlang:put({This, touchGestureCollection}, 'BasicArrayListD':new()),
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
        (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):putF(Target_N66143, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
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
        (fun(Target_N67037) -> (erlang:get({Target_N67037, '$class'})):add(Target_N67037, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)(erlang:get({This, touchGestureCollection})).

released(This, Ev) ->
        try
            (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):add(Target_N67143, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)(erlang:get({This, touchGestureCollection})),
            (fun(Target_N67189) -> (erlang:get({Target_N67189, '$class'})):onMotionGestureCompleted(Target_N67189, erlang:get({This, touchGestureCollection})) end)(erlang:get({This, signed})),
            (fun(Target_N67226) -> (erlang:get({Target_N67226, '$class'})):clear(Target_N67226) end)(erlang:get({This, touchGestureCollection}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):toString(Target_N67366, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):put(Target_N67415, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "release", E) end)(erlang:get({This, logUtil}))
        end.

onScrolledMotionGestureEvent(This, MotionGestureEvent) ->
        ok.

onMotionGestureEvent(This, Ev) ->
        try
            MotionGestureInput = (erlang:get({Ev, '$class'})):getMotionGesture(Ev),
            case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'PRESSED'})) of
                true ->
                (erlang:get({This, '$class'})):onPressedMotionGestureEvent(This, Ev);
                false ->
                case (MotionGestureInput =:= erlang:get({'TouchMotionGestureFactory':getInstance(), 'RELEASED'})) of
                true ->
                (erlang:get({This, '$class'})):released(This, Ev);
                false ->
                (fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):add(Target_N67738, MotionGestureInput) end)(erlang:get({This, motionGestureCollection})),
                (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):onMotionGestureCompleted(Target_N67772, erlang:get({This, motionGestureCollection})) end)(erlang:get({This, signed})),
                (fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):clear(Target_N67809) end)(erlang:get({This, motionGestureCollection})),
                (fun(Target_N67832) -> (erlang:get({Target_N67832, '$class'})):clear(Target_N67832) end)(erlang:get({This, touchGestureCollection}))
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):toString(Target_N68035, (erlang:get({Ev, '$class'})):getMotionGesture(Ev)) end)('StringUtil':getInstance())),
            (fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):put(Target_N68084, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "onMotionGestureEvent", E) end)(erlang:get({This, logUtil}))
        end.

