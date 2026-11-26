%
% AllBinary Open License Version 1
% Copyright (c) 2009 AllBinary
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
% package org.allbinary.android.input.motion.api5
% import android.view.MotionEvent
% import org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.ScalableListener
% import org.allbinary.input.motion.AllMotionRecognizer
% import org.allbinary.input.motion.MotionRecognizer
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('GameInputMotionEventProcessorAPI5').
-allbinary_package('org.allbinary.android.input.motion.api5').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseGameInputMotionEventProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseGameInputMotionEventProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    allbinary_java:init_field(This, motionRecognizerArray, undefined),
    allbinary_java:init_field(This, 'TOTAL_MINUS_ONE', 0),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameInputMotionEventProcessorAPI5', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameInputMotionEventProcessorAPI5', instance), 'GameInputMotionEventProcessorAPI5':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameInputMotionEventProcessorAPI5', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseGameInputMotionEventProcessor':'$init'(This),
    init_fields(This),
        Size = erlang:get({'GameInputMotionInfoAPI5':getInstance(), 'MAX_POINTERS'}),
        erlang:put({This, motionRecognizerArray}, array:new(Size, {default, undefined})),
        erlang:put({This, 'TOTAL_MINUS_ONE'}, Size),
        lists:foreach(fun(Index) ->
            erlang:put({This, motionRecognizerArray}, array:set(Index, 'AllMotionRecognizer':new(), erlang:get({This, motionRecognizerArray})))
        end, lists:seq(0, Size - 1)).

isValid(This, PointerId) when is_integer(PointerId) ->
        try
        case (PointerId > erlang:get({This, 'TOTAL_MINUS_ONE'})) of
            true ->
            Message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ",
            'ForcedLogUtil':log(allbinary_java:string_concat([Message, PointerId]), This),
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isValid(This, Argument1) ->
    'BaseGameInputMotionEventProcessor':isValid(This, Argument1).

