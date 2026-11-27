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
% import org.allbinary.animation.VectorAnimation
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.AnimationFrameToImageUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.media.ScaleProperties
% import org.allbinary.media.image.ImageToRotationImageArrayUtil
% import org.allbinary.vector.VectorInfo

-module('VectorToImageArrayRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, imageArray}, erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
    allbinary_java:init_field(This, angleIncrement, 0),
    ok.


new(VectorInfo, BasicColor, AnimationBehaviorFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, VectorInfo, BasicColor, AnimationBehaviorFactory),
    This.

'$init'(This, VectorInfo, BasicColor, AnimationBehaviorFactory) ->
        'BaseImageAnimationFactory':'$init'(This, (fun(Target_N66057) -> (erlang:get({Target_N66057, '$class'})):getInstanceTranslate(Target_N66057, (erlang:get({VectorInfo, '$class'})):getWidth(VectorInfo), (erlang:get({VectorInfo, '$class'})):getHeight(VectorInfo), 'VectorAnimation':createVectorAnimation((erlang:get({VectorInfo, '$class'})):getPoints(VectorInfo), BasicColor, (erlang:get({AnimationBehaviorFactory, '$class'})):getOrCreateInstance(AnimationBehaviorFactory))) end)('AnimationFrameToImageUtil':getInstance()), 'PrimitiveIntUtil':getArrayInstance(), 0, 0, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        AngleFactory = 'AngleFactory':getInstance(),
        erlang:put({This, angleIncrement}, allbinary_java:divide(erlang:get({AngleFactory, 'TOTAL_ANGLE'}), (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):getGameControlFidelity(Target_N66432) end)('GameConfigurationCentral':getInstance()))),
        erlang:put({This, imageArray}, (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):generate(Target_N66477, (erlang:get({This, '$class'})):getImage(This), (erlang:get({This, '$class'})):getAngleIncrement(This), trunc(erlang:get({AngleFactory, 'TOTAL_ANGLE'}))) end)('ImageToRotationImageArrayUtil':getInstance())).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            throw({'$return', 'AdjustedImageArrayRotationAnimation':new(erlang:get({This, imageArray}), 'AngleInfo':getInstance((erlang:get({This, '$class'})):getAngleIncrement(This)), trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):getOrCreateInstance(Target_N66926) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'AdjustedImageArrayRotationAnimation':createAnimation(erlang:get({This, imageArray}), 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})), (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):getOrCreateInstance(Target_N66758) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrement}).

setInitialScale(This, ScaleProperties) ->
        ok.

