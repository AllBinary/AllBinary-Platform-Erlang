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
    put({?MODULE, index}, 0),
    put({?MODULE, pointCircularPool}, 'GPointCircularPool':new(40)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, motionGestureRecognizer, undefined),
    allbinary_java:init_field(This, id, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MotionRecognizer':'$init'(This),
    init_fields(This),
        put({This, id}, allbinary_java:first(get(allbinary_java:static_key('GestureOnlyMotionRecognizer', index)), put(allbinary_java:static_key('GestureOnlyMotionRecognizer', index), get(allbinary_java:static_key('GestureOnlyMotionRecognizer', index)) + 1))),
        put({This, motionGestureRecognizer}, 'MotionGestureRecognizer':new(get({This, id}))).

% throws Exception
processStartMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N65969) -> (get({Target_N65969, '$class'})):getNextInstance(Target_N65969) end)(get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (get({Point, '$class'})):setX(Point, X),
        (get({Point, '$class'})):setY(Point, Y),
        (get({get({This, motionGestureRecognizer}), '$class'})):processPressedMotionEvent(get({This, motionGestureRecognizer}), Point, DeviceId, Modifiers);
processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processEndMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N66246) -> (get({Target_N66246, '$class'})):getNextInstance(Target_N66246) end)(get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (get({Point, '$class'})):setX(Point, X),
        (get({Point, '$class'})):setY(Point, Y),
        (get({get({This, motionGestureRecognizer}), '$class'})):processReleasedMotionEvent(get({This, motionGestureRecognizer}), Point, DeviceId, Modifiers);
processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processDraggedMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N66523) -> (get({Target_N66523, '$class'})):getNextInstance(Target_N66523) end)(get(allbinary_java:static_key('GestureOnlyMotionRecognizer', pointCircularPool))),
        (get({Point, '$class'})):setX(Point, X),
        (get({Point, '$class'})):setY(Point, Y),
        (get({get({This, motionGestureRecognizer}), '$class'})):processDraggedMotionEvent(get({This, motionGestureRecognizer}), Point, DeviceId, Modifiers);
processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

