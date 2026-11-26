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
% package org.allbinary.game.init
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory
% import org.allbinary.game.resource.ResourceInitialization
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.image.GameFeatureImageCacheFactory
% import org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput
% import org.allbinary.input.motion.button.BasicTouchInputFactory
% import org.allbinary.input.motion.button.CancelTouchButtonInputFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('BaseGameInitialization').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameInitializationInterface
-allbinary_implements(['GameInitializationInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_BASE_GAME_INITIALIZATION'}, 'BaseGameInitialization':new(array:new(0, {default, undefined}), 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, resourceInitializationArray, undefined),
    allbinary_java:init_field(This, portion, 0),
    allbinary_java:init_field(This, initialized, false),
    erlang:put({This, 'EARLY_RESOURCES'}, 0),
    erlang:put({This, 'GAME_RESOURCES'}, 1),
    erlang:put({This, 'EARLY_CHANGABLE_RESOURCES'}, 2),
    erlang:put({This, 'GAME_CHANGABLE_RESOURCES'}, 3),
    allbinary_java:init_field(This, gameInitialized, false),
    allbinary_java:init_field(This, allLoaded, false),
    ok.


new(ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ResourceInitializationArray, Portion),
    This.

'$init'(This, ResourceInitializationArray, Portion) when (is_tuple(ResourceInitializationArray) orelse ResourceInitializationArray =:= undefined), is_integer(Portion) ->
    init_fields(This),
        erlang:put({This, resourceInitializationArray}, ResourceInitializationArray),
        erlang:put({This, portion}, Portion).

% throws Exception
initKey(This, Portion) when is_integer(Portion) ->
        ok.

% throws Exception
initKeyMapping(This, AbeClientInformation, Portion) when is_integer(Portion) ->
        case (fun(Target_N66683) -> (erlang:get({Target_N66683, '$class'})):isChangedFeature(Target_N66683, erlang:get({'InputFeatureFactory':getInstance(), 'INPUT_MAPPING'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):init(Target_N66742, AbeClientInformation) end)((fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):getPersistentInputMappingInstance(Target_N66749) end)('PlatformInputMappingFactory':getInstance())),
            (fun(Target_N66789) -> (erlang:get({Target_N66789, '$class'})):addNormalPortion(Target_N66789, 50, "Game Keys") end)('ProgressCanvasFactory':getInstance()),
            (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):remove(Target_N66828, erlang:get({'InputFeatureFactory':getInstance(), 'INPUT_MAPPING'})) end)('ChangedGameFeatureListener':getInstance());
            false -> ok
        end.

% throws Exception
init(This, AbeClientInformation, CommandListener, Level) when is_integer(Level) ->
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case ((not (erlang:get({This, '$class'})):isInitialized(This)) andalso (((Level =:= (fun(Target_N67051) -> (erlang:get({Target_N67051, '$class'})):getLevel(Target_N67051) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'}))) orelse (Level =:= (fun(Target_N67088) -> (erlang:get({Target_N67088, '$class'})):getLevel(Target_N67088) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_EARLY'})))))) of
            true ->
            erlang:put({local, ?MODULE, 'N66951', localPortion}, 40),
            case (Level =:= (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):getLevel(Target_N67167) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_EARLY'}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66951', localPortion}, 8);
                false -> ok
            end,
            (erlang:get({This, '$class'})):setInitialized(This, true),
            (erlang:get({This, '$class'})):initKey(This, (erlang:get({This, '$class'})):getPortion(This)),
            (erlang:get({This, '$class'})):initKeyMapping(This, AbeClientInformation, (erlang:get({This, '$class'})):getPortion(This)),
            (fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):init(Target_N67312) end)('GameKeyEventFactory':getInstance()),
            ProgressCanvas = 'ProgressCanvasFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({local, ?MODULE, 'N66951', localPortion}), "Game Key Events"),
            (fun(Target_N67425) -> (erlang:get({Target_N67425, '$class'})):init(Target_N67425, (fun(Target_N67450) -> (erlang:get({Target_N67450, '$class'})):getInputMapping(Target_N67450) end)((fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):getPersistentInputMappingInstance(Target_N67457) end)('PlatformInputMappingFactory':getInstance()))) end)('BasicTouchInputFactory':getInstance()),
            'CancelTouchButtonInputFactory':getInstance(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({local, ?MODULE, 'N66951', localPortion}), "Touch Input"),
            (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):init(Target_N67551) end)('CompleteMotionGestureInputToGameMotionGestureInput':getInstance()),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({local, ?MODULE, 'N66951', localPortion}), "Motion Input"),
            'GameFeatureImageCacheFactory':init(),
            (erlang:get({ProgressCanvas, '$class'})):addNormalPortion(ProgressCanvas, erlang:get({local, ?MODULE, 'N66951', localPortion}), "Image Cache"),
            (fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):init(Target_N67669) end)(array:get(erlang:get({This, 'EARLY_RESOURCES'}), erlang:get({This, resourceInitializationArray})));
            false -> ok
        end.

