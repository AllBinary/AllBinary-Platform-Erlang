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
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.ScaleProperties

-module('AllBinaryFlickerAndroidImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, image}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
    allbinary_java:init_field(This, angleIncrement, 0),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(AngleIncrement) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setImage(This, Image),
        erlang:put({This, angleIncrement}, AngleIncrement),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        Image = (fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):createImage(Target_N66228, (erlang:get({This, '$class'})):getImage(This)) end)('ImageCopyUtil':getInstance()),
        'AllBinaryFlickerAndroidImageRotationAnimation':new((erlang:get({This, '$class'})):getImage(This), Image, 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N66372) -> (erlang:get({Target_N66372, '$class'})):getOrCreateInstance(Target_N66372) end)(erlang:get({This, animationBehaviorFactory}))).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrement}).

setImage(This, Image) ->
        erlang:put({This, image}, Image).

getImage(This) ->
        erlang:get({This, image}).

setInitialScale(This, ScaleProperties) ->
        ok.

