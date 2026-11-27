% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.input.form
% import org.allbinary.game.input.RTSPlayerGameInput
% import org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface
% import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.capital.Capital
% import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.media.audio.BuildingSound
% import org.allbinary.util.BasicArrayList
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
% import org.allbinary.logic.system.security.licensing.LockedUtil
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory

-module('BuildingRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSFormInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, isUnitProducer, false),
    allbinary_java:init_field(This, buildOnPathGameNotificationEvent, undefined),
    allbinary_java:init_field(This, spotTakenGameNotificationEvent, undefined),
    allbinary_java:init_field(This, selectBuildSpotGameNotificationEvent, undefined),
    allbinary_java:init_field(This, roadCollisionGameNotificationEvent, undefined),
    allbinary_java:init_field(This, noMoneyGameNotificationEvent, undefined),
    allbinary_java:init_field(This, buildingCollisionGameNotificationEvent, undefined),
    allbinary_java:init_field(This, structureToCloseCollisionGameNotificationEvent, undefined),
    allbinary_java:init_field(This, buildingGameNotificationEvent, undefined),
    allbinary_java:init_field(This, mapEdgeGameNotificationEvent, undefined),
    erlang:put({This, dropCellPositionHistory}, 'DropCellPositionHistory':getInstance()),
    ok.


new(GroupInterface, IsUnitProducer) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsUnitProducer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface, IsUnitProducer),
    This.

'$init'(This, GroupInterface, IsUnitProducer) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsUnitProducer) ->
        'RTSFormInput':'$init'(This, GroupInterface),
        init_fields(This),
        erlang:put({This, isUnitProducer}, IsUnitProducer),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, buildOnPathGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'BUILD_ON_PATH'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, spotTakenGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'SPOT_TAKEN'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, selectBuildSpotGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'SELECT_BUILD_SPOT'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, roadCollisionGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'ROAD_COLLISION'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, noMoneyGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NO_MONEY'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, buildingCollisionGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'BUILDING_COLLISION'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, structureToCloseCollisionGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'STRUCTURE_TO_CLOSE'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, buildingGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'BUILDING'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, mapEdgeGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'MAP_EDGE'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'PINK'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'RTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N68635) -> (erlang:get({Target_N68635, '$class'})):setBasicColorP(Target_N68635, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, buildOnPathGameNotificationEvent})),
        (fun(Target_N68677) -> (erlang:get({Target_N68677, '$class'})):setBasicColorP(Target_N68677, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, spotTakenGameNotificationEvent})),
        (fun(Target_N68719) -> (erlang:get({Target_N68719, '$class'})):setBasicColorP(Target_N68719, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, selectBuildSpotGameNotificationEvent})),
        (fun(Target_N68761) -> (erlang:get({Target_N68761, '$class'})):setBasicColorP(Target_N68761, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, roadCollisionGameNotificationEvent})),
        (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):setBasicColorP(Target_N68803, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})),
        (fun(Target_N68845) -> (erlang:get({Target_N68845, '$class'})):setBasicColorP(Target_N68845, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, buildingCollisionGameNotificationEvent})),
        (fun(Target_N68887) -> (erlang:get({Target_N68887, '$class'})):setBasicColorP(Target_N68887, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, structureToCloseCollisionGameNotificationEvent})),
        (fun(Target_N68929) -> (erlang:get({Target_N68929, '$class'})):setBasicColorP(Target_N68929, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, buildingGameNotificationEvent})),
        (fun(Target_N68971) -> (erlang:get({Target_N68971, '$class'})):setBasicColorP(Target_N68971, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, mapEdgeGameNotificationEvent})).

% throws Exception
processGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, ItemIndex) when is_integer(ItemIndex) ->
        'RTSFormInput':process(This, LayerManager),
        (erlang:get({This, '$class'})):buildFromMotionInput(This, RtsPlayerLayerInterface, LayerManager, Item, ItemIndex);
processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

isPositionBlocked(This) ->
        (fun(Target_N69329) -> (erlang:get({Target_N69329, '$class'})):isCellPositionWithDrop(Target_N69329, (erlang:get({This, '$class'})):getSelectedGeographicCellPosition(This)) end)(erlang:get({This, dropCellPositionHistory})).

isDemoLocked(This, Item) ->
        try
        FactoryItem = Item,
        LayerInterfaceFactoryInterface = (erlang:get({FactoryItem, '$class'})):getLayerInterfaceFactoryInterface(FactoryItem),
        case ((fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):isLocked(Target_N69512) end)('LockedUtil':getInstance()) andalso (erlang:get({LayerInterfaceFactoryInterface, '$class'})):isDemoLocked(LayerInterfaceFactoryInterface)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
