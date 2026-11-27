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
% import javax.microedition.lcdui.NullImage
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.image.ImageToRotationImageArrayUtil

-module('AllBinaryArrayImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageArray}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
    allbinary_java:init_field(This, angleIncrement, 0),
    ok.


% throws Exception
createFactory(Image, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        ArrayImageRotationAnimationFactory = 'AllBinaryArrayImageRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), allbinary_java:divide(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):getGameControlFidelity(Target_N66020) end)('GameConfigurationCentral':getInstance())), 'AnimationBehaviorFactory':getInstance()),
        (erlang:get({ArrayImageRotationAnimationFactory, '$class'})):initDXY(ArrayImageRotationAnimationFactory, Dx, Dy),
        ArrayImageRotationAnimationFactory;
createFactory(Argument1, Argument2, Argument3) ->
    'BaseImageAnimationFactory':createFactory(Argument1, Argument2, Argument3).

% throws Exception
createFactoryA(Image, Dx, Dy, AngleIncrement) when is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
        ArrayImageRotationAnimationFactory = 'AllBinaryArrayImageRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), AngleIncrement, 'AnimationBehaviorFactory':getInstance()),
        (erlang:get({ArrayImageRotationAnimationFactory, '$class'})):initDXY(ArrayImageRotationAnimationFactory, Dx, Dy),
        ArrayImageRotationAnimationFactory;
createFactoryA(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createFactoryA(Argument1, Argument2, Argument3, Argument4).

new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, angleIncrement}, AngleIncrement),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        (erlang:get({This, '$class'})):setImageArray(This, (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):generate(Target_N66811, (erlang:get({This, '$class'})):getImage(This), (erlang:get({This, '$class'})):getAngleIncrement(This), trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}))) end)('ImageToRotationImageArrayUtil':getInstance())).

initDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDy}, Dy);
initDXY(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':initDXY(This, Argument1, Argument2).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        erlang:put({local, ?MODULE, 'N67135', scaledImageArray}, array:new(array:size(erlang:get({This, imageArray})), {default, undefined})),
        Size = array:size(erlang:get({local, ?MODULE, 'N67135', scaledImageArray})),
        Image = (erlang:get({This, '$class'})):getImage(This),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67135', scaledImageArray}, array:set(Index, (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):createImage(Target_N67349, Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})), erlang:get({local, ?MODULE, 'N67135', scaledImageArray})))
        end, lists:seq(0, Size - 1)),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):processAdjust(Target_N67712, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AdjustedImageArrayRotationAnimation':new(erlang:get({local, ?MODULE, 'N67135', scaledImageArray}), 'AngleInfo':getInstance((erlang:get({This, '$class'})):getAngleIncrement(This)), trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):getOrCreateInstance(Target_N67874) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'ImageArrayRotationAnimation':new(erlang:get({local, ?MODULE, 'N67135', scaledImageArray}), 'AngleInfo':getInstance((erlang:get({This, '$class'})):getAngleIncrement(This)), trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})), (fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):getOrCreateInstance(Target_N67680) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

setImageArray(This, ImageArray) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        erlang:put({This, imageArray}, ImageArray);
setImageArray(This, Argument1) ->
    'BaseImageAnimationFactory':setImageArray(This, Argument1).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrement}).

