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
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo

-module('AllBinaryHTMLImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrement, 0),
    ok.


% throws Exception
createFactoryADXY(Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
        HtmlImageRotationAnimationFactory = 'AllBinaryHTMLImageRotationAnimationFactory':new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory),
        (erlang:get({HtmlImageRotationAnimationFactory, '$class'})):init(HtmlImageRotationAnimationFactory, Dx, Dy),
        HtmlImageRotationAnimationFactory;
createFactoryADXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'BaseImageAnimationFactory':createFactoryADXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, angleIncrement}, AngleIncrement).

init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), originalDy}, Dy);
init(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':init(This, Argument1, Argument2).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        ScaledImage = (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):createImage(Target_N66656, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})),
        CopyOfScaledImage = (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):createImage(Target_N66804, ScaledImage) end)('ImageCopyUtil':getInstance()),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):processAdjust(Target_N67047, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AllBinaryAdjustedHTMLImageRotationAnimation':new(ScaledImage, CopyOfScaledImage, 'AngleInfo':getInstance((erlang:get({This, '$class'})):getAngleIncrement(This)), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):getOrCreateInstance(Target_N67201) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'AllBinaryHTMLImageRotationAnimation':new(ScaledImage, CopyOfScaledImage, 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):getOrCreateInstance(Target_N67015) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrement}).

