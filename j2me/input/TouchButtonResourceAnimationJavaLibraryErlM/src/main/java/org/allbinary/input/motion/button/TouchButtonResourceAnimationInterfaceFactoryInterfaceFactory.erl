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
% package org.allbinary.input.motion.button
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.media.image.ImageCompleteUtil

-module('TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) ->
    ok.


createFactory() ->
        'TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory':new("TouchButton Animations").

new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, Name, (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):createHashtable(Target_N66164) end)('StdUtil':getInstance()), (fun(Target_N66188) -> (erlang:get({Target_N66188, '$class'})):createHashtable(Target_N66188) end)('StdUtil':getInstance()), (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):createHashtable(Target_N66212) end)('StdUtil':getInstance())),
        init_fields(This).

% throws Exception
init(This, Level) when is_integer(Level) ->
        (erlang:get({This, '$class'})):initImageCache(This, 'ImageCacheFactory':getInstance(), Level);
init(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1).

% throws Exception
initImageCache(This, ImageCache, Level) when is_integer(Level) ->
        try
        case (erlang:get({This, '$class'})):isInitialized(This) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Portion = 140,
        LoadingString = (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):toString(Target_N66480) end)((fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):append(Target_N66487, " Loading: ") end)((fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):append(Target_N66494, (erlang:get({This, '$class'})):toString(This)) end)('StringMaker':new()))),
        erlang:put({local, ?MODULE, 'N66391', index}, 0),
        ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        TouchButtonBlankResource = 'TouchButtonBlankResource':getInstance(),
        TouchButtonGenericActionResource = 'TouchButtonGenericActionResource':getInstance(),
        TouchButtonStartResource = 'TouchButtonStartResource':getInstance(),
        TouchButtonUpResource = 'TouchButtonUpResource':getInstance(),
        TouchButtonDownResource = 'TouchButtonDownResource':getInstance(),
        TouchButtonTurnLeftResource = 'TouchButtonTurnLeftResource':getInstance(),
        TouchButtonTurnRightResource = 'TouchButtonTurnRightResource':getInstance(),
        TouchButtonStrafeLeftResource = 'TouchButtonStrafeLeftResource':getInstance(),
        TouchButtonStrafeRightResource = 'TouchButtonStrafeRightResource':getInstance(),
        TouchButtonBlankResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonBlankResource, 'RESOURCE'})),
        TouchButtonGenericActionResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonGenericActionResource, 'RESOURCE'})),
        TouchButtonStartResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonStartResource, 'RESOURCE'})),
        TouchButtonUpResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonUpResource, 'RESOURCE'})),
        TouchButtonDownResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonDownResource, 'RESOURCE'})),
        TouchButtonTurnLeftResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonTurnLeftResource, 'RESOURCE'})),
        TouchButtonTurnRightResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonTurnRightResource, 'RESOURCE'})),
        TouchButtonStrafeLeftResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonStrafeLeftResource, 'RESOURCE'})),
        TouchButtonStrafeRightResourceImage = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({TouchButtonStrafeRightResource, 'RESOURCE'})),
        NullAnimationFactory = 'NullAnimationFactory':getFactoryInstance(),
        case (fun(Target_N67819) -> (erlang:get({Target_N67819, '$class'})):isOverScan(Target_N67819) end)((fun(Target_N67826) -> (erlang:get({Target_N67826, '$class'})):getOperatingSystemInstance(Target_N67826) end)('OperatingSystemFactory':getInstance())) of
            true ->
            (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({'TouchButtonStartResource':getInstance(), 'HINT'}));
            false -> ok
        end,
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        ImageCompleteUtil = 'ImageCompleteUtil':getInstance(),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonBlankResourceImage, erlang:get({TouchButtonBlankResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonBlankResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonBlankResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonBlankResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonGenericActionResourceImage, erlang:get({TouchButtonGenericActionResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonGenericActionResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonGenericActionResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonGenericActionResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonStartResourceImage, erlang:get({TouchButtonStartResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStartResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonStartResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonUpResourceImage, erlang:get({TouchButtonUpResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonUpResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonUpResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonUpResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonDownResourceImage, erlang:get({TouchButtonDownResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonDownResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonDownResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonDownResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonTurnLeftResourceImage, erlang:get({TouchButtonTurnLeftResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonTurnLeftResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonTurnLeftResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonTurnLeftResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonTurnRightResourceImage, erlang:get({TouchButtonTurnRightResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonTurnRightResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonTurnRightResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonTurnRightResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonStrafeLeftResourceImage, erlang:get({TouchButtonStrafeLeftResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStrafeLeftResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonStrafeLeftResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStrafeLeftResource, 'HINT'}), NullAnimationFactory),
        (erlang:get({ProgressCanvas, '$class'})):addPortion(ProgressCanvas, Portion, LoadingString, allbinary_java:first(erlang:get({local, ?MODULE, 'N66391', index}), erlang:put({local, ?MODULE, 'N66391', index}, erlang:get({local, ?MODULE, 'N66391', index}) + 1))),
        (erlang:get({ImageCompleteUtil, '$class'})):waitForImage(ImageCompleteUtil, TouchButtonStrafeRightResourceImage, erlang:get({TouchButtonStrafeRightResource, 'RESOURCE'})),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStrafeRightResource, 'RESOURCE'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonStrafeRightResourceImage, 'AnimationBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStrafeRightResource, 'HINT'}), NullAnimationFactory),
        case (fun(Target_N69931) -> (erlang:get({Target_N69931, '$class'})):isOverScan(Target_N69931) end)((fun(Target_N69938) -> (erlang:get({Target_N69938, '$class'})):getOperatingSystemInstance(Target_N69938) end)('OperatingSystemFactory':getInstance())) of
            true ->
            TouchButtonStartHintResource = (erlang:get({ImageCache, '$class'})):getWithKey(ImageCache, erlang:get({'TouchButtonStartResource':getInstance(), 'HINT'})),
            (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStartResource, 'HINT'}), 'OneRowSpriteIndexedAnimationFactory':createFactory(TouchButtonStartHintResource, 'AnimationBehaviorFactory':getInstance()));
            false ->
            (erlang:get({This, '$class'})):add(This, erlang:get({TouchButtonStartResource, 'HINT'}), NullAnimationFactory)
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
initImageCache(This, Argument1, Argument2) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':initImageCache(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) ->
        try
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case (Level =:= (fun(Target_N70360) -> (erlang:get({Target_N70360, '$class'})):getLevel(Target_N70360) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_TOUCH'}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', 'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Level)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isLoadingLevel(This, Argument1) ->
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) ->
        try
        case (not (fun(Target_N70501) -> (erlang:get({Target_N70501, '$class'})):isDefault(Target_N70501, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})) end)('Features':getInstance())) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

