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
% package org.allbinary.game.input.motion.action
% import org.allbinary.game.input.CompleteMotionGestureInputEvent
% import org.allbinary.game.input.CompleteMotionGestureInputEventListener
% import org.allbinary.game.input.event.DownGameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonStrings

-module('GameKeyFromMotionGestureEventListener').
-allbinary_package('org.allbinary.game.input.motion.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CompleteMotionGestureInputEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CompleteMotionGestureInputEventListener', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, previousGameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'CompleteMotionGestureInputEventListener':'$init'(This),
    init_fields(This).


onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onCompleteMotionGestureInputEvent(This, CompleteMotionGestureInputEvent) ->
        try
            GameKeyCompleteMotionGestureInputEvent = CompleteMotionGestureInputEvent,
            GameKeyEvent = (erlang:get({GameKeyCompleteMotionGestureInputEvent, '$class'})):getGameKeyEvent(GameKeyCompleteMotionGestureInputEvent),
            case (GameKeyEvent =/= erlang:get({This, previousGameKeyEvent})) of
                true ->
                case (erlang:get({This, previousGameKeyEvent}) =/= erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) of
                    true ->
                    (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):fireEvent(Target_N66325, erlang:get({This, previousGameKeyEvent})) end)('UpGameKeyEventHandler':getInstance());
                    false -> ok
                end,
                erlang:put({This, previousGameKeyEvent}, GameKeyEvent),
                case ((GameKeyEvent =/= undefined) andalso (GameKeyEvent =/= erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE')))) of
                    true ->
                    (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):fireEvent(Target_N66464, GameKeyEvent) end)('DownGameKeyEventHandler':getInstance());
                    false -> ok
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):put(Target_N66579, erlang:get({CommonStrings, 'EXCEPTION'}), This, "onCompleteMotionGestureInputEvent", E) end)(erlang:get({This, logUtil}))
        end.

