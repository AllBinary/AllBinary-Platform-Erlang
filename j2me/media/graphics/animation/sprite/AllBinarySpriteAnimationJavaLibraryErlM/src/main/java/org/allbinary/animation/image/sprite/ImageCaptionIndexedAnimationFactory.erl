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
% import javax.microedition.media.Player
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.caption.CaptionIndexedAnimation
% import org.allbinary.animation.image.ImageAnimation
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.image.AnimationFactoryImageScaleUtil
% import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.media.audio.Sound

-module('ImageCaptionIndexedAnimationFactory').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterfaceFactoryInterface
-allbinary_implements(['AnimationInterfaceFactoryInterface']).

init_fields(This) ->
    erlang:put({This, animationFactoryImageScaleUtil}, 'AnimationFactoryImageScaleUtil':getInstance()),
    erlang:put({This, animationFactorySpriteScaleUtil}, 'AnimationFactorySpriteScaleUtil':getInstance()),
    allbinary_java:init_field(This, captionImage, undefined),
    allbinary_java:init_field(This, spriteMovieImage, undefined),
    allbinary_java:init_field(This, frameWidth, 0),
    allbinary_java:init_field(This, frameHeight, 0),
    allbinary_java:init_field(This, captionDx, 0),
    allbinary_java:init_field(This, captionDy, 0),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, time, 0),
    allbinary_java:init_field(This, soundInterface, undefined),
    erlang:put({This, scaleProperties}, erlang:get(allbinary_java:static_key('ScaleProperties', instance))),
    allbinary_java:init_field(This, animationBehaviorFactory, undefined),
    ok.


new(CaptionImage, SpriteMovieImage, SoundInterface, FrameWidth, FrameHeight, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehaviorFactory) when is_integer(FrameWidth), is_integer(FrameHeight), is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy), is_integer(Time) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CaptionImage, SpriteMovieImage, SoundInterface, FrameWidth, FrameHeight, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehaviorFactory),
    This.

'$init'(This, CaptionImage, SpriteMovieImage, SoundInterface, FrameWidth, FrameHeight, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehaviorFactory) when is_integer(FrameWidth), is_integer(FrameHeight), is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy), is_integer(Time) ->
    init_fields(This),
        case (AnimationBehaviorFactory =:= 'AnimationBehaviorFactory':getInstance()) of
            true ->
            'ForcedLogUtil':log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", This);
            false -> ok
        end,
        erlang:put({This, captionImage}, CaptionImage),
        erlang:put({This, spriteMovieImage}, SpriteMovieImage),
        erlang:put({This, frameWidth}, FrameWidth),
        erlang:put({This, frameHeight}, FrameHeight),
        erlang:put({This, captionDx}, CaptionDx),
        erlang:put({This, captionDy}, CaptionDy),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy),
        erlang:put({This, time}, Time),
        erlang:put({This, soundInterface}, SoundInterface),
        erlang:put({This, animationBehaviorFactory}, AnimationBehaviorFactory).

% throws Exception
getInstance(This, InstanceId) when is_integer(InstanceId) ->
        ScaledImage = (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):createImage(Target_N67136, erlang:get({This, captionImage}), (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):getWidth(Target_N67167) end)(erlang:get({This, captionImage})), (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):getHeight(Target_N67186) end)(erlang:get({This, captionImage})), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactoryImageScaleUtil})),
        AnimationInterface = 'ImageAnimation':new(ScaledImage, (fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):getOrCreateInstance(Target_N67301) end)(erlang:get({This, animationBehaviorFactory}))),
        Sprite = (fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):createImage(Target_N67356, erlang:get({This, spriteMovieImage}), erlang:get({This, frameWidth}), erlang:get({This, frameHeight}), erlang:get({erlang:get({This, scaleProperties}), scaleWidth}), erlang:get({erlang:get({This, scaleProperties}), scaleHeight})) end)(erlang:get({This, animationFactorySpriteScaleUtil})),
        MovieIndexedAnimationInterface = 'SpriteIndexedAnimation':new(Sprite, erlang:get({This, spriteMovieImage}), erlang:get({'BasicColorUtil':getInstance(), 'ZERO_ARRAY'}), (fun(Target_N67539) -> (erlang:get({Target_N67539, '$class'})):getOrCreateInstance(Target_N67539) end)(erlang:get({This, animationBehaviorFactory}))),
        Player = (fun(Target_N67587) -> (erlang:get({Target_N67587, '$class'})):getPlayerP(Target_N67587) end)(erlang:get({This, soundInterface})),
        case (Player =:= undefined) of
            true ->
            erlang:error({'Exception', "Sound Was not Initialized"});
            false -> ok
        end,
        'CaptionIndexedAnimation':new(AnimationInterface, MovieIndexedAnimationInterface, Player, erlang:get({This, captionDx}), erlang:get({This, captionDy}), erlang:get({This, dx}), erlang:get({This, dy}), erlang:get({This, time}), (fun(Target_N67767) -> (erlang:get({Target_N67767, '$class'})):getOrCreateInstance(Target_N67767) end)(erlang:get({This, animationBehaviorFactory}))).

setInitialScale(This, ScaleProperties) ->
        erlang:put({This, scaleProperties}, ScaleProperties).

