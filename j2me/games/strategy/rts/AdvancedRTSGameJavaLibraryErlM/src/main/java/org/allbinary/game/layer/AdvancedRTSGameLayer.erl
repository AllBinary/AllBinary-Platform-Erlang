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
% import javax.microedition.lcdui.MidpCanvas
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
% import org.allbinary.game.identification.GameGroup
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
% import org.allbinary.graphics.GameRectangle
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
    erlang:put({This, parentLayer}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    erlang:put({This, waypointBehaviorBase}, 'NullTickable':getInstance()),
    ok.


% throws Exception
createSimulated() ->
        NullAnimationInterfaceFactoryInterface = 'NullAnimationFactory':getFactoryInstance(),
        NullIndexedAnimationInterfaceFactoryInterface = 'NullIndexedAnimationFactory':getFactoryInstance(),
        'AdvancedRTSGameLayer':new(erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), 'AdvancedRTSProperties':createPropertiesSimulated(), erlang:get({'GroupFactory':getInstance(), 'NULL_GROUP_ARRAY'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Health', 'NULL_HEALTH')), 'NullRTSFormInputFactory':getInstance(), NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullAnimationInterfaceFactoryInterface, NullIndexedAnimationInterfaceFactoryInterface, 'NullIndexedAnimationFactory':getFactoryInstance(), erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')), 0, 0, 'TileLayerPositionIntoViewPosition':new()).

new(RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
    This.

'$init'(This, RemoteInfo, ParentLayer, AdvancedRTSProperties, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        'RTSLayer':'$init'(This, RemoteInfo, GroupInterface, RootName, Name, HealthInterface, RtsFormInput, AnimationInterfaceFactoryInterface, EmptyAnimationInterfaceFactoryInterface, BaseAnimationInterfaceFactoryInterface, BuildAnimationInterfaceFactoryInterface, VerticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y, ViewPosition),
        init_fields(This),
        (erlang:get({This, '$class'})):setVisible(This, false),
        (erlang:get({This, '$class'})):setWaypointBehavior(This, 'WaypointBehaviorBase':new()),
        erlang:put({This, shakeListener}, erlang:get({AdvancedRTSProperties, shakeListener})),
        erlang:put({This, vibration}, erlang:get({AdvancedRTSProperties, vibration})),
        erlang:put({This, duration}, erlang:get({AdvancedRTSProperties, duration})),
        (erlang:get({This, '$class'})):setParentLayer(This, ParentLayer).

% throws Exception
updateWaypointBehavior(This, GeographicMapInterface) ->
        'RTSLayer':updateWaypointBehavior(This, GeographicMapInterface),
        (fun(Target_N68398) -> (erlang:get({Target_N68398, '$class'})):setAllBinaryGameLayerManager(Target_N68398, erlang:get({This, allBinaryGameLayerManagerP})) end)((fun(Target_N68405) -> (erlang:get({Target_N68405, '$class'})):getWaypoint(Target_N68405) end)((erlang:get({This, '$class'})):getWaypointBehavior(This))).

initVisibility(This, RtsPlayerLayerInterface) ->
        AdvancedRTSPlayerLayerInterface = RtsPlayerLayerInterface,
        case ((erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):isLocalPlayer(AdvancedRTSPlayerLayerInterface) orelse ((erlang:get({AdvancedRTSPlayerLayerInterface, '$class'})):getGameType(AdvancedRTSPlayerLayerInterface) =:= erlang:get({'GameTypeFactory':getInstance(), 'BOT'}))) of
            true ->
            (erlang:get({This, '$class'})):setVisible(This, true);
            false ->
            (erlang:get({This, '$class'})):setVisible(This, false)
        end.

% throws Exception
construct(This, RtsPlayerLayerInterface) ->
        'RTSLayer':construct(This, RtsPlayerLayerInterface),
        (erlang:get({This, '$class'})):initVisibility(This, RtsPlayerLayerInterface),
        (fun(Target_N68793) -> (erlang:get({Target_N68793, '$class'})):addListenerInterface(Target_N68793, (fun(Target_N68818) -> (erlang:get({Target_N68818, '$class'})):getWaypoint(Target_N68818) end)((erlang:get({This, '$class'})):getWaypointBehavior(This))) end)('BuildingEventHandler':getInstance()).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'RTSLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N68955) -> (erlang:get({Target_N68955, '$class'})):removeListener(Target_N68955, (fun(Target_N68980) -> (erlang:get({Target_N68980, '$class'})):getWaypoint(Target_N68980) end)((erlang:get({This, '$class'})):getWaypointBehavior(This))) end)('BuildingEventHandler':getInstance()),
            (fun(Target_N69005) -> (erlang:get({Target_N69005, '$class'})):removeListener(Target_N69005, This) end)('BuildingEventHandler':getInstance()),
            (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):addListener(Target_N69039, This) end)('DestroyedEventHandler':getInstance()),
            (fun(Target_N69073) -> (erlang:get({Target_N69073, '$class'})):destroyAndClear(Target_N69073, (fun(Target_N69098) -> (erlang:get({Target_N69098, '$class'})):getOwnedWaypointList(Target_N69098) end)((erlang:get({This, '$class'})):getWaypointBehavior(This))) end)('RTSLayerUtil':getInstance());
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'RTSLayer':setDestroyed(This, Argument1).

getParentLayer(This) ->
        erlang:get({This, parentLayer}).

setParentLayer(This, ParentLayer) ->
        erlang:put({This, parentLayer}, ParentLayer).

getWaypointBehavior(This) ->
        erlang:get({This, waypointBehaviorBase}).

setWaypointBehavior(This, UnitWaypointHelper) ->
        erlang:put({This, waypointBehaviorBase}, UnitWaypointHelper).

getWaypointLogHelper(This) ->
        erlang:get({This, waypointLogHelperP}).

getWaypoint2LogHelper(This) ->
        erlang:get({This, waypoint2LogHelperP}).

getWaypointRunnableLogHelper(This) ->
        erlang:get({This, waypointRunnableLogHelperP}).

shouldAddWaypointFromBuilding(This) ->
        try
        case (erlang:get({This, parentLayer}) =/= erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))) of
            true ->
            ParentAdvancedRTSGameLayer = erlang:get({This, parentLayer}),
            case ((erlang:get({ParentAdvancedRTSGameLayer, '$class'})):getType(ParentAdvancedRTSGameLayer) =/= 1) of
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
        case ((erlang:get({This, '$class'})):getType(This) =/= 1) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
