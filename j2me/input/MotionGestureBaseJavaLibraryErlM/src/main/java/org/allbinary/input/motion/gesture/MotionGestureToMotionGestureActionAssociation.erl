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
% import org.allbinary.game.input.CompleteMotionGestureInputEvent
% import org.allbinary.util.BasicArrayList

-module('MotionGestureToMotionGestureActionAssociation').
-allbinary_package('org.allbinary.input.motion.gesture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, list, undefined),
    allbinary_java:init_field(This, motionGestureAction, undefined),
    ok.


new(List, CommandAction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, List, CommandAction),
    This.

'$init'(This, List, CommandAction) ->
    init_fields(This),
        erlang:put({This, list}, List),
        erlang:put({This, motionGestureAction}, CommandAction).

getMotionGesture(This) ->
        erlang:get({This, list}).

setMotionGestures(This, List) ->
        erlang:put({This, list}, List).

getCommandAction(This) ->
        erlang:get({This, motionGestureAction}).

setMotionGestureAction(This, CommandAction) ->
        erlang:put({This, motionGestureAction}, CommandAction).

isMotionGestureArrayEquals(This, AList) ->
        try
        Size = (erlang:get({AList, '$class'})):size(AList),
        case ((fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):size(Target_N66112) end)(erlang:get({This, list})) =/= Size) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            case (array:get(I, erlang:get({AList, objectArray})) =/= array:get(I, erlang:get({erlang:get({This, list}), objectArray}))) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq((Size - 1), 0, -1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