% throws Exception
resourceInitialization(This, Level) when is_integer(Level) ->
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case ((erlang:get({This, '$class'})):resourceAnimationChange(This) andalso (Level =:= (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):getLevel(Target_N67958) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_EARLY'})))) of
            true ->
            (erlang:get({This, '$class'})):clearResources(This),
            (fun(Target_N68007) -> (erlang:get({Target_N68007, '$class'})):init(Target_N68007) end)(array:get(erlang:get({This, 'EARLY_CHANGABLE_RESOURCES'}), erlang:get({This, resourceInitializationArray})));
            false -> ok
        end,
        case ((erlang:get({This, '$class'})):resourceAnimationChange(This) andalso (Level =:= (fun(Target_N68075) -> (erlang:get({Target_N68075, '$class'})):getLevel(Target_N68075) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'})))) of
            true ->
            case erlang:get({This, allLoaded}) of
                true ->
                (erlang:get({This, '$class'})):clearResources(This);
                false -> ok
            end,
            case ((fun(Target_N68150) -> (erlang:get({Target_N68150, '$class'})):size(Target_N68150) end)((fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):getList(Target_N68157) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())) =:= 0) of
                true ->
                (fun(Target_N68195) -> (erlang:get({Target_N68195, '$class'})):init(Target_N68195) end)(array:get(erlang:get({This, 'EARLY_CHANGABLE_RESOURCES'}), erlang:get({This, resourceInitializationArray})));
                false -> ok
            end,
            (fun(Target_N68240) -> (erlang:get({Target_N68240, '$class'})):init(Target_N68240) end)(array:get(erlang:get({This, 'GAME_CHANGABLE_RESOURCES'}), erlang:get({This, resourceInitializationArray}))),
            erlang:put({This, allLoaded}, true);
            false -> ok
        end.

resourceAnimationChange(This) ->
        try
        ChangedGameFeatureListener = 'ChangedGameFeatureListener':getInstance(),
        GameConfigurationCentral = 'GameConfigurationCentral':getInstance(),
        case (erlang:get({ChangedGameFeatureListener, '$class'})):isChangedGameConfiguration(ChangedGameFeatureListener, erlang:get({GameConfigurationCentral, 'SCALE'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case (fun(Target_N68497) -> (erlang:get({Target_N68497, '$class'})):isChangedFeature(Target_N68497, erlang:get({'MainFeatureFactory':getInstance(), 'STATIC'})) end)('ChangedGameFeatureListener':getInstance()) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clearResources(This) ->
        erlang:put({This, allLoaded}, false),
        'GameFeatureImageCacheFactory':releaseAll(),
        FeaturedAnimationInterfaceFactoryInterfaceFactory = 'FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance(),
        (erlang:get({FeaturedAnimationInterfaceFactoryInterfaceFactory, '$class'})):clear(FeaturedAnimationInterfaceFactoryInterfaceFactory),
        (fun(Target_N68712) -> (erlang:get({Target_N68712, '$class'})):clear(Target_N68712) end)('FeaturedResourceRelativeRelationshipFactory':getInstance()).

setGameInitialized(This, GameInitialized) when is_boolean(GameInitialized) ->
        erlang:put({This, gameInitialized}, GameInitialized).

isGameInitialized(This) ->
        erlang:get({This, gameInitialized}).

getPortion(This) ->
        erlang:get({This, portion}).

setInitialized(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, initialized}, Initialized).

isInitialized(This) ->
        erlang:get({This, initialized}).

