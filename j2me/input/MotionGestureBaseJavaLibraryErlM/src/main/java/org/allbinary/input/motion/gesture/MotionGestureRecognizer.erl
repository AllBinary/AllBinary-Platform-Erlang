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
% import org.allbinary.graphics.Line
% import org.allbinary.graphics.PointFactory
% import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration
% import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.MotionEventCircularPool
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
% import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.J2SEMath
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.string.CommonStrings

-module('MotionGestureRecognizer').
-allbinary_package('org.allbinary.input.motion.gesture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, j2seMath}, 'J2SEMath':getInstance()),
    erlang:put({This, origin}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    erlang:put({This, previous}, erlang:get({This, origin})),
    erlang:put({This, intermediate}, erlang:get({This, origin})),
    erlang:put({This, line}, 'Line':new(erlang:get({This, origin}), erlang:get({This, origin}))),
    allbinary_java:init_field(This, motionGesturesHandler, undefined),
    allbinary_java:init_field(This, movedMotionGesturesHandler, undefined),
    allbinary_java:init_field(This, scrolledMotionGesturesHandler, undefined),
    allbinary_java:init_field(This, motionEventCircularPool, undefined),
    ok.


new(Id) when is_integer(Id) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Id),
    This.

'$init'(This, Id) when is_integer(Id) ->
    init_fields(This),
        erlang:put({This, motionEventCircularPool}, 'MotionEventCircularPool':createPool(Id)),
        erlang:put({local, ?MODULE, 'N66528', motionGesturesHandler}, 'BasicEventHandler':new()),
        erlang:put({local, ?MODULE, 'N66528', movedMotionGesturesHandler}, erlang:get({local, ?MODULE, 'N66528', motionGesturesHandler})),
        erlang:put({local, ?MODULE, 'N66528', scrolledMotionGesturesHandler}, erlang:get({local, ?MODULE, 'N66528', motionGesturesHandler})),
        try
            erlang:put({local, ?MODULE, 'N66528', motionGesturesHandler}, 'BasicMotionGesturesHandler':getInstance()),
            erlang:put({local, ?MODULE, 'N66528', movedMotionGesturesHandler}, 'MovedMotionGesturesHandler':getInstance()),
            erlang:put({local, ?MODULE, 'N66528', scrolledMotionGesturesHandler}, 'ScrolledMotionGesturesHandler':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66868) -> (erlang:get({Target_N66868, '$class'})):put(Target_N66868, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, motionGesturesHandler}, erlang:get({local, ?MODULE, 'N66528', motionGesturesHandler})),
        erlang:put({This, movedMotionGesturesHandler}, erlang:get({local, ?MODULE, 'N66528', movedMotionGesturesHandler})),
        erlang:put({This, scrolledMotionGesturesHandler}, erlang:get({local, ?MODULE, 'N66528', scrolledMotionGesturesHandler})).

% throws Exception
processPressedMotionEvent(This, Current, DeviceId, Button) when is_integer(DeviceId), is_integer(Button) ->
        erlang:put({This, intermediate}, erlang:get({This, origin})),
        erlang:put({This, previous}, erlang:get({This, origin})),
        Event = (fun(Target_N67181) -> (erlang:get({Target_N67181, '$class'})):getInstance(Target_N67181, erlang:get({'TouchMotionGestureFactory':getInstance(), 'PRESSED'})) end)(erlang:get({This, motionEventCircularPool})),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, erlang:get({This, previous})),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, Current),
        (fun(Target_N67311) -> (erlang:get({Target_N67311, '$class'})):fireEvent(Target_N67311, Event) end)(erlang:get({This, motionGesturesHandler})),
        true.

% throws Exception
processReleasedMotionEvent(This, Current, DeviceId, Button) when is_integer(DeviceId), is_integer(Button) ->
        Event = (fun(Target_N67476) -> (erlang:get({Target_N67476, '$class'})):getInstance(Target_N67476, erlang:get({'TouchMotionGestureFactory':getInstance(), 'RELEASED'})) end)(erlang:get({This, motionEventCircularPool})),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, erlang:get({This, previous})),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, Current),
        (fun(Target_N67610) -> (erlang:get({Target_N67610, '$class'})):fireEvent(Target_N67610, Event) end)(erlang:get({This, motionGesturesHandler})),
        true.

