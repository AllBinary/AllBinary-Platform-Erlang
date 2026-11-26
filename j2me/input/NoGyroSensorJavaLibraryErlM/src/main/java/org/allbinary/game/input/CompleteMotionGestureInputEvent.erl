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
% package org.allbinary.game.input
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonStrings

-module('CompleteMotionGestureInputEvent').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CompleteMotionGestureInputInterface
-allbinary_super(['AllBinaryEventObject']).
-allbinary_implements(['CompleteMotionGestureInputInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, name}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, motionGestureInput}, erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'})),
    ok.


new(Name, MotionGestureInput) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, MotionGestureInput),
    This.

'$init'(This, Name, MotionGestureInput) when (is_list(Name) orelse Name =:= undefined) ->
        'AllBinaryEventObject':'$init'(This, MotionGestureInput),
        init_fields(This),
        (erlang:get({This, '$class'})):setName(This, Name),
        try
            (erlang:get({This, '$class'})):setMotionGestureInput(This, MotionGestureInput)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):put(Target_N66107, erlang:get({CommonStrings, 'EXCEPTION'}), This, "InputToGameKeyEventAction", E) end)(erlang:get({This, logUtil}))
        end.

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name);
setName(This, Argument1) ->
    'AllBinaryEventObject':setName(This, Argument1).

getName(This) ->
        erlang:get({This, name}).

setMotionGestureInput(This, MotionGestureInput) ->
        erlang:put({This, motionGestureInput}, MotionGestureInput).

getMotionGestureInput(This) ->
        erlang:get({This, motionGestureInput}).

