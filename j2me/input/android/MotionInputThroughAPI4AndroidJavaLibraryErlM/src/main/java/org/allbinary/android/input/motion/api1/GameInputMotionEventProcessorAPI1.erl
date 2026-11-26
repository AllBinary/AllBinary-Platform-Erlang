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
% package org.allbinary.android.input.motion.api1
% import android.view.MotionEvent
% import org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor
% import org.allbinary.input.motion.AllMotionRecognizer
% import org.allbinary.input.motion.MotionRecognizer
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('GameInputMotionEventProcessorAPI1').
-allbinary_package('org.allbinary.android.input.motion.api1').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseGameInputMotionEventProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseGameInputMotionEventProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, motionRecognizer}, 'AllMotionRecognizer':new()),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('GameInputMotionEventProcessorAPI1', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GameInputMotionEventProcessorAPI1', instance), 'GameInputMotionEventProcessorAPI1':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GameInputMotionEventProcessorAPI1', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseGameInputMotionEventProcessor':'$init'(This),
    init_fields(This),
        ok.

process(This, MotionEvent) ->
        try
            X = trunc((erlang:get({MotionEvent, '$class'})):getX(MotionEvent)),
            Y = trunc((erlang:get({MotionEvent, '$class'})):getY(MotionEvent)),
            Action = (erlang:get({MotionEvent, '$class'})):getAction(MotionEvent),
            case (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_DOWN'))) of
                true ->
                (fun(Target_N66545) -> (erlang:get({Target_N66545, '$class'})):processStartMotionEvent(Target_N66545, X, Y, (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(erlang:get({This, motionRecognizer}));
                false ->
                case ((Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_UP'))) orelse (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_CANCEL')))) of
                true ->
                (fun(Target_N66475) -> (erlang:get({Target_N66475, '$class'})):processEndMotionEvent(Target_N66475, X, Y, (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(erlang:get({This, motionRecognizer}));
                false ->
                case (Action =:= erlang:get(allbinary_java:static_key('MotionEvent', 'ACTION_MOVE'))) of
                true ->
                (fun(Target_N66405) -> (erlang:get({Target_N66405, '$class'})):processDraggedMotionEvent(Target_N66405, X, Y, (erlang:get({MotionEvent, '$class'})):getDeviceId(MotionEvent), 0) end)(erlang:get({This, motionRecognizer}));
                false -> ok
            end
            end
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):put(Target_N66622, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}))
        end.

