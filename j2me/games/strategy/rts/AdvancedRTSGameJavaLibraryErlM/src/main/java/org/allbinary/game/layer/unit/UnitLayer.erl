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
% import javax.microedition.lcdui.MidpCanvas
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
% import org.allbinary.game.identification.GameGroup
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
% import org.allbinary.graphics.GameRectangle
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
    erlang:put({This, resourceAnimation}, (fun(Target_N69776) -> (erlang:get({Target_N69776, '$class'})):getInstance(Target_N69776, 0) end)('NullIndexedAnimationFactory':getFactoryInstance())),
    allbinary_java:init_field(This, initPathAnimation, undefined),
    erlang:put({This, pathAnimation}, (fun(Target_N69880) -> (erlang:get({Target_N69880, '$class'})):getInstance(Target_N69880, 0) end)('NullAnimationFactory':getFactoryInstance())),
    erlang:put({This, captionAnimationHelper}, 'CaptionAnimationHelper':new((fun(Target_N69958) -> (erlang:get({Target_N69958, '$class'})):getInstance(Target_N69958, 0) end)((fun(Target_N69965) -> (erlang:get({Target_N69965, '$class'})):get(Target_N69965, erlang:get({'LayerCaptionResources':getInstance(), 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), (-23), (-25), 6, 0)),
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
        case (fun(Target_N70738) -> (erlang:get({Target_N70738, '$class'})):isFeature(Target_N70738, erlang:get({'GameFeatureFactory':getInstance(), 'DAMAGE_FLOATERS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({This, damageFloaters}, 'PtsDamageFloaters':new(This)),
            erlang:put({This, damageFloatersPaintableInterface}, erlang:get({This, damageFloaters}));
            false ->
            erlang:put({This, damageFloatersPaintableInterface}, 'NullPaintable':getInstance()),
            erlang:put({This, damageFloaters}, 'DamageFloaters':new())
        end,
        case (fun(Target_N70944) -> (erlang:get({Target_N70944, '$class'})):isFeature(Target_N70944, erlang:get({'GameFeatureFactory':getInstance(), 'HEALTH_BARS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({This, healthBar}, 'HealthBar':new(This, (erlang:get({This, '$class'})):getHealthInterface(This), 'HealthBarTwodAnimation':new(This, erlang:get({'BasicHudFactory':getInstance(), 'BOTTOMLEFT'})), (-1)));
            false ->
            erlang:put({This, healthBar}, 'NullPaintable':getInstance())
        end,
        erlang:put({This, decalAnimation}, (erlang:get({DecalAnimationInterfaceFactoryInterface, '$class'})):getInstance(DecalAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, initResourceAnimation}, (erlang:get({ResourceAnimationInterfaceFactoryInterface, '$class'})):getInstance(ResourceAnimationInterfaceFactoryInterface, 0)),
        (fun(Target_N71275) -> (erlang:get({Target_N71275, '$class'})):setFrameByDirection(Target_N71275, Direction) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N71309) -> (erlang:get({Target_N71309, '$class'})):setFrameByDirection(Target_N71309, Direction) end)(erlang:get({This, decalAnimation})),
        erlang:put({This, rotationAnimationInterfaceP}, erlang:get({This, indexedButShouldBeRotationAnimationInterface})),
        (fun(Target_N71386) -> (erlang:get({Target_N71386, '$class'})):setFrameByDirection(Target_N71386, Direction) end)(erlang:get({This, rotationAnimationInterfaceP})),
        (erlang:get({This, '$class'})):setMaxLevel(This, 12),
        erlang:put({This, vehicleProperties}, VehicleProperties),
        erlang:put({This, trackingEvent}, 'TrackingEvent':new(This)),
        erlang:put({This, initPathAnimation}, 'PathAnimation':new(This, 'LinePathRelativeAnimation':getInstance())).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'AdvancedRTSGameLayer':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        (fun(Target_N72223) -> (erlang:get({Target_N72223, '$class'})):setAllBinaryGameLayerManager(Target_N72223, AllBinaryGameLayerManager) end)(erlang:get({This, initPathAnimation})).

% throws Exception
updateWaypointBehavior(This, GeographicMapInterface) ->
        Hashtable = (fun(Target_N72350) -> (erlang:get({Target_N72350, '$class'})):createHashtable(Target_N72350) end)('StdUtil':getInstance()),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({erlang:get({This, groupCommonFactory}), 'ID'}), (erlang:get({This, '$class'})):getGroupInterface(This)),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('Layer', 'ID')), This),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')), erlang:get({This, allBinaryGameLayerManagerP})),
        (erlang:get({This, '$class'})):setWaypointBehavior(This, 'UnitWaypointBehavior2':new(This, (fun(Target_N72588) -> (erlang:get({Target_N72588, '$class'})):getNextInstance(Target_N72588, Hashtable, erlang:get({This, x}), erlang:get({This, y}), erlang:get({This, z})) end)(erlang:get({This, waypointLayerInterfaceFactoryInterface})))),
        Features = 'Features':getInstance(),
        Waypoint = case 'J2MEUtil':isHTML() of true -> 'MultipassNoCacheWaypoint':new(This, 'AttackSound':getInstance()); false -> 'NoCacheWaypoint':new(This, 'AttackSound':getInstance()) end,
        (fun(Target_N72840) -> (erlang:get({Target_N72840, '$class'})):setWaypoint(Target_N72840, Waypoint) end)((erlang:get({This, '$class'})):getWaypointBehavior(This)),
        'AdvancedRTSGameLayer':updateWaypointBehavior(This, GeographicMapInterface),
        (erlang:get({This, '$class'})):initRangeHack(This).

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        'AdvancedRTSGameLayer':construct(This, RtsPlayerLayerInterface),
        (fun(Target_N73015) -> (erlang:get({Target_N73015, '$class'})):addListenerInterface(Target_N73015, This) end)('TrackingEventHandler':getInstance()),
        (fun(Target_N73049) -> (erlang:get({Target_N73049, '$class'})):addListenerInterface(Target_N73049, (erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) end)('WaypointEventHandlerFactory':getInstance(array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This)))),
        (fun(Target_N73113) -> (erlang:get({Target_N73113, '$class'})):addListenerInterface(Target_N73113, This) end)('BuildingEventHandler':getInstance()),
        (fun(Target_N73147) -> (erlang:get({Target_N73147, '$class'})):setCurrentPathGeographicMapCellPosition(Target_N73147, (erlang:get({This, '$class'})):getCurrentGeographicMapCellPosition(This)) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
        (erlang:get({This, '$class'})):updateSensorGeographicMapCellPositionList(This),
        (fun(Target_N73199) -> (erlang:get({Target_N73199, '$class'})):setLastPathGeographicMapCellPosition(Target_N73199, (fun(Target_N73219) -> (erlang:get({Target_N73219, '$class'})):getCurrentPathGeographicMapCellPosition(Target_N73219) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

% throws Exception
updateSensorGeographicMapCellPositionList(This) ->
        case (fun(Target_N73357) -> (erlang:get({Target_N73357, '$class'})):shouldProcess(Target_N73357) end)('VisibleCellPositionsSingleton':getInstance()) of
            true ->
            CurrentGeographicMapCellPosition = (erlang:get({This, '$class'})):getCurrentGeographicMapCellPosition(This),
            (fun(Target_N73438) -> (erlang:get({Target_N73438, '$class'})):clear(Target_N73438) end)(erlang:get({This, sensorGeographicMapCellPositionList})),
            (fun(Target_N73465) -> (erlang:get({Target_N73465, '$class'})):add(Target_N73465, CurrentGeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList})),
            SensorRange = (erlang:get({This, weaponRange}) * erlang:get(allbinary_java:static_key('UnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
            GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
            TotalCells = allbinary_java:divide((allbinary_java:divide(SensorRange, (erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer))), 2),
            GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
            Column = (erlang:get({CurrentGeographicMapCellPosition, '$class'})):getColumn(CurrentGeographicMapCellPosition),
            Row = (erlang:get({CurrentGeographicMapCellPosition, '$class'})):getRow(CurrentGeographicMapCellPosition),
            erlang:put({local, ?MODULE, 'N73346', lastColumn}, (Column + TotalCells)),
            erlang:put({local, ?MODULE, 'N73346', lastRow}, (Row + TotalCells)),
            case (erlang:get({local, ?MODULE, 'N73346', lastColumn}) > (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer)) of
                true ->
                erlang:put({local, ?MODULE, 'N73346', lastColumn}, (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer));
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N73346', lastRow}) > (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer)) of
                true ->
                erlang:put({local, ?MODULE, 'N73346', lastRow}, (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N73346', firstColumn}, (Column - TotalCells)),
            erlang:put({local, ?MODULE, 'N73346', firstRow}, (Row - TotalCells)),
            case (erlang:get({local, ?MODULE, 'N73346', firstColumn}) < 0) of
                true ->
                erlang:put({local, ?MODULE, 'N73346', firstColumn}, 0);
                false -> ok
            end,
            case (erlang:get({local, ?MODULE, 'N73346', firstRow}) < 0) of
                true ->
                erlang:put({local, ?MODULE, 'N73346', firstRow}, 0);
                false -> ok
            end,
            lists:foreach(fun(Index) ->
                lists:foreach(fun(Index2) ->
                    GeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Index, Index2),
                    case (not (fun(Target_N74449) -> (erlang:get({Target_N74449, '$class'})):contains(Target_N74449, GeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList}))) of
                        true ->
                        (fun(Target_N74488) -> (erlang:get({Target_N74488, '$class'})):add(Target_N74488, GeographicMapCellPosition) end)(erlang:get({This, sensorGeographicMapCellPositionList}));
                        false -> ok
                    end
                end, lists:seq((erlang:get({local, ?MODULE, 'N73346', lastRow}) - 1), erlang:get({local, ?MODULE, 'N73346', firstRow}), -1))
            end, lists:seq((erlang:get({local, ?MODULE, 'N73346', lastColumn}) - 1), erlang:get({local, ?MODULE, 'N73346', firstColumn}), -1));
            false -> ok
        end.

getSensorGeographicMapCellPositionList(This) ->
        erlang:get({This, sensorGeographicMapCellPositionList}).

select(This) ->
        erlang:put({This, pathAnimation}, erlang:get({This, initPathAnimation})),
        'AdvancedRTSGameLayer':select(This).

deselect(This) ->
        erlang:put({This, pathAnimation}, (fun(Target_N74868) -> (erlang:get({Target_N74868, '$class'})):getInstance(Target_N74868, 0) end)('NullAnimationFactory':getFactoryInstance())),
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
        (fun(Target_N75247) -> (erlang:get({Target_N75247, '$class'})):setClosestGeographicMapCellHistory(Target_N75247, This, PathsList) end)(erlang:get({This, rtsLogHelper})),
        erlang:put({local, ?MODULE, 'N75236', closestIndex}, (-1)),
        erlang:put({local, ?MODULE, 'N75236', shortestDistance}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N75236', currentDistance}, 'Integer':'MAX_VALUE'()),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N75236', geographicMapCellPositionBasicArrayList}, (erlang:get({PathsList, '$class'})):get(PathsList, Index)),
            erlang:put({local, ?MODULE, 'N75236', geographicMapCellPosition}, (fun(Target_N75493) -> (erlang:get({Target_N75493, '$class'})):get(Target_N75493, ((fun(Target_N75514) -> (erlang:get({Target_N75514, '$class'})):size(Target_N75514) end)(erlang:get({local, ?MODULE, 'N75236', geographicMapCellPositionBasicArrayList})) - 1)) end)(erlang:get({local, ?MODULE, 'N75236', geographicMapCellPositionBasicArrayList}))),
            erlang:put({local, ?MODULE, 'N75236', currentDistance}, (fun(Target_N75577) -> (erlang:get({Target_N75577, '$class'})):getDistanceAt(Target_N75577, This, (fun(Target_N75600) -> (erlang:get({Target_N75600, '$class'})):getMidPoint(Target_N75600) end)(erlang:get({local, ?MODULE, 'N75236', geographicMapCellPosition}))) end)(erlang:get({This, layerDistanceUtil}))),
            case (erlang:get({local, ?MODULE, 'N75236', currentDistance}) < erlang:get({local, ?MODULE, 'N75236', shortestDistance})) of
                true ->
                erlang:put({local, ?MODULE, 'N75236', shortestDistance}, erlang:get({local, ?MODULE, 'N75236', currentDistance})),
                erlang:put({local, ?MODULE, 'N75236', closestIndex}, Index);
                false -> ok
            end
        end, lists:seq(((erlang:get({PathsList, '$class'})):size(PathsList) - 1), 0, -1)),
        case (erlang:get({local, ?MODULE, 'N75236', closestIndex}) >= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N75236', geographicMapCellPositionBasicArrayList}, (erlang:get({PathsList, '$class'})):get(PathsList, erlang:get({local, ?MODULE, 'N75236', closestIndex}))),
            erlang:put({local, ?MODULE, 'N75236', geographicMapCellPosition}, (fun(Target_N75904) -> (erlang:get({Target_N75904, '$class'})):get(Target_N75904, 0) end)(erlang:get({local, ?MODULE, 'N75236', geographicMapCellPositionBasicArrayList}))),
            (erlang:get({This, '$class'})):teleportTo(This, erlang:get({local, ?MODULE, 'N75236', geographicMapCellPosition}));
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
                (fun(Target_N76317) -> (erlang:get({Target_N76317, '$class'})):add(Target_N76317, LayerInterface) end)((fun(Target_N76324) -> (erlang:get({Target_N76324, '$class'})):getPossibleTargetList(Target_N76324) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))),
                (erlang:get({LayerInterface, '$class'})):onMovementFound(LayerInterface, (erlang:get({This, '$class'})):getTrackingEvent(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76416) -> (erlang:get({Target_N76416, '$class'})):put(Target_N76416, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onMovement", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
onMovementFound(This, TrackingEvent) ->
        LayerInterface = (erlang:get({TrackingEvent, '$class'})):getLayerInterface(TrackingEvent),
        case (array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface)) =/= array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This))) of
            true ->
            (fun(Target_N76679) -> (erlang:get({Target_N76679, '$class'})):add(Target_N76679, LayerInterface) end)((fun(Target_N76686) -> (erlang:get({Target_N76686, '$class'})):getPossibleTargetList(Target_N76686) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)));
            false -> ok
        end.

initRangeHack(This) ->
        BasicWeaponPart = array:get(0, (erlang:get({This, '$class'})):getPartInterfaceArray(This)),
        WeaponProperties = (erlang:get({BasicWeaponPart, '$class'})):getWeaponProperties(BasicWeaponPart),
        erlang:put({This, weaponRange}, (erlang:get({WeaponProperties, '$class'})):getRange(WeaponProperties)),
        erlang:put({This, initRangeAnimation}, 'AdjustedCircleAnimation':createW(erlang:get({This, weaponRange}), erlang:get({This, weaponRange}), (erlang:get({This, '$class'})):getWidth(This), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'}))),
        SensorRange = (erlang:get({This, weaponRange}) * erlang:get(allbinary_java:static_key('UnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
        erlang:put({This, initSensorRangeAnimation}, 'AdjustedCircleAnimation':createW(SensorRange, SensorRange, (erlang:get({This, '$class'})):getWidth(This), erlang:get({erlang:get({This, basicColorFactory}), 'RED'}))),
        (fun(Target_N77233) -> (erlang:get({Target_N77233, '$class'})):initRange(Target_N77233, erlang:get({This, weaponRange})) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
        erlang:put({erlang:get({This, fireTimeHelper}), delay}, (trunc((erlang:get({WeaponProperties, '$class'})):getReloadTime(WeaponProperties)))).

% throws Exception
processBuiltTick(This, AllBinaryLayerManager) ->
        case (not (fun(Target_N77355) -> (erlang:get({Target_N77355, '$class'})):isAlive(Target_N77355) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
            true ->
            case (erlang:get({This, '$class'})):isReadyForExplosion(This) of
                true ->
                CurrentFrame = (fun(Target_N77635) -> (erlang:get({Target_N77635, '$class'})):getFrame(Target_N77635) end)(erlang:get({This, destroyAnimationInterface})),
                Size = ((fun(Target_N77688) -> (erlang:get({Target_N77688, '$class'})):getSize(Target_N77688) end)(erlang:get({This, destroyAnimationInterface})) - 1),
                case (CurrentFrame =:= Size) of
                    true ->
                    case (not (fun(Target_N77802) -> (erlang:get({Target_N77802, '$class'})):isAlive(Target_N77802) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                        true ->
                        (erlang:get({This, '$class'})):setDestroyed(This, true);
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N77760) -> (erlang:get({Target_N77760, '$class'})):nextFrame(Target_N77760) end)(erlang:get({This, destroyAnimationInterface}))
                end;
                false ->
                (erlang:get({This, '$class'})):setAnimationInterface(This, erlang:get({This, destroyAnimationInterface})),
                (fun(Target_N77468) -> (erlang:get({Target_N77468, '$class'})):add(Target_N77468, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                (fun(Target_N77519) -> (erlang:get({Target_N77519, '$class'})):onSmallShakeEvent(Target_N77519) end)(erlang:get({This, shakeListener})),
                (fun(Target_N77542) -> (erlang:get({Target_N77542, '$class'})):vibrate(Target_N77542, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration})),
                (erlang:get({This, '$class'})):setReadyForExplosion(This, true)
            end;
            false ->
            'AdvancedRTSGameLayer':processBuiltTick(This, AllBinaryLayerManager)
        end,
        (fun(Target_N77872) -> (erlang:get({Target_N77872, '$class'})):tick(Target_N77872) end)(erlang:get({This, captionAnimationHelper})),
        (fun(Target_N77895) -> (erlang:get({Target_N77895, '$class'})):processTick(Target_N77895, AllBinaryLayerManager) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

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
        case (fun(Target_N78632) -> (erlang:get({Target_N78632, '$class'})):isTimeTNT(Target_N78632) end)(erlang:get({This, fireTimeHelper})) of
            true ->
            (erlang:get({This, '$class'})):fireAll(This, LayerManager);
            false ->
            (erlang:get({This, '$class'})):reload(This)
        end.

% throws Exception
left(This) ->
        (fun(Target_N78816) -> (erlang:get({Target_N78816, '$class'})):previousRotation(Target_N78816) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N78839) -> (erlang:get({Target_N78839, '$class'})):previousRotation(Target_N78839) end)(erlang:get({This, decalAnimation})),
        (fun(Target_N78862) -> (erlang:get({Target_N78862, '$class'})):previousRotation(Target_N78862) end)(erlang:get({This, rotationAnimationInterfaceP})).

% throws Exception
right(This) ->
        (fun(Target_N78932) -> (erlang:get({Target_N78932, '$class'})):nextRotation(Target_N78932) end)(erlang:get({This, initResourceAnimation})),
        (fun(Target_N78959) -> (erlang:get({Target_N78959, '$class'})):nextRotation(Target_N78959) end)(erlang:get({This, decalAnimation})),
        (fun(Target_N78982) -> (erlang:get({Target_N78982, '$class'})):nextRotation(Target_N78982) end)(erlang:get({This, rotationAnimationInterfaceP})).

down(This) ->
        VelocityProperties = (fun(Target_N79067) -> (erlang:get({Target_N79067, '$class'})):getVelocityProperties(Target_N79067) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        case (not (erlang:get({VelocityProperties, '$class'})):isOverXYMaxForwardVelocity(VelocityProperties)) of
            true ->
            (erlang:get({This, '$class'})):accelerate(This, erlang:get({This, decelerationBasicDecimal}));
            false -> ok
        end.

up(This) ->
        VelocityProperties = (fun(Target_N79217) -> (erlang:get({Target_N79217, '$class'})):getVelocityProperties(Target_N79217) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        case (not (erlang:get({VelocityProperties, '$class'})):isOverXYMaxForwardVelocity(VelocityProperties)) of
            true ->
            (erlang:get({This, '$class'})):accelerate(This, erlang:get({This, accelerationBasicDecimal}));
            false -> ok
        end.

initInputProcessors(This) ->
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), 'SpecialRightGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), 'SpecialLeftGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), 'SpecialFireGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')), array:get(erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')), erlang:get({This, inputProcessorArray})), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), 'SpecialDownGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        erlang:put({This, inputProcessorArray}, array:set(erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), 'SpecialUpGameInputProcessor':new(This), erlang:get({This, inputProcessorArray}))),
        'AdvancedRTSGameLayer':initInputProcessors(This).

% throws Exception
processInput(This, LayerManager) ->
        List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            AnyType = (erlang:get({List, '$class'})):get(List, Index),
            Key = 'GameKeyEventUtil':getKey(AnyType),
            (fun(Target_N79978) -> (erlang:get({Target_N79978, '$class'})):processEvent(Target_N79978, LayerManager, erlang:get(allbinary_java:static_key('GameKeyEvent', 'NONE'))) end)(array:get(Key, erlang:get({This, inputProcessorArray})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({List, '$class'})):clear(List),
        (erlang:get({This, '$class'})):groundFriction(This),
        (erlang:get({This, '$class'})):move(This).

accelerate(This, Accelerate) ->
        (fun(Target_N80223) -> (erlang:get({Target_N80223, '$class'})):addVelocityi(Target_N80223, (erlang:get({Accelerate, '$class'})):getUnscaled(Accelerate), trunc((fun(Target_N80270) -> (erlang:get({Target_N80270, '$class'})):getAngle(Target_N80270) end)((fun(Target_N80277) -> (erlang:get({Target_N80277, '$class'})):getAngleInfoP(Target_N80277) end)(erlang:get({This, rotationAnimationInterfaceP})))), 90) end)((fun(Target_N80230) -> (erlang:get({Target_N80230, '$class'})):getVelocityProperties(Target_N80230) end)((erlang:get({This, '$class'})):getVehicleProperties(This))).

% throws Exception
fireAll(This, LayerManager) ->
        AngleInfo = (fun(Target_N80379) -> (erlang:get({Target_N80379, '$class'})):getAngleInfoP(Target_N80379) end)(erlang:get({This, rotationAnimationInterfaceP})),
        Angle = trunc((((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) + erlang:get({This, slightAngle})))),
        (fun(Target_N80491) -> (erlang:get({Target_N80491, '$class'})):put(Target_N80491, (fun(Target_N80511) -> (erlang:get({Target_N80511, '$class'})):getAt(Target_N80511, 1) end)('SmallIntegerSingletonFactory':getInstance()), (fun(Target_N80542) -> (erlang:get({Target_N80542, '$class'})):getAt(Target_N80542, trunc((fun(Target_N80570) -> (erlang:get({Target_N80570, '$class'})):getValue(Target_N80570) end)((fun(Target_N80577) -> (erlang:get({Target_N80577, '$class'})):getAt(Target_N80577, Angle) end)('AngleFactory':getInstance())))) end)('SmallIntegerSingletonFactory':getInstance())) end)(erlang:get({This, hashtable})),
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
        VehicleFrictionProperties = (fun(Target_N80976) -> (erlang:get({Target_N80976, '$class'})):getVehicleFrictionProperties(Target_N80976) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        (fun(Target_N81014) -> (erlang:get({Target_N81014, '$class'})):friction(Target_N81014, (fun(Target_N81042) -> (erlang:get({Target_N81042, '$class'})):getVelocityProperties(Target_N81042) end)((erlang:get({This, '$class'})):getVehicleProperties(This)), (erlang:get({VehicleFrictionProperties, '$class'})):getTireFrictionNominator(VehicleFrictionProperties)) end)((fun(Target_N81021) -> (erlang:get({Target_N81021, '$class'})):getVehicleFrictionProperties(Target_N81021) end)((erlang:get({This, '$class'})):getVehicleProperties(This))).

% throws Exception
trackTo(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        Point = (erlang:get({NextUnvisitedPathGeographicMapCellPosition, '$class'})):getMidPoint(NextUnvisitedPathGeographicMapCellPosition),
        Dx = ((((erlang:get({This, '$class'})):getXP(This) + (erlang:get({This, '$class'})):getHalfWidth(This))) - (erlang:get({Point, '$class'})):getX(Point)),
        Dy = ((((erlang:get({This, '$class'})):getYP(This) + (erlang:get({This, '$class'})):getHalfHeight(This))) - (erlang:get({Point, '$class'})):getY(Point)),
        (fun(Target_N81429) -> (erlang:get({Target_N81429, '$class'})):trackTo(Target_N81429, This, NextUnvisitedPathGeographicMapCellPosition, Dx, Dy, Reason) end)(erlang:get({This, rtsLogHelper})),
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
        erlang:put({local, ?MODULE, 'N81761', targetAngle}, TargetAngle),
        try
        WaypointBehaviorBase = erlang:get({This, waypointBehaviorBase}),
        NextUnvisitedPathGeographicMapCellPosition = (erlang:get({WaypointBehaviorBase, '$class'})):getNextUnvisitedPathGeographicMapCellPosition(WaypointBehaviorBase),
        erlang:put({local, ?MODULE, 'N81761', evading}, false),
        case ((fun(Target_N81914) -> (erlang:get({Target_N81914, '$class'})):getSensorAction(Target_N81914) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) =:= erlang:get({'SensorActionFactory':getInstance(), 'EVADE'})) of
            true ->
            (fun(Target_N81966) -> (erlang:get({Target_N81966, '$class'})):evade(Target_N81966, This) end)(erlang:get({This, rtsLogHelper})),
            erlang:put({local, ?MODULE, 'N81761', evading}, true),
            erlang:put({local, ?MODULE, 'N81761', targetAngle}, (erlang:get({local, ?MODULE, 'N81761', targetAngle}) + 180));
            false -> ok
        end,
        AngleInfo = (fun(Target_N82059) -> (erlang:get({Target_N82059, '$class'})):getAngleInfoP(Target_N82059) end)(erlang:get({This, rotationAnimationInterfaceP})),
        Angle = (fun(Target_N82116) -> (erlang:get({Target_N82116, '$class'})):adjustAngleToFrameAngle(Target_N82116, ((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) - 270)) end)('FrameUtil':getInstance()),
        (fun(Target_N82183) -> (erlang:get({Target_N82183, '$class'})):turnTo(Target_N82183, This, Dx, Dy, AngleInfo, Angle, erlang:get({This, movementAngle}), erlang:get({local, ?MODULE, 'N81761', evading}), erlang:get({local, ?MODULE, 'N81761', targetAngle})) end)(erlang:get({This, rtsLogHelper})),
        GameKeyEventFactory = 'GameKeyEventFactory':getInstance(),
        case ((Dx =:= 0) andalso (Dy =:= 0)) of
            true ->
            (fun(Target_N83769) -> (erlang:get({Target_N83769, '$class'})):doneMoving(Target_N83769, This) end)(erlang:get({This, rtsLogHelper})),
            throw({'$return', true});
            false ->
            case ((trunc((fun(Target_N82377) -> (erlang:get({Target_N82377, '$class'})):getValue(Target_N82377) end)(erlang:get({This, movementAngle})))) =:= Angle) of
            true ->
            case ((Dx > 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'LEFT'}))) of
                true ->
                (fun(Target_N83129) -> (erlang:get({Target_N83129, '$class'})):movingLeft(Target_N83129, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dx < 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'RIGHT'}))) of
                true ->
                (fun(Target_N83234) -> (erlang:get({Target_N83234, '$class'})):movingRight(Target_N83234, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dy > 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'UP'}))) of
                true ->
                (fun(Target_N83339) -> (erlang:get({Target_N83339, '$class'})):movingUp(Target_N83339, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            case ((Dy < 0) andalso (erlang:get({This, movementAngle}) =:= erlang:get({erlang:get({This, angleFactory}), 'DOWN'}))) of
                true ->
                (fun(Target_N83444) -> (erlang:get({Target_N83444, '$class'})):movingDown(Target_N83444, This) end)(erlang:get({This, rtsLogHelper})),
                throw({'$return', false});
                false -> ok
            end,
            (fun(Target_N83484) -> (erlang:get({Target_N83484, '$class'})):currentMoveEnded(Target_N83484, This) end)(erlang:get({This, rtsLogHelper})),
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
                DeltaAngle2 = ((fun(Target_N82768) -> (erlang:get({Target_N82768, '$class'})):getValue(Target_N82768) end)(erlang:get({This, movementAngle})) - Angle),
                case (DeltaAngle2 > 0) of
                    true ->
                    (fun(Target_N82937) -> (erlang:get({Target_N82937, '$class'})):rotateRight(Target_N82937, This) end)(erlang:get({This, rtsLogHelper})),
                    (fun(Target_N82966) -> (erlang:get({Target_N82966, '$class'})):add(Target_N82966, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This));
                    false ->
                    (fun(Target_N82836) -> (erlang:get({Target_N82836, '$class'})):rotateLeft(Target_N82836, This) end)(erlang:get({This, rtsLogHelper})),
                    (fun(Target_N82865) -> (erlang:get({Target_N82865, '$class'})):add(Target_N82865, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This))
                end,
                throw({'$return', true});
                false ->
                (fun(Target_N82456) -> (erlang:get({Target_N82456, '$class'})):noRotation(Target_N82456, This) end)(erlang:get({This, rtsLogHelper}))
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
        (fun(Target_N84182) -> (erlang:get({Target_N84182, '$class'})):handle(Target_N84182, This, erlang:get({This, movementAngle})) end)(erlang:get({This, rtsLogHelper}));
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
        (fun(Target_N84566) -> (erlang:get({Target_N84566, '$class'})):handle(Target_N84566, This, erlang:get({This, movementAngle})) end)(erlang:get({This, rtsLogHelper}));
handleDeltalY(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':handleDeltalY(This, Argument1, Argument2).

% throws Exception
trackToDXYTargetAngle(This, Dx, Dy, TargetAngle) when is_integer(Dx), is_integer(Dy), is_integer(TargetAngle) ->
        List = (fun(Target_N84689) -> (erlang:get({Target_N84689, '$class'})):getSteeringVisitorList(Target_N84689) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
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
        case (fun(Target_N85328) -> (erlang:get({Target_N85328, '$class'})):needToMove(Target_N85328) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) of
            true ->
            (fun(Target_N85590) -> (erlang:get({Target_N85590, '$class'})):steeringUp(Target_N85590, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            case (erlang:get({This, showMoreCaptionStates}) andalso (not (fun(Target_N85638) -> (erlang:get({Target_N85638, '$class'})):isShowing(Target_N85638) end)(erlang:get({This, captionAnimationHelper})))) of
                true ->
                (fun(Target_N85667) -> (erlang:get({Target_N85667, '$class'})):update(Target_N85667, erlang:get(allbinary_java:static_key('UnitLayer', 'MOVE')), erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'})) end)(erlang:get({This, captionAnimationHelper}));
                false -> ok
            end,
            (fun(Target_N85731) -> (erlang:get({Target_N85731, '$class'})):add(Target_N85731, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This));
            false ->
            (fun(Target_N85355) -> (erlang:get({Target_N85355, '$class'})):update(Target_N85355, erlang:get({'CommonPhoneStrings':getInstance(), 'FIRE'}), erlang:get({erlang:get({This, basicColorFactory}), 'RED'})) end)(erlang:get({This, captionAnimationHelper})),
            (fun(Target_N85424) -> (erlang:get({Target_N85424, '$class'})):steeringFireOrStop(Target_N85424, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            (erlang:get({This, '$class'})):allStop(This),
            (fun(Target_N85476) -> (erlang:get({Target_N85476, '$class'})):add(Target_N85476, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
            (fun(Target_N85541) -> (erlang:get({Target_N85541, '$class'})):fireEvent(Target_N85541, (erlang:get({This, '$class'})):getTrackingEvent(This)) end)('TrackingEventHandler':getInstance())
        end.

move(This) ->
        try
            VelocityProperties = (fun(Target_N85862) -> (erlang:get({Target_N85862, '$class'})):getVelocityProperties(Target_N85862) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
            VelocityXScaled = trunc((fun(Target_N85918) -> (erlang:get({Target_N85918, '$class'})):getScaled(Target_N85918) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))),
            VelocityYScaled = trunc((fun(Target_N85980) -> (erlang:get({Target_N85980, '$class'})):getScaled(Target_N85980) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties))),
            (fun(Target_N86024) -> (erlang:get({Target_N86024, '$class'})):move(Target_N86024) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
            case ((VelocityXScaled =/= 0) orelse (VelocityYScaled =/= 0)) of
                true ->
                (fun(Target_N86094) -> (erlang:get({Target_N86094, '$class'})):setMoving(Target_N86094, true) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
                GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
                GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
                (fun(Target_N86239) -> (erlang:get({Target_N86239, '$class'})):getAllDXY(Target_N86239, GeographicMapInterface, This, VelocityXScaled, VelocityYScaled, 'UnitLayer':getPartialpositionlist()) end)(erlang:get({This, layerPartialCellPositionsUtil})),
                CellPosition = (fun(Target_N86342) -> (erlang:get({Target_N86342, '$class'})):getCellPositionWithDrop(Target_N86342, 'UnitLayer':getPartialpositionlist()) end)('DropCellPositionHistory':getInstance()),
                case (CellPosition =:= erlang:get({erlang:get({This, cellPositionFactory}), 'NONE'})) of
                    true ->
                    TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
                    TiledLayerUtil = 'TiledLayerUtil':getInstance(),
                    erlang:put({local, ?MODULE, 'N85828', x}, (erlang:get({This, x}) + VelocityXScaled)),
                    erlang:put({local, ?MODULE, 'N85828', y}, (erlang:get({This, y}) + VelocityYScaled)),
                    erlang:put({local, ?MODULE, 'N85828', x}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapX(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N85828', x}), (erlang:get({This, '$class'})):getWidth(This))),
                    erlang:put({local, ?MODULE, 'N85828', y}, (erlang:get({TiledLayerUtil, '$class'})):keepOnMapY(TiledLayerUtil, TiledLayer, erlang:get({local, ?MODULE, 'N85828', y}), (erlang:get({This, '$class'})):getHeight(This))),
                    (erlang:get({This, '$class'})):setPosition(This, erlang:get({local, ?MODULE, 'N85828', x}), erlang:get({local, ?MODULE, 'N85828', y}), erlang:get({This, z}));
                    false ->
                    AllbinaryLayer = (fun(Target_N86472) -> (erlang:get({Target_N86472, '$class'})):getLayerInterface(Target_N86472, CellPosition) end)('DropCellPositionHistory':getInstance()),
                    (fun(Target_N86526) -> (erlang:get({Target_N86526, '$class'})):setMovingFromStopped(Target_N86526, false) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)),
                    (fun(Target_N86556) -> (erlang:get({Target_N86556, '$class'})):addBuildingChase(Target_N86556, AllbinaryLayer, CellPosition) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))
                end;
                false -> ok
            end,
            case (fun(Target_N86992) -> (erlang:get({Target_N86992, '$class'})):isMoving(Target_N86992) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) of
                true ->
                (fun(Target_N87056) -> (erlang:get({Target_N87056, '$class'})):fireEvent(Target_N87056, (erlang:get({This, '$class'})):getTrackingEvent(This)) end)('TrackingEventHandler':getInstance());
                false ->
                (fun(Target_N87019) -> (erlang:get({Target_N87019, '$class'})):setMovingFromStopped(Target_N87019, false) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This))
            end,
            case ((fun(Target_N87109) -> (erlang:get({Target_N87109, '$class'})):isMovingFromStopped(Target_N87109) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) andalso (erlang:get({This, '$class'})):isVisible(This)) of
                true ->
                (fun(Target_N87148) -> (erlang:get({Target_N87148, '$class'})):add(Target_N87148, erlang:get({This, moveSoundInterface})) end)('SecondaryPlayerQueueFactory':getInstance());
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N87205) -> (erlang:get({Target_N87205, '$class'})):put(Target_N87205, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "move", E) end)(erlang:get({This, logUtil}))
        end.

allStop(This) ->
        VelocityProperties = (fun(Target_N87338) -> (erlang:get({Target_N87338, '$class'})):getVelocityProperties(Target_N87338) end)((erlang:get({This, '$class'})):getVehicleProperties(This)),
        (fun(Target_N87376) -> (erlang:get({Target_N87376, '$class'})):setint(Target_N87376, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties)),
        (fun(Target_N87411) -> (erlang:get({Target_N87411, '$class'})):setint(Target_N87411, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityYBasicDecimalP(VelocityProperties)).

paint(This, Graphics) ->
        case (erlang:get({This, '$class'})):isVisible(This) of
            true ->
            'AdvancedRTSGameLayer':paint(This, Graphics),
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            (fun(Target_N87654) -> (erlang:get({Target_N87654, '$class'})):paintXY(Target_N87654, Graphics, ViewX, ViewY) end)(erlang:get({This, decalAnimation})),
            (fun(Target_N87704) -> (erlang:get({Target_N87704, '$class'})):paintXY(Target_N87704, Graphics, ViewX, ViewY) end)(erlang:get({This, rangeAnimation})),
            (fun(Target_N87754) -> (erlang:get({Target_N87754, '$class'})):paintXY(Target_N87754, Graphics, ViewX, ViewY) end)(erlang:get({This, sensorRangeAnimation})),
            (fun(Target_N87804) -> (erlang:get({Target_N87804, '$class'})):paint(Target_N87804, Graphics) end)(erlang:get({This, damageFloatersPaintableInterface})),
            (fun(Target_N87838) -> (erlang:get({Target_N87838, '$class'})):paint(Target_N87838, Graphics) end)(erlang:get({This, healthBar})),
            (fun(Target_N87872) -> (erlang:get({Target_N87872, '$class'})):paintXY(Target_N87872, Graphics, ViewX, ViewY) end)(erlang:get({This, captionAnimationHelper})),
            (fun(Target_N87922) -> (erlang:get({Target_N87922, '$class'})):paintXY(Target_N87922, Graphics, ViewX, ViewY) end)(erlang:get({This, pathAnimation})),
            (fun(Target_N87972) -> (erlang:get({Target_N87972, '$class'})):paintXY(Target_N87972, Graphics, ViewX, ViewY) end)(erlang:get({This, resourceAnimation}));
            false -> ok
        end.

% throws Exception
onBuildingEvent(This, Event) ->
        BuildingLayer = (erlang:get({Event, '$class'})):getRtsLayer(Event),
        (fun(Target_N88136) -> (erlang:get({Target_N88136, '$class'})):moveAwayFromBuilding(Target_N88136, BuildingLayer) end)((erlang:get({This, '$class'})):getUnitWaypointBehavior(This)).

getVehicleProperties(This) ->
        erlang:get({This, vehicleProperties}).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        'AdvancedRTSGameLayer':damage(This, Damage, DamageType),
        (fun(Target_N88320) -> (erlang:get({Target_N88320, '$class'})):add(Target_N88320, Damage) end)(erlang:get({This, damageFloaters})),
        case (Damage > 0) of
            true ->
            (fun(Target_N88383) -> (erlang:get({Target_N88383, '$class'})):damage(Target_N88383, Damage) end)((erlang:get({This, '$class'})):getHealthInterface(This));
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
        (fun(Target_N88589) -> (erlang:get({Target_N88589, '$class'})):putF(Target_N88589, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setDestroyed") end)(erlang:get({This, logUtil})),
        'AdvancedRTSGameLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N88686) -> (erlang:get({Target_N88686, '$class'})):removeListener(Target_N88686, (erlang:get({This, '$class'})):getUnitWaypointBehavior(This)) end)('WaypointEventHandlerFactory':getInstance(array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This)))),
            (fun(Target_N88750) -> (erlang:get({Target_N88750, '$class'})):removeListener(Target_N88750, This) end)('TrackingEventHandler':getInstance()),
            (fun(Target_N88784) -> (erlang:get({Target_N88784, '$class'})):removeListener(Target_N88784, This) end)('BuildingEventHandler':getInstance()),
            case (not (fun(Target_N88822) -> (erlang:get({Target_N88822, '$class'})):isAlive(Target_N88822) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                true ->
                Damage = (fun(Target_N88865) -> (erlang:get({Target_N88865, '$class'})):getMaxHealth(Target_N88865) end)((erlang:get({This, '$class'})):getHealthInterface(This)),
                case (Damage > 10) of
                    true ->
                    (fun(Target_N88924) -> (erlang:get({Target_N88924, '$class'})):add(Target_N88924, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                    case (Damage < 100) of
                        true ->
                        (fun(Target_N89206) -> (erlang:get({Target_N89206, '$class'})):onSmallShakeEvent(Target_N89206) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89229) -> (erlang:get({Target_N89229, '$class'})):vibrate(Target_N89229, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 1000) of
                        true ->
                        (fun(Target_N89121) -> (erlang:get({Target_N89121, '$class'})):onMediumShakeEvent(Target_N89121) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89144) -> (erlang:get({Target_N89144, '$class'})):vibrate(Target_N89144, (erlang:get({This, duration}) * 2), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 3000) of
                        true ->
                        (fun(Target_N89036) -> (erlang:get({Target_N89036, '$class'})):onLargeShakeEvent(Target_N89036) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N89059) -> (erlang:get({Target_N89059, '$class'})):vibrate(Target_N89059, (erlang:get({This, duration}) * 4), 0, 0) end)(erlang:get({This, vibration}));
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
        erlang:put({This, resourceAnimation}, (fun(Target_N89419) -> (erlang:get({Target_N89419, '$class'})):getInstance(Target_N89419, 0) end)('NullIndexedAnimationFactory':getFactoryInstance())).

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
            (fun(Target_N89833) -> (erlang:get({Target_N89833, '$class'})):setValue(Target_N89833, (erlang:get({This, '$class'})):getLoad(This)) end)(erlang:get({This, 'CAPITAL_EVENT'})),
            (fun(Target_N89874) -> (erlang:get({Target_N89874, '$class'})):fireEvent(Target_N89874, erlang:get({This, 'CAPITAL_EVENT'})) end)('CapitalEventHandlerFactory':getInstance(array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)))),
            (erlang:get({This, '$class'})):setLoad(This, 0);
            false -> ok
        end.

createHudPaintable(This) ->
        RtsLayerHudPaintable = 'RTSLayerHudPaintable':getInstance(),
        (erlang:get({RtsLayerHudPaintable, '$class'})):setBasicColorP(RtsLayerHudPaintable, (fun(Target_N90102) -> (erlang:get({Target_N90102, '$class'})):getForegroundBasicColor(Target_N90102) end)(erlang:get({This, allBinaryGameLayerManagerP}))),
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

