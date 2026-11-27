% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.game.input.RTSPlayerGameInput
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface
% import org.allbinary.game.layer.RTSGameStrings
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.RTSLayerUtil
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.capital.Capital
% import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory
% import org.allbinary.game.layer.waypoint.WaypointLayer
% import org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.NullRTSLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.hud.event.GameNotificationEvent
% import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.Layer
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.audio.ErrorSound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory

-module('WaypointRTSFormInput').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSFormInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSFormInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'WAYPOINT_EVENT'}, 'RTSLayerEvent':new(erlang:get(allbinary_java:static_key('NullRTSLayer', 'NULL_RTS_LAYER')))),
    allbinary_java:init_field(This, dragToSpotGameNotificationEvent, undefined),
    allbinary_java:init_field(This, spotTakenGameNotificationEvent, undefined),
    allbinary_java:init_field(This, buildingCollisionGameNotificationEvent, undefined),
    allbinary_java:init_field(This, roadCollisionGameNotificationEvent, undefined),
    allbinary_java:init_field(This, newWaypointGameNotificationEvent, undefined),
    allbinary_java:init_field(This, noMoneyGameNotificationEvent, undefined),
    allbinary_java:init_field(This, isPrimaryWaypointCreator, false),
    erlang:put({This, stickyAssociatedRtsLayer}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    ok.


new(GroupInterface, IsPrimaryWaypointCreator) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsPrimaryWaypointCreator) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface, IsPrimaryWaypointCreator),
    This.

'$init'(This, GroupInterface, IsPrimaryWaypointCreator) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), is_boolean(IsPrimaryWaypointCreator) ->
        'RTSFormInput':'$init'(This, GroupInterface),
        init_fields(This),
        erlang:put({This, isPrimaryWaypointCreator}, IsPrimaryWaypointCreator),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        erlang:put({This, dragToSpotGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'DRAG_TO_SPOT'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, spotTakenGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'SPOT_TAKEN'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, buildingCollisionGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'BUILDING_COLLISION'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, roadCollisionGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'ROAD_COLLISION'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, newWaypointGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NEW_WAYPOINT'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))),
        erlang:put({This, noMoneyGameNotificationEvent}, 'GameNotificationEvent':new(This, erlang:get({'RTSGameStrings':getInstance(), 'NO_MONEY'}), (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 2), erlang:get({BasicColorFactory, 'WHITE'}), erlang:get({'BooleanFactory':getInstance(), 'FALSE'}))).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'RTSFormInput':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N68313) -> (erlang:get({Target_N68313, '$class'})):setBasicColorP(Target_N68313, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, dragToSpotGameNotificationEvent})),
        (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):setBasicColorP(Target_N68355, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, spotTakenGameNotificationEvent})),
        (fun(Target_N68397) -> (erlang:get({Target_N68397, '$class'})):setBasicColorP(Target_N68397, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, buildingCollisionGameNotificationEvent})),
        (fun(Target_N68439) -> (erlang:get({Target_N68439, '$class'})):setBasicColorP(Target_N68439, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, roadCollisionGameNotificationEvent})),
        (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):setBasicColorP(Target_N68481, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, newWaypointGameNotificationEvent})),
        (fun(Target_N68523) -> (erlang:get({Target_N68523, '$class'})):setBasicColorP(Target_N68523, (erlang:get({GeographicMapInterface, '$class'})):getForegroundBasicColor(GeographicMapInterface)) end)(erlang:get({This, noMoneyGameNotificationEvent})).

% throws Exception
processAtPoint(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Point) ->
        'RTSFormInput':process(This, LayerManager),
        case ((erlang:get({This, '$class'})):isStickyItemSelected(This) orelse (AssociatedRtsLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
            true ->
            case ((erlang:get({This, '$class'})):isStickyItemSelected(This) andalso (AssociatedRtsLayer =:= 'CollidableDestroyableDamageableLayer':getNullInstance())) of
                true ->
                GeographicMapCompositeInterface = LayerManager,
                GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
                AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
                X = ((erlang:get({Point, '$class'})):getX(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getXP(AllBinaryTiledLayer)),
                Y = ((erlang:get({Point, '$class'})):getY(Point) + (erlang:get({AllBinaryTiledLayer, '$class'})):getYP(AllBinaryTiledLayer)),
                GeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, X, Y),
                (erlang:get({This, '$class'})):processCellPosition(This, RtsPlayerLayerInterface, LayerManager, GeographicMapCellPosition);
                false ->
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N68881) -> (erlang:get({Target_N68881, '$class'})):fireEvent(Target_N68881, erlang:get({This, dragToSpotGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end
            end;
            false ->
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):fireEvent(Target_N68747, erlang:get({This, spotTakenGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end
        end.

% throws Exception
processCellPosition(This, RtsPlayerLayerInterface, LayerManager, GeographicMapCellPosition) ->
        ItemIndex = (erlang:get({This, '$class'})):getSelectedStickyItemIndex(This),
        case (array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})) =:= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, (erlang:get({This, '$class'})):getInstance(This, LayerManager, (erlang:get({This, '$class'})):getSelectedStickyItem(This), GeographicMapCellPosition), erlang:get({This, newUnconstructedRTSLayerInterfaceArray})));
            false ->
            CellPoint = (erlang:get({GeographicMapCellPosition, '$class'})):getPoint(GeographicMapCellPosition),
            RtsLayer = array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})),
            (erlang:get({RtsLayer, '$class'})):setPosition(RtsLayer, (erlang:get({CellPoint, '$class'})):getX(CellPoint), (erlang:get({CellPoint, '$class'})):getY(CellPoint), (erlang:get({RtsLayer, '$class'})):getZP(RtsLayer)),
            GeographicMapCompositeInterface = erlang:get({RtsLayer, allBinaryGameLayerManagerP}),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            (fun(Target_N69878) -> (erlang:get({Target_N69878, '$class'})):update(Target_N69878, GeographicMapInterface) end)(erlang:get({RtsLayer, geographicMapCellPositionAreaBase}))
        end,
        (erlang:get({This, '$class'})):attemptBuild(This, RtsPlayerLayerInterface, LayerManager, array:get(ItemIndex, erlang:get({This, newUnconstructedRTSLayerInterfaceArray})), ItemIndex).

