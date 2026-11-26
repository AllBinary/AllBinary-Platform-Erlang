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
% import org.allbinary.input.motion.AllMotionRecognizer
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.GameMotionGestureListener
% import org.allbinary.input.motion.gesture.observer.MotionGestureReceiveInterfaceFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('TouchJ2ME').
-allbinary_package('org.allbinary.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'DEVICE_ID'}, 0),
    erlang:put({This, motionRecognizer}, 'AllMotionRecognizer':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        MotionGesturesHandler = (fun(Target_N65937) -> (erlang:get({Target_N65937, '$class'})):getMotionGesturesHandler(Target_N65937) end)((fun(Target_N65944) -> (erlang:get({Target_N65944, '$class'})):getMotionGestureRecognizer(Target_N65944) end)(erlang:get({This, motionRecognizer}))),
        (erlang:get({MotionGesturesHandler, '$class'})):addListenerInterface(MotionGesturesHandler, 'GameMotionGestureListener':new('MotionGestureReceiveInterfaceFactory':getInstance())).

pointerDragged(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
            (fun(Target_N66067) -> (erlang:get({Target_N66067, '$class'})):processDraggedMotionEvent(Target_N66067, X, Y, erlang:get({This, 'DEVICE_ID'}), 0) end)(erlang:get({This, motionRecognizer}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66183) -> (erlang:get({Target_N66183, '$class'})):put(Target_N66183, erlang:get({CommonStrings, 'EXCEPTION'}), This, "pointerDragged", E) end)(erlang:get({This, logUtil}))
        end.

pointerPressed(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
            (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):processStartMotionEvent(Target_N66324, X, Y, erlang:get({This, 'DEVICE_ID'}), 0) end)(erlang:get({This, motionRecognizer}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):put(Target_N66440, erlang:get({CommonStrings, 'EXCEPTION'}), This, "pointerPressed", E) end)(erlang:get({This, logUtil}))
        end.

pointerReleased(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
            (fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):processEndMotionEvent(Target_N66581, X, Y, erlang:get({This, 'DEVICE_ID'}), 0) end)(erlang:get({This, motionRecognizer}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):put(Target_N66697, erlang:get({CommonStrings, 'EXCEPTION'}), This, "pointerReleased", E) end)(erlang:get({This, logUtil}))
        end.

