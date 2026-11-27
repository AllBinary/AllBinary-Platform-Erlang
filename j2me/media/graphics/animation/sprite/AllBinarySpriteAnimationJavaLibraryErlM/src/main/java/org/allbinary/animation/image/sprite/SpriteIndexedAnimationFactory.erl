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
% import org.allbinary.AndroidUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.image.BaseImageAnimationFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('SpriteIndexedAnimationFactory').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ProceduralAnimationInterfaceFactoryInterface
-allbinary_super(['BaseImageAnimationFactory']).
-allbinary_implements(['ProceduralAnimationInterfaceFactoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, animationFactorySpriteScaleUtil}, 'AnimationFactorySpriteScaleUtil':getInstance()),
    erlang:put({This, basicColorArray}, erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'})),
    ok.


% throws Exception
createCWHDXY(Image, BasicColorArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
        'SpriteIndexedAnimationFactory':new(Image, BasicColorArray, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, Dx, Dy, AnimationBehaviorFactory);
createCWHDXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'BaseImageAnimationFactory':createCWHDXY(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
createCWH(Image, BasicColorArray, Width, Height, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Width), is_integer(Height) ->
        SpriteIndexedAnimationFactory = 'SpriteIndexedAnimationFactory':new(Image, BasicColorArray, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory),
        (erlang:get({SpriteIndexedAnimationFactory, '$class'})):initHWH(SpriteIndexedAnimationFactory),
        SpriteIndexedAnimationFactory;
createCWH(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'BaseImageAnimationFactory':createCWH(Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
createWH(Image, Width, Height, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height) ->
        'SpriteIndexedAnimationFactory':new(Image, erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'}), 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory);
createWH(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createWH(Argument1, Argument2, Argument3, Argument4).

new(Image, BasicColorArray, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, BasicColorArray, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, BasicColorArray, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
        'BaseImageAnimationFactory':'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
        init_fields(This),
        erlang:put({This, basicColorArray}, BasicColorArray).

initHWH(This) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, (-(erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}) bsr 2))),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, (-(erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}) bsr 2))),
        case 'AndroidUtil':isAndroid() of
            true ->
            erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) + 3));
            false -> ok
        end.

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        Sprite = (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):createImage(Target_N67419, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactorySpriteScaleUtil})),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            throw({'$return', 'AdjustedSpriteIndexedAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({This, basicColorArray}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):getOrCreateInstance(Target_N67772) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'SpriteIndexedAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({This, basicColorArray}), (fun(Target_N67659) -> (erlang:get({Target_N67659, '$class'})):getOrCreateInstance(Target_N67659) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

% throws Exception
getInstanceAnimation(This, AnimationInterface) ->
        (erlang:get({This, '$class'})):getInstance(This, 0).

