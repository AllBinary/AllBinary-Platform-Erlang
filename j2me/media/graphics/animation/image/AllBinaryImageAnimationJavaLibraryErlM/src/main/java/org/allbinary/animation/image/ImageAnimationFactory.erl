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
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.graphics.opengles.OpenGLUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('ImageAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    ok.


% throws Exception
createFactory(Image) ->
        'ImageAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, 'AnimationBehaviorFactory':getInstance()).

new(Image, Width, Height, Dx, Dy, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, Dx, Dy, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, Dx, Dy, AnimationBehaviorFactory),
        init_fields(This).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        erlang:put({local, ?MODULE, 'N66131', scaledImage}, (fun(Target_N66150) -> (erlang:get({Target_N66150, '$class'})):createImage(Target_N66150, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil}))),
        OpenGLUtil = 'OpenGLUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66131', scaledImage}, (erlang:get({OpenGLUtil, '$class'})):addImage(OpenGLUtil, erlang:get({local, ?MODULE, 'N66131', scaledImage}))),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):processAdjust(Target_N66499, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AdjustedImageAnimation':new(erlang:get({local, ?MODULE, 'N66131', scaledImage}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):getOrCreateInstance(Target_N66587) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'ImageAnimation':new(erlang:get({local, ?MODULE, 'N66131', scaledImage}), (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):getOrCreateInstance(Target_N66467) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

