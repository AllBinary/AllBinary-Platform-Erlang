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
% import org.allbinary.animation.image.BaseImageAnimationFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('OneRowSpriteIndexedAnimationFactory').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseImageAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseImageAnimationFactory', Function, Arguments).

init_fields(This) ->
    erlang:put({This, animationFactorySpriteScaleUtil}, 'AnimationFactorySpriteScaleUtil':getInstance()),
    ok.


% throws Exception
createFactoryDX(Image, Dx, AnimationBehaviorFactory) when is_integer(Dx) ->
        OneRowSpriteIndexedAnimationFactory = 'OneRowSpriteIndexedAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getHeight(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory),
        (erlang:get({OneRowSpriteIndexedAnimationFactory, '$class'})):initW(OneRowSpriteIndexedAnimationFactory, Dx),
        OneRowSpriteIndexedAnimationFactory;
createFactoryDX(Argument1, Argument2, Argument3) ->
    'BaseImageAnimationFactory':createFactoryDX(Argument1, Argument2, Argument3).

% throws Exception
createFactoryDXY(Image, Dx, Dy, AnimationBehaviorFactory) when is_integer(Dx), is_integer(Dy) ->
        OneRowSpriteIndexedAnimationFactory = 'OneRowSpriteIndexedAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getHeight(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory),
        (erlang:get({OneRowSpriteIndexedAnimationFactory, '$class'})):init(OneRowSpriteIndexedAnimationFactory, Dx, Dy),
        OneRowSpriteIndexedAnimationFactory;
createFactoryDXY(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createFactoryDXY(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createFactoryWH(Image, Width, Height, AnimationBehaviorFactory) when is_integer(Width), is_integer(Height) ->
        'OneRowSpriteIndexedAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), Width, Height, 0, 0, AnimationBehaviorFactory);
createFactoryWH(Argument1, Argument2, Argument3, Argument4) ->
    'BaseImageAnimationFactory':createFactoryWH(Argument1, Argument2, Argument3, Argument4).

% throws Exception
createFactory(Image, AnimationBehaviorFactory) ->
        'OneRowSpriteIndexedAnimationFactory':new(Image, 'PrimitiveIntUtil':getArrayInstance(), (erlang:get({Image, '$class'})):getHeight(Image), (erlang:get({Image, '$class'})):getHeight(Image), 0, 0, AnimationBehaviorFactory).

new(Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
    This.

'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined), is_integer(Width), is_integer(Height), is_integer(Dx), is_integer(Dy) ->
        'BaseImageAnimationFactory':'$init'(This, Image, SequenceArray, Width, Height, Dx, Dy, AnimationBehaviorFactory),
        init_fields(This).

init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, Dx),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dy}, Dy);
init(This, Argument1, Argument2) ->
    'BaseImageAnimationFactory':init(This, Argument1, Argument2).

initW(This, Dx) when is_integer(Dx) ->
        (erlang:get({This, '$class'})):init(This, Dx, 0),
        erlang:put({erlang:get({This, animationFactoryInitializationVisitor}), dx}, (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) + (-(erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}) bsr 2))));
initW(This, Argument1) ->
    'BaseImageAnimationFactory':initW(This, Argument1).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        try
        Sprite = (fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):createImage(Target_N67444, (erlang:get({This, '$class'})):getImage(This), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), width}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), height}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactorySpriteScaleUtil})),
        case ((erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}) =/= 0) orelse (erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}) =/= 0)) of
            true ->
            throw({'$return', 'AdjustedSpriteIndexedAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dx}), erlang:get({erlang:get({This, animationFactoryInitializationVisitor}), dy}), (fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):getOrCreateInstance(Target_N67823) end)(erlang:get({This, animationBehaviorFactory})))});
            false ->
            throw({'$return', 'SpriteIndexedAnimation':new(Sprite, (erlang:get({This, '$class'})):getImage(This), erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'}), (fun(Target_N67697) -> (erlang:get({Target_N67697, '$class'})):getOrCreateInstance(Target_N67697) end)(erlang:get({This, animationBehaviorFactory})))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'BaseImageAnimationFactory':getInstance(This, Argument1).

