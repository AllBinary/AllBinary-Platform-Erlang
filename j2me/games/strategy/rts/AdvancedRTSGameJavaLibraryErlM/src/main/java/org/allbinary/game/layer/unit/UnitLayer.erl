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
% package org.allbinary.game.layer.unit
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.animation.caption.CaptionAnimationHelper
% import org.allbinary.animation.caption.CaptionAnimationHelperBase
% import org.allbinary.animation.vector.AdjustedCircleAnimation
% import org.allbinary.direction.Direction
% import org.allbinary.game.combat.damage.DamageFloaters
% import org.allbinary.game.combat.damage.PtsDamageFloaters
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.game.health.Health
% import org.allbinary.game.health.HealthBar
% import org.allbinary.game.health.HealthBarTwodAnimation
% import org.allbinary.game.identification.JGroup
% import org.allbinary.game.identification.GroupCommonFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.event.GameKeyEventUtil
% import org.allbinary.game.input.form.VisibleCellPositionsSingleton
% import org.allbinary.game.input.form.WaypointRTSFormInput
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.AdvancedRTSProperties
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.LayerCaptionResources
% import org.allbinary.game.layer.LinePathRelativeAnimation
% import org.allbinary.game.layer.PathAnimation
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayer2LogHelper
% import org.allbinary.game.layer.RTSLayer2SelectedLogHelper
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.RTSLayerHudPaintable
% import org.allbinary.game.layer.RTSLayerLogHelper
% import org.allbinary.game.layer.RTSLayerSelectedLogHelper
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.game.layer.SensorActionFactory
% import org.allbinary.game.layer.SteeringVisitor
% import org.allbinary.game.layer.TiledLayerUtil
% import org.allbinary.game.layer.VehicleFrictionProperties
% import org.allbinary.game.layer.VehicleProperties
% import org.allbinary.game.layer.WaypointBehaviorBase
% import org.allbinary.game.layer.building.BuildingLayer
% import org.allbinary.game.layer.building.event.BuildingEventHandler
% import org.allbinary.game.layer.building.event.BuildingEventListenerInterface
% import org.allbinary.game.layer.capital.event.CapitalEvent
% import org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory
% import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil
% import org.allbinary.game.layer.special.SpecialDownGameInputProcessor
% import org.allbinary.game.layer.special.SpecialFireGameInputProcessor
% import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor
% import org.allbinary.game.layer.special.SpecialRightGameInputProcessor
% import org.allbinary.game.layer.special.SpecialUpGameInputProcessor
% import org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint
% import org.allbinary.game.layer.waypoint.NoCacheWaypoint
% import org.allbinary.game.layer.waypoint.WaypointBase
% import org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.part.weapon.BasicWeaponPart
% import org.allbinary.game.part.weapon.SalvoInterface
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.game.tracking.TrackingEventListenerInterface
% import org.allbinary.graphics.CellPositionFactory
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.Rectangle
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.Layer
% import org.allbinary.layer.LayerInterfaceFactoryInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.math.BasicDecimal
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.math.AngleFactory
% import org.allbinary.math.AngleInfo
% import org.allbinary.math.FrameUtil
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.math.NamedAngle
% import org.allbinary.media.audio.AttackSound
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListS
% import org.allbinary.view.ViewPositionBase

