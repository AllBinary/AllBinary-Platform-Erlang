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
% package org.allbinary.game.layer.pickup
% import org.allbinary.animation.Animation
% import org.allbinary.layer.AllBinaryLayer

-module('PickedUpLayerInterfaceFactory').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PickedUpLayerInterfaceFactoryBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PickedUpLayerInterfaceFactoryBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, pickedUpLayerType, undefined),
    allbinary_java:init_field(This, iconLayer, undefined),
    allbinary_java:init_field(This, animationInterface, undefined),
    ok.


new(PickeUpLayerType, IconLayer, AnimationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PickeUpLayerType, IconLayer, AnimationInterface),
    This.

'$init'(This, PickeUpLayerType, IconLayer, AnimationInterface) ->
    'PickedUpLayerInterfaceFactoryBase':'$init'(This),
    init_fields(This),
        erlang:put({This, pickedUpLayerType}, PickeUpLayerType),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, iconLayer}, IconLayer).

getIconLayer(This) ->
        erlang:get({This, iconLayer}).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

getPickedUpLayerType(This) ->
        erlang:get({This, pickedUpLayerType}).