% throws Exception
processDraggedMotionEvent(This, Current, DeviceId, ButtonMask) when is_integer(DeviceId), is_integer(ButtonMask) ->
        try
        case ((erlang:get({This, previous}) =:= erlang:get({This, origin})) orelse (erlang:get({This, intermediate}) =:= erlang:get({This, origin}))) of
            true ->
            erlang:put({This, previous}, Current),
            erlang:put({This, intermediate}, Current),
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):setP1(Target_N67898, erlang:get({This, previous})) end)(erlang:get({This, line})),
        (fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):setP2(Target_N67935, Current) end)(erlang:get({This, line})),
        MinimumMotionGesture = (fun(Target_N67977) -> (erlang:get({Target_N67977, '$class'})):getMinimumMotionGesture(Target_N67977) end)('MotionGestureConfigurationFactory':getInstance()),
        case (((fun(Target_N68028) -> (erlang:get({Target_N68028, '$class'})):abs(Target_N68028, float((fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):getDeltaX(Target_N68051) end)(erlang:get({This, line})))) end)(erlang:get({This, j2seMath})) < MinimumMotionGesture) andalso ((fun(Target_N68090) -> (erlang:get({Target_N68090, '$class'})):abs(Target_N68090, float((fun(Target_N68113) -> (erlang:get({Target_N68113, '$class'})):getDeltaY(Target_N68113) end)(erlang:get({This, line})))) end)(erlang:get({This, j2seMath})) < MinimumMotionGesture)) of
            true ->
            erlang:put({This, intermediate}, Current),
            throw({'$return', ok});
            false -> ok
        end,
        Gradient = (fun(Target_N68199) -> (erlang:get({Target_N68199, '$class'})):getGradient(Target_N68199) end)(erlang:get({This, line})),
        AbsGradient = float((fun(Target_N68244) -> (erlang:get({Target_N68244, '$class'})):abs(Target_N68244, Gradient) end)(erlang:get({This, j2seMath}))),
        Conf = 'MotionGestureConfigurationFactory':getInstance(),
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'NO_MOTION'})),
        erlang:put({local, ?MODULE, 'N67749', diagonalToleranceHigher}, 12.0),
        erlang:put({local, ?MODULE, 'N67749', diagonalToleranceLower}, 12.0),
        case (erlang:get({Conf, '$class'})):isDiagonalMotionGestureAllowed(Conf) of
            true ->
            erlang:put({local, ?MODULE, 'N67749', diagonalToleranceHigher}, float(((90 - (erlang:get({Conf, '$class'})):getDiagonalTolerance(Conf))))),
            erlang:put({local, ?MODULE, 'N67749', diagonalToleranceLower}, float((erlang:get({Conf, '$class'})):getDiagonalTolerance(Conf)));
            false -> ok
        end,
        case (AbsGradient > math:tan(((erlang:get({local, ?MODULE, 'N67749', diagonalToleranceHigher})) * math:pi() / 180))) of
            true ->
            case ((fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):getDeltaY(Target_N69171) end)(erlang:get({This, line})) > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'UP'}));
                false ->
                erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'DOWN'}))
            end;
            false ->
            case (AbsGradient < math:tan(((erlang:get({local, ?MODULE, 'N67749', diagonalToleranceLower})) * math:pi() / 180))) of
                true ->
                case ((fun(Target_N69045) -> (erlang:get({Target_N69045, '$class'})):getDeltaX(Target_N69045) end)(erlang:get({This, line})) > 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'LEFT'}));
                    false ->
                    erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'RIGHT'}))
                end;
                false ->
                case (Gradient > 0.0) of
                    true ->
                    case ((fun(Target_N68911) -> (erlang:get({Target_N68911, '$class'})):getDeltaX(Target_N68911) end)(erlang:get({This, line})) > 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_UP_LEFT'}));
                        false ->
                        erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_DOWN_RIGHT'}))
                    end;
                    false ->
                    case ((fun(Target_N68784) -> (erlang:get({Target_N68784, '$class'})):getDeltaX(Target_N68784) end)(erlang:get({This, line})) > 0) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_DOWN_LEFT'}));
                        false ->
                        erlang:put({local, ?MODULE, 'N67749', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'DIAGONAL_UP_RIGHT'}))
                    end
                end
            end
        end,
        erlang:put({This, previous}, Current),
        erlang:put({This, intermediate}, Current),
        Event = (fun(Target_N69353) -> (erlang:get({Target_N69353, '$class'})):getInstance(Target_N69353, erlang:get({local, ?MODULE, 'N67749', newMotionGesture})) end)(erlang:get({This, motionEventCircularPool})),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, erlang:get({This, previous})),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, Current),
        (fun(Target_N69467) -> (erlang:get({Target_N69467, '$class'})):fireEvent(Target_N69467, Event) end)(erlang:get({This, motionGesturesHandler})),
        ok
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMovedMotionEvent(This, Current, DeviceId, Button) when is_integer(DeviceId), is_integer(Button) ->
        Event = (fun(Target_N69631) -> (erlang:get({Target_N69631, '$class'})):getInstance(Target_N69631, erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})) end)(erlang:get({This, motionEventCircularPool})),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, erlang:get({This, previous})),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, Current),
        (fun(Target_N69765) -> (erlang:get({Target_N69765, '$class'})):fireEvent(Target_N69765, Event) end)(erlang:get({This, movedMotionGesturesHandler})),
        true.

% throws Exception
processScrolledMotionEvent(This, Current, DeviceId, Button) when is_integer(DeviceId), is_integer(Button) ->
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N69904', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'NO_MOTION'})),
        case (Button > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N69904', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'SCROLL_UP'}));
            false ->
            case (Button < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N69904', newMotionGesture}, erlang:get({TouchMotionGestureFactory, 'SCROLL_DOWN'}));
            false -> ok
        end
        end,
        Event = (fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):getInstance(Target_N70153, erlang:get({local, ?MODULE, 'N69904', newMotionGesture})) end)(erlang:get({This, motionEventCircularPool})),
        (erlang:get({Event, '$class'})):setPreviousPoint(Event, erlang:get({This, previous})),
        (erlang:get({Event, '$class'})):setCurrentPoint(Event, Current),
        (fun(Target_N70267) -> (erlang:get({Target_N70267, '$class'})):fireEvent(Target_N70267, Event) end)(erlang:get({This, scrolledMotionGesturesHandler})),
        true.

getMotionGesturesHandler(This) ->
        erlang:get({This, motionGesturesHandler}).

