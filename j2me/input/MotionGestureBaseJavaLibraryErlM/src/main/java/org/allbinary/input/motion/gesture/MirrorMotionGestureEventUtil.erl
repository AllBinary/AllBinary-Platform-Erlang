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
% package org.allbinary.input.motion.gesture
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.input.motion.gesture.observer.MotionEventCircularPool
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent

-module('MirrorMotionGestureEventUtil').
-allbinary_package('org.allbinary.input.motion.gesture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MirrorMotionGestureEventUtil':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, motionEventCircularPool, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, motionEventCircularPool}, 'MotionEventCircularPool':createPool('Integer':'MAX_VALUE'())).

% throws Exception
mirrorVerticle(This, MotionGestureEvent, HalfWidth) when is_integer(HalfWidth) ->
        Event = (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):getInstance(Target_N65905, (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent)) end)(erlang:get({This, motionEventCircularPool})),
        PreviousNewX = (erlang:get({This, '$class'})):getNewX(This, (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):getX(Target_N65989) end)((erlang:get({MotionGestureEvent, '$class'})):getPreviousPoint(MotionGestureEvent)), HalfWidth),
        CurrentNewX = (erlang:get({This, '$class'})):getNewX(This, (fun(Target_N66065) -> (erlang:get({Target_N66065, '$class'})):getX(Target_N66065) end)((erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent)), HalfWidth),
        PointFactory = 'PointFactory':getInstance(),
        MirroredPreviousPoint = (erlang:get({PointFactory, '$class'})):createXY(PointFactory, PreviousNewX, (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):getY(Target_N66204) end)((erlang:get({MotionGestureEvent, '$class'})):getPreviousPoint(MotionGestureEvent))),
        MirroredCurrentPoint = (erlang:get({PointFactory, '$class'})):createXY(PointFactory, CurrentNewX, (fun(Target_N66289) -> (erlang:get({Target_N66289, '$class'})):getY(Target_N66289) end)((erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent))),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, MirroredPreviousPoint),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, MirroredCurrentPoint),
        Event.

getNewX(This, X, HalfWidth) when is_integer(X), is_integer(HalfWidth) ->
        erlang:put({local, ?MODULE, 'N66485', newX}, 0),
        case (X > HalfWidth) of
            true ->
            erlang:put({local, ?MODULE, 'N66485', newX}, (HalfWidth - ((X - HalfWidth))));
            false ->
            erlang:put({local, ?MODULE, 'N66485', newX}, (HalfWidth + ((HalfWidth - X))))
        end,
        erlang:get({local, ?MODULE, 'N66485', newX}).

getInstance() ->
        erlang:get(allbinary_java:static_key('MirrorMotionGestureEventUtil', instance)).

