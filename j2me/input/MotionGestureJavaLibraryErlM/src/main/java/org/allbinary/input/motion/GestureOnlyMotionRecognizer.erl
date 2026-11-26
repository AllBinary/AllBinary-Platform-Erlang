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
% package org.allbinary.input.motion
% import org.allbinary.graphics.CustomGPoint
% import org.allbinary.graphics.GPointCircularPool
% import org.allbinary.input.motion.gesture.MotionGestureRecognizer

-module('GestureOnlyMotionRecognizer').
-allbinary_package('org.allbinary.input.motion').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MotionRecognizer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MotionRecognizer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, index}, 0),
    erlang:put({?MODULE, pointCircularPool}, 'GPointCircularPool':new(40)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, motionGestureRecognizer, undefined),
    allbinary_java:init_field(This, id, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MotionRecognizer':'$init'(This),
    init_fields(This),
        erlang:put({This, id}, allbinary_java:first(erlang:get(allbinary_java:static_key('GestureOnlyMotionRecognizer', index)), erlang:put(allbinary_java:static_key('GestureOnlyMotionRecognizer', index), erlang:get(allbinary_java:static_key('GestureOnlyMotionRecognizer', index)) + 1))),
        erlang:put({This, motionGestureRecognizer}, 'MotionGestureRecognizer':new(erlang:get({This, id}))).

% throws Exception
processStartMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N65969) -> (erlang:get({Target_N65969, '$class'})):getNextInstance(Target_N65969) end)(erlang:get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (erlang:get({Point, '$class'})):setX(Point, X),
        (erlang:get({Point, '$class'})):setY(Point, Y),
        (fun(Target_N66083) -> (erlang:get({Target_N66083, '$class'})):processPressedMotionEvent(Target_N66083, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processEndMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N66246) -> (erlang:get({Target_N66246, '$class'})):getNextInstance(Target_N66246) end)(erlang:get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (erlang:get({Point, '$class'})):setX(Point, X),
        (erlang:get({Point, '$class'})):setY(Point, Y),
        (fun(Target_N66360) -> (erlang:get({Target_N66360, '$class'})):processReleasedMotionEvent(Target_N66360, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processDraggedMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getNextInstance(Target_N66523) end)(erlang:get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (erlang:get({Point, '$class'})):setX(Point, X),
        (erlang:get({Point, '$class'})):setY(Point, Y),
        (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):processDraggedMotionEvent(Target_N66637, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

