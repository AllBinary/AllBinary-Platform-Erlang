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
% package org.allbinary.animation
% import org.allbinary.media.ScaleProperties

-module('SingletonAnimationInterfaceFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface', 'ProceduralAnimationInterfaceFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterface_pSingletonAnimationInterfaceFactory', undefined),
    ok.


new(AnimationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface),
    This.

'$init'(This, AnimationInterface) ->
    init_fields(This),
        erlang:put({This, 'animationInterface_pSingletonAnimationInterfaceFactory'}, AnimationInterface).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        erlang:get({This, 'animationInterface_pSingletonAnimationInterfaceFactory'}).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        erlang:get({This, 'animationInterface_pSingletonAnimationInterfaceFactory'}).

setInitialScale(This, ScaleProperties) ->
        ok.

