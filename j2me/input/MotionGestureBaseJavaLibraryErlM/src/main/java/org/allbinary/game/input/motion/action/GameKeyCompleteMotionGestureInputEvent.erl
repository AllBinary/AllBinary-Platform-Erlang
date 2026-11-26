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
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.string.CommonStrings

-module('GameKeyCompleteMotionGestureInputEvent').
-allbinary_package('org.allbinary.game.input.motion.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameKeyEventSourceInterface
-allbinary_super(['CompleteMotionGestureInputEvent']).
-allbinary_implements(['GameKeyEventSourceInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CompleteMotionGestureInputEvent', Function, Arguments).

init_fields(This) ->
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, 'SOURCE_ID'}, erlang:get({erlang:get({This, gameKeyEventFactory}), 'MOTION_GESTURE_SOURCE_ID'})),
    erlang:put({This, gameKey}, erlang:get(allbinary_java:static_key('GameKey', 'NULL_GAME_KEY'))),
    erlang:put({This, gameKeyEvent}, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))),
    allbinary_java:init_field(This, inputToGameKeyMapping, undefined),
    ok.


new(Name, MotionGestureInput, InputToGameKeyMapping) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, MotionGestureInput, InputToGameKeyMapping),
    This.

'$init'(This, Name, MotionGestureInput, InputToGameKeyMapping) when (is_list(Name) orelse Name =:= undefined) ->
        'CompleteMotionGestureInputEvent':'$init'(This, Name, MotionGestureInput),
        init_fields(This),
        erlang:put({This, inputToGameKeyMapping}, InputToGameKeyMapping),
        (fun(Target_N66154) -> (erlang:get({Target_N66154, '$class'})):add(Target_N66154, This) end)('GameKeyCompleteMotionGestureInputEventFactory':getInstance()),
        (erlang:get({This, '$class'})):update(This).

getSourceId(This) ->
        erlang:get({This, 'SOURCE_ID'}).

update(This) ->
        try
            (erlang:get({This, '$class'})):setGameKey(This, (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):getInstance(Target_N66351, (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):getId(Target_N66371) end)((erlang:get({This, '$class'})):getMotionGestureInput(This))) end)(erlang:get({This, inputToGameKeyMapping}))),
            (erlang:get({This, '$class'})):setGameKeyEvent(This, (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):getInstanceForInput(Target_N66410, This, (erlang:get({This, '$class'})):getGameKey(This)) end)(erlang:get({This, gameKeyEventFactory})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):put(Target_N66514, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

setGameKeyEvent(This, GameKeyEvent) ->
        erlang:put({This, gameKeyEvent}, GameKeyEvent).

getGameKeyEvent(This) ->
        erlang:get({This, gameKeyEvent}).

setGameKey(This, GameKey) ->
        erlang:put({This, gameKey}, GameKey).

getGameKey(This) ->
        erlang:get({This, gameKey}).

