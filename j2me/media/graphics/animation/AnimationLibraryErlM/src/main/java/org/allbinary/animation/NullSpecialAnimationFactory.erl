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
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.media.ScaleProperties

-module('NullSpecialAnimationFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface', 'ProceduralAnimationInterfaceFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_SPECIAL_ANIMATION_FACTORY'}, 'NullSpecialAnimationFactory':new()),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getFactoryInstance() ->
        erlang:get(allbinary_java:static_key('NullSpecialAnimationFactory', 'NULL_SPECIAL_ANIMATION_FACTORY')).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        'SpecialAnimation':getInstance().

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        'SpecialAnimation':getInstance().

setInitialScale(This, ScaleProperties) ->
        ok.