-module('UnitLayer').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BuildingEventListenerInterface
% implements TrackingEventListenerInterface
-allbinary_super(['AdvancedRTSGameLayer']).
-allbinary_implements(['BuildingEventListenerInterface', 'TrackingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AdvancedRTSGameLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, partialPositionList}, 'BasicArrayListS':new(4)),
    erlang:put({?MODULE, 'SENSOR_RANGE_MULTIPLIER'}, 6),
    erlang:put({?MODULE, 'MOVE'}, "Moving"),
    ok.

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
    erlang:put({This, groupCommonFactory}, 'GroupCommonFactory':getInstance()),
    erlang:put({This, layerPartialCellPositionsUtil}, 'LayerPartialCellPositionsUtil':getInstance()),
    erlang:put({This, layerDistanceUtil}, 'LayerDistanceUtil':getInstance()),
    erlang:put({This, angleFactory}, 'AngleFactory':getInstance()),
    erlang:put({This, cellPositionFactory}, 'CellPositionFactory':getInstance()),
    allbinary_java:init_field(This, maxResourceLoad, 0),
    allbinary_java:init_field(This, vehicleProperties, undefined),
    erlang:put({This, accelerationBasicDecimal}, 'BasicDecimal':new(1600)),
    erlang:put({This, decelerationBasicDecimal}, 'BasicDecimal':new((-1000))),
    allbinary_java:init_field(This, trackingEvent, undefined),
    allbinary_java:init_field(This, damageFloaters, undefined),
    allbinary_java:init_field(This, damageFloatersPaintableInterface, undefined),
    allbinary_java:init_field(This, healthBar, undefined),
    allbinary_java:init_field(This, moveSoundInterface, undefined),
    allbinary_java:init_field(This, initResourceAnimation, undefined),
    erlang:put({This, resourceAnimation}, (fun(Target_N69774) -> (erlang:get({Target_N69774, '$class'})):getInstance(Target_N69774, 0) end)('NullIndexedAnimationFactory':getFactoryInstance())),
    allbinary_java:init_field(This, initPathAnimation, undefined),
    erlang:put({This, pathAnimation}, (fun(Target_N69878) -> (erlang:get({Target_N69878, '$class'})):getInstance(Target_N69878, 0) end)('NullAnimationFactory':getFactoryInstance())),
    erlang:put({This, captionAnimationHelper}, 'CaptionAnimationHelper':new((fun(Target_N69956) -> (erlang:get({Target_N69956, '$class'})):getInstance(Target_N69956, 0) end)((fun(Target_N69963) -> (erlang:get({Target_N69963, '$class'})):get(Target_N69963, erlang:get({'LayerCaptionResources':getInstance(), 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (-23), (-25), 6, 0)),
    allbinary_java:init_field(This, decalAnimation, undefined),
    allbinary_java:init_field(This, waypointLayerInterfaceFactoryInterface, undefined),
    erlang:put({This, resourceLoad}, 0),
    allbinary_java:init_field(This, weaponRange, 0),
    erlang:put({This, rtsLogHelper}, 'RTSLayerLogHelper':getInstance()),
    allbinary_java:init_field(This, rotationAnimationInterfaceP, undefined),
    erlang:put({This, movementAngle}, erlang:get({erlang:get({This, angleFactory}), 'NOT_ANGLE'})),
    erlang:put({This, steeringInsideGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, sensorGeographicMapCellPositionList}, 'BasicArrayListD':new()),
    erlang:put({This, 'CAPITAL_EVENT'}, 'CapitalEvent':new(This)),
    ok.


new(RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, VehicleProperties, HealthInterface, MaxResourceLoad, MoveSoundInterface, WaypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, DecalAnimationInterfaceFactoryInterface, ResourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, Direction, X, Y, Z, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y), is_integer(Z) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, VehicleProperties, HealthInterface, MaxResourceLoad, MoveSoundInterface, WaypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, DecalAnimationInterfaceFactoryInterface, ResourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, Direction, X, Y, Z, ViewPosition),
    This.

'$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, VehicleProperties, HealthInterface, MaxResourceLoad, MoveSoundInterface, WaypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, DecalAnimationInterfaceFactoryInterface, ResourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, Direction, X, Y, Z, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y), is_integer(Z) ->
        'AdvancedRTSGameLayer':'$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, 'WaypointRTSFormInput':new(GroupInterface, true), AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
        init_fields(This),
        (erlang:get({This, '$class'})):setCollidableInferface(This, 'CollidableUnitBehavior':new(true)),
        erlang:put({This, waypointLayerInterfaceFactoryInterface}, WaypointLayerInterfaceFactoryInterface),
        erlang:put({This, maxResourceLoad}, (erlang:get({MaxResourceLoad, '$class'})):shortValue(MaxResourceLoad)),
        erlang:put({This, moveSoundInterface}, MoveSoundInterface),
        case (fun(Target_N70736) -> (erlang:get({Target_N70736, '$class'})):isFeature(Target_N70736, erlang:get({'GameFeatureFactory':getInstance(), 'DAMAGE_FLOATERS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({This, damageFloaters}, 'PtsDamageFloaters':new(This)),
            erlang:put({This, damageFloatersPaintableInterface}, erlang:get({This, damageFloaters}));
            false ->
            erlang:put({This, damageFloatersPaintableInterface}, 'NullPaintable':getInstance()),
            erlang:put({This, damageFloaters}, 'DamageFloaters':new())
        end,
        case (fun(Target_N70942) -> (erlang:get({Target_N70942, '$class'})):isFeature(Target_N70942, erlang:get({'GameFeatureFactory':getInstance(), 'HEALTH_BARS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({This, healthBar}, 'HealthBar':new(This, (erlang:get({This, '$class'})):getHealthInterface(This), 'HealthBarTwodAnimation':new(This, erlang:get({'BasicHudFactory':getInstance(), 'BOTTOMLEFT'})), (-1)));
            false ->
            erlang:put({This, healthBar}, 'NullPaintable':getInstance())
        end,
        erlang:put({This, decalAnimation}, (erlang:get({DecalAnimationInterfaceFactoryInterface, '$class'})):getInstance(DecalAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, initResourceAnimation}, (erlang:get({ResourceAnimationInterfaceFactoryInterface, '$class'})):getInstance(ResourceAnimationInterfaceFactoryInterface, 0)),
        (fun(Target_N71273) -> (erlang:get({Target_N71273, '$class'})):setFrameByDirection(Target_N71273, Direction) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N71307) -> (erlang:get({Target_N71307, '$class'})):setFrameByDirection(Target_N71307, Direction) end)(erlang:get({This, decalAnimation})),
        erlang:put({This, rotationAnimationInterfaceP}, erlang:get({This, indexedButShouldBeRotationAnimationInterface})),
        (fun(Target_N71384) -> (erlang:get({Target_N71384, '$class'})):setFrameByDirection(Target_N71384, Direction) end)(erlang:get({This, rotationAnimationInterfaceP})),
        (erlang:get({This, '$class'})):setMaxLevel(This, 12),
        erlang:put({This, vehicleProperties}, VehicleProperties),
        erlang:put({This, trackingEvent}, 'TrackingEvent':new(This)),
        erlang:put({This, initPathAnimation}, 'PathAnimation':new(This, 'LinePathRelativeAnimation':getInstance())).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'AdvancedRTSGameLayer':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        (fun(Target_N72220) -> (erlang:get({Target_N72220, '$class'})):setAllBinaryGameLayerManager(Target_N72220, AllBinaryGameLayerManager) end)(erlang:get({This, initPathAnimation})).

% throws Exception
updateWaypointBehavior(This, GeographicMapInterface) ->
        Hashtable = (fun(Target_N72347) -> (erlang:get({Target_N72347, '$class'})):createHashtable(Target_N72347) end)('StdUtil':getInstance()),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, groupCommonFactory}), 'ID'}), (erlang:get({This, '$class'})):getGroupInterface(This)),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('Layer', 'ID')), This),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')), erlang:get({This, allBinaryGameLayerManagerP})),
        (erlang:get({This, '$class'})):setWaypointBehavior(This, 'UnitWaypointBehavior2':new(This, (fun(Target_N72585) -> (erlang:get({Target_N72585, '$class'})):getNextInstance(Target_N72585, Hashtable, erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, z})) end)(erlang:get({This, waypointLayerInterfaceFactoryInterface})))),
        Features = 'Features':getInstance(),
        Waypoint = case 'J2MEUtil':isHTML() of true -> 'MultipassNoCacheWaypoint':new(This, 'AttackSound':getInstance()); false -> 'NoCacheWaypoint':new(This, 'AttackSound':getInstance()) end,
        (fun(Target_N72837) -> (erlang:get({Target_N72837, '$class'})):setWaypoint(Target_N72837, Waypoint) end)((erlang:get({This, '$class'})):getWaypointBehavior(This)),
        'AdvancedRTSGameLayer':updateWaypointBehavior(This, GeographicMapInterface),
        (erlang:get({This, '$class'})):initRangeHack(This).

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        'AdvancedRTSGameLayer':construct(This, RtsPlayerLayerInterface),
        (fun(Target_N73012) -> (erlang:get({Target_N73012, '$class'})):addListenerInterface(Target_N73012, This) end)('TrackingEventHandler':getInstance()),
        (fun(Target_N73046) -> (erlang:get({Target_N73046, '$class'})):addListenerInterface(Target_N73046, (erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) end)('WaypointEventHandlerFactory':getInstance(array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This)))),
        (fun(Target_N73110) -> (erlang:get({Target_N73110, '$class'})):addListenerInterface(Target_N73110, This) end)('BuildingEventHandler':getInstance()),
        (fun(Target_N73144) -> (erlang:get({Target_N73144, '$class'})):setCurrentPathGeographicMapCellPosition(Target_N73144, (erlang:get({This, '$class'})):getCurrentGeographicMapCellPosition(This)) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
        (erlang:get({This, '$class'})):updateSensorGeographicMapCellPositionList(This),
        (fun(Target_N73196) -> (erlang:get({Target_N73196, '$class'})):setLastPathGeographicMapCellPosition(Target_N73196, (fun(Target_N73216) -> (erlang:get({Target_N73216, '$class'})):getCurrentPathGeographicMapCellPosition(Target_N73216) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

% throws Exception
updateSensorGeographicMapCellPositionList(This) ->
        case (fun(Target_N73354) -> (erlang:get({Target_N73354, '$class'})):shouldProcess(Target_N73354) end)('VisibleCellPositionsSingleton':getInstance()) of
            true ->
            CurrentGeographicMapCellPosition = (erlang:get({This, '$class'})):getCurrentGeographicMapCellPosition(This),
            (fun(Target_N73435) -> (erlang:get({Target_N73435, '$class'})):clear(Target_N73435) end)(erlang:get({This, sensorGeographicMapCellPositionList})),
            (fun(Target_N73462) -> (erlang:get({Target_N73462, '$class'})):add(Target_N73462, CurrentGeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList})),
            SensorRange = (erlang:get({This, weaponRange}) * erlang:get(allbinary_java:static_key('UnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
            GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
            TotalCells = allbinary_java:divide((allbinary_java:divide(SensorRange, (erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer))), 2),
            GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
            Column = (erlang:get({CurrentGeographicMapCellPosition, '$class'})):getColumn(CurrentGeographicMapCellPosition),
            Row = (erlang:get({CurrentGeographicMapCellPosition, '$class'})):getRow(CurrentGeographicMapCellPosition),
            erlang:put({local, ?MODULE, 'N73343', lastColumn}, (Column + TotalCells)),
            erlang:put({local, ?MODULE, 'N73343', lastRow}, (Row + TotalCells)),
            case (erlang:get({local, ?MODULE, 'N73343', lastColumn}) > (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer)) of
                true ->
                erlang:put({local, ?MODULE, 'N73343', lastColumn}, (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N73343', lastRow}) > (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer)) of
                true ->
                erlang:put({local, ?MODULE, 'N73343', lastRow}, (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N73343', firstColumn}, (Column - TotalCells)),
            erlang:put({local, ?MODULE, 'N73343', firstRow}, (Row - TotalCells)),
            case (erlang:get({local, ?MODULE, 'N73343', firstColumn}) < 0) of
                true ->
                erlang:put({local, ?MODULE, 'N73343', firstColumn}, 0);
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N73343', firstRow}) < 0) of
                true ->
                erlang:put({local, ?MODULE, 'N73343', firstRow}, 0);
                false -> ok
            end,
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    GeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Index, Index2),
                    case (not (fun(Target_N74446) -> (erlang:get({Target_N74446, '$class'})):contains(Target_N74446, GeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList}))) of
                        true ->
                        (fun(Target_N74485) -> (erlang:get({Target_N74485, '$class'})):add(Target_N74485, GeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList}));
                        false -> ok
                    end
                end, lists:seq((erlang:get({local, ?MODULE, 'N73343', lastRow}) - 1), erlang:get({local, ?MODULE, 'N73343', firstRow}), -1))
            end, lists:seq((erlang:get({local, ?MODULE, 'N73343', lastColumn}) - 1), erlang:get({local, ?MODULE, 'N73343', firstColumn}), -1));
            false -> ok
        end.

getSensorGeographicMapCellPositionList(This) ->
        erlang:get({This, sensorGeographicMapCellPositionList}).

select(This) ->
        erlang:put({This, pathAnimation}, erlang:get({This, initPathAnimation})),
        'AdvancedRTSGameLayer':select(This).

deselect(This) ->
        erlang:put({This, pathAnimation}, (fun(Target_N74865) -> (erlang:get({Target_N74865, '$class'})):getInstance(Target_N74865, 0) end)('NullAnimationFactory':getFactoryInstance())),
        'AdvancedRTSGameLayer':deselect(This).

setSelected(This, Selected) when is_boolean(Selected) ->
        'AdvancedRTSGameLayer':setSelected(This, Selected),
        case Selected of
            true ->
            case erlang:get({This, debug}) of
                true ->
                erlang:put({This, rtsLogHelper}, 'RTSLayerSelectedLogHelper':getInstance());
                false -> ok
            end,
            erlang:put({This, rtsLayer2LogHelper}, 'RTSLayer2SelectedLogHelper':getInstance());
            false ->
            case erlang:get({This, debug}) of
                true ->
                erlang:put({This, rtsLogHelper}, 'RTSLayerLogHelper':getInstance());
                false -> ok
            end,
            erlang:put({This, rtsLayer2LogHelper}, 'RTSLayer2LogHelper':getInstance())
        end;
setSelected(This, Argument1) ->
    'AdvancedRTSGameLayer':setSelected(This, Argument1).

% throws Exception
setClosestGeographicMapCellHistory(This, PathsList) ->
        (fun(Target_N75244) -> (erlang:get({Target_N75244, '$class'})):setClosestGeographicMapCellHistory(Target_N75244, This, PathsList) end)(erlang:get({This, rtsLogHelper})),
        erlang:put({local, ?MODULE, 'N75233', closestIndex}, (-1)),
        erlang:put({local, ?MODULE, 'N75233', shortestDistance}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N75233', currentDistance}, 'Integer':'MAX_VALUE'()),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N75233', geographicMapCellPositionBasicArrayList}, (erlang:get({PathsList, '$class'})):get(PathsList, Index)),
            erlang:put({local, ?MODULE, 'N75233', geographicMapCellPosition}, (fun(Target_N75490) -> (erlang:get({Target_N75490, '$class'})):get(Target_N75490, ((fun(Target_N75511) -> (erlang:get({Target_N75511, '$class'})):size(Target_N75511) end)(erlang:get({local, ?MODULE, 'N75233', geographicMapCellPositionBasicArrayList})) - 1)) end)(erlang:get({local, ?MODULE, 'N75233', geographicMapCellPositionBasicArrayList}))),
            erlang:put({local, ?MODULE, 'N75233', currentDistance}, (fun(Target_N75574) -> (erlang:get({Target_N75574, '$class'})):getDistanceAt(Target_N75574, This, (fun(Target_N75597) -> (erlang:get({Target_N75597, '$class'})):getMidPoint(Target_N75597) end)(erlang:get({local, ?MODULE, 'N75233', geographicMapCellPosition}))) end)(erlang:get({This, layerDistanceUtil}))),
            case (erlang:get({local, ?MODULE, 'N75233', currentDistance}) < erlang:get({local, ?MODULE, 'N75233', shortestDistance})) of
                true ->
                erlang:put({local, ?MODULE, 'N75233', shortestDistance}, erlang:get({local, ?MODULE, 'N75233', currentDistance})),
                erlang:put({local, ?MODULE, 'N75233', closestIndex}, Index);
                false -> ok
            end
        end, lists:seq(((erlang:get({PathsList, '$class'})):size(PathsList) - 1), 0, -1)),
        case (erlang:get({local, ?MODULE, 'N75233', closestIndex}) >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N75233', geographicMapCellPositionBasicArrayList}, (erlang:get({PathsList, '$class'})):get(PathsList, erlang:get({local, ?MODULE, 'N75233', closestIndex}))),
            erlang:put({local, ?MODULE, 'N75233', geographicMapCellPosition}, (fun(Target_N75901) -> (erlang:get({Target_N75901, '$class'})):get(Target_N75901, 0) end)(erlang:get({local, ?MODULE, 'N75233', geographicMapCellPositionBasicArrayList}))),
            (erlang:get({This, '$class'})):teleportTo(This, erlang:get({local, ?MODULE, 'N75233', geographicMapCellPosition}));
            false -> ok
        end.

% throws Exception
init(This, GeographicMapCellHistory, GeographicMapCellPositionBasicArrayList) ->
        (erlang:get({GeographicMapCellHistory, '$class'})):trackAll(GeographicMapCellHistory, GeographicMapCellPositionBasicArrayList).

onMovement(This, TrackingEvent) ->
        try
            LayerInterface = (erlang:get({TrackingEvent, '$class'})):getLayerInterface(TrackingEvent),
            case (array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface)) =/= array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This))) of
                true ->
                (fun(Target_N76314) -> (erlang:get({Target_N76314, '$class'})):add(Target_N76314, LayerInterface) end)((fun(Target_N76321) -> (erlang:get({Target_N76321, '$class'})):getPossibleTargetList(Target_N76321) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))),
                (erlang:get({LayerInterface, '$class'})):onMovementFound(LayerInterface, (erlang:get({This, '$class'})):getTrackingEvent(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76413) -> (erlang:get({Target_N76413, '$class'})):put(Target_N76413, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onMovement", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
onMovementFound(This, TrackingEvent) ->
        LayerInterface = (erlang:get({TrackingEvent, '$class'})):getLayerInterface(TrackingEvent),
        case (array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface)) =/= array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This))) of
            true ->
            (fun(Target_N76676) -> (erlang:get({Target_N76676, '$class'})):add(Target_N76676, LayerInterface) end)((fun(Target_N76683) -> (erlang:get({Target_N76683, '$class'})):getPossibleTargetList(Target_N76683) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)));
            false -> ok
        end.

