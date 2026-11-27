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
% package org.allbinary.game.layer.building
% import javax.microedition.lcdui.Graphics
% import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.form.NullRTSFormInputFactory
% import org.allbinary.game.input.form.RTSFormInput
% import org.allbinary.game.input.form.VisibleCellPositionsSingleton
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface
% import org.allbinary.game.layer.AdvancedRTSProperties
% import org.allbinary.game.layer.CollidableRTSBehavior
% import org.allbinary.game.layer.RTSLayerUtil
% import org.allbinary.game.layer.RTSPlayerLayerInterface
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.game.layer.waypoint.Waypoint
% import org.allbinary.game.view.TileLayerPositionIntoViewPosition
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.combat.damage.DamageFloaters
% import org.allbinary.game.health.Health
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.game.tracking.TrackingEventListenerInterface
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayListS
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.util.ABHashtable
% import org.allbinary.animation.RotationAnimation

-module('BuildingLayer').
-allbinary_package('org.allbinary.game.layer.building').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RotationAnimationInterfaceCompositeInterface
% implements TrackingEventListenerInterface
-allbinary_super(['AdvancedRTSGameLayer']).
-allbinary_implements(['RotationAnimationInterfaceCompositeInterface', 'TrackingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AdvancedRTSGameLayer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, buildingLevelCost, 0),
    allbinary_java:init_field(This, productivity, 0),
    allbinary_java:init_field(This, efficiency, 0),
    allbinary_java:init_field(This, efficiencyPerLevel, 0),
    allbinary_java:init_field(This, trackingEvent, undefined),
    allbinary_java:init_field(This, damageFloaters, undefined),
    allbinary_java:init_field(This, damageFloatersPaintableInterface, undefined),
    allbinary_java:init_field(This, healthBar, undefined),
    allbinary_java:init_field(This, pathsHashtable, undefined),
    allbinary_java:init_field(This, local, false),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(3000)),
    ok.


% throws Exception
createSimulated() ->
        NullAnimationInterfaceFactoryInterface = 'NullAnimationFactory':getFactoryInstance(),
        NullIndexedAnimationInterfaceFactoryInterface = 'NullIndexedAnimationFactory':getFactoryInstance(),
        'BuildingLayer':new(erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), 'SimulatedBuildingPropertiesFactory':getInstance(), 'AdvancedRTSProperties':createPropertiesSimulated(), erlang:get({'GroupFactory':getInstance(), 'NULL_GROUP_ARRAY'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Health', 'NULL_HEALTH')), 'NullRTSFormInputFactory':getInstance(), NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, 'NullIndexedAnimationFactory':getFactoryInstance(), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), 0, 0).

new(RemoteInfo, BuildingPropertiesFactory, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, BuildingPropertiesFactory, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y),
    This.

'$init'(This, RemoteInfo, BuildingPropertiesFactory, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        'AdvancedRTSGameLayer':'$init'(This, RemoteInfo, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, 'TileLayerPositionIntoViewPosition':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setCollidableInferface(This, 'CollidableRTSBehavior':new(true)),
        (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):setWaypoint(Target_N67925, 'Waypoint':new(This, 'SelectSound':getInstance())) end)((erlang:get({This, '$class'})):getWaypointBehavior(This)),
        erlang:put({This, damageFloaters}, (erlang:get({BuildingPropertiesFactory, '$class'})):getDamageFloaters(BuildingPropertiesFactory, This)),
        erlang:put({This, damageFloatersPaintableInterface}, erlang:get({BuildingPropertiesFactory, damageFloatersPaintableInterface})),
        erlang:put({This, healthBar}, (erlang:get({BuildingPropertiesFactory, '$class'})):getHealthBar(BuildingPropertiesFactory, This)),
        erlang:put({This, pathsHashtable}, (erlang:get({BuildingPropertiesFactory, '$class'})):getHashtable(BuildingPropertiesFactory)),
        (erlang:get({This, '$class'})):setMaxLevel(This, 30),
        (erlang:get({This, '$class'})):setProductivity(This, 1),
        (erlang:get({This, '$class'})):setEfficiency(This, (erlang:get({This, '$class'})):calculateEfficiency(This)),
        erlang:put({This, efficiencyPerLevel}, (erlang:get({BuildingPropertiesFactory, '$class'})):getEfficiencyPerLevel(BuildingPropertiesFactory, This)),
        erlang:put({This, efficiency}, erlang:get({This, efficiencyPerLevel})),
        (erlang:get({This, '$class'})):generateMoveOutOfBuildAreaPaths(This),
        erlang:put({This, trackingEvent}, (erlang:get({BuildingPropertiesFactory, '$class'})):getTrackingEvent(BuildingPropertiesFactory, This)).

initVisibility(This, RtsPlayerLayerInterface) ->
        AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
        case (erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):isLocalPlayer(AdvancedRTSPlayerLayerInterface) of
            true ->
            erlang:put({This, local}, true),
            (erlang:get({This, '$class'})):addVisibility(This);
            false ->
            erlang:put({This, local}, false)
        end,
        'AdvancedRTSGameLayer':initVisibility(This, RtsPlayerLayerInterface).

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        'AdvancedRTSGameLayer':construct(This, RtsPlayerLayerInterface),
        (fun(Target_N69079) -> (erlang:get({Target_N69079, '$class'})):addListenerInterface(Target_N69079, This) end)('TrackingEventHandler':getInstance()).

onMovement(This, TrackingEvent) ->
        try
            LayerInterface = (erlang:get({TrackingEvent, '$class'})):getLayerInterface(TrackingEvent),
            case (array:get(0, (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface)) =/= array:get(0, (erlang:get({This, '$class'})):getGroupInterface(This))) of
                true ->
                (erlang:get({LayerInterface, '$class'})):onMovementFound(LayerInterface, erlang:get({This, trackingEvent}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69370) -> (erlang:get({Target_N69370, '$class'})):put(Target_N69370, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onMovement", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processBuiltTick(This, AllBinaryLayerManager) ->
        case (fun(Target_N69568) -> (erlang:get({Target_N69568, '$class'})):isDamaged(Target_N69568) end)((erlang:get({This, '$class'})):getHealthInterface(This)) of
            true ->
            (erlang:get({This, '$class'})):setAnimationInterface(This, erlang:get({This, destroyAnimationInterface}));
            false -> ok
        end,
        case (not (fun(Target_N69631) -> (erlang:get({Target_N69631, '$class'})):isAlive(Target_N69631) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
            true ->
            case (erlang:get({This, '$class'})):isReadyForExplosion(This) of
                true ->
                CurrentFrame = (fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):getFrame(Target_N69930) end)(erlang:get({This, destroyAnimationInterface})),
                Size = ((fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):getSize(Target_N69983) end)(erlang:get({This, destroyAnimationInterface})) - 1),
                case ((CurrentFrame =:= Size) andalso (not (fun(Target_N70051) -> (erlang:get({Target_N70051, '$class'})):isTimeTNT(Target_N70051) end)(erlang:get({This, timeDelayHelper})))) of
                    true ->
                    case (not (fun(Target_N70118) -> (erlang:get({Target_N70118, '$class'})):isAlive(Target_N70118) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                        true ->
                        (erlang:get({This, '$class'})):setDestroyed(This, true);
                        false -> ok
                    end;
                    false ->
                    (fun(Target_N70080) -> (erlang:get({Target_N70080, '$class'})):nextFrame(Target_N70080) end)(erlang:get({This, destroyAnimationInterface}))
                end;
                false ->
                (erlang:get({This, '$class'})):setAnimationInterface(This, erlang:get({This, destroyAnimationInterface})),
                (fun(Target_N69744) -> (erlang:get({Target_N69744, '$class'})):add(Target_N69744, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):onSmallShakeEvent(Target_N69795) end)(erlang:get({This, shakeListener})),
                (fun(Target_N69818) -> (erlang:get({Target_N69818, '$class'})):vibrate(Target_N69818, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration})),
                (fun(Target_N69863) -> (erlang:get({Target_N69863, '$class'})):setStartTimeTNT(Target_N69863) end)(erlang:get({This, timeDelayHelper})),
                (erlang:get({This, '$class'})):setReadyForExplosion(This, true)
            end;
            false ->
            'AdvancedRTSGameLayer':processBuiltTick(This, AllBinaryLayerManager)
        end,
        (fun(Target_N70192) -> (erlang:get({Target_N70192, '$class'})):nextFrame(Target_N70192) end)(erlang:get({This, indexedButShouldBeRotationAnimationInterface})).

calculateEfficiency(This) ->
        erlang:get({This, efficiencyPerLevel}).

getCost(This) ->
        Total = (fun(Target_N70342) -> (erlang:get({Target_N70342, '$class'})):getCostExponential(Target_N70342, trunc((((erlang:get({This, '$class'})):getLevel(This) * (erlang:get({This, '$class'})):getBuildingLevelCost(This))))) end)('RTSLayerUtil':getInstance()),
        Total.

getDowngradeCost(This) ->
        DowngradeCost = (fun(Target_N70495) -> (erlang:get({Target_N70495, '$class'})):getCostExponential(Target_N70495, trunc((((((erlang:get({This, '$class'})):getLevel(This) - 1)) * (erlang:get({This, '$class'})):getBuildingLevelCost(This))))) end)('RTSLayerUtil':getInstance()),
        (fun(Target_N70589) -> (erlang:get({Target_N70589, '$class'})):putF(Target_N70589, allbinary_java:string_concat(["Cost: ", DowngradeCost]), This, "getDowngradeCost") end)(erlang:get({This, logUtil})),
        ((DowngradeCost * 9) div 10).

getUpgradeCost(This) ->
        UpgradeCost = (fun(Target_N70729) -> (erlang:get({Target_N70729, '$class'})):getCostExponential(Target_N70729, trunc((((((erlang:get({This, '$class'})):getLevel(This) + 1)) * (erlang:get({This, '$class'})):getBuildingLevelCost(This))))) end)('RTSLayerUtil':getInstance()),
        UpgradeCost.

downgrade(This) ->
        'AdvancedRTSGameLayer':downgrade(This),
        (erlang:get({This, '$class'})):setProductivity(This, ((erlang:get({This, '$class'})):getProductivity(This) - 1)),
        (erlang:get({This, '$class'})):setEfficiency(This, ((erlang:get({This, '$class'})):getEfficiency(This) - (erlang:get({This, '$class'})):calculateEfficiency(This))),
        (fun(Target_N70982) -> (erlang:get({Target_N70982, '$class'})):setMaxHealth(Target_N70982, ((fun(Target_N71006) -> (erlang:get({Target_N71006, '$class'})):getMaxHealth(Target_N71006) end)((erlang:get({This, '$class'})):getHealthInterface(This)) - (((((erlang:get({This, '$class'})):getLevel(This) + 1)) * 100)))) end)((erlang:get({This, '$class'})):getHealthInterface(This)).

upgrade(This) ->
        'AdvancedRTSGameLayer':upgrade(This),
        (erlang:get({This, '$class'})):setProductivity(This, ((erlang:get({This, '$class'})):getProductivity(This) + 1)),
        (erlang:get({This, '$class'})):setEfficiency(This, ((erlang:get({This, '$class'})):getEfficiency(This) + (erlang:get({This, '$class'})):calculateEfficiency(This))),
        (fun(Target_N71203) -> (erlang:get({Target_N71203, '$class'})):setMaxHealth(Target_N71203, ((fun(Target_N71227) -> (erlang:get({Target_N71227, '$class'})):getMaxHealth(Target_N71227) end)((erlang:get({This, '$class'})):getHealthInterface(This)) + (((erlang:get({This, '$class'})):getLevel(This) * 100)))) end)((erlang:get({This, '$class'})):getHealthInterface(This)).

getBuildingLevelCost(This) ->
        erlang:get({This, buildingLevelCost}).

setBuildingLevelCost(This, BuildingLevelCost) when is_integer(BuildingLevelCost) ->
        erlang:put({This, buildingLevelCost}, BuildingLevelCost);
setBuildingLevelCost(This, Argument1) ->
    'AdvancedRTSGameLayer':setBuildingLevelCost(This, Argument1).

getProductivity(This) ->
        erlang:get({This, productivity}).

setProductivity(This, Productivity) when is_integer(Productivity) ->
        erlang:put({This, productivity}, Productivity);
setProductivity(This, Argument1) ->
    'AdvancedRTSGameLayer':setProductivity(This, Argument1).

getEfficiency(This) ->
        erlang:get({This, efficiency}).

setEfficiency(This, Efficiency) when is_integer(Efficiency) ->
        erlang:put({This, efficiency}, Efficiency);
setEfficiency(This, Argument1) ->
    'AdvancedRTSGameLayer':setEfficiency(This, Argument1).

% throws Exception
generateMoveOutOfBuildAreaPaths(This) ->
        OccupyList = (fun(Target_N71682) -> (erlang:get({Target_N71682, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N71682) end)(erlang:get({This, geographicMapCellPositionAreaBase})),
        SurroundList = (fun(Target_N71735) -> (erlang:get({Target_N71735, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N71735) end)(erlang:get({This, geographicMapCellPositionAreaBase})),
        NO_DIRECTION = erlang:get({'DirectionFactory':getInstance(), 'NO_DIRECTION'}),
        GeographicMapDirectionUtil = 'GeographicMapDirectionUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N71656', pathsList}, undefined),
        erlang:put({local, ?MODULE, 'N71656', occupyGeographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N71656', surroundGeographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N71656', list}, undefined),
        lists:foreach(fun(Index2) ->
            erlang:put({local, ?MODULE, 'N71656', pathsList}, 'BasicArrayListD':new()),
            erlang:put({local, ?MODULE, 'N71656', occupyGeographicMapCellPosition}, (erlang:get({OccupyList, '$class'})):get(OccupyList, Index2)),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N71656', surroundGeographicMapCellPosition}, (erlang:get({SurroundList, '$class'})):get(SurroundList, Index)),
                case ((erlang:get({GeographicMapDirectionUtil, '$class'})):getEightDirectionFromCellPositionToAdjacentCellPosition(GeographicMapDirectionUtil, erlang:get({local, ?MODULE, 'N71656', surroundGeographicMapCellPosition}), erlang:get({local, ?MODULE, 'N71656', occupyGeographicMapCellPosition})) =/= NO_DIRECTION) of
                    true ->
                    erlang:put({local, ?MODULE, 'N71656', list}, 'BasicArrayListS':new(1)),
                    (fun(Target_N72242) -> (erlang:get({Target_N72242, '$class'})):add(Target_N72242, erlang:get({local, ?MODULE, 'N71656', surroundGeographicMapCellPosition})) end)(erlang:get({local, ?MODULE, 'N71656', list})),
                    (fun(Target_N72277) -> (erlang:get({Target_N72277, '$class'})):add(Target_N72277, erlang:get({local, ?MODULE, 'N71656', list})) end)(erlang:get({local, ?MODULE, 'N71656', pathsList}));
                    false -> ok
                end
            end, lists:seq(((erlang:get({SurroundList, '$class'})):size(SurroundList) - 1), 0, -1)),
            (fun(Target_N72398) -> (erlang:get({Target_N72398, '$class'})):put(Target_N72398, erlang:get({local, ?MODULE, 'N71656', occupyGeographicMapCellPosition}), erlang:get({local, ?MODULE, 'N71656', pathsList})) end)(erlang:get({This, pathsHashtable}))
        end, lists:seq(((erlang:get({OccupyList, '$class'})):size(OccupyList) - 1), 0, -1)).

getMoveOutOfBuildAreaPath(This, GeographicMapCellPosition) ->
        PathsList = (fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):get(Target_N72577, GeographicMapCellPosition) end)(erlang:get({This, pathsHashtable})),
        PathsList.

getEndGeographicMapCellPositionList(This) ->
        (fun(Target_N72715) -> (erlang:get({Target_N72715, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N72715) end)(erlang:get({This, geographicMapCellPositionAreaBase})).

shouldHandleStartSameAsEnd(This) ->
        false.

paint(This, Graphics) ->
        case (erlang:get({This, '$class'})):isVisible(This) of
            true ->
            'AdvancedRTSGameLayer':paint(This, Graphics),
            (fun(Target_N72869) -> (erlang:get({Target_N72869, '$class'})):paint(Target_N72869, Graphics) end)(erlang:get({This, damageFloatersPaintableInterface})),
            (fun(Target_N72903) -> (erlang:get({Target_N72903, '$class'})):paint(Target_N72903, Graphics) end)(erlang:get({This, healthBar}));
            false -> ok
        end.

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        'AdvancedRTSGameLayer':damage(This, Damage, DamageType),
        (fun(Target_N73037) -> (erlang:get({Target_N73037, '$class'})):add(Target_N73037, Damage) end)(erlang:get({This, damageFloaters})),
        case (Damage > 0) of
            true ->
            (fun(Target_N73091) -> (erlang:get({Target_N73091, '$class'})):damage(Target_N73091, Damage) end)((erlang:get({This, '$class'})):getHealthInterface(This));
            false -> ok
        end;
damage(This, Argument1, Argument2) ->
    'AdvancedRTSGameLayer':damage(This, Argument1, Argument2).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
        0;
getDamage(This, Argument1) ->
    'AdvancedRTSGameLayer':getDamage(This, Argument1).

addVisibility(This) ->
        GeographicMapCellPositionArea = erlang:get({This, geographicMapCellPositionAreaBase}),
        OccupyList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getOccupyingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        (fun(Target_N73387) -> (erlang:get({Target_N73387, '$class'})):addStationaryCellPositions(Target_N73387, OccupyList) end)('VisibleCellPositionsSingleton':getInstance()),
        SurroundList = (erlang:get({GeographicMapCellPositionArea, '$class'})):getSurroundingGeographicMapCellPositionList(GeographicMapCellPositionArea),
        (fun(Target_N73476) -> (erlang:get({Target_N73476, '$class'})):addStationaryCellPositions(Target_N73476, SurroundList) end)('VisibleCellPositionsSingleton':getInstance()).

removeVisibility(This) ->
        OccupyList = (fun(Target_N73555) -> (erlang:get({Target_N73555, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N73555) end)(erlang:get({This, geographicMapCellPositionAreaBase})),
        (fun(Target_N73593) -> (erlang:get({Target_N73593, '$class'})):removeStationaryCellPositions(Target_N73593, OccupyList) end)('VisibleCellPositionsSingleton':getInstance()),
        SurroundList = (fun(Target_N73647) -> (erlang:get({Target_N73647, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N73647) end)(erlang:get({This, geographicMapCellPositionAreaBase})),
        (fun(Target_N73685) -> (erlang:get({Target_N73685, '$class'})):removeStationaryCellPositions(Target_N73685, SurroundList) end)('VisibleCellPositionsSingleton':getInstance()).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'AdvancedRTSGameLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N73794) -> (erlang:get({Target_N73794, '$class'})):removeAll(Target_N73794, This) end)('DropCellPositionHistory':getInstance()),
            (fun(Target_N73828) -> (erlang:get({Target_N73828, '$class'})):removeListener(Target_N73828, This) end)('TrackingEventHandler':getInstance()),
            case erlang:get({This, local}) of
                true ->
                (erlang:get({This, '$class'})):removeVisibility(This);
                false -> ok
            end,
            case (not (fun(Target_N73903) -> (erlang:get({Target_N73903, '$class'})):isAlive(Target_N73903) end)((erlang:get({This, '$class'})):getHealthInterface(This))) of
                true ->
                Damage = (fun(Target_N73946) -> (erlang:get({Target_N73946, '$class'})):getMaxHealth(Target_N73946) end)((erlang:get({This, '$class'})):getHealthInterface(This)),
                case (Damage > 10) of
                    true ->
                    (fun(Target_N74005) -> (erlang:get({Target_N74005, '$class'})):add(Target_N74005, 'ExplosionBasicSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance()),
                    case (Damage < 100) of
                        true ->
                        (fun(Target_N74287) -> (erlang:get({Target_N74287, '$class'})):onSmallShakeEvent(Target_N74287) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N74310) -> (erlang:get({Target_N74310, '$class'})):vibrate(Target_N74310, erlang:get({This, duration}), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 1000) of
                        true ->
                        (fun(Target_N74202) -> (erlang:get({Target_N74202, '$class'})):onMediumShakeEvent(Target_N74202) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N74225) -> (erlang:get({Target_N74225, '$class'})):vibrate(Target_N74225, (erlang:get({This, duration}) * 2), 0, 0) end)(erlang:get({This, vibration}));
                        false ->
                        case (Damage < 3000) of
                        true ->
                        (fun(Target_N74117) -> (erlang:get({Target_N74117, '$class'})):onLargeShakeEvent(Target_N74117) end)(erlang:get({This, shakeListener})),
                        (fun(Target_N74140) -> (erlang:get({Target_N74140, '$class'})):vibrate(Target_N74140, (erlang:get({This, duration}) * 4), 0, 0) end)(erlang:get({This, vibration}));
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

createHudPaintable(This) ->
        BuildingInfoHudPaintable = 'BuildingInfoHudPaintable':getInstance(),
        (erlang:get({BuildingInfoHudPaintable, '$class'})):setBasicColorP(BuildingInfoHudPaintable, (fun(Target_N74497) -> (erlang:get({Target_N74497, '$class'})):getForegroundBasicColor(Target_N74497) end)(erlang:get({This, allBinaryGameLayerManagerP}))),
        (erlang:get({BuildingInfoHudPaintable, '$class'})):setRtsLayer(BuildingInfoHudPaintable, This),
        BuildingInfoHudPaintable.

getHudPaintable(This) ->
        BuildingInfoHudPaintable = 'BuildingInfoHudPaintable':getInstance(),
        BuildingInfoHudPaintable.

getType(This) ->
        'BuildingLayer':getStaticType().

getStaticType() ->
        2.

getRotationAnimationInterface(This) ->
        'AdvancedRTSGameLayer':getRotationAnimationInterface(This).

setFrame(This, Index) when is_integer(Index) ->
        'AdvancedRTSGameLayer':setFrame(This, Index);
setFrame(This, Argument1) ->
    'AdvancedRTSGameLayer':setFrame(This, Argument1).