buildingChase(This, AllbinaryLayer, CellPosition) ->
        try
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getCurrentGeographicMapCellPosition(This),
        BuildingDirection = (fun(Target_N69968) -> (erlang:get({Target_N69968, '$class'})):getDirectionFromCellPositionToAdjacentCellPosition(Target_N69968, GeographicMapCellPosition, CellPosition) end)('GeographicMapDirectionUtil':getInstance()),
        AngleInfo = (fun(Target_N70049) -> (erlang:get({Target_N70049, '$class'})):getAngleInfoP(Target_N70049) end)((erlang:get({This, '$class'})):getRotationAnimationInterface(This)),
        Angle = (fun(Target_N70102) -> (erlang:get({Target_N70102, '$class'})):adjustAngleToFrameAngle(Target_N70102, ((erlang:get({AngleInfo, '$class'})):getAngle(AngleInfo) + 90)) end)('FrameUtil':getInstance()),
        GameKeyEventFactory = 'GameKeyEventFactory':getInstance(),
        case (BuildingDirection =:= erlang:get({'DirectionFactory':getInstance(), 'UP'})) of
            true ->
            (fun(Target_N71563) -> (erlang:get({Target_N71563, '$class'})):buildingAbove(Target_N71563, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            case ((Angle > 180) andalso (Angle < 360)) of
                true ->
                (fun(Target_N71792) -> (erlang:get({Target_N71792, '$class'})):buildingChaseLeft(Target_N71792, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N71829) -> (erlang:get({Target_N71829, '$class'})):add(Target_N71829, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle =< 190) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (fun(Target_N71643) -> (erlang:get({Target_N71643, '$class'})):buildingChaseRight(Target_N71643, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N71680) -> (erlang:get({Target_N71680, '$class'})):add(Target_N71680, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle >= 170) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= erlang:get({'DirectionFactory':getInstance(), 'DOWN'})) of
            true ->
            (fun(Target_N71181) -> (erlang:get({Target_N71181, '$class'})):buildingDown(Target_N71181, This) end)(erlang:get({This, rtsLayer2LogHelper})),
            case ((Angle > 180) andalso (Angle < 360)) of
                true ->
                (fun(Target_N71406) -> (erlang:get({Target_N71406, '$class'})):buildingChaseLeft(Target_N71406, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N71443) -> (erlang:get({Target_N71443, '$class'})):add(Target_N71443, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 315) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (fun(Target_N71257) -> (erlang:get({Target_N71257, '$class'})):buildingChaseRight(Target_N71257, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N71294) -> (erlang:get({Target_N71294, '$class'})):add(Target_N71294, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle < 45) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= erlang:get({'DirectionFactory':getInstance(), 'LEFT'})) of
            true ->
            (fun(Target_N70801) -> (erlang:get({Target_N70801, '$class'})):buildingLeft(Target_N70801) end)(erlang:get({This, rtsLayer2LogHelper})),
            case ((Angle > 90) andalso (Angle < 270)) of
                true ->
                (fun(Target_N71024) -> (erlang:get({Target_N71024, '$class'})):buildingChaseDown(Target_N71024, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N71061) -> (erlang:get({Target_N71061, '$class'})):add(Target_N71061, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle < 135) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (fun(Target_N70875) -> (erlang:get({Target_N70875, '$class'})):buildingChaseUp(Target_N70875, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N70912) -> (erlang:get({Target_N70912, '$class'})):add(Target_N70912, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 45) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
            end;
            false ->
            case (BuildingDirection =:= erlang:get({'DirectionFactory':getInstance(), 'RIGHT'})) of
            true ->
            (fun(Target_N70399) -> (erlang:get({Target_N70399, '$class'})):buildingRight(Target_N70399) end)(erlang:get({This, rtsLayer2LogHelper})),
            case ((Angle > 90) andalso (Angle < 270)) of
                true ->
                (fun(Target_N70644) -> (erlang:get({Target_N70644, '$class'})):buildingChaseDown(Target_N70644, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N70681) -> (erlang:get({Target_N70681, '$class'})):add(Target_N70681, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
                case (Angle > 225) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end;
                false ->
                (fun(Target_N70473) -> (erlang:get({Target_N70473, '$class'})):buildingChaseUp(Target_N70473, This, Angle) end)(erlang:get({This, rtsLayer2LogHelper})),
                (fun(Target_N70510) -> (erlang:get({Target_N70510, '$class'})):add(Target_N70510, (erlang:get({GameKeyEventFactory, '$class'})):getInstanceForKey(GameKeyEventFactory, This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')))) end)((erlang:get({This, '$class'})):getGameKeyEventList(This)),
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
        GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        (fun(Target_N72166) -> (erlang:get({Target_N72166, '$class'})):update(Target_N72166, GeographicMapInterface) end)(erlang:get({This, geographicMapCellPositionAreaBase})),
        (fun(Target_N72200) -> (erlang:get({Target_N72200, '$class'})):getSurroundingGeographicMapCellPositionList(Target_N72200) end)(erlang:get({This, geographicMapCellPositionAreaBase})).

setSelected(This, Selected) when is_boolean(Selected) ->
        'RTSLayer':setSelected(This, Selected),
        case erlang:get({This, debug}) of
            true ->
            case Selected of
                true ->
                erlang:put({This, waypointLogHelperP}, 'WaypointSelectedLogHelper':getInstance()),
                erlang:put({This, waypoint2LogHelperP}, 'Waypoint2SelectedLogHelper':getInstance()),
                erlang:put({This, waypointRunnableLogHelperP}, 'WaypointRunnableSelectedLogHelper':getInstance());
                false ->
                erlang:put({This, waypointLogHelperP}, 'WaypointLogHelper':getInstance()),
                erlang:put({This, waypoint2LogHelperP}, 'Waypoint2LogHelper':getInstance()),
                erlang:put({This, waypointRunnableLogHelperP}, 'WaypointRunnableLogHelper':getInstance())
            end;
            false -> ok
        end;
setSelected(This, Argument1) ->
    'RTSLayer':setSelected(This, Argument1).

onDestroyed(This, DestroyedEvent) ->
        try
            LayerInterface = (erlang:get({DestroyedEvent, '$class'})):getLayerInterface(DestroyedEvent),
            case (LayerInterface =:= This) of
                true ->
                (fun(Target_N72692) -> (erlang:get({Target_N72692, '$class'})):removeListener(Target_N72692, This) end)('DestroyedEventHandler':getInstance()),
                Waypoint = (fun(Target_N72737) -> (erlang:get({Target_N72737, '$class'})):getWaypoint(Target_N72737) end)((erlang:get({This, '$class'})):getWaypointBehavior(This)),
                (erlang:get({Waypoint, '$class'})):reset(Waypoint);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72819) -> (erlang:get({Target_N72819, '$class'})):put(Target_N72819, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onDestroyed", E) end)(erlang:get({This, logUtil}))
        end.