buildFromMotionInput(This, RtsPlayerLayerInterface, LayerManager, Item, ItemIndex) when is_integer(ItemIndex) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N69690) -> (erlang:get({Target_N69690, '$class'})):putF(Target_N69690, erlang:get({CommonStrings, 'START'}), This, "buildFromMotionInput") end)(erlang:get({This, logUtil})),
        case (LayerManager =:= undefined) of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        GeographicMapCompositeInterface = LayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        case (erlang:get({This, '$class'})):isDemoLocked(This, Item) of
            true ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            (fun(Target_N69963) -> (erlang:get({Target_N69963, '$class'})):fireWithColor(Target_N69963, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)('LockedFeatureNotificationUtil':getInstance()),
            throw({'$return', ok});
            false -> ok
        end,
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getSelectedGeographicCellPosition(This),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            case (not (erlang:get({This, '$class'})):isPositionBlocked(This)) of
                true ->
                GeographicMapCellType = (erlang:get({GeographicMapInterface, '$class'})):getCellTypeAt(GeographicMapInterface, GeographicMapCellPosition),
                RaceTrackGeographicMapCellTypeFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellTypeFactory(GeographicMapInterface),
                case (not (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):isPath(RaceTrackGeographicMapCellTypeFactory, GeographicMapCellType)) of
                    true ->
                    case (array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})) =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
                        true ->
                        erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, (erlang:get({This, '$class'})):getInstance(This, LayerManager, Item, GeographicMapCellPosition), erlang:get({This, newUnconstructedRTSLayerInterfaceArray})));
                        false ->
                        PositionedLayer = array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
                        CellPoint = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
                        (erlang:get({PositionedLayer, '$class'})):setPosition(PositionedLayer, (erlang:get({CellPoint, '$class'})):getX(CellPoint), (erlang:get({CellPoint, '$class'})):getY(CellPoint), (erlang:get({CellPoint, '$class'})):getZ(CellPoint)),
                        (fun(Target_N70895) -> (erlang:get({Target_N70895, '$class'})):update(Target_N70895, GeographicMapInterface) end)(erlang:get({PositionedLayer, geographicMapCellPositionAreaBase}))
                    end,
                    RtsLayer = array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
                    (erlang:get({This, '$class'})):attemptBuild(This, RtsPlayerLayerInterface, LayerManager, RtsLayer, ItemIndex);
                    false ->
                    (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                    case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                        true ->
                        (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):fireEvent(Target_N70597, erlang:get({This, buildOnPathGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                        false -> ok
                    end
                end;
                false ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N70314) -> (erlang:get({Target_N70314, '$class'})):fireEvent(Target_N70314, erlang:get({This, spotTakenGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end
            end;
            false ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N70170) -> (erlang:get({Target_N70170, '$class'})):fireEvent(Target_N70170, erlang:get({This, selectBuildSpotGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
buildFromMotionInput(This, Argument1, Argument2, Argument3, Argument4) ->
    'RTSFormInput':buildFromMotionInput(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
attemptBuild(This, RtsPlayerLayerInterface, LayerManager, LayerInterface, ItemIndex) when is_integer(ItemIndex) ->
        try
        (fun(Target_N71277) -> (erlang:get({Target_N71277, '$class'})):putF(Target_N71277, (fun(Target_N71297) -> (erlang:get({Target_N71297, '$class'})):toString(Target_N71297) end)((fun(Target_N71304) -> (erlang:get({Target_N71304, '$class'})):append(Target_N71304, (fun(Target_N71340) -> (erlang:get({Target_N71340, '$class'})):toString(Target_N71340, LayerInterface) end)('StringUtil':getInstance())) end)((fun(Target_N71311) -> (erlang:get({Target_N71311, '$class'})):append(Target_N71311, "Layer: ") end)('StringMaker':new()))), This, "attemptBuild") end)(erlang:get({This, logUtil})),
        GeographicMapCellPositionArea = erlang:get({LayerInterface, geographicMapCellPositionAreaBase}),
        OccupyList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        case (not (erlang:get({This, '$class'})):isBuildAttemptValid(This, RtsPlayerLayerInterface, LayerInterface)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N71266', geographicMapCellType}, undefined),
        lists:foreach(fun(Index) ->
            GeographicMapCompositeInterface = LayerManager,
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            erlang:put({local, ?MODULE, 'N71266', geographicMapCellType}, (erlang:get({GeographicMapInterface, '$class'})):getCellTypeAt(GeographicMapInterface, (erlang:get({OccupyList, '$class'})):get(OccupyList, Index))),
            RaceTrackGeographicMapCellTypeFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellTypeFactory(GeographicMapInterface),
            case (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):isPath(RaceTrackGeographicMapCellTypeFactory, erlang:get({local, ?MODULE, 'N71266', geographicMapCellType})) of
                true ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N71936) -> (erlang:get({Target_N71936, '$class'})):fireEvent(Target_N71936, erlang:get({This, roadCollisionGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(((erlang:get({OccupyList, '$class'})):size(OccupyList) - 1), 0, -1)),
        Cost = (erlang:get({LayerInterface, '$class'})):getCost(LayerInterface),
        Capital = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCapital(RtsPlayerLayerInterface),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying to Build: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " for: $"),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Cost),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({Capital, '$class'})):getTotalMoney(Capital))),
        (fun(Target_N72407) -> (erlang:get({Target_N72407, '$class'})):putF(Target_N72407, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "attemptBuild") end)(erlang:get({This, logUtil})),
        case (Cost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
            true ->
            (erlang:get({LayerInterface, '$class'})):construct(LayerInterface, RtsPlayerLayerInterface),
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, 'CollidableDestroyableDamageableLayer':getNullInstance(), erlang:get({This, newUnconstructedRTSLayerInterfaceArray}))),
            (erlang:get({Capital, '$class'})):removeMoney(Capital, Cost),
            (erlang:get({This, '$class'})):add(This, RtsPlayerLayerInterface, LayerManager, LayerInterface),
            throw({'$return', true});
            false ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N72561) -> (erlang:get({Target_N72561, '$class'})):fireEvent(Target_N72561, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
attemptBuild(This, Argument1, Argument2, Argument3, Argument4) ->
    'RTSFormInput':attemptBuild(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
isBuildAttemptValid(This, RtsPlayerLayerInterface, LayerInterface) ->
        try
        GeographicMapCellPositionArea = erlang:get({LayerInterface, geographicMapCellPositionAreaBase}),
        OccupyList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        case (fun(Target_N73016) -> (erlang:get({Target_N73016, '$class'})):anyCellPositionWithDrop(Target_N73016, OccupyList) end)(erlang:get({This, dropCellPositionHistory})) of
            true ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N73122) -> (erlang:get({Target_N73122, '$class'})):fireEvent(Target_N73122, erlang:get({This, buildingCollisionGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({This, isUnitProducer}) andalso (fun(Target_N73193) -> (erlang:get({Target_N73193, '$class'})):anyCellPositionWithDrop(Target_N73193, (erlang:get({GeographicMapCellPositionArea, '$class'})):getSurroundingGeographicMapCellPositionList(GeographicMapCellPositionArea)) end)(erlang:get({This, dropCellPositionHistory}))) of
            true ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N73469) -> (erlang:get({Target_N73469, '$class'})):fireEvent(Target_N73469, erlang:get({This, structureToCloseCollisionGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false});
            false ->
            case (erlang:get({This, '$class'})):isSurroundingCellsOffMap(This, LayerInterface) of
                true ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N73338) -> (erlang:get({Target_N73338, '$class'})):fireEvent(Target_N73338, erlang:get({This, mapEdgeGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
add(This, RtsPlayerLayerInterface, LayerManager, LayerInterface) ->
        GeographicMapCellPositionArea = erlang:get({LayerInterface, geographicMapCellPositionAreaBase}),
        OccupyList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        (fun(Target_N73721) -> (erlang:get({Target_N73721, '$class'})):addAll(Target_N73721, OccupyList, LayerInterface) end)(erlang:get({This, dropCellPositionHistory})),
        RtsPlayerGameInput = (erlang:get({RtsPlayerLayerInterface, '$class'})):getPlayerGameInput(RtsPlayerLayerInterface),
        (erlang:get({RtsPlayerGameInput, '$class'})):setSelectedRTSLayer(RtsPlayerGameInput, LayerInterface, (erlang:get({This, '$class'})):getSelectedGeographicCellPosition(This)),
        (erlang:get({LayerManager, '$class'})):append(LayerManager, LayerInterface),
        (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'BuildingSound':getInstance()),
        case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
            true ->
            (fun(Target_N73966) -> (erlang:get({Target_N73966, '$class'})):fireEvent(Target_N73966, erlang:get({This, buildingGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
            false -> ok
        end.

isSurroundingCellsOffMap(This, LayerInterface) ->
        try
        GeographicMapCellPositionArea = erlang:get({LayerInterface, geographicMapCellPositionAreaBase}),
        OccupyList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        SurroundList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getSurroundingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        OccupySize = (erlang:get({OccupyList, '$class'})):size(OccupyList),
        SurroundSize = (erlang:get({SurroundList, '$class'})):size(SurroundList),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "occupySize: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, OccupySize),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " surroundSize: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, SurroundSize),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " surroundList: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N74539) -> (erlang:get({Target_N74539, '$class'})):toString(Target_N74539, SurroundList) end)('StringUtil':getInstance())),
        (fun(Target_N74580) -> (erlang:get({Target_N74580, '$class'})):putF(Target_N74580, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "isSurroundingCellsOffMap") end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N74111', isSurroundOffMap}, false),
        case ((OccupySize =:= 1) andalso (SurroundSize =/= 8)) of
            true ->
            erlang:put({local, ?MODULE, 'N74111', isSurroundOffMap}, true);
            false ->
            case ((OccupySize =:= 4) andalso (SurroundSize =/= 12)) of
            true ->
            erlang:put({local, ?MODULE, 'N74111', isSurroundOffMap}, true);
            false -> ok
        end
        end,
        case ((OccupySize =:= 0) orelse erlang:get({local, ?MODULE, 'N74111', isSurroundOffMap})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

