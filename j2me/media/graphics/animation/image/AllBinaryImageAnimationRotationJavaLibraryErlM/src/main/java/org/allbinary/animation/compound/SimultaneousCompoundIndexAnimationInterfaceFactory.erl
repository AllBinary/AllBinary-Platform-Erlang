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
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.ScaleProperties

-module('SimultaneousCompoundIndexAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, basicAnimationInterfaceFactoryInterfaceArray, undefined),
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
        erlang:put({This, basicAnimationInterfaceFactoryInterfaceArray}, BasicAnimationInterfaceFactoryInterfaceArray),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        Size = array:size(erlang:get({This, basicAnimationInterfaceFactoryInterfaceArray})),
        erlang:put({local, ?MODULE, 'N65961', animationInterfaceArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65961', animationInterfaceArray}, array:set(Index, (fun(Target_N66122) -> (erlang:get({Target_N66122, '$class'})):getInstance(Target_N66122, InstanceId) end)(array:get(Index, erlang:get({This, basicAnimationInterfaceFactoryInterfaceArray}))), erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):getOrCreate(This, erlang:get({local, ?MODULE, 'N65961', animationInterfaceArray})).

getOrCreate(This, AnimationInterfaceArray) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined) ->
        'SimultaneousCompoundIndexAnimation':new(AnimationInterfaceArray, (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):getOrCreateInstance(Target_N66366) end)(erlang:get({This, animationBehaviorFactory}))).

getBasicAnimationInterfaceFactoryInterfaceArray(This) ->
        erlang:get({This, basicAnimationInterfaceFactoryInterfaceArray}).

setInitialScale(This, ScaleProperties) ->
        ok.

