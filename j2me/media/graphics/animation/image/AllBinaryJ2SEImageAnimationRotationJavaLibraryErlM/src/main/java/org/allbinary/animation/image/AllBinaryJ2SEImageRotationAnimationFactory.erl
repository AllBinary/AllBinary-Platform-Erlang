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
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.graphics.opengles.OpenGLUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.ImageCopyUtil

-module('AllBinaryJ2SEImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrementP, 0),
    allbinary_java:init_field(This, resizeCanvasForRotation, false),
    ok.


% throws Exception
createDXY(Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
        ImageRotationAnimationFactory = 'AllBinaryJ2SEImageRotationAnimationFactory':new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation),
        erlang:put({erlang:get({ImageRotationAnimationFactory, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({ImageRotationAnimationFactory, animationFactoryInitializationVisitor}), dy}, Dy),
        erlang:put({erlang:get({ImageRotationAnimationFactory, animationFactoryInitializationVisitor}), originalDx}, Dx),
        erlang:put({erlang:get({ImageRotationAnimationFactory, animationFactoryInitializationVisitor}), originalDy}, Dy),
        ImageRotationAnimationFactory;
createDXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'BaseImageAnimationFactory':createDXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation),
    This.

'$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, angleIncrementP}, AngleIncrement),
        erlang:put({This, resizeCanvasForRotation}, ResizeCanvasForRotation).

% throws Exception
getCanvasImage(This) ->
        try
        Features = 'Features':getInstance(),
        case (erlang:get({This, resizeCanvasForRotation}) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
            true ->
            throw({'$return', (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):createImageScale(Target_N66869, (erlang:get({This, '$class'})):getImage(This), 1.44, false) end)('ImageCopyUtil':getInstance())});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):getImage(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        ImageCopyUtil = 'ImageCopyUtil':getInstance(),
        CanvasImage = (erlang:get({This, '$class'})):getCanvasImage(This),
        erlang:put({local, ?MODULE, 'N66953', scaledImage}, (fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):createImage(Target_N67068, CanvasImage, erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil}))),
        OpenGLUtil = 'OpenGLUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66953', scaledImage}, (erlang:get({OpenGLUtil, '$class'})):addImage(OpenGLUtil, erlang:get({local, ?MODULE, 'N66953', scaledImage}))),
        CopyOfScaledImage = (erlang:get({ImageCopyUtil, '$class'})):createImageForRotation(ImageCopyUtil, erlang:get({local, ?MODULE, 'N66953', scaledImage})),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N67538) -> (erlang:get({Target_N67538, '$class'})):processAdjust(Target_N67538, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AllBinaryAdjustedJ2SEImageRotationAnimation':new(erlang:get({local, ?MODULE, 'N66953', scaledImage}), CopyOfScaledImage, 'AngleInfo':getInstance(erlang:get({This, angleIncrementP})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N67692) -> (erlang:get({Target_N67692, '$class'})):getOrCreateInstance(Target_N67692) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'AllBinaryJ2SEImageRotationAnimation':new(erlang:get({local, ?MODULE, 'N66953', scaledImage}), CopyOfScaledImage, 'AngleInfo':getInstance(erlang:get({This, angleIncrementP})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):getOrCreateInstance(Target_N67506) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrementP}).

