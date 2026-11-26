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

-module('NullRotationAnimationFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface', 'ProceduralAnimationInterfaceFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_ROTATION_ANIMATION_FACTORY'}, 'NullRotationAnimationFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_ROTATION_ANIMATION_ARRAY'}, array:new(0, {default, undefined})),
    erlang:put({This, 'NULL_ANIMATION'}, 'NullRotationAnimation2':new()),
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
        erlang:get(allbinary_java:static_key('NullRotationAnimationFactory', 'NULL_ROTATION_ANIMATION_FACTORY')).

getInstance(This, InstanceId) when is_integer(InstanceId) ->
        erlang:get({This, 'NULL_ANIMATION'}).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        erlang:get({This, 'NULL_ANIMATION'}).

setInitialScale(This, ScaleProperties) ->
        ok.

