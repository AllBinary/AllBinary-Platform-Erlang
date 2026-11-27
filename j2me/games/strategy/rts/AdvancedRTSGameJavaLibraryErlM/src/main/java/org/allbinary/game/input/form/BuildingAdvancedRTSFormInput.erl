% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot  
% Generated Code Do Not Modify
% package org.allbinary.game.input.form
% import org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers
% import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.building.event.BuildingEventHandler
% import org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler
% import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory

-module('BuildingAdvancedRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BuildingRTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BuildingRTSFormInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, atLeastOneHouseGameNotificationEvent, undefined),
    erlang:put({This, 'BUILD_BUILDING_RTS_LAYER_EVENT'}, 'RTSLayerEvent':new(erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')))),
    ok.


new(GroupInterface, IsUnitProducer) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsUnitProducer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface, IsUnitProducer),
    This.

'$init'(This, GroupInterface, IsUnitProducer) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsUnitProducer) ->
        'BuildingRTSFormInput':'$init'(This, GroupInterface, IsUnitProducer),
        init_fields(This),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, atLeastOneHouseGameNotificationEvent}, 'GameNotificationEvent':new(This, "Build At Least One House First", (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):getAt(Target_N66468, 2) end)('SmallIntegerSingletonFactory':getInstance()), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'BuildingRTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):setBasicColorP(Target_N66770, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, atLeastOneHouseGameNotificationEvent})).

isPositionBlocked(This) ->
        try
        case ((fun(Target_N66890) -> (erlang:get({Target_N66890, '$class'})):isCellPositionWithDrop(Target_N66890, (erlang:get({This, '$class'})):getSelectedGeographicCellPosition(This)) end)('DropCellPositionHistory':getInstance()) orelse (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):isCellPositionWithDrop(Target_N66928, (erlang:get({This, '$class'})):getSelectedGeographicCellPosition(This)) end)('WaypointCellPositionHistory':getInstance())) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isBuildAttemptValid(This, RtsPlayerLayerInterface, LayerInterface) ->
        try
        AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
        AdvancedPlayerOwnedRTSLayers = (erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):getAdvancedPlayerOwnedRTSLayers(AdvancedRTSPlayerLayerInterface),
        TotalHouses = (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):size(Target_N67136) end)((erlang:get({AdvancedPlayerOwnedRTSLayers, '$class'})):getHouseList(AdvancedPlayerOwnedRTSLayers)),
        case ((TotalHouses < 1) andalso ((fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):indexOf(Target_N67200, " House") end)((erlang:get({LayerInterface, '$class'})):getName(LayerInterface)) < 0)) of
            true ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):fireEvent(Target_N67313, erlang:get({This, atLeastOneHouseGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false});
            false -> ok
        end,
        'BuildingRTSFormInput':isBuildAttemptValid(This, RtsPlayerLayerInterface, LayerInterface)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
add(This, RtsPlayerLayerInterface, LayerManager, LayerInterface) ->
        (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):setRtsLayer(Target_N67557, LayerInterface) end)(erlang:get({This, 'BUILD_BUILDING_RTS_LAYER_EVENT'})),
        (fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):fireEvent(Target_N67595, erlang:get({This, 'BUILD_BUILDING_RTS_LAYER_EVENT'})) end)('BuildingEventHandler':getInstance()),
        case (erlang:get({(RtsPlayerLayerInterface), '$class'})):isLocalPlayer((RtsPlayerLayerInterface)) of
            true ->
            (fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):fireEvent(Target_N67677, erlang:get({This, 'BUILD_BUILDING_RTS_LAYER_EVENT'})) end)('LocalPlayerBuildingEventHandler':getInstance());
            false -> ok
        end,
        'BuildingRTSFormInput':add(This, RtsPlayerLayerInterface, LayerManager, LayerInterface).

