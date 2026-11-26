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
% import org.allbinary.input.motion.button.TouchButtonRecognizer
% import org.allbinary.input.motion.gesture.MotionGestureRecognizer
% import org.allbinary.logic.communication.log.LogUtil

-module('AllMotionRecognizer').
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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, motionGestureRecognizer, undefined),
    erlang:put({This, touchButtonProcessing}, false),
    allbinary_java:init_field(This, touchButtonRecognizer, undefined),
    allbinary_java:init_field(This, id, 0),
    allbinary_java:init_field(This, lastX, 0),
    allbinary_java:init_field(This, lastY, 0),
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
        erlang:put({This, id}, allbinary_java:first(erlang:get(allbinary_java:static_key('AllMotionRecognizer', index)), erlang:put(allbinary_java:static_key('AllMotionRecognizer', index), erlang:get(allbinary_java:static_key('AllMotionRecognizer', index)) + 1))),
        erlang:put({This, motionGestureRecognizer}, 'MotionGestureRecognizer':new(erlang:get({This, id}))),
        erlang:put({This, touchButtonRecognizer}, 'TouchButtonRecognizer':new()).

% throws Exception
processStartMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case (fun(Target_N66174) -> (erlang:get({Target_N66174, '$class'})):pressTouchButtonInput(Target_N66174, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer})) of
            true ->
            erlang:put({This, touchButtonProcessing}, true);
            false -> ok
        end,
        case (not erlang:get({This, touchButtonProcessing})) of
            true ->
            Point = (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):getNextInstance(Target_N66301) end)(erlang:get(allbinary_java:static_key('AllMotionRecognizer', pointCircularPool))),
            (erlang:get({Point, '$class'})):setX(Point, X),
            (erlang:get({Point, '$class'})):setY(Point, Y),
            (fun(Target_N66415) -> (erlang:get({Target_N66415, '$class'})):processPressedMotionEvent(Target_N66415, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
            false -> ok
        end;
processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processStartMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processEndMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):releaseTouchButtonInput(Target_N66606, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer})) of
            true ->
            ok;
            false -> ok
        end,
        case (not erlang:get({This, touchButtonProcessing})) of
            true ->
            Point = (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):getNextInstance(Target_N66701) end)(erlang:get(allbinary_java:static_key('AllMotionRecognizer', pointCircularPool))),
            (erlang:get({Point, '$class'})):setX(Point, X),
            (erlang:get({Point, '$class'})):setY(Point, Y),
            (fun(Target_N66815) -> (erlang:get({Target_N66815, '$class'})):processReleasedMotionEvent(Target_N66815, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
            false -> ok
        end,
        case erlang:get({This, touchButtonProcessing}) of
            true ->
            erlang:put({This, touchButtonProcessing}, false);
            false -> ok
        end;
processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processEndMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processDraggedMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case erlang:get({This, touchButtonProcessing}) of
            true ->
            (fun(Target_N67067) -> (erlang:get({Target_N67067, '$class'})):pressTouchButtonInput(Target_N67067, X, Y, DeviceId) end)(erlang:get({This, touchButtonRecognizer}));
            false -> ok
        end,
        case (not erlang:get({This, touchButtonProcessing})) of
            true ->
            Point = (fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):getNextInstance(Target_N67166) end)(erlang:get(allbinary_java:static_key('AllMotionRecognizer', pointCircularPool))),
            (erlang:get({Point, '$class'})):setX(Point, X),
            (erlang:get({Point, '$class'})):setY(Point, Y),
            (fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):processDraggedMotionEvent(Target_N67280, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
            false -> ok
        end;
processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processDraggedMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processMovedMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        case ((X =/= erlang:get({This, lastX})) orelse (Y =/= erlang:get({This, lastY}))) of
            true ->
            erlang:put({This, lastX}, X),
            erlang:put({This, lastY}, Y),
            Point = (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):getNextInstance(Target_N67650) end)(erlang:get(allbinary_java:static_key('AllMotionRecognizer', pointCircularPool))),
            (erlang:get({Point, '$class'})):setX(Point, X),
            (erlang:get({Point, '$class'})):setY(Point, Y),
            (fun(Target_N67764) -> (erlang:get({Target_N67764, '$class'})):processMovedMotionEvent(Target_N67764, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
            false -> ok
        end;
processMovedMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processMovedMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
processScrolledMotionEvent(This, X, Y, DeviceId, Modifiers) when is_integer(X), is_integer(Y), is_integer(DeviceId), is_integer(Modifiers) ->
        Point = (fun(Target_N67954) -> (erlang:get({Target_N67954, '$class'})):getNextInstance(Target_N67954) end)(erlang:get(allbinary_java:static_key('AllMotionRecognizer', pointCircularPool))),
        (erlang:get({Point, '$class'})):setX(Point, X),
        (erlang:get({Point, '$class'})):setY(Point, Y),
        (fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):processScrolledMotionEvent(Target_N68072, Point, DeviceId, Modifiers) end)(erlang:get({This, motionGestureRecognizer}));
processScrolledMotionEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'MotionRecognizer':processScrolledMotionEvent(This, Argument1, Argument2, Argument3, Argument4).

getMotionGestureRecognizer(This) ->
        erlang:get({This, motionGestureRecognizer}).

