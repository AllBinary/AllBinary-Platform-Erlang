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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('BottomToTopImageAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    ok.


new(Image, AnimationBehaviorFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, AnimationBehaviorFactory),
    This.

'$init'(This, Image, AnimationBehaviorFactory) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory),
        init_fields(This).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        ScaledImage = (fun(Target_N65912) -> (erlang:get({Target_N65912, '$class'})):createImage(Target_N65912, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})),
        'BottomToTopImageAnimation':new(ScaledImage, (fun(Target_N66062) -> (erlang:get({Target_N66062, '$class'})):getOrCreateInstance(Target_N66062) end)(erlang:get({This, animationBehaviorFactory})));
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

