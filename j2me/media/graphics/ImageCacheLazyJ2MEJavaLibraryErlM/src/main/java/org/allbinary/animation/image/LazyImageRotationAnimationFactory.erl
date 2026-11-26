% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.animation.image
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.ScaleProperties

-module('LazyImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, layoutIndex, 0),
    allbinary_java:init_field(This, animationInterfaceFactoryInterface, undefined),
    erlang:put({This, scaleProperties}, erlang:get(allbinary_java:static_key('ScaleProperties', instance))),
    ok.


new(LayoutIndex, AssociatedLazyAnimationId, AnimationInterfaceFactoryInterface) when is_integer(LayoutIndex), is_integer(AssociatedLazyAnimationId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayoutIndex, AssociatedLazyAnimationId, AnimationInterfaceFactoryInterface),
    This.

'$init'(This, LayoutIndex, AssociatedLazyAnimationId, AnimationInterfaceFactoryInterface) when is_integer(LayoutIndex), is_integer(AssociatedLazyAnimationId) ->
    init_fields(This),
        erlang:put({This, layoutIndex}, LayoutIndex),
        erlang:put({This, animationInterfaceFactoryInterface}, AnimationInterfaceFactoryInterface),
        erlang:put({'ImageCacheFactory':getInstance(), hasAnyLazyAnimationFactories}, true),
        case (erlang:get({erlang:get({This, animationInterfaceFactoryInterface}), animationBehaviorFactory}) =:= 'AnimationBehaviorFactory':getInstance()) of
            true ->
            'ForcedLogUtil':log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", This);
            false -> ok
        end.

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        case (fun(Target_N66146) -> (erlang:get({Target_N66146, '$class'})):isReady(Target_N66146) end)((fun(Target_N66153) -> (erlang:get({Target_N66153, '$class'})):getImage(Target_N66153) end)(erlang:get({This, animationInterfaceFactoryInterface}))) of
            true ->
            (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):setInitialScale(Target_N66275, erlang:get({This, scaleProperties})) end)(erlang:get({This, animationInterfaceFactoryInterface})),
            throw({'$return', (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):getInstance(Target_N66312, InstanceId) end)(erlang:get({This, animationInterfaceFactoryInterface}))});
            false ->
            throw({'$return', 'LazyImageRotationAnimation':new(erlang:get({This, layoutIndex}), InstanceId, erlang:get({This, scaleProperties}), erlang:get({This, animationInterfaceFactoryInterface}), (fun(Target_N66235) -> (erlang:get({Target_N66235, '$class'})):getOrCreateInstance(Target_N66235) end)(erlang:get({erlang:get({This, animationInterfaceFactoryInterface}), animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setInitialScale(This, ScaleProperties) ->
        erlang:put({This, scaleProperties}, ScaleProperties).

