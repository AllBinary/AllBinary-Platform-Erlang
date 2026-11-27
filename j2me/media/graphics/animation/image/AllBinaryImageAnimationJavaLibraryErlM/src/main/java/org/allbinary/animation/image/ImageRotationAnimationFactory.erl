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
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo

-module('ImageRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrement, 0),
    ok.


new(Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Width, Height, Dx, Dy, AngleIncrement, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy), is_integer(AngleIncrement) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, angleIncrement}, AngleIncrement),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):processAdjust(Target_N66357, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AdjustedImageBaseRotationAnimation':new((erlang:get({This, '$class'})):getImage(This), 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N66502) -> (erlang:get({Target_N66502, '$class'})):getOrCreateInstance(Target_N66502) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'ImageBaseRotationAnimation':new((erlang:get({This, '$class'})):getImage(This), 'AngleInfo':getInstance(erlang:get({This, angleIncrement})), erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'}), (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):getOrCreateInstance(Target_N66325) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

getAngleIncrementP(This) ->
        erlang:get({This, angleIncrement}).

