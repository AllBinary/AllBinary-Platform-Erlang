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
% package org.allbinary.animation.image.sprite
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.image.BaseImageAnimationFactory
% import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('AllBinarySpriteRotationAnimationFactory').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_super(['BaseImageAnimationFactory']).
-allbinary_implements(['ProceduralAnimationInterfaceFactoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, animationFactorySpriteScaleUtil}, 'AnimationFactorySpriteScaleUtil':getInstance()),
    ok.


% throws Exception
createWHDY(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        SpriteRotationAnimationFactory = 'AllBinarySpriteRotationAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), 0, 0, AnimationBehaviorFactory),
        (erlang:get({SpriteRotationAnimationFactory, '$class'})):initWH(SpriteRotationAnimationFactory, Dx, Dy),
        SpriteRotationAnimationFactory;
createWHDY(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createWHDY(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createWH(Image, AnimationBehaviorFactory) ->
        'AllBinarySpriteRotationAnimationFactory':createWHDY(Image, 0, 0, AnimationBehaviorFactory).

% throws Exception
createDXY(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        SpriteRotationAnimationFactory = 'AllBinarySpriteRotationAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getHeight(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory),
        (erlang:get({SpriteRotationAnimationFactory, '$class'})):init(SpriteRotationAnimationFactory, Dx, Dy),
        SpriteRotationAnimationFactory;
createDXY(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createDXY(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createDXYQ(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        SpriteRotationAnimationFactory = 'AllBinarySpriteRotationAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), 0, 0, AnimationBehaviorFactory),
        (erlang:get({SpriteRotationAnimationFactory, '$class'})):init(SpriteRotationAnimationFactory, Dx, Dy),
        SpriteRotationAnimationFactory;
createDXYQ(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createDXYQ(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createQ(Image, AnimationBehaviorFactory) ->
        'AllBinarySpriteRotationAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), (((erlang:get({Image, '$class'})):getHeight(Image) bsr 2)), 0, 0, AnimationBehaviorFactory).

% throws Exception
createWHF(Image, AnimationBehaviorFactory) ->
        'AllBinarySpriteRotationAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getHeight(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory).

new(Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
        'BaseImageAnimationFactory':'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
        init_fields(This),
        case (AnimationBehaviorFactory =:= 'AnimationBehaviorFactory':getInstance()) of
            true ->
            'ForcedLogUtil':log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", This);
            false -> ok
        end.

init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy);
init(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':init(This, Argument1, Argument2).

initWH(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):init(This, Dx, Dy),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) + allbinary_java:divide((-erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width})), 5))),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) + allbinary_java:divide((-erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height})), 5)));
initWH(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':initWH(This, Argument1, Argument2).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        Sprite = (fun(Target_N68167) -> (erlang:get({Target_N68167, '$class'})):createImage(Target_N68167, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactorySpriteScaleUtil})),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            throw({'$return', 'AllBinaryAdjustedSpriteRotationAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N68498) -> (erlang:get({Target_N68498, '$class'})):getOrCreateInstance(Target_N68498) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'AllBinarySpriteRotationAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), (fun(Target_N68396) -> (erlang:get({Target_N68396, '$class'})):getOrCreateInstance(Target_N68396) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        (erlang:get({This, '$class'})):getInstance(This, 0).