% throws Exception
processStickyGameSpecific(This, AssociatedRtsLayer, RtsPlayerLayerInterface, LayerManager, Item, Index) when is_integer(Index) ->
        (fun(Target_N70188) -> (erlang:get({Target_N70188, '$class'})):putF(Target_N70188, allbinary_java:string_concat(["Set Sticking Item: ", Item]), This, "processSticky") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setSelectedStickyItem(This, Item),
        (erlang:get({This, '$class'})):setSelectedStickyItemIndex(This, Index),
        (erlang:get({This, '$class'})):setStickyItemSelected(This, true),
        erlang:put({This, stickyAssociatedRtsLayer}, AssociatedRtsLayer),
        (fun(Target_N70352) -> (erlang:get({Target_N70352, '$class'})):put(Target_N70352, erlang:get(allbinary_java:static_key('Layer', 'ID')), AssociatedRtsLayer) end)((erlang:get({This, '$class'})):getHashtable(This));
processStickyGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'RTSFormInput':processStickyGameSpecific(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
attemptBuild(This, RtsPlayerLayerInterface, LayerManager, LayerInterface, ItemIndex) when is_integer(ItemIndex) ->
        try
        (fun(Target_N70554) -> (erlang:get({Target_N70554, '$class'})):putF(Target_N70554, allbinary_java:string_concat(["Layer: ", LayerInterface]), This, "attemptBuild") end)(erlang:get({This, logUtil})),
        case (LayerInterface =:= undefined) of
            true ->
            (fun(Target_N70628) -> (erlang:get({Target_N70628, '$class'})):put(Target_N70628, "Layer was null", This, "attemptBuild", {'Exception'}) end)(erlang:get({This, logUtil})),
            throw({'$return', false});
            false -> ok
        end,
        GeographicMapCellPositionArea = erlang:get({LayerInterface, geographicMapCellPositionAreaBase}),
        List = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        case ((fun(Target_N70778) -> (erlang:get({Target_N70778, '$class'})):anyCellPositionWithDrop(Target_N70778, List) end)('DropCellPositionHistory':getInstance()) orelse (fun(Target_N70813) -> (erlang:get({Target_N70813, '$class'})):anyCellPositionWithDrop(Target_N70813, List) end)('WaypointCellPositionHistory':getInstance())) of
            true ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N70925) -> (erlang:get({Target_N70925, '$class'})):fireEvent(Target_N70925, erlang:get({This, buildingCollisionGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false});
            false -> ok
        end,
        GeographicMapCompositeInterface = LayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        RaceTrackGeographicMapCellTypeFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellTypeFactory(GeographicMapInterface),
        erlang:put({local, ?MODULE, 'N70543', geographicMapCellType}, undefined),
        erlang:put({local, ?MODULE, 'N70543', index}, (erlang:get({List, '$class'})):size(List)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N70543', index}, erlang:get({local, ?MODULE, 'N70543', index}) - 1), erlang:get({local, ?MODULE, 'N70543', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N70543', geographicMapCellType}, (erlang:get({GeographicMapInterface, '$class'})):getCellTypeAt(GeographicMapInterface, (erlang:get({List, '$class'})):get(List, erlang:get({local, ?MODULE, 'N70543', index})))),
            case (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):isPath(RaceTrackGeographicMapCellTypeFactory, erlang:get({local, ?MODULE, 'N70543', geographicMapCellType})) of
                true ->
                (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
                case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                    true ->
                    (fun(Target_N71376) -> (erlang:get({Target_N71376, '$class'})):fireEvent(Target_N71376, erlang:get({This, roadCollisionGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                    false -> ok
                end,
                throw({'$return', false});
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        Cost = (erlang:get({LayerInterface, '$class'})):getCost(LayerInterface),
        Capital = (erlang:get({RtsPlayerLayerInterface, '$class'})):getCapital(RtsPlayerLayerInterface),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Trying to Build: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({LayerInterface, '$class'})):getName(LayerInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " for: $"),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Cost),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({Capital, '$class'})):getTotalMoney(Capital))),
        (fun(Target_N71813) -> (erlang:get({Target_N71813, '$class'})):putF(Target_N71813, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "attemptBuild") end)(erlang:get({This, logUtil})),
        case (Cost =< (erlang:get({Capital, '$class'})):getTotalMoney(Capital)) of
            true ->
            (erlang:get({LayerInterface, '$class'})):construct(LayerInterface, RtsPlayerLayerInterface),
            erlang:put({This, newUnconstructedRTSLayerInterfaceArray}, array:set(ItemIndex, 'CollidableDestroyableDamageableLayer':getNullInstance(), erlang:get({This, newUnconstructedRTSLayerInterfaceArray}))),
            (erlang:get({Capital, '$class'})):removeMoney(Capital, Cost),
            (fun(Target_N72137) -> (erlang:get({Target_N72137, '$class'})):addList(Target_N72137, List, LayerInterface) end)('WaypointCellPositionHistory':getInstance()),
            GeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, (erlang:get({LayerInterface, '$class'})):getXP(LayerInterface), (erlang:get({LayerInterface, '$class'})):getYP(LayerInterface)),
            WaypointLayer = LayerInterface,
            (erlang:get({This, '$class'})):addWayPoint(This, WaypointLayer),
            RtsPlayerGameInput = (erlang:get({RtsPlayerLayerInterface, '$class'})):getPlayerGameInput(RtsPlayerLayerInterface),
            (erlang:get({RtsPlayerGameInput, '$class'})):setSelectedRTSLayer(RtsPlayerGameInput, LayerInterface, GeographicMapCellPosition),
            AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
            (fun(Target_N72504) -> (erlang:get({Target_N72504, '$class'})):addWaypoint(Target_N72504, LayerInterface) end)((erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):getAdvancedPlayerOwnedRTSLayers(AdvancedRTSPlayerLayerInterface)),
            (erlang:get({LayerManager, '$class'})):append(LayerManager, LayerInterface),
            WaypointAvancedRTSGameLayer = WaypointLayer,
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, (fun(Target_N72649) -> (erlang:get({Target_N72649, '$class'})):getSound(Target_N72649) end)((fun(Target_N72656) -> (erlang:get({Target_N72656, '$class'})):getWaypoint(Target_N72656) end)((erlang:get({WaypointAvancedRTSGameLayer, '$class'})):getWaypointBehavior(WaypointAvancedRTSGameLayer)))),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N72716) -> (erlang:get({Target_N72716, '$class'})):fireEvent(Target_N72716, erlang:get({This, newWaypointGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', true});
            false ->
            (erlang:get({RtsPlayerLayerInterface, '$class'})):add(RtsPlayerLayerInterface, 'ErrorSound':getInstance()),
            case (not (erlang:get({RtsPlayerLayerInterface, '$class'})):implmentsArtificialIntelligenceCompositeInterface(RtsPlayerLayerInterface)) of
                true ->
                (fun(Target_N71967) -> (erlang:get({Target_N71967, '$class'})):fireEvent(Target_N71967, erlang:get({This, noMoneyGameNotificationEvent})) end)('GameNotificationEventHandler':getInstance());
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
attemptBuild(This, Argument1, Argument2, Argument3, Argument4) ->
    'RTSFormInput':attemptBuild(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
addWayPoint(This, LayerInterface) ->
        StickyAssociatedAdvandedRtsLayer = erlang:get({This, stickyAssociatedRtsLayer}),
        List = (fun(Target_N72976) -> (erlang:get({Target_N72976, '$class'})):getOwnedWaypointList(Target_N72976) end)((erlang:get({StickyAssociatedAdvandedRtsLayer, '$class'})):getWaypointBehavior(StickyAssociatedAdvandedRtsLayer)),
        (fun(Target_N73023) -> (erlang:get({Target_N73023, '$class'})):destroyAndClear(Target_N73023, List) end)('RTSLayerUtil':getInstance()),
        (erlang:get({List, '$class'})):add(List, LayerInterface),
        case erlang:get({This, isPrimaryWaypointCreator}) of
            true ->
            (fun(Target_N73116) -> (erlang:get({Target_N73116, '$class'})):setWaypointLayer(Target_N73116, LayerInterface) end)('PrimaryWaypointHelper':getInstance());
            false -> ok
        end,
        (fun(Target_N73158) -> (erlang:get({Target_N73158, '$class'})):setRtsLayer(Target_N73158, LayerInterface) end)(erlang:get({This, 'WAYPOINT_EVENT'})),
        (fun(Target_N73192) -> (erlang:get({Target_N73192, '$class'})):fireEvent(Target_N73192, erlang:get({This, 'WAYPOINT_EVENT'})) end)('WaypointEventHandlerFactory':getInstance(array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface)))).

