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

-module('RightToLeftImageAnimationFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    ok.


new(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        'BaseImageAnimationFactory':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image), Dx, Dy, AnimationBehaviorFactory),
        init_fields(This).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        ScaledImage = (fun(Target_N65972) -> (erlang:get({Target_N65972, '$class'})):createImage(Target_N65972, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):processAdjust(Target_N66223, This) end)(erlang:get({This, animationFactoryImageScaleUtil})),
            throw({'$return', 'AdjustedRightToLeftImageAnimation':new(ScaledImage, erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):getOrCreateInstance(Target_N66311) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'RightToLeftImageAnimation':new(ScaledImage, (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):getOrCreateInstance(Target_N66191) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

