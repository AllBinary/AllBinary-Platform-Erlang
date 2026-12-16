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
% package org.allbinary.animation.compound
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.ScaleProperties

-module('CompoundAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, basicAnimationInterfaceFactoryInterfaceArrayP, undefined),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(BasicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory),
    This.

'$init'(This, BasicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory) when (is_tuple(BasicAnimationInterfaceFactoryInterfaceArray) orelse BasicAnimationInterfaceFactoryInterfaceArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, basicAnimationInterfaceFactoryInterfaceArrayP}, BasicAnimationInterfaceFactoryInterfaceArray),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        Size = array:size(erlang:get({This, basicAnimationInterfaceFactoryInterfaceArrayP})),
        erlang:put({local, ?MODULE, 'N65961', animationInterfaceArray}, (erlang:get({This, '$class'})):createArray(This, Size)),
        lists:foreach(fun(Index) ->
            OutArrayOld_N66090 = erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray}),
            erlang:put({local, ?MODULE, 'N65961', animationInterfaceArray}, array:set(Index, (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):getInstance(Target_N66114, InstanceId) end)(array:get(Index, erlang:get({This, basicAnimationInterfaceFactoryInterfaceArrayP}))), erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray}))), allbinary_java:publish_array_update(OutArrayOld_N66090, erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray}))
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):createAnimation(This, erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray})).

createArray(This, Size) when is_integer(Size) ->
        erlang:get({'NullAnimationFactory':getFactoryInstance(), 'EMPTY_ARRAY'}).

createAnimation(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):getInstance(Target_N66414, 0) end)('NullAnimationFactory':getFactoryInstance()).

getBasicAnimationInterfaceFactoryInterfaceArray(This) ->
        erlang:get({This, basicAnimationInterfaceFactoryInterfaceArrayP}).

setInitialScale(This, ScaleProperties) ->
        Size = array:size(erlang:get({This, basicAnimationInterfaceFactoryInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):setInitialScale(Target_N66618, ScaleProperties) end)(array:get(Index, erlang:get({This, basicAnimationInterfaceFactoryInterfaceArrayP})))
        end, allbinary_java:seq(0, Size - 1)).

