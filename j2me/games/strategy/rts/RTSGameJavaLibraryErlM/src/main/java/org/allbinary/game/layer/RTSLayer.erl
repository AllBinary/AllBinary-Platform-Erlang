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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.form.RTSFormInput
% import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.animation.caption.CaptionAnimationHelperBase
% import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
% import org.allbinary.game.health.Health
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.GameInputInterface
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.form.NullRTSFormInputFactory
% import org.allbinary.game.layer.waypoint.Waypoint2LogHelper
% import org.allbinary.game.layer.waypoint.WaypointLogHelper
% import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.game.view.TileLayerPositionIntoViewPosition
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.view.event.ViewPositionEventHandler
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.LayerDistanceUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.view.ViewPositionBase

-module('RTSLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TickableInterface
% implements GameInputInterface
% implements GameKeyEventSourceInterface
% implements RTSInterface
% implements PathFindingLayerInterface
-allbinary_super(['MultiPlayerGameLayer']).
-allbinary_implements(['TickableInterface', 'GameInputInterface', 'GameKeyEventSourceInterface', 'RTSInterface', 'PathFindingLayerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MultiPlayerGameLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, id}, 0),
    erlang:put({?MODULE, 'MAIN_INDEX'}, 0),
    erlang:put({?MODULE, 'SECONDARY_INDEX'}, 1),
    ok.

init_fields(This) ->
    erlang:put({This, debug}, true),
    erlang:put({This, showMoreCaptionStates}, erlang:get({This, debug})),
    erlang:put({This, inputProcessorArray}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, rtsLayer2LogHelper}, 'RTSLayer2LogHelper':getInstance()),
    erlang:put({This, waypointLogHelperP}, 'WaypointLogHelper':getInstance()),
    erlang:put({This, waypoint2LogHelperP}, 'Waypoint2LogHelper':getInstance()),
    erlang:put({This, waypointRunnableLogHelperP}, 'WaypointRunnableLogHelper':getInstance()),
    allbinary_java:init_field(This, rtsFormInput, undefined),
    allbinary_java:init_field(This, verticleBuildAnimationInterface, undefined),
    allbinary_java:init_field(This, rangeAnimation, undefined),
    allbinary_java:init_field(This, initRangeAnimation, undefined),
    allbinary_java:init_field(This, sensorRangeAnimation, undefined),
    allbinary_java:init_field(This, initSensorRangeAnimation, undefined),
    allbinary_java:init_field(This, baseAnimationInterface, undefined),
    erlang:put({This, buildFrameTimeHelper}, 'TimeDelayHelper':new(50)),
    allbinary_java:init_field(This, buildAnimationInterface, undefined),
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, initAnimationInterface, undefined),
    allbinary_java:init_field(This, indexedButShouldBeRotationAnimationInterface, undefined),
    allbinary_java:init_field(This, emptyAnimationInterface, undefined),
    allbinary_java:init_field(This, destroyAnimationInterface, undefined),
    erlang:put({This, fireTimeHelper}, 'TimeDelayHelper':new(700)),
    allbinary_java:init_field(This, rootName, undefined),
    erlang:put({This, hashtable}, (fun(Target_N68308) -> (erlang:get({Target_N68308, '$class'})):createHashtable(Target_N68308) end)('StdUtil':getInstance())),
    erlang:put({This, 'BUILD_VALUE'}, 63),
    allbinary_java:init_field(This, geographicMapCellPositionAreaBase, undefined),
    erlang:put({This, healthInterface}, erlang:get(allbinary_java:static_key('Health', 'NULL_HEALTH'))),
    erlang:put({This, level}, 1),
    erlang:put({This, maxLevel}, 1),
    erlang:put({This, hackVerticleBuild}, erlang:get({This, 'BUILD_VALUE'})),
    erlang:put({This, slightAngle}, 0),
    allbinary_java:init_field(This, percentCompleteP, 0),
    erlang:put({This, destroyed}, false),
    erlang:put({This, selected}, false),
    erlang:put({This, rtsLayerUtil}, 'RTSLayerUtil':getInstance()),
    erlang:put({This, layerDistanceUtil}, 'LayerDistanceUtil':getInstance()),
    ok.


% throws Exception
createSimulatedInstance(RemoteInfo) ->
        NullAnimationInterfaceFactoryInterface = 'NullAnimationFactory':getFactoryInstance(),
        NullIndexedAnimationInterfaceFactoryInterface = 'NullIndexedAnimationFactory':getFactoryInstance(),
        'RTSLayer':new(erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), erlang:get({'GroupFactory':getInstance(), 'NULL_GROUP_ARRAY'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Health', 'NULL_HEALTH')), 'NullRTSFormInputFactory':getInstance(), NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, 'NullIndexedAnimationFactory':getFactoryInstance(), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), 0, 0, 'TileLayerPositionIntoViewPosition':new()).

new(RemoteInfo, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
    This.

'$init'(This, RemoteInfo, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        'MultiPlayerGameLayer':'$init'(This, RemoteInfo, GroupInterface, Name, Rectangle, ViewPosition),
        init_fields(This),
        (erlang:get({This, '$class'})):initInputProcessors(This),
        erlang:put({This, rootName}, RootName),
        erlang:put({This, healthInterface}, HealthInterface),
        erlang:put({This, rtsFormInput}, RtsFormInput),
        (erlang:get({This, '$class'})):setPosition(This, X, Y, erlang:get({This, z})),
        erlang:put({This, verticleBuildAnimationInterface}, (erlang:get({VerticleBuildAnimationInterfaceFactoryInterface, '$class'})):getInstance(VerticleBuildAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, buildAnimationInterface}, (erlang:get({BuildAnimationInterfaceFactoryInterface, '$class'})):getInstance(BuildAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, baseAnimationInterface}, (erlang:get({BaseAnimationInterfaceFactoryInterface, '$class'})):getInstance(BaseAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, emptyAnimationInterface}, (erlang:get({EmptyAnimationInterfaceFactoryInterface, '$class'})):getInstance(EmptyAnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, indexedButShouldBeRotationAnimationInterface}, (erlang:get({AnimationInterfaceFactoryInterface, '$class'})):getInstance(AnimationInterfaceFactoryInterface, 0)),
        erlang:put({This, initAnimationInterface}, erlang:get({This, indexedButShouldBeRotationAnimationInterface})),
        erlang:put({This, destroyAnimationInterface}, (erlang:get({ProceduralAnimationInterfaceFactoryInterface, '$class'})):getInstanceAnimation(ProceduralAnimationInterfaceFactoryInterface, erlang:get({This, indexedButShouldBeRotationAnimationInterface}))),
        Animation = (fun(Target_N69381) -> (erlang:get({Target_N69381, '$class'})):getInstance(Target_N69381, 0) end)('NullAnimationFactory':getFactoryInstance()),
        erlang:put({This, rangeAnimation}, Animation),
        erlang:put({This, initRangeAnimation}, Animation),
        erlang:put({This, sensorRangeAnimation}, Animation),
        erlang:put({This, initSensorRangeAnimation}, Animation),
        erlang:put({This, animationInterface}, erlang:get({This, initAnimationInterface})),
        erlang:put({This, geographicMapCellPositionAreaBase}, 'GeographicMapCellPositionArea':new(This)).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'MultiPlayerGameLayer':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        ViewPosition2 = (erlang:get({This, '$class'})):getViewPosition(This),
        (erlang:get({ViewPosition2, '$class'})):setTiledLayer(ViewPosition2, TiledLayer),
        (erlang:get({This, '$class'})):updateWaypointBehavior(This, GeographicMapInterface).

% throws Exception
updateWaypointBehavior(This, GeographicMapInterface) ->
        (fun(Target_N70410) -> (erlang:get({Target_N70410, '$class'})):update(Target_N70410, GeographicMapInterface) end)(erlang:get({This, geographicMapCellPositionAreaBase})).

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        (fun(Target_N70507) -> (erlang:get({Target_N70507, '$class'})):addListener(Target_N70507, This) end)('ViewPositionEventHandler':getInstance()),
        erlang:put({This, animationInterface}, erlang:get({This, buildAnimationInterface})),
        erlang:put({This, hackVerticleBuild}, 0).

select(This) ->
        erlang:put({This, rangeAnimation}, erlang:get({This, initRangeAnimation})),
        erlang:put({This, sensorRangeAnimation}, erlang:get({This, initSensorRangeAnimation})),
        (erlang:get({This, '$class'})):setSelected(This, true).

deselect(This) ->
        Animation = (fun(Target_N70799) -> (erlang:get({Target_N70799, '$class'})):getInstance(Target_N70799, 0) end)('NullAnimationFactory':getFactoryInstance()),
        erlang:put({This, rangeAnimation}, Animation),
        erlang:put({This, sensorRangeAnimation}, Animation),
        (erlang:get({This, '$class'})):setSelected(This, false).

setSelected(This, Selected) when is_boolean(Selected) ->
        erlang:put({This, selected}, Selected);
setSelected(This, Argument1) ->
    'MultiPlayerGameLayer':setSelected(This, Argument1).

isSelected(This) ->
        erlang:get({This, selected}).

getPercentComplete(This) ->
        erlang:get({This, percentCompleteP}).

getScrollSelectionForm(This) ->
        'ScrollSelectionForm':getNullScrollSelectionForm().

initInputProcessors(This) ->
        'GameInputProcessorUtil':init(erlang:get({This, inputProcessorArray})).

% throws Exception
processBuiltTick(This, AllBinaryLayerManager) ->
        erlang:put({This, animationInterface}, erlang:get({This, indexedButShouldBeRotationAnimationInterface})).

processTick(This, AllBinaryLayerManager) ->
        try
            case (erlang:get({This, '$class'})):isCompleted(This) of
                true ->
                (erlang:get({This, '$class'})):processBuiltTick(This, AllBinaryLayerManager);
                false ->
                (erlang:get({This, '$class'})):build(This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N71429) -> (erlang:get({Target_N71429, '$class'})):put(Target_N71429, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "processTick", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
processInput(This, LayerManager) ->
        ok.

reload(This) ->
        ok.

onMovement(This, TrackingEvent) ->
        ok.

% throws Exception
onMovementFound(This, TrackingEvent) ->
        ok.

paint(This, Graphics) ->
        'MultiPlayerGameLayer':paintFirst(This, Graphics),
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        (fun(Target_N71935) -> (erlang:get({Target_N71935, '$class'})):paintXY(Target_N71935, Graphics, ViewX, ViewY) end)((erlang:get({This, '$class'})):getAnimationInterface(This)).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        ok;
damage(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':damage(This, Argument1, Argument2).

getSourceId(This) ->
        erlang:get(allbinary_java:static_key('RTSLayer', id)).

downgrade(This) ->
        (fun(Target_N72241) -> (erlang:get({Target_N72241, '$class'})):downgrade(Target_N72241, This) end)(erlang:get({This, rtsLayerUtil})).

upgrade(This) ->
        (fun(Target_N72306) -> (erlang:get({Target_N72306, '$class'})):upgrade(Target_N72306, This) end)(erlang:get({This, rtsLayerUtil})).

isCompleted(This) ->
        try
        case (erlang:get({This, hackVerticleBuild}) < erlang:get({This, 'BUILD_VALUE'})) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
build(This) ->
        case (fun(Target_N72469) -> (erlang:get({Target_N72469, '$class'})):isTimeTNT(Target_N72469) end)(erlang:get({This, buildFrameTimeHelper})) of
            true ->
            erlang:put({This, animationInterface}, erlang:get({This, buildAnimationInterface})),
            (fun(Target_N72527) -> (erlang:get({Target_N72527, '$class'})):nextFrame(Target_N72527) end)(erlang:get({This, verticleBuildAnimationInterface})),
            erlang:put({This, hackVerticleBuild}, erlang:get({This, hackVerticleBuild}) + 1);
            false -> ok
        end,
        erlang:put({This, percentCompleteP}, ((100 * erlang:get({This, hackVerticleBuild})) div erlang:get({This, 'BUILD_VALUE'}))),
        (fun(Target_N72633) -> (erlang:get({Target_N72633, '$class'})):updateInfo(Target_N72633) end)((erlang:get({This, '$class'})):getHudPaintable(This)).

isSelfUpgradeable(This) ->
        true.

getCost(This) ->
        (fun(Target_N72737) -> (erlang:get({Target_N72737, '$class'})):getCost(Target_N72737, This) end)(erlang:get({This, rtsLayerUtil})).

getDowngradeCost(This) ->
        (fun(Target_N72803) -> (erlang:get({Target_N72803, '$class'})):getDowngradeCost(Target_N72803, This) end)(erlang:get({This, rtsLayerUtil})).

getUpgradeCost(This) ->
        (fun(Target_N72869) -> (erlang:get({Target_N72869, '$class'})):getUpgradeCost(Target_N72869, This) end)(erlang:get({This, rtsLayerUtil})).

isUpgradeable(This) ->
        try
        case ((erlang:get({This, '$class'})):getLevel(This) < (erlang:get({This, '$class'})):getMaxLevel(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isDowngradeable(This) ->
        try
        case ((erlang:get({This, '$class'})):getLevel(This) > 1) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLevel(This) ->
        erlang:get({This, level}).

setLevel(This, Level) when is_integer(Level) ->
        erlang:put({This, level}, Level);
setLevel(This, Argument1) ->
    'MultiPlayerGameLayer':setLevel(This, Argument1).

getVerticleBuildAnimationInterface(This) ->
        erlang:get({This, verticleBuildAnimationInterface}).

getAnimationInterface(This) ->
        erlang:get({This, animationInterface}).

setAnimationInterface(This, AnimationInterface) ->
        erlang:put({This, animationInterface}, AnimationInterface).

% throws Exception
setTarget(This, TargetGameLayer) ->
        AnotherTargetDistance = (fun(Target_N73500) -> (erlang:get({Target_N73500, '$class'})):getDistance(Target_N73500, This, TargetGameLayer) end)(erlang:get({This, layerDistanceUtil})),
        WaypointBehaviorBase = (erlang:get({This, '$class'})):getWaypointBehavior(This),
        (erlang:get({WaypointBehaviorBase, '$class'})):setTargetWithDistance(WaypointBehaviorBase, TargetGameLayer, AnotherTargetDistance).

createHudPaintable(This) ->
        erlang:error({'RuntimeException'}).

getHudPaintable(This) ->
        erlang:error({'RuntimeException'}).

getMaxLevel(This) ->
        erlang:get({This, maxLevel}).

setMaxLevel(This, MaxLevel) when is_integer(MaxLevel) ->
        erlang:put({This, maxLevel}, MaxLevel);
setMaxLevel(This, Argument1) ->
    'MultiPlayerGameLayer':setMaxLevel(This, Argument1).

getHealthInterface(This) ->
        erlang:get({This, healthInterface}).

setHealthInterface(This, HealthInterface) ->
        erlang:put({This, healthInterface}, HealthInterface).

getRTSFormInput(This) ->
        erlang:get({This, rtsFormInput}).

% throws Exception
isDestroyed(This) ->
        erlang:get({This, destroyed}).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        erlang:put({This, destroyed}, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N74273) -> (erlang:get({Target_N74273, '$class'})):add(Target_N74273, This) end)('DestroyedLayerProcessor':getInstance()),
            (fun(Target_N74311) -> (erlang:get({Target_N74311, '$class'})):removeListener(Target_N74311, This) end)('ViewPositionEventHandler':getInstance());
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'MultiPlayerGameLayer':setDestroyed(This, Argument1).

getEndGeographicMapCellPositionList(This) ->
        (fun(Target_N74407) -> (erlang:get({Target_N74407, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N74407) end)(erlang:get({This, geographicMapCellPositionAreaBase})).

getGeographicMapCellPositionArea(This) ->
        erlang:get({This, geographicMapCellPositionAreaBase}).

shouldHandleStartSameAsEnd(This) ->
        true.

% throws Exception
handleCost(This, OwnerLayer) ->
        ok.

getWaypointBehavior(This) ->
        erlang:error({'RuntimeException'}).

getParentLayer(This) ->
        erlang:error({'RuntimeException'}).

getRTSLayer2LogHelper(This) ->
        erlang:get({This, rtsLayer2LogHelper}).

getWaypointLogHelper(This) ->
        erlang:get({This, waypointLogHelperP}).

getWaypoint2LogHelper(This) ->
        erlang:get({This, waypoint2LogHelperP}).

getWaypointRunnableLogHelper(This) ->
        erlang:get({This, waypointRunnableLogHelperP}).

shouldAddWaypointFromBuilding(This) ->
        false.

getCaptionAnimationHelper(This) ->
        erlang:error({'RuntimeException'}).

isShowMoreCaptionStates(This) ->
        erlang:get({This, showMoreCaptionStates}).

% throws Exception
init(This, GeographicMapCellHistory, GeographicMapCellPositionBasicArrayList) ->
        ok.

% throws Exception
getCurrentGeographicMapCellPosition(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
getTopLeftGeographicMapCellPosition(This) ->
        erlang:error({'RuntimeException'}).

getMoveOutOfBuildAreaPath(This, GeographicMapCellPosition) ->
        erlang:error({'RuntimeException'}).

% throws Exception
setClosestGeographicMapCellHistory(This, PathsList) ->
        ok.

teleportTo(This, GeographicMapCellPosition) ->
        ok.

% throws Exception
setLoad(This, Resource) when is_integer(Resource) ->
        ok;
setLoad(This, Argument1) ->
    'MultiPlayerGameLayer':setLoad(This, Argument1).

% throws Exception
getSurroundingGeographicMapCellPositionList(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
trackTo(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        ok;
trackTo(This, Argument1) ->
    'MultiPlayerGameLayer':trackTo(This, Argument1).

% throws Exception
trackToDXY(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        ok;
trackToDXY(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':trackToDXY(This, Argument1, Argument2).

isWaypointListEmptyOrOnlyTargets(This) ->
        false.

getTrackingEvent(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        false.

allStop(This) ->
        ok.

getMinStaticType() ->
        1.

getMaxStaticType() ->
        4.

isRTSLayer(LayerInterface) ->
        try
        case (((erlang:get({LayerInterface, '$class'})):getType(LayerInterface) >= 'RTSLayer':getMinStaticType()) andalso ((erlang:get({LayerInterface, '$class'})):getType(LayerInterface) =< 'RTSLayer':getMaxStaticType())) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

implmentsTickableInterface(This) ->
        true.

implmentsGameInputInterface(This) ->
        true.

getRootName(This) ->
        erlang:get({This, rootName}).

getRotationAnimationInterface(This) ->
        erlang:get({This, indexedButShouldBeRotationAnimationInterface}).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N76529) -> (erlang:get({Target_N76529, '$class'})):setFrame(Target_N76529, Index) end)((erlang:get({This, '$class'})):getRotationAnimationInterface(This));
setFrame(This, Argument1) ->
    'MultiPlayerGameLayer':setFrame(This, Argument1).

setRotationAnimationInterface(This, RotationAnimationInterface) ->
        erlang:put({This, indexedButShouldBeRotationAnimationInterface}, RotationAnimationInterface).