initRangeHack(This) ->
        BasicWeaponPart = array:get(0, (erlang:get({This, '$class'})):getPartInterfaceArray(This)),
        WeaponProperties = (erlang:get({BasicWeaponPart, '$class'})):getWeaponProperties(BasicWeaponPart),
        erlang:put({This, weaponRange}, (erlang:get({WeaponProperties, '$class'})):getRange(WeaponProperties)),
        erlang:put({This, initRangeAnimation}, 'AdjustedCircleAnimation':createW(erlang:get({This, weaponRange}), erlang:get({This, weaponRange}), (erlang:get({This, '$class'})):getWidth(This), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'}))),
        SensorRange = (erlang:get({This, weaponRange}) * erlang:get(allbinary_java:static_key('UnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
        erlang:put({This, initSensorRangeAnimation}, 'AdjustedCircleAnimation':createW(SensorRange, SensorRange, (erlang:get({This, '$class'})):getWidth(This), erlang:get({erlang:get({This, basicColorFactory}), 'RED'}))),
        (fun(Target_N77230) -> (erlang:get({Target_N77230, '$class'})):initRange(Target_N77230, erlang:get({This, weaponRange})) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
        erlang:put({erlang:get({This, fireTimeHelper}), delay}, (trunc((erlang:get({WeaponProperties, '$class'})):getReloadTime(WeaponProperties)))).

% throws Exception
processBuiltTick(This, AllBinaryLayerManager) ->
        case (not (fun(Target_N77352) -> (erlang:get({Target_N77352, '$class'})):isAlive(Target_N77352) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
            true ->
            case (erlang:get({This, '$class'})):isReadyForExplosion(This) of
                true ->
                CurrentFrame = (fun(Target_N77632) -> (erlang:get({Target_N77632, '$class'})):getFrame(Target_N77632) end)(erlang:get({This, destroyAnimationInterface})),
                Size = ((fun(Target_N77685) -> (erlang:get({Target_N77685, '$class'})):getSize(Target_N77685) end)(erlang:get({This, destroyAnimationInterface})) - 1),
                case (CurrentFrame =:= Size) of
                    true ->
                    case (not (fun(Target_N77799) -> (erlang:get({Target_N77799, '$class'})):isAlive(Target_N77799) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                        true ->
                        (erlang:get({This, '$class'})):setDestroyed(This, true);
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N77757) -> (erlang:get({Target_N77757, '$class'})):nextFrame(Target_N77757) end)(erlang:get({This, destroyAnimationInterface}))
                end;
                false ->
                (erlang:get({This, '$class'})):setAnimationInterface(This, erlang:get({This, destroyAnimationInterface})),
                (fun(Target_N77465) -> (erlang:get({Target_N77465, '$class'})):add(Target_N77465, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                (fun(Target_N77516) -> (erlang:get({Target_N77516, '$class'})):onSmallShakeEvent(Target_N77516) end)(erlang:get({This, shakeListener})),
                (fun(Target_N77539) -> (erlang:get({Target_N77539, '$class'})):vibrate(Target_N77539, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration})),
                (erlang:get({This, '$class'})):setReadyForExplosion(This, true)
            end;
            false ->
            'AdvancedRTSGameLayer':processBuiltTick(This, AllBinaryLayerManager)
        end,
        (fun(Target_N77869) -> (erlang:get({Target_N77869, '$class'})):tick(Target_N77869) end)(erlang:get({This, captionAnimationHelper})),
        (fun(Target_N77892) -> (erlang:get({Target_N77892, '$class'})):processTick(Target_N77892, AllBinaryLayerManager) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

teleportTo(This, GeographicMapCellPosition) ->
        Point = (erlang:get({GeographicMapCellPosition, '$class'})):getMidPoint(GeographicMapCellPosition),
        (erlang:get({This, '$class'})):setPosition(This, ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({This, '$class'})):getHalfWidth(This)), ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({This, '$class'})):getHalfHeight(This)), erlang:get({This, z})).

% throws Exception
getCurrentGeographicMapCellPosition(This) ->
        GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        GeographicMapCellPosition = (erlang:get({GeographicMapInterface, '$class'})):getCellPositionAtXY(GeographicMapInterface, (erlang:get({This, x}) + (erlang:get({This, '$class'})):getHalfWidth(This)), (erlang:get({This, y}) + (erlang:get({This, '$class'})):getHalfHeight(This))),
        RaceTrackGeographicMap = GeographicMapInterface,
        case (not (erlang:get({RaceTrackGeographicMap, '$class'})):isValid(RaceTrackGeographicMap, GeographicMapCellPosition)) of
            true ->
            erlang:error({'Exception', allbinary_java:string_concat(["Position is not really on the map: ", GeographicMapCellPosition])});
            false -> ok
        end,
        GeographicMapCellPosition.

% throws Exception
fire(This, LayerManager, GameKeyEvent) ->
        case (fun(Target_N78629) -> (erlang:get({Target_N78629, '$class'})):isTimeTNT(Target_N78629) end)(erlang:get({This, fireTimeHelper})) of
            true ->
            (erlang:get({This, '$class'})):fireAll(This, LayerManager);
            false ->
            (erlang:get({This, '$class'})):reload(This)
        end.

% throws Exception
left(This) ->
        (fun(Target_N78813) -> (erlang:get({Target_N78813, '$class'})):previousRotation(Target_N78813) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N78836) -> (erlang:get({Target_N78836, '$class'})):previousRotation(Target_N78836) end)(erlang:get({This, decalAnimation})),
        (fun(Target_N78859) -> (erlang:get({Target_N78859, '$class'})):previousRotation(Target_N78859) end)(erlang:get({This, rotationAnimationInterfaceP})).

% throws Exception
right(This) ->
        (fun(Target_N78929) -> (erlang:get({Target_N78929, '$class'})):nextRotation(Target_N78929) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N78956) -> (erlang:get({Target_N78956, '$class'})):nextRotation(Target_N78956) end)(erlang:get({This, decalAnimation})),
        (fun(Target_N78979) -> (erlang:get({Target_N78979, '$class'})):nextRotation(Target_N78979) end)(erlang:get({This, rotationAnimationInterfaceP})).

down(This) ->
        VelocityProperties = (fun(Target_N79064) -> (erlang:get({Target_N79064, '$class'})):getVelocityProperties(Target_N79064) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        case (not (erlang:get({VelocityProperties, '$class'})):isOverXYMaxForwardVelocity(VelocityProperties)) of
            true ->
            (erlang:get({This, '$class'})):accelerate(This, erlang:get({This, decelerationBasicDecimal}));
            false -> ok
        end.

up(This) ->
        VelocityProperties = (fun(Target_N79214) -> (erlang:get({Target_N79214, '$class'})):getVelocityProperties(Target_N79214) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        case (not (erlang:get({VelocityProperties, '$class'})):isOverXYMaxForwardVelocity(VelocityProperties)) of
            true ->
            (erlang:get({This, '$class'})):accelerate(This, erlang:get({This, accelerationBasicDecimal}));
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), 'SpecialRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), 'SpecialLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), 'SpecialFireGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), 'SpecialDownGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('Canvas', 'UP')), 'SpecialUpGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'AdvancedRTSGameLayer':initInputProcessors(This).

% throws Exception
processInput(This, LayerManager) ->
        List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            AnyType = (erlang:get({List, '$class'})):get(List, Index),
            Key = 'GameKeyEventUtil':getKey(AnyType),
            (fun(Target_N79968) -> (erlang:get({Target_N79968, '$class'})):processEvent(Target_N79968, LayerManager, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({List, '$class'})):clear(List),
        (erlang:get({This, '$class'})):groundFriction(This),
        (erlang:get({This, '$class'})):move(This).

accelerate(This, Accelerate) ->
        (fun(Target_N80213) -> (erlang:get({Target_N80213, '$class'})):addVelocityi(Target_N80213, (erlang:get({Accelerate, '$class'})):getUnscaled(Accelerate), trunc((fun(Target_N80260) -> (erlang:get({Target_N80260, '$class'})):getAngle(Target_N80260) end)((fun(Target_N80267) -> (erlang:get({Target_N80267, '$class'})):getAngleInfoP(Target_N80267) end)(erlang:get({This, rotationAnimationInterfaceP})))), 90) end)((fun(Target_N80220) -> (erlang:get({Target_N80220, '$class'})):getVelocityProperties(Target_N80220) end)((erlang:get({This, '$class'})):getVehicleProperties(This))).

% throws Exception
fireAll(This, LayerManager) ->
        AngleInfo = (fun(Target_N80369) -> (erlang:get({Target_N80369, '$class'})):getAngleInfoP(Target_N80369) end)(erlang:get({This, rotationAnimationInterfaceP})),
        Angle = trunc((((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) + erlang:get({This, slightAngle})))),
        (fun(Target_N80481) -> (erlang:get({Target_N80481, '$class'})):put(Target_N80481, (fun(Target_N80501) -> (erlang:get({Target_N80501, '$class'})):getAt(Target_N80501, 1) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N80532) -> (erlang:get({Target_N80532, '$class'})):getAt(Target_N80532, trunc((fun(Target_N80560) -> (erlang:get({Target_N80560, '$class'})):getValue(Target_N80560) end)((fun(Target_N80567) -> (erlang:get({Target_N80567, '$class'})):getAt(Target_N80567, Angle) end)('AngleFactory':getInstance())))) end)('SmallIntegerSingletonFactory':getInstance())) end)(erlang:get({This, hashtable})),
        SalvoInterface = array:get(0, (erlang:get({This, '$class'})):getPartInterfaceArray(This)),
        (erlang:get({SalvoInterface, '$class'})):process(SalvoInterface, LayerManager, Angle, 90).

downgrade(This) ->
        case ((erlang:get({This, '$class'})):getLevel(This) > 1) of
            true ->
            'AdvancedRTSGameLayer':downgrade(This);
            false -> ok
        end.

upgrade(This) ->
        'AdvancedRTSGameLayer':upgrade(This),
        (erlang:get({This, '$class'})):initRangeHack(This).

groundFriction(This) ->
        VehicleFrictionProperties = (fun(Target_N80966) -> (erlang:get({Target_N80966, '$class'})):getVehicleFrictionProperties(Target_N80966) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        (fun(Target_N81004) -> (erlang:get({Target_N81004, '$class'})):friction(Target_N81004, (fun(Target_N81032) -> (erlang:get({Target_N81032, '$class'})):getVelocityProperties(Target_N81032) end)((erlang:get({This, '$class'})):getVehicleProperties(This)), (erlang:get({VehicleFrictionProperties, '$class'})):getTireFrictionNominator(VehicleFrictionProperties)) end)((fun(Target_N81011) -> (erlang:get({Target_N81011, '$class'})):getVehicleFrictionProperties(Target_N81011) end)((erlang:get({This, '$class'})):getVehicleProperties(This))).

% throws Exception
trackTo(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        Point = (erlang:get({NextUnvisitedPathGeographicMapCellPosition, '$class'})):getMidPoint(NextUnvisitedPathGeographicMapCellPosition),
        Dx = ((((erlang:get({This, '$class'})):getXP(This) + (erlang:get({This, '$class'})):getHalfWidth(This))) - (erlang:get({Point, '$class'})):getX(Point)),
        Dy = ((((erlang:get({This, '$class'})):getYP(This) + (erlang:get({This, '$class'})):getHalfHeight(This))) - (erlang:get({Point, '$class'})):getY(Point)),
        (fun(Target_N81419) -> (erlang:get({Target_N81419, '$class'})):trackTo(Target_N81419, This, NextUnvisitedPathGeographicMapCellPosition, Dx, Dy, Reason) end)(erlang:get({This, rtsLogHelper})),
        (erlang:get({This, '$class'})):trackToDXY(This, Dx, Dy);
trackTo(This, Argument1) ->
    'AdvancedRTSGameLayer':trackTo(This, Argument1).

% throws Exception
trackToDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        AngleOfTarget = 0,
        (erlang:get({This, '$class'})):trackToDXYTargetAngle(This, Dx, Dy, AngleOfTarget);
trackToDXY(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':trackToDXY(This, Argument1, Argument2).

% throws Exception
turnTo(This, Dx, Dy, TargetAngle) when is_integer(Dx), is_integer(Dy), is_integer(TargetAngle) ->
        erlang:put({local, ?MODULE, 'N81751', targetAngle}, TargetAngle),
        try
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        erlang:put({local, ?MODULE, 'N81751', evading}, false),
        case ((fun(Target_N81904) -> (erlang:get({Target_N81904, '$class'})):getSensorAction(Target_N81904) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) =:= erlang:get({'SensorActionFactory':getInstance(), 'EVADE'})) of
            true ->
            (fun(Target_N81956) -> (erlang:get({Target_N81956, '$class'})):evade(Target_N81956, This) end)(erlang:get({This, rtsLogHelper})),
            erlang:put({local, ?MODULE, 'N81751', evading}, true),
            erlang:put({local, ?MODULE, 'N81751', targetAngle}, (erlang:get({local, ?MODULE, 'N81751', targetAngle}) + 180));
            false -> ok
        end,
        AngleInfo = (fun(Target_N82049) -> (erlang:get({Target_N82049, '$class'})):getAngleInfoP(Target_N82049) end)(erlang:get({This, rotationAnimationInterfaceP})),
        Angle = (fun(Target_N82106) -> (erlang:get({Target_N82106, '$class'})):adjustAngleToFrameAngle(Target_N82106, ((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) - 270)) end)('FrameUtil':getInstance()),
        (fun(Target_N82173) -> (erlang:get({Target_N82173, '$class'})):turnTo(Target_N82173, This, Dx, Dy, AngleInfo, Angle, erlang:get({This, movementAngle}), erlang:get({local, ?MODULE, 'N81751', evading}), erlang:get({local, ?MODULE, 'N81751', targetAngle})) end)(erlang:get({This, rtsLogHelper})),
        GameKeyEventFactory = 'GameKeyEventFactory':getInstance(),
        case ((Dx =:= 0) andalso (Dy =:= 0)) of
            true ->
            (fun(Target_N83757) -> (erlang:get({Target_N83757, '$class'})):doneMoving(Target_N83757, This) end)(erlang:get({This, rtsLogHelper})),
            throw({'$return', true});
            false ->
            case ((trunc((fun(Target_N82367) -> (erlang:get({Target_N82367, '$class'})):getValue(Target_N82367) end)(erlang:get({This, movementAngle})))) =:= Angle) of
            true ->
            case ((Dx > 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'LEFT'}))) of
                true ->
                (fun(Target_N83117) -> (erlang:get({Target_N83117, '$class'})):movingLeft(Target_N83117, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dx < 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'RIGHT'}))) of
                true ->
                (fun(Target_N83222) -> (erlang:get({Target_N83222, '$class'})):movingRight(Target_N83222, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dy > 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'UP'}))) of
                true ->
                (fun(Target_N83327) -> (erlang:get({Target_N83327, '$class'})):movingUp(Target_N83327, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dy < 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'DOWN'}))) of
                true ->
                (fun(Target_N83432) -> (erlang:get({Target_N83432, '$class'})):movingDown(Target_N83432, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            (fun(Target_N83472) -> (erlang:get({Target_N83472, '$class'})):currentMoveEnded(Target_N83472, This) end)(erlang:get({This, rtsLogHelper})),
            case ((erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'LEFT'})) orelse (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'RIGHT'}))) of
                true ->
                (erlang:get({This, '$class'})):handleDeltalY(This, Dx, Dy);
                false ->
                case ((erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'UP'})) orelse (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'DOWN'}))) of
                true ->
                (erlang:get({This, '$class'})):handleDeltalX(This, Dx, Dy);
                false -> ok
            end
            end,
            throw({'$return', true});
            false ->
            case (NextUnvisitedPathGeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
                true ->
                case (erlang:get({This, steeringInsideGeographicMapCellPosition}) =/= NextUnvisitedPathGeographicMapCellPosition) of
                    true ->
                    case ((erlang:abs(Dx) > erlang:abs(Dy)) andalso (Dy =/= 0)) of
                        true ->
                        (erlang:get({This, '$class'})):handleDeltalY(This, Dx, Dy);
                        false ->
                        case (Dx =/= 0) of
                        true ->
                        (erlang:get({This, '$class'})):handleDeltalX(This, Dx, Dy);
                        false ->
                        (erlang:get({This, '$class'})):handleDeltalY(This, Dx, Dy)
                    end
                    end;
                    false -> ok
                end,
                DeltaAngle2 = ((fun(Target_N82758) -> (erlang:get({Target_N82758, '$class'})):getValue(Target_N82758) end)(erlang:get({This, movementAngle})) - Angle),
                case (DeltaAngle2 > 0) of
                    true ->
                    (fun(Target_N82926) -> (erlang:get({Target_N82926, '$class'})):rotateRight(Target_N82926, This) end)(erlang:get({This, rtsLogHelper})),
                    (fun(Target_N82955) -> (erlang:get({Target_N82955, '$class'})):add(Target_N82955, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This));
                    false ->
                    (fun(Target_N82826) -> (erlang:get({Target_N82826, '$class'})):rotateLeft(Target_N82826, This) end)(erlang:get({This, rtsLogHelper})),
                    (fun(Target_N82855) -> (erlang:get({Target_N82855, '$class'})):add(Target_N82855, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('Canvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This))
                end,
                throw({'$return', true});
                false ->
                (fun(Target_N82446) -> (erlang:get({Target_N82446, '$class'})):noRotation(Target_N82446, This) end)(erlang:get({This, rtsLogHelper}))
            end,
            throw({'$return', false})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
turnTo(This, Argument1, Argument2, Argument3) ->
    'AdvancedRTSGameLayer':turnTo(This, Argument1, Argument2, Argument3).

handleDeltalX(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        case (Dx > 0) of
            true ->
            erlang:put({This, movementAngle}, erlang:get({erlang:get({This, angleFactory}), 'LEFT'})),
            erlang:put({This, steeringInsideGeographicMapCellPosition}, NextUnvisitedPathGeographicMapCellPosition);
            false ->
            erlang:put({This, movementAngle}, erlang:get({erlang:get({This, angleFactory}), 'RIGHT'})),
            erlang:put({This, steeringInsideGeographicMapCellPosition}, NextUnvisitedPathGeographicMapCellPosition)
        end,
        (fun(Target_N84170) -> (erlang:get({Target_N84170, '$class'})):handle(Target_N84170, This, erlang:get({This, movementAngle})) end)(erlang:get({This, rtsLogHelper}));
handleDeltalX(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':handleDeltalX(This, Argument1, Argument2).

handleDeltalY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        case (Dy > 0) of
            true ->
            erlang:put({This, movementAngle}, erlang:get({erlang:get({This, angleFactory}), 'UP'})),
            erlang:put({This, steeringInsideGeographicMapCellPosition}, NextUnvisitedPathGeographicMapCellPosition);
            false ->
            erlang:put({This, movementAngle}, erlang:get({erlang:get({This, angleFactory}), 'DOWN'})),
            erlang:put({This, steeringInsideGeographicMapCellPosition}, NextUnvisitedPathGeographicMapCellPosition)
        end,
        (fun(Target_N84554) -> (erlang:get({Target_N84554, '$class'})):handle(Target_N84554, This, erlang:get({This, movementAngle})) end)(erlang:get({This, rtsLogHelper}));
handleDeltalY(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':handleDeltalY(This, Argument1, Argument2).

% throws Exception
trackToDXYTargetAngle(This, Dx, Dy, TargetAngle) when is_integer(Dx), is_integer(Dy), is_integer(TargetAngle) ->
        List = (fun(Target_N84677) -> (erlang:get({Target_N84677, '$class'})):getSteeringVisitorList(Target_N84677) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            lists:foreach(fun(Index) ->
                SteeringVisitor = (erlang:get({List, '$class'})):get(List, Index),
                AnyType = (erlang:get({SteeringVisitor, '$class'})):visit(SteeringVisitor, This),
                case (AnyType =:= undefined) of
                    true ->
                    (erlang:get({List, '$class'})):removeAt(List, Index);
                    false -> ok
                end
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
            (erlang:get({This, '$class'})):fireOrMove(This);
            false ->
            case (not (erlang:get({This, '$class'})):turnTo(This, Dx, Dy, TargetAngle)) of
            true ->
            (erlang:get({This, '$class'})):fireOrMove(This);
            false -> ok
        end
        end;
trackToDXYTargetAngle(This, Argument1, Argument2, Argument3) ->
    'AdvancedRTSGameLayer':trackToDXYTargetAngle(This, Argument1, Argument2, Argument3).

% throws Exception
fireOrMove(This) ->
        GameKeyEventFactory = 'GameKeyEventFactory':getInstance(),
        case (fun(Target_N85316) -> (erlang:get({Target_N85316, '$class'})):needToMove(Target_N85316) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) of
            true ->
            (fun(Target_N85577) -> (erlang:get({Target_N85577, '$class'})):steeringUp(Target_N85577, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            case (erlang:get({This, showMoreCaptionStates}) andalso (not (fun(Target_N85625) -> (erlang:get({Target_N85625, '$class'})):isShowing(Target_N85625) end)(erlang:get({This, captionAnimationHelper})))) of
                true ->
                (fun(Target_N85654) -> (erlang:get({Target_N85654, '$class'})):update(Target_N85654, erlang:get(allbinary_java:static_key('UnitLayer', 'MOVE')), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)(erlang:get({This, captionAnimationHelper}));
                false -> ok
            end,
            (fun(Target_N85718) -> (erlang:get({Target_N85718, '$class'})):add(Target_N85718, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('Canvas', 'UP')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This));
            false ->
            (fun(Target_N85343) -> (erlang:get({Target_N85343, '$class'})):update(Target_N85343, erlang:get({'CommonPhoneStrings':getInstance(), 'FIRE'}), erlang:get({erlang:get({This, basicColorFactory}), 'RED'})) end)(erlang:get({This, captionAnimationHelper})),
            (fun(Target_N85412) -> (erlang:get({Target_N85412, '$class'})):steeringFireOrStop(Target_N85412, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            (erlang:get({This, '$class'})):allStop(This),
            (fun(Target_N85464) -> (erlang:get({Target_N85464, '$class'})):add(Target_N85464, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM0')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
            (fun(Target_N85528) -> (erlang:get({Target_N85528, '$class'})):fireEvent(Target_N85528, (erlang:get({This, '$class'})):getTrackingEvent(This)) end)('TrackingEventHandler':getInstance())
        end.

move(This) ->
        try
            VelocityProperties = (fun(Target_N85848) -> (erlang:get({Target_N85848, '$class'})):getVelocityProperties(Target_N85848) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
            VelocityXScaled = trunc((fun(Target_N85904) -> (erlang:get({Target_N85904, '$class'})):getScaled(Target_N85904) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))),
            VelocityYScaled = trunc((fun(Target_N85966) -> (erlang:get({Target_N85966, '$class'})):getScaled(Target_N85966) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties))),
            (fun(Target_N86010) -> (erlang:get({Target_N86010, '$class'})):move(Target_N86010) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
            case ((VelocityXScaled =/= 0) orelse (VelocityYScaled =/= 0)) of
                true ->
                (fun(Target_N86080) -> (erlang:get({Target_N86080, '$class'})):setMoving(Target_N86080, true) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
                GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
                GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
                (fun(Target_N86225) -> (erlang:get({Target_N86225, '$class'})):getAllDXY(Target_N86225, GeographicMapInterface, This, VelocityXScaled, VelocityYScaled, 'UnitLayer':getPartialpositionlist()) end)(erlang:get({This, layerPartialCellPositionsUtil})),
                CellPosition = (fun(Target_N86328) -> (erlang:get({Target_N86328, '$class'})):getCellPositionWithDrop(Target_N86328, 'UnitLayer':getPartialpositionlist()) end)('DropCellPositionHistory':getInstance()),
                case (CellPosition =:= erlang:get({erlang:get({This, cellPositionFactory}), 'NONE'})) of
                    true ->
                    TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
                    TiledLayerUtil = 'TiledLayerUtil':getInstance(),
                    erlang:put({local, ?MODULE, 'N85814', x}, (erlang:get({This, x}) + VelocityXScaled)),
                    erlang:put({local, ?MODULE, 'N85814', y}, (erlang:get({This, y}) + VelocityYScaled)),
                    erlang:put({local, ?MODULE, 'N85814', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N85814', x}), (erlang:get({This, '$class'})):getWidth(This))),
                    erlang:put({local, ?MODULE, 'N85814', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N85814', y}), (erlang:get({This, '$class'})):getHeight(This))),
                    (erlang:get({This, '$class'})):setPosition(This, erlang:get({local, ?MODULE, 'N85814', x}), erlang:get({local, ?MODULE, 'N85814', y}), erlang:get({This, z}));
                    false ->
                    AllbinaryLayer = (fun(Target_N86458) -> (erlang:get({Target_N86458, '$class'})):getLayerInterface(Target_N86458, CellPosition) end)('DropCellPositionHistory':getInstance()),
                    (fun(Target_N86512) -> (erlang:get({Target_N86512, '$class'})):setMovingFromStopped(Target_N86512, false) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
                    (fun(Target_N86542) -> (erlang:get({Target_N86542, '$class'})):addBuildingChase(Target_N86542, AllbinaryLayer, CellPosition) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))
                end;
                false -> ok
            end,
            case (fun(Target_N86978) -> (erlang:get({Target_N86978, '$class'})):isMoving(Target_N86978) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) of
                true ->
                (fun(Target_N87042) -> (erlang:get({Target_N87042, '$class'})):fireEvent(Target_N87042, (erlang:get({This, '$class'})):getTrackingEvent(This)) end)('TrackingEventHandler':getInstance());
                false ->
                (fun(Target_N87005) -> (erlang:get({Target_N87005, '$class'})):setMovingFromStopped(Target_N87005, false) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))
            end,
            case ((fun(Target_N87095) -> (erlang:get({Target_N87095, '$class'})):isMovingFromStopped(Target_N87095) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) andalso (erlang:get({This, '$class'})):isVisible(This)) of
                true ->
                (fun(Target_N87134) -> (erlang:get({Target_N87134, '$class'})):add(Target_N87134, erlang:get({This, moveSoundInterface})) end)('SecondaryPlayerQueueFactory':getInstance());
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N87191) -> (erlang:get({Target_N87191, '$class'})):put(Target_N87191, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "move", E) end)(erlang:get({This, logUtil}))
        end.

allStop(This) ->
        VelocityProperties = (fun(Target_N87324) -> (erlang:get({Target_N87324, '$class'})):getVelocityProperties(Target_N87324) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        (fun(Target_N87362) -> (erlang:get({Target_N87362, '$class'})):setint(Target_N87362, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)),
        (fun(Target_N87397) -> (erlang:get({Target_N87397, '$class'})):setint(Target_N87397, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)).

paint(This, Graphics) ->
        case (erlang:get({This, '$class'})):isVisible(This) of
            true ->
            'AdvancedRTSGameLayer':paint(This, Graphics),
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            (fun(Target_N87640) -> (erlang:get({Target_N87640, '$class'})):paintXY(Target_N87640, Graphics, ViewX, ViewY) end)(erlang:get({This, decalAnimation})),
            (fun(Target_N87690) -> (erlang:get({Target_N87690, '$class'})):paintXY(Target_N87690, Graphics, ViewX, ViewY) end)(erlang:get({This, rangeAnimation})),
            (fun(Target_N87740) -> (erlang:get({Target_N87740, '$class'})):paintXY(Target_N87740, Graphics, ViewX, ViewY) end)(erlang:get({This, sensorRangeAnimation})),
            (fun(Target_N87790) -> (erlang:get({Target_N87790, '$class'})):paint(Target_N87790, Graphics) end)(erlang:get({This, damageFloatersPaintableInterface})),
            (fun(Target_N87824) -> (erlang:get({Target_N87824, '$class'})):paint(Target_N87824, Graphics) end)(erlang:get({This, healthBar})),
            (fun(Target_N87858) -> (erlang:get({Target_N87858, '$class'})):paintXY(Target_N87858, Graphics, ViewX, ViewY) end)(erlang:get({This, captionAnimationHelper})),
            (fun(Target_N87908) -> (erlang:get({Target_N87908, '$class'})):paintXY(Target_N87908, Graphics, ViewX, ViewY) end)(erlang:get({This, pathAnimation})),
            (fun(Target_N87958) -> (erlang:get({Target_N87958, '$class'})):paintXY(Target_N87958, Graphics, ViewX, ViewY) end)(erlang:get({This, resourceAnimation}));
            false -> ok
        end.

% throws Exception
onBuildingEvent(This, Event) ->
        BuildingLayer = (erlang:get({Event, '$class'})):getRtsLayer(Event),
        (fun(Target_N88122) -> (erlang:get({Target_N88122, '$class'})):moveAwayFromBuilding(Target_N88122, BuildingLayer) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

getVehicleProperties(This) ->
        erlang:get({This, vehicleProperties}).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        'AdvancedRTSGameLayer':damage(This, Damage, DamageType),
        (fun(Target_N88306) -> (erlang:get({Target_N88306, '$class'})):add(Target_N88306, Damage) end)(erlang:get({This, damageFloaters})),
        case (Damage > 0) of
            true ->
            (fun(Target_N88369) -> (erlang:get({Target_N88369, '$class'})):damage(Target_N88369, Damage) end)((erlang:get({This, '$class'})):getHealthInterface(This));
            false -> ok
        end;
damage(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':damage(This, Argument1, Argument2).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
        0;
getDamage(This, Argument1) ->
    'AdvancedRTSGameLayer':getDamage(This, Argument1).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        (fun(Target_N88575) -> (erlang:get({Target_N88575, '$class'})):putF(Target_N88575, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setDestroyed") end)(erlang:get({This, logUtil})),
        'AdvancedRTSGameLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N88672) -> (erlang:get({Target_N88672, '$class'})):removeListener(Target_N88672, (erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) end)('WaypointEventHandlerFactory':getInstance(array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This)))),
            (fun(Target_N88736) -> (erlang:get({Target_N88736, '$class'})):removeListener(Target_N88736, This) end)('TrackingEventHandler':getInstance()),
            (fun(Target_N88770) -> (erlang:get({Target_N88770, '$class'})):removeListener(Target_N88770, This) end)('BuildingEventHandler':getInstance()),
            case (not (fun(Target_N88808) -> (erlang:get({Target_N88808, '$class'})):isAlive(Target_N88808) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                true ->
                Damage = (fun(Target_N88851) -> (erlang:get({Target_N88851, '$class'})):getMaxHealth(Target_N88851) end)((erlang:get({This, '$class'})):getHealthInterface(This)),
                case (Damage > 10) of
                    true ->
                    (fun(Target_N88910) -> (erlang:get({Target_N88910, '$class'})):add(Target_N88910, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                    case (Damage < 100) of
                        true ->
                        (fun(Target_N89192) -> (erlang:get({Target_N89192, '$class'})):onSmallShakeEvent(Target_N89192) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89215) -> (erlang:get({Target_N89215, '$class'})):vibrate(Target_N89215, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 1000) of
                        true ->
                        (fun(Target_N89107) -> (erlang:get({Target_N89107, '$class'})):onMediumShakeEvent(Target_N89107) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89130) -> (erlang:get({Target_N89130, '$class'})):vibrate(Target_N89130, (erlang:get({This, duration}) * 2), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 3000) of
                        true ->
                        (fun(Target_N89022) -> (erlang:get({Target_N89022, '$class'})):onLargeShakeEvent(Target_N89022) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89045) -> (erlang:get({Target_N89045, '$class'})):vibrate(Target_N89045, (erlang:get({This, duration}) * 4), 0, 0) end)(erlang:get({This, vibration}));
                        false -> ok
                    end
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'AdvancedRTSGameLayer':setDestroyed(This, Argument1).

getLoad(This) ->
        erlang:get({This, resourceLoad}).

% throws Exception
clearResourceAnimation(This) ->
        erlang:put({This, resourceAnimation}, (fun(Target_N89405) -> (erlang:get({Target_N89405, '$class'})):getInstance(Target_N89405, 0) end)('NullIndexedAnimationFactory':getFactoryInstance())).

% throws Exception
setLoad(This, Resource) when is_integer(Resource) ->
        case (Resource > 0) of
            true ->
            erlang:put({This, resourceAnimation}, erlang:get({This, initResourceAnimation}));
            false ->
            (erlang:get({This, '$class'})):clearResourceAnimation(This)
        end,
        erlang:put({This, resourceLoad}, Resource);
setLoad(This, Argument1) ->
    'AdvancedRTSGameLayer':setLoad(This, Argument1).

addLoad(This, Resource) when is_integer(Resource) ->
        erlang:put({This, resourceLoad}, (erlang:get({This, resourceLoad}) + Resource));
addLoad(This, Argument1) ->
    'AdvancedRTSGameLayer':addLoad(This, Argument1).

% throws Exception
handleCost(This, OwnerLayer) ->
        case ((erlang:get({This, '$class'})):getLoad(This) > 0) of
            true ->
            (fun(Target_N89819) -> (erlang:get({Target_N89819, '$class'})):setValue(Target_N89819, (erlang:get({This, '$class'})):getLoad(This)) end)(erlang:get({This, 'CAPITAL_EVENT'})),
            (fun(Target_N89860) -> (erlang:get({Target_N89860, '$class'})):fireEvent(Target_N89860, erlang:get({This, 'CAPITAL_EVENT'})) end)('CapitalEventHandlerFactory':getInstance(array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)))),
            (erlang:get({This, '$class'})):setLoad(This, 0);
            false -> ok
        end.

createHudPaintable(This) ->
        RtsLayerHudPaintable = 'RTSLayerHudPaintable':getInstance(),
        (erlang:get({RtsLayerHudPaintable, '$class'})):setBasicColorP(RtsLayerHudPaintable, (fun(Target_N90088) -> (erlang:get({Target_N90088, '$class'})):getForegroundBasicColor(Target_N90088) end)(erlang:get({This, allBinaryGameLayerManagerP}))),
        (erlang:get({RtsLayerHudPaintable, '$class'})):setRtsLayer(RtsLayerHudPaintable, This),
        RtsLayerHudPaintable.

getHudPaintable(This) ->
        RtsLayerHudPaintable = 'RTSLayerHudPaintable':getInstance(),
        RtsLayerHudPaintable.

getType(This) ->
        1.

getStaticType() ->
        1.

getUnitWaypointBehavior(This) ->
        (erlang:get({This, '$class'})):getWaypointBehavior(This).

getTrackingEvent(This) ->
        erlang:get({This, trackingEvent}).

getCaptionAnimationHelper(This) ->
        erlang:get({This, captionAnimationHelper}).

isSelfUpgradeable(This) ->
        false.

getMaxResourceLoad(This) ->
        erlang:get({This, maxResourceLoad}).

getPartialpositionlist() ->
        erlang:get(allbinary_java:static_key('UnitLayer', partialPositionList)).

