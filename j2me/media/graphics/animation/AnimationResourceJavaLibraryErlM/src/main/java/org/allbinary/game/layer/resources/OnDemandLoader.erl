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
% package org.allbinary.game.layer.resources
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.MainFeatureFactory
% import org.allbinary.game.layer.GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
% import org.allbinary.game.layer.LayerPlacementInterfaceBasicArrayListFactoryInterface
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.image.ImageCache
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('OnDemandLoader').
-allbinary_package('org.allbinary.game.layer.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, onDemandResourcesFactory, undefined),
    allbinary_java:init_field(This, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, undefined),
    allbinary_java:init_field(This, resourceAnimationInterfaceFactoryInterfaceFactory, undefined),
    ok.


new(OnDemandResourcesFactory, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, ResourceAnimationInterfaceFactoryInterfaceFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OnDemandResourcesFactory, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, ResourceAnimationInterfaceFactoryInterfaceFactory),
    This.

'$init'(This, OnDemandResourcesFactory, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, ResourceAnimationInterfaceFactoryInterfaceFactory) ->
    init_fields(This),
        erlang:put({This, onDemandResourcesFactory}, OnDemandResourcesFactory),
        erlang:put({This, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory}, GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory),
        erlang:put({This, resourceAnimationInterfaceFactoryInterfaceFactory}, ResourceAnimationInterfaceFactoryInterfaceFactory).

% throws Exception
init(This, ImageCache, Level, LoadingString) when is_integer(Level), (is_list(LoadingString) orelse LoadingString =:= undefined) ->
        try
        ResourceLoadingLevelFactory = 'ResourceLoadingLevelFactory':getInstance(),
        case (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):isFeature(Target_N66220, erlang:get({'MainFeatureFactory':getInstance(), 'LOAD_ALL'})) end)('Features':getInstance()) of
            true ->
            case (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):isInitialized(Target_N66441) end)(erlang:get({This, resourceAnimationInterfaceFactoryInterfaceFactory})) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            (erlang:get({This, '$class'})):initAll(This, ImageCache, LoadingString);
            false ->
            case (Level =/= (fun(Target_N66286) -> (erlang:get({Target_N66286, '$class'})):getLevel(Target_N66286) end)(erlang:get({ResourceLoadingLevelFactory, 'LOAD_ALL'}))) of
            true ->
            LayerPlacementInterfaceBasicArrayListFactoryInterface = (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):getInstance(Target_N66334, Level) end)(erlang:get({This, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory})),
            (erlang:get({This, '$class'})):initLevel(This, LayerPlacementInterfaceBasicArrayListFactoryInterface, ImageCache, Level, LoadingString);
            false -> ok
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
initAll(This, ImageCache, LoadingString) when (is_list(LoadingString) orelse LoadingString =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66607', index}, 0),
        Portion = 120,
        erlang:put({local, ?MODULE, 'N66607', onDemandResources}, undefined),
        erlang:put({local, ?MODULE, 'N66607', onDemandIndex}, (fun(Target_N66911) -> (erlang:get({Target_N66911, '$class'})):size(Target_N66911) end)(erlang:get({This, onDemandResourcesFactory}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66607', onDemandIndex}, erlang:get({local, ?MODULE, 'N66607', onDemandIndex}) - 1), erlang:get({local, ?MODULE, 'N66607', onDemandIndex}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66607', onDemandResources}, (fun(Target_N66726) -> (erlang:get({Target_N66726, '$class'})):remove(Target_N66726, erlang:get({local, ?MODULE, 'N66607', onDemandIndex})) end)(erlang:get({This, onDemandResourcesFactory}))),
            case (erlang:get({local, ?MODULE, 'N66607', onDemandResources}) =/= erlang:get(allbinary_java:static_key('OnDemandResources', 'NULL_ON_DEMAND_RESOURCES'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66607', index}, (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):initAt(Target_N66810, ImageCache, erlang:get({This, resourceAnimationInterfaceFactoryInterfaceFactory}), Portion, LoadingString, erlang:get({local, ?MODULE, 'N66607', index})) end)(erlang:get({local, ?MODULE, 'N66607', onDemandResources})));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
initLevel(This, LayerPlacementInterfaceBasicArrayListFactoryInterface, ImageCache, Level, LoadingString) when is_integer(Level), (is_list(LoadingString) orelse LoadingString =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        Portion = 120,
        erlang:put({local, ?MODULE, 'N67022', index}, 0),
        OnDemandArray = (erlang:get({LayerPlacementInterfaceBasicArrayListFactoryInterface, '$class'})):getOnDemandResources(LayerPlacementInterfaceBasicArrayListFactoryInterface),
        'PreLogUtil':put((fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):toString(Target_N67216) end)((fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):appendint(Target_N67223, array:size(OnDemandArray)) end)((fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):append(Target_N67230, erlang:get({CommonStrings, 'START'})) end)('StringMaker':new()))), This, "initLevel"),
        erlang:put({local, ?MODULE, 'N67022', onDemandResources}, undefined),
        erlang:put({local, ?MODULE, 'N67022', onDemandIndex}, array:size(OnDemandArray)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67022', onDemandIndex}, erlang:get({local, ?MODULE, 'N67022', onDemandIndex}) - 1), erlang:get({local, ?MODULE, 'N67022', onDemandIndex}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67022', onDemandResources}, (fun(Target_N67350) -> (erlang:get({Target_N67350, '$class'})):remove(Target_N67350, array:get(erlang:get({local, ?MODULE, 'N67022', onDemandIndex}), OnDemandArray)) end)(erlang:get({This, onDemandResourcesFactory}))),
            case (erlang:get({local, ?MODULE, 'N67022', onDemandResources}) =/= erlang:get(allbinary_java:static_key('OnDemandResources', 'NULL_ON_DEMAND_RESOURCES'))) of
                true ->
                erlang:put({local, ?MODULE, 'N67022', index}, (fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):initAt(Target_N67446, ImageCache, erlang:get({This, resourceAnimationInterfaceFactoryInterfaceFactory}), Portion, LoadingString, erlang:get({local, ?MODULE, 'N67022', index})) end)(erlang:get({local, ?MODULE, 'N67022', onDemandResources})));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

