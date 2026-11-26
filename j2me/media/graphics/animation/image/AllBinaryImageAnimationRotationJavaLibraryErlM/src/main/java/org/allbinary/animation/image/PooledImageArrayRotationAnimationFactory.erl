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
% import javax.microedition.lcdui.Image
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.logic.NullUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.media.ScaleProperties
% import org.allbinary.media.image.ImageToRotationImageArrayUtil

-module('PooledImageArrayRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, allBinaryImageRotationAnimationInfo}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


% throws Exception
createFactory(Image, AnimationBehaviorFactory) ->
        TotalAngle = trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})),
        AngleIncrement = (allbinary_java:divide(TotalAngle, (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):getGameControlFidelity(Target_N65936) end)('GameConfigurationCentral':getInstance()))),
        'PooledImageArrayRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), (-((erlang:get({Image, '$class'})):getWidth(Image) bsr 2)), (-((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), AngleIncrement, AnimationBehaviorFactory).

% throws Exception
createDXY(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        TotalAngle = trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})),
        AngleIncrement = (allbinary_java:divide(TotalAngle, (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):getGameControlFidelity(Target_N66308) end)('GameConfigurationCentral':getInstance()))),
        'PooledImageArrayRotationAnimationFactory':new(Image, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), Dx, Dy, AngleIncrement, AnimationBehaviorFactory).

new(Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
    init_fields(This),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory),
        TotalAngle = trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})),
        ImageArray = (fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):generate(Target_N66773, Image, AngleIncrement, TotalAngle) end)('ImageToRotationImageArrayUtil':getInstance()),
        erlang:put({This, allBinaryImageRotationAnimationInfo}, 'ImageArrayRotationAnimationInfo':new(ImageArray, AngleIncrement, TotalAngle, Dx, Dy)).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        'AdjustedImageArrayRotationAnimation':createAdjustedImageArrayRotationAnimationInfo(erlang:get({This, allBinaryImageRotationAnimationInfo}), (fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):getOrCreateInstance(Target_N67143) end)(erlang:get({This, animationBehaviorFactory}))).

setInitialScale(This, ScaleProperties) ->
        ok.