process(This, MotionEvent) ->
        try
            Action = (erlang:get({MotionEvent, '$class'})):getAction(MotionEvent),
            erlang:put({local, ?MODULE, 'N66722', total}, array:size(erlang:get({This, motionRecognizerArray}))),
            case (erlang:get({local, ?MODULE, 'N66722', total}) > (erlang:get({MotionEvent, '$class'})):getPointerCount(MotionEvent)) of
                true ->
                erlang:put({local, ?MODULE, 'N66722', total}, (erlang:get({MotionEvent, '$class'})):getPointerCount(MotionEvent));
                false ->
                Message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ",
                'ForcedLogUtil':log(allbinary_java:string_concat([Message, (erlang:get({MotionEvent, '$class'})):getPointerCount(MotionEvent)]), This)
            end,
            TotalMinusOne = (erlang:get({local, ?MODULE, 'N66722', total}) - 1),
            case (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_DOWN'))) of
                true ->
                lists:foreach(fun(PointerIndex) ->
                    erlang:put({local, ?MODULE, 'N66722', pointerId}, (erlang:get({MotionEvent, '$class'})):getPointerId(MotionEvent, PointerIndex)),
                    case (erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66722', pointerId})) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66722', scalableListener}, (fun(Target_N68457) -> (erlang:get({Target_N68457, '$class'})):getScalableListener(Target_N68457) end)(erlang:get({This, displayInfo}))),
                        erlang:put({local, ?MODULE, 'N66722', x}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getX(MotionEvent, PointerIndex) - (fun(Target_N68558) -> (erlang:get({Target_N68558, '$class'})):getLeft(Target_N68558) end)(erlang:get({This, displayInfo})))), (fun(Target_N68579) -> (erlang:get({Target_N68579, '$class'})):getRatio(Target_N68579, (fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):getRatio(Target_N68596) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        erlang:put({local, ?MODULE, 'N66722', y}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getY(MotionEvent, PointerIndex) - (fun(Target_N68698) -> (erlang:get({Target_N68698, '$class'})):getTop(Target_N68698) end)(erlang:get({This, displayInfo})))), (fun(Target_N68719) -> (erlang:get({Target_N68719, '$class'})):getRatio(Target_N68719, (fun(Target_N68736) -> (erlang:get({Target_N68736, '$class'})):getRatio(Target_N68736) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        (fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):processStartMotionEvent(Target_N68779, erlang:get({local, ?MODULE, 'N66722', x}), erlang:get({local, ?MODULE, 'N66722', y}), (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(array:get(erlang:get({local, ?MODULE, 'N66722', pointerId}), erlang:get({This, motionRecognizerArray})));
                        false -> ok
                    end
                end, lists:seq(TotalMinusOne, 0, -1));
                false ->
                case ((Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_UP'))) orelse (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_CANCEL')))) of
                true ->
                lists:foreach(fun(PointerIndex) ->
                    erlang:put({local, ?MODULE, 'N66722', pointerId}, (erlang:get({MotionEvent, '$class'})):getPointerId(MotionEvent, PointerIndex)),
                    case (erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66722', pointerId})) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66722', scalableListener}, (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):getScalableListener(Target_N67870) end)(erlang:get({This, displayInfo}))),
                        erlang:put({local, ?MODULE, 'N66722', x}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getX(MotionEvent, PointerIndex) - (fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):getLeft(Target_N67971) end)(erlang:get({This, displayInfo})))), (fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):getRatio(Target_N67992, (fun(Target_N68009) -> (erlang:get({Target_N68009, '$class'})):getRatio(Target_N68009) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        erlang:put({local, ?MODULE, 'N66722', y}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getY(MotionEvent, PointerIndex) - (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):getTop(Target_N68111) end)(erlang:get({This, displayInfo})))), (fun(Target_N68132) -> (erlang:get({Target_N68132, '$class'})):getRatio(Target_N68132, (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):getRatio(Target_N68149) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        (fun(Target_N68192) -> (erlang:get({Target_N68192, '$class'})):processEndMotionEvent(Target_N68192, erlang:get({local, ?MODULE, 'N66722', x}), erlang:get({local, ?MODULE, 'N66722', y}), (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(array:get(erlang:get({local, ?MODULE, 'N66722', pointerId}), erlang:get({This, motionRecognizerArray})));
                        false -> ok
                    end
                end, lists:seq(TotalMinusOne, 0, -1));
                false ->
                case (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_MOVE'))) of
                true ->
                lists:foreach(fun(PointerIndex) ->
                    erlang:put({local, ?MODULE, 'N66722', pointerId}, (erlang:get({MotionEvent, '$class'})):getPointerId(MotionEvent, PointerIndex)),
                    case (erlang:get({This, '$class'})):isValid(This, erlang:get({local, ?MODULE, 'N66722', pointerId})) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66722', scalableListener}, (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):getScalableListener(Target_N67291) end)(erlang:get({This, displayInfo}))),
                        erlang:put({local, ?MODULE, 'N66722', x}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getX(MotionEvent, PointerIndex) - (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):getLeft(Target_N67388) end)(erlang:get({This, displayInfo})))), (fun(Target_N67409) -> (erlang:get({Target_N67409, '$class'})):getRatio(Target_N67409, (fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):getRatio(Target_N67426) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        erlang:put({local, ?MODULE, 'N66722', y}, trunc((allbinary_java:divide((((erlang:get({MotionEvent, '$class'})):getY(MotionEvent, PointerIndex) - (fun(Target_N67528) -> (erlang:get({Target_N67528, '$class'})):getTop(Target_N67528) end)(erlang:get({This, displayInfo})))), (fun(Target_N67549) -> (erlang:get({Target_N67549, '$class'})):getRatio(Target_N67549, (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):getRatio(Target_N67566) end)(erlang:get({This, displayInfo}))) end)(erlang:get({local, ?MODULE, 'N66722', scalableListener})))))),
                        (fun(Target_N67609) -> (erlang:get({Target_N67609, '$class'})):processDraggedMotionEvent(Target_N67609, erlang:get({local, ?MODULE, 'N66722', x}), erlang:get({local, ?MODULE, 'N66722', y}), (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(array:get(erlang:get({local, ?MODULE, 'N66722', pointerId}), erlang:get({This, motionRecognizerArray})));
                        false -> ok
                    end
                end, lists:seq(TotalMinusOne, 0, -1));
                false -> ok
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):put(Target_N68945, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

