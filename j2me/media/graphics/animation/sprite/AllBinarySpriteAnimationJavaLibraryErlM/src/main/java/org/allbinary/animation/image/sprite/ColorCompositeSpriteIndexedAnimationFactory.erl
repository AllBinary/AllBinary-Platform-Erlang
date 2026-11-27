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
% package org.allbinary.animation.image.sprite
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.image.BaseImageAnimationFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('ColorCompositeSpriteIndexedAnimationFactory').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_super(['BaseImageAnimationFactory']).
-allbinary_implements(['ProceduralAnimationInterfaceFactoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, animationFactorySpriteScaleUtil}, 'AnimationFactorySpriteScaleUtil':getInstance()),
    allbinary_java:init_field(This, basicColorArray, undefined),
    ok.


new(Image, BasicColorArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, BasicColorArray, Width, Height, AnimationBehaviorFactory),
    This.

'$init'(This, Image, BasicColorArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Width), is_integer(Height) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, basicColorArray}, BasicColorArray).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        Sprite = (fun(Target_N66222) -> (erlang:get({Target_N66222, '$class'})):createImage(Target_N66222, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactorySpriteScaleUtil})),
        'SpriteIndexedAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({This, basicColorArray}), (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):getOrCreateInstance(Target_N66393) end)(erlang:get({This, animationBehaviorFactory})));
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        (erlang:get({This, '$class'})):getInstance(This, 0).

