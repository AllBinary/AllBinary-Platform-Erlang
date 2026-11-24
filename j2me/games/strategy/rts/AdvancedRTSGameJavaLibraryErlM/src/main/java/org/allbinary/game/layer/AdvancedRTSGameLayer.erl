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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Canvas
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.transition.shake.ShakeAnimationListener
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.combat.destroy.event.DestroyedEvent
% import org.allbinary.game.combat.destroy.event.DestroyedEventHandler
% import org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface
% import org.allbinary.game.health.Health
% import org.allbinary.game.identification.JGroup
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.form.NullRTSFormInputFactory
% import org.allbinary.game.input.form.RTSFormInput
% import org.allbinary.game.layer.building.event.BuildingEventHandler
% import org.allbinary.game.layer.waypoint.Waypoint2LogHelper
% import org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper
% import org.allbinary.game.layer.waypoint.WaypointBase
% import org.allbinary.game.layer.waypoint.WaypointLogHelper
% import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper
% import org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper
% import org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.tick.NullTickable
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.game.view.TileLayerPositionIntoViewPosition
% import org.allbinary.graphics.Rectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.math.FrameUtil
% import org.allbinary.media.AllBinaryVibrationME
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.view.ViewPositionBase

-module('AdvancedRTSGameLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DestroyedEventListenerInterface
-allbinary_super(['RTSLayer']).
-allbinary_implements(['DestroyedEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSLayer', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, shakeListener, undefined),
    allbinary_java:init_field(This, vibration, undefined),
    allbinary_java:init_field(This, duration, 0),
    put({This, parentLayer}, get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    put({This, waypointBehaviorBase}, 'NullTickable':getInstance()),
    ok.


% throws Exception
createSimulated() ->
        NullAnimationInterfaceFactoryInterface = 'NullAnimationFactory':getFactoryInstance(),
        NullIndexedAnimationInterfaceFactoryInterface = 'NullIndexedAnimationFactory':getFactoryInstance(),
        'AdvancedRTSGameLayer':new(get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), 'AdvancedRTSProperties':createPropertiesSimulated(), get({'GroupFactory':getInstance(), 'NULL_GROUP_ARRAY'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get({'StringUtil':getInstance(), 'EMPTY_STRING'}), get(allbinary_java:static_key('Health', 'NULL_HEALTH')), 'NullRTSFormInputFactory':getInstance(), NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, 'NullIndexedAnimationFactory':getFactoryInstance(), get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), 0, 0, 'TileLayerPositionIntoViewPosition':new()).

new(RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
    This.

'$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        'RTSLayer':'$init'(This, RemoteInfo, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
        init_fields(This),
        (get({This, '$class'})):setVisible(This, false),
        (get({This, '$class'})):setWaypointBehavior(This, 'WaypointBehaviorBase':new()),
        put({This, shakeListener}, get({AdvancedRTSProperties, shakeListener})),
        put({This, vibration}, get({AdvancedRTSProperties, vibration})),
        put({This, duration}, get({AdvancedRTSProperties, duration})),
        (get({This, '$class'})):setParentLayer(This, ParentLayer).

% throws Exception
updateWaypointBehavior(This, GeographicMapInterface) ->
        'RTSLayer':updateWaypointBehavior(This, GeographicMapInterface),
        (fun(Target_N68395) -> (get({Target_N68395, '$class'})):setAllBinaryGameLayerManager(Target_N68395, get({This, allBinaryGameLayerManagerP})) end)((fun(Target_N68402) -> (get({Target_N68402, '$class'})):getWaypoint(Target_N68402) end)((get({This, '$class'})):getWaypointBehavior(This))).

initVisibility(This, RtsPlayerLayerInterface) ->
        AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
        case ((get({AdvancedRTSPlayerLayerInterface, '$class'})):isLocalPlayer(AdvancedRTSPlayerLayerInterface) orelse ((get({AdvancedRTSPlayerLayerInterface, '$class'})):getGameType(AdvancedRTSPlayerLayerInterface) =:= get({'GameTypeFactory':getInstance(), 'BOT'}))) of
            true ->
            (get({This, '$class'})):setVisible(This, true);
            false ->
            (get({This, '$class'})):setVisible(This, false)
        end.

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        'RTSLayer':construct(This, RtsPlayerLayerInterface),
        (get({This, '$class'})):initVisibility(This, RtsPlayerLayerInterface),
        (fun(Target_N68790) -> (get({Target_N68790, '$class'})):addListenerInterface(Target_N68790, (fun(Target_N68815) -> (get({Target_N68815, '$class'})):getWaypoint(Target_N68815) end)((get({This, '$class'})):getWaypointBehavior(This))) end)('BuildingEventHandler':getInstance()).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'RTSLayer':setDestroyed(This, Destroyed),
        case (get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N68952) -> (get({Target_N68952, '$class'})):removeListener(Target_N68952, (fun(Target_N68977) -> (get({Target_N68977, '$class'})):getWaypoint(Target_N68977) end)((get({This, '$class'})):getWaypointBehavior(This))) end)('BuildingEventHandler':getInstance()),
            (fun(Target_N69002) -> (get({Target_N69002, '$class'})):removeListener(Target_N69002, This) end)('BuildingEventHandler':getInstance()),
            (fun(Target_N69036) -> (get({Target_N69036, '$class'})):addListener(Target_N69036, This) end)('DestroyedEventHandler':getInstance()),
            (fun(Target_N69070) -> (get({Target_N69070, '$class'})):destroyAndClear(Target_N69070, (fun(Target_N69095) -> (get({Target_N69095, '$class'})):getOwnedWaypointList(Target_N69095) end)((get({This, '$class'})):getWaypointBehavior(This))) end)('RTSLayerUtil':getInstance());
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'RTSLayer':setDestroyed(This, Argument1).

getParentLayer(This) ->
        get({This, parentLayer}).

setParentLayer(This, ParentLayer) ->
        put({This, parentLayer}, ParentLayer).

getWaypointBehavior(This) ->
        get({This, waypointBehaviorBase}).

setWaypointBehavior(This, UnitWaypointHelper) ->
        put({This, waypointBehaviorBase}, UnitWaypointHelper).

getWaypointLogHelper(This) ->
        get({This, waypointLogHelperP}).

getWaypoint2LogHelper(This) ->
        get({This, waypoint2LogHelperP}).

getWaypointRunnableLogHelper(This) ->
        get({This, waypointRunnableLogHelperP}).

shouldAddWaypointFromBuilding(This) ->
        try
        case (get({This, parentLayer}) =/= get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))) of
            true ->
            ParentAdvancedRTSGameLayer = get({This, parentLayer}),
            case ((get({ParentAdvancedRTSGameLayer, '$class'})):getType(ParentAdvancedRTSGameLayer) =/= 1) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isWaypointListEmptyOrOnlyTargets(This) ->
        try
        case ((get({This, '$class'})):getType(This) =/= 1) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        try
        GeographicMapCellPosition = (get({This, '$class'})):getCurrentGeographicMapCellPosition(This),
        BuildingDirection = (fun(Target_N69965) -> (get({Target_N69965, '$class'})):getDirectionFromCellPositionToAdjacentCellPosition(Target_N69965, GeographicMapCellPosition, CellPosition) end)('GeographicMapDirectionUtil':getInstance()),
        AngleInfo = (fun(Target_N70046) -> (get({Target_N70046, '$class'})):getAngleInfoP(Target_N70046) end)((get({This, '$class'})):getRotationAnimationInterface(This)),
        Angle = (fun(Target_N70099) -> (get({Target_N70099, '$class'})):adjustAngleToFrameAngle(Target_N70099, ((get({AngleInfo, '$class'})):getAngle(AngleInfo) + 90)) end)('FrameUtil':getInstance()),
        GameKeyEventFactory = 'GameKeyEventFactory':getInstance(),
        case (BuildingDirection =:= get({'DirectionFactory':getInstance(), 'UP'})) of
            true ->
            (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingAbove(get({This, rtsLayer2LogHelper}), This),
            case ((Angle > 180) andalso (Angle < 360)) of
                true ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseLeft(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N71819) -> (get({Target_N71819, '$class'})):add(Target_N71819, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'LEFT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle =< 190) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseRight(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N71671) -> (get({Target_N71671, '$class'})):add(Target_N71671, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'RIGHT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle >= 170) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= get({'DirectionFactory':getInstance(), 'DOWN'})) of
            true ->
            (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingDown(get({This, rtsLayer2LogHelper}), This),
            case ((Angle > 180) andalso (Angle < 360)) of
                true ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseLeft(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N71435) -> (get({Target_N71435, '$class'})):add(Target_N71435, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'RIGHT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 315) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseRight(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N71287) -> (get({Target_N71287, '$class'})):add(Target_N71287, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'LEFT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle < 45) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= get({'DirectionFactory':getInstance(), 'LEFT'})) of
            true ->
            (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingLeft(get({This, rtsLayer2LogHelper})),
            case ((Angle > 90) andalso (Angle < 270)) of
                true ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseDown(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N71055) -> (get({Target_N71055, '$class'})):add(Target_N71055, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'LEFT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle < 135) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseUp(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N70907) -> (get({Target_N70907, '$class'})):add(Target_N70907, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'RIGHT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 45) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= get({'DirectionFactory':getInstance(), 'RIGHT'})) of
            true ->
            (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingRight(get({This, rtsLayer2LogHelper})),
            case ((Angle > 90) andalso (Angle < 270)) of
                true ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseDown(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N70677) -> (get({Target_N70677, '$class'})):add(Target_N70677, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'RIGHT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 225) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (get({get({This, rtsLayer2LogHelper}), '$class'})):buildingChaseUp(get({This, rtsLayer2LogHelper}), This, Angle),
                (fun(Target_N70507) -> (get({Target_N70507, '$class'})):add(Target_N70507, (get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, get(allbinary_java:static_key('Canvas', 'LEFT')))) end)((get({This, '$class'})):getGameKeyEventList(This)),
                case ((Angle < 315) andalso (Angle > 180)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            throw({'$return', true})
        end
        end
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getSurroundingGeographicMapCellPositionList(This) ->
        GeographicMapCompositeInterface = get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (get({get({This, geographicMapCellPositionAreaBase}), '$class'})):update(get({This, geographicMapCellPositionAreaBase}), GeographicMapInterface),
        (get({get({This, geographicMapCellPositionAreaBase}), '$class'})):getSurroundingGeographicMapCellPositionList(get({This, geographicMapCellPositionAreaBase})).

setSelected(This, Selected) when is_boolean(Selected) ->
        'RTSLayer':setSelected(This, Selected),
        case get({This, debug}) of
            true ->
            case Selected of
                true ->
                put({This, waypointLogHelperP}, 'WaypointSelectedLogHelper':getInstance()),
                put({This, waypoint2LogHelperP}, 'Waypoint2SelectedLogHelper':getInstance()),
                put({This, waypointRunnableLogHelperP}, 'WaypointRunnableSelectedLogHelper':getInstance());
                false ->
                put({This, waypointLogHelperP}, 'WaypointLogHelper':getInstance()),
                put({This, waypoint2LogHelperP}, 'Waypoint2LogHelper':getInstance()),
                put({This, waypointRunnableLogHelperP}, 'WaypointRunnableLogHelper':getInstance())
            end;
            false -> ok
        end;
setSelected(This, Argument1) ->
    'RTSLayer':setSelected(This, Argument1).

onDestroyed(This, DestroyedEvent) ->
        try
            LayerInterface = (get({DestroyedEvent, '$class'})):getLayerInterface(DestroyedEvent),
            case (LayerInterface =:= This) of
                true ->
                (fun(Target_N72681) -> (get({Target_N72681, '$class'})):removeListener(Target_N72681, This) end)('DestroyedEventHandler':getInstance()),
                Waypoint = (fun(Target_N72726) -> (get({Target_N72726, '$class'})):getWaypoint(Target_N72726) end)((get({This, '$class'})):getWaypointBehavior(This)),
                (get({Waypoint, '$class'})):reset(Waypoint);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onDestroyed", E)
        end.

