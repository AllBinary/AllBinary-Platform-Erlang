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
% package org.allbinary.input.motion.gesture.observer
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface

-module('MotionEventFactory').
-allbinary_package('org.allbinary.input.motion.gesture.observer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinaryEventObjectFactoryInterface
-allbinary_implements(['AllBinaryEventObjectFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, index}, 0),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, source, undefined),
    allbinary_java:init_field(This, id, 0),
    ok.


new(Source, Id) when is_integer(Id) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Source, Id),
    This.

'$init'(This, Source, Id) when is_integer(Id) ->
    init_fields(This),
        erlang:put({This, source}, Source),
        erlang:put({This, id}, Id),
        erlang:put(allbinary_java:static_key('MotionEventFactory', index), (fun(Target_N65993) -> (erlang:get({Target_N65993, '$class'})):getId(Target_N65993) end)(erlang:get({'TouchMotionGestureFactory':getInstance(), 'LAST_MOTION'}))).

getInstance(This) ->
        try
        InputFactory = 'InputFactory':getInstance(),
        Input = (erlang:get({InputFactory, '$class'})):getInstanceById(InputFactory, allbinary_java:first(erlang:get(allbinary_java:static_key('MotionEventFactory', index)), erlang:put(allbinary_java:static_key('MotionEventFactory', index), erlang:get(allbinary_java:static_key('MotionEventFactory', index)) + 1))),
        case (Input =:= erlang:get({InputFactory, 'NO_INPUT'})) of
            true ->
            throw({'$return', 'MotionGestureEvent':new(erlang:get({This, source}), erlang:get({This, id}), erlang:get({'TouchMotionGestureFactory':getInstance(), 'NO_MOTION'}))});
            false ->
            throw({'$return', 'MotionGestureEvent':new(erlang:get({This, source}), erlang:get({This, id}), Input)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

