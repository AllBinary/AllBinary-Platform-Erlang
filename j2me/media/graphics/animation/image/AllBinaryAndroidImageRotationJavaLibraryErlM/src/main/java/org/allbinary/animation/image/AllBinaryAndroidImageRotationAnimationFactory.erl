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
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo

-module('AllBinaryAndroidImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrement, 0),
    allbinary_java:init_field(This, resizeCanvasForRotation, false),
    ok.


% throws Exception
createFactory(Image, Width, Height, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height) ->
        'AllBinaryAndroidImageRotationAnimationFactory':new(Image, Width, Height, trunc((allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N65957) -> (erlang:get({Target_N65957, '$class'})):getGameControlFidelity(Target_N65957) end)('GameConfigurationCentral':getInstance())))), AnimationBehaviorFactory, false);
createFactory(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createFactory(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createFactoryA(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
        'AllBinaryAndroidImageRotationAnimationFactory':new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, false);
createFactoryA(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'BaseImageAnimationFactory':createFactoryA(Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
createFactoryU(Image, AnimationBehaviorFactory) ->
        AndroidImageRotationAnimationFactory = 'AllBinaryAndroidImageRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), trunc((allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):getGameControlFidelity(Target_N66465) end)('GameConfigurationCentral':getInstance())))), AnimationBehaviorFactory, false),
        (erlang:get({AndroidImageRotationAnimationFactory, '$class'})):init(AndroidImageRotationAnimationFactory, (-((erlang:get({Image, '$class'})):getWidth(Image) bsr 2)), (-((erlang:get({Image, '$class'})):getHeight(Image) bsr 2))),
        AndroidImageRotationAnimationFactory.

% throws Exception
createFactoryDXYU(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        AndroidImageRotationAnimationFactory = 'AllBinaryAndroidImageRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), trunc((allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N66835) -> (erlang:get({Target_N66835, '$class'})):getGameControlFidelity(Target_N66835) end)('GameConfigurationCentral':getInstance())))), AnimationBehaviorFactory, false),
        (erlang:get({AndroidImageRotationAnimationFactory, '$class'})):init(AndroidImageRotationAnimationFactory, Dx, Dy),
        AndroidImageRotationAnimationFactory;
createFactoryDXYU(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createFactoryDXYU(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createFactoryADXY(Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
        AndroidImageRotationAnimationFactory = 'AllBinaryAndroidImageRotationAnimationFactory':new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation),
        (erlang:get({AndroidImageRotationAnimationFactory, '$class'})):init(AndroidImageRotationAnimationFactory, Dx, Dy),
        AndroidImageRotationAnimationFactory;
createFactoryADXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'BaseImageAnimationFactory':createFactoryADXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDy}, Dy);
init(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':init(This, Argument1, Argument2).

new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation),
    This.

'$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory, ResizeCanvasForRotation) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement), is_boolean(ResizeCanvasForRotation) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, angleIncrement}, AngleIncrement),
        erlang:put({This, resizeCanvasForRotation}, ResizeCanvasForRotation).

% throws Exception
getCanvasImage(This) ->
        try
        Features = 'Features':getInstance(),
        case (erlang:get({This, resizeCanvasForRotation}) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
            true ->
            throw({'$return', (fun(Target_N68161) -> (erlang:get({Target_N68161, '$class'})):createImageScale(Target_N68161, (erlang:get({This, '$class'})):getImage(This), 1.44, false) end)('ImageCopyUtil':getInstance())});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):getImage(This)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        CanvasImage = (erlang:get({This, '$class'})):getCanvasImage(This),
        ScaledImage = (fun(Target_N68317) -> (erlang:get({Target_N68317, '$class'})):createImage(Target_N68317, CanvasImage, erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})),
        CopyOfScaledImage = (fun(Target_N68458) -> (erlang:get({Target_N68458, '$class'})):createImage(Target_N68458, ScaledImage) end)('ImageCopyUtil':getInstance()),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N68705) -> (erlang:get({Target_N68705, '$class'})):processAdjust(Target_N68705, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AllBinaryAdjustedAndroidImageRotationAnimation':new(ScaledImage, CopyOfScaledImage, 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N68859) -> (erlang:get({Target_N68859, '$class'})):getOrCreateInstance(Target_N68859) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'AllBinaryFlickerAndroidImageRotationAnimation':new(ScaledImage, CopyOfScaledImage, 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N68669) -> (erlang:get({Target_N68669, '$class'})):getOrCreateInstance(Target_N68669) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

