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
% package org.allbinary.input.motion.touch.action
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.string.CommonStrings

-module('ReleaseTouchInputToGameKeyEventAction').
-allbinary_package('org.allbinary.input.motion.touch.action').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameKeyCompleteMotionGestureInputEvent']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameKeyCompleteMotionGestureInputEvent', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('ReleaseTouchInputToGameKeyEventAction', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ReleaseTouchInputToGameKeyEventAction', instance), 'ReleaseTouchInputToGameKeyEventAction':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ReleaseTouchInputToGameKeyEventAction', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GameKeyCompleteMotionGestureInputEvent':'$init'(This, "Release Action", erlang:get({'TouchMotionGestureFactory':getInstance(), 'RELEASED'}), (fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):getInputMapping(Target_N66171) end)((fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):getPersistentInputMappingInstance(Target_N66178) end)('PlatformInputMappingFactory':getInstance()))),
        init_fields(This),
        try
            (erlang:get({This, '$class'})):setGameKey(This, erlang:get({This, 'NONE'})),
            (erlang:get({This, '$class'})):setGameKeyEvent(This, (fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):getInstanceForInput(Target_N66257, This, erlang:get({This, 'NONE'})) end)('GameKeyEventFactory':getInstance()))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):put(Target_N66366, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

update(This) ->
        ok.

