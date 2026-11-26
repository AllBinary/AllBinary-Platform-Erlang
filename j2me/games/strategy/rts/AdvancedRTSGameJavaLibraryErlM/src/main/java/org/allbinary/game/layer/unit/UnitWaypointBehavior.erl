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
% import org.allbinary.game.input.form.PrimaryWaypointHelper
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.SensorAction
% import org.allbinary.game.layer.SensorActionFactory
% import org.allbinary.game.layer.WaypointBehaviorBase
% import org.allbinary.game.layer.building.BuildingLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.string.CommonSeps
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('UnitWaypointBehavior').
-allbinary_package('org.allbinary.game.layer.unit').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WaypointEventListenerInterface
-allbinary_super(['WaypointBehaviorBase']).
-allbinary_implements(['WaypointEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointBehaviorBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, unitWaypointStrings}, 'UnitWaypointStrings':getInstance()),
    erlang:put({This, longWeaponRange}, 0),
    erlang:put({This, sensorAction}, erlang:get({'SensorActionFactory':getInstance(), 'ATTACK'})),
    allbinary_java:init_field(This, completeTimeDelayHelper, undefined),
    allbinary_java:init_field(This, currentGeographicMapCellHistoryP, undefined),
    erlang:put({This, lastPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    erlang:put({This, currentPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
    allbinary_java:init_field(This, 'FAKE_WAYPOINT_LAYER', undefined),
    allbinary_java:init_field(This, targetList, undefined),
    allbinary_java:init_field(This, possibleTargetList, undefined),
    allbinary_java:init_field(This, associatedAdvancedRTSGameLayer, undefined),
    erlang:put({This, moving}, false),
    erlang:put({This, movingFromStopped}, false),
    erlang:put({This, waypointPathsListP}, (fun(Target_N66925) -> (erlang:get({Target_N66925, '$class'})):getImmutableInstance(Target_N66925) end)('BasicArrayListUtil':getInstance())),
    erlang:put({This, currentTargetDistance}, 'Integer':'MAX_VALUE'()),
    erlang:put({This, currentTargetLayerInterfaceP}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    allbinary_java:init_field(This, trackingWaypoint, false),
    erlang:put({This, repeatedToLong}, 'TimeDelayHelper':new(22000)),
    ok.


new(AssociatedAdvancedRTSGameLayer, FakeWaypoint) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AssociatedAdvancedRTSGameLayer, FakeWaypoint),
    This.

'$init'(This, AssociatedAdvancedRTSGameLayer, FakeWaypoint) ->
    'WaypointBehaviorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, associatedAdvancedRTSGameLayer}, AssociatedAdvancedRTSGameLayer),
        erlang:put({This, completeTimeDelayHelper}, 'TimeDelayHelper':new(30000)),
        erlang:put({This, targetList}, 'BasicArrayListD':new()),
        erlang:put({This, possibleTargetList}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):setWaypointPathsList(This, (fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):getImmutableInstance(Target_N67232) end)('BasicArrayListUtil':getInstance())),
        erlang:put({This, currentGeographicMapCellHistoryP}, 'GeographicMapCellHistory':new()),
        erlang:put({This, 'FAKE_WAYPOINT_LAYER'}, FakeWaypoint).

initRange(This, WeaponRange) when is_integer(WeaponRange) ->
        erlang:put({This, longWeaponRange}, (WeaponRange div 2));
initRange(This, Argument1) ->
    'WaypointBehaviorBase':initRange(This, Argument1).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onWaypointEvent(This, Event) ->
        AdvancedRTSGameLayer = (erlang:get({Event, '$class'})):getRtsLayer(Event),
        (fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):onWaypointEvent(Target_N67652, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
        case (fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):isSelected(Target_N67705) end)(erlang:get({This, associatedAdvancedRTSGameLayer})) of
            true ->
            (erlang:get({This, '$class'})):addWaypointFromUser(This, AdvancedRTSGameLayer);
            false ->
            case (erlang:get({AdvancedRTSGameLayer, '$class'})):shouldAddWaypointFromBuilding(AdvancedRTSGameLayer) of
            true ->
            (erlang:get({This, '$class'})):addWaypointFromBuilding(This, AdvancedRTSGameLayer);
            false -> ok
        end
        end.

% throws Exception
addWaypointFromUser(This, AdvancedRTSGameLayer) ->
        ok.

% throws Exception
addWaypointFromBuilding(This, AdvancedRTSGameLayer) ->
        case ((AdvancedRTSGameLayer =:= (fun(Target_N67967) -> (erlang:get({Target_N67967, '$class'})):getWaypointLayer(Target_N67967) end)('PrimaryWaypointHelper':getInstance())) orelse ((erlang:get({AdvancedRTSGameLayer, '$class'})):getParentLayer(AdvancedRTSGameLayer) =:= (fun(Target_N68012) -> (erlang:get({Target_N68012, '$class'})):getParentLayer(Target_N68012) end)(erlang:get({This, associatedAdvancedRTSGameLayer})))) of
            true ->
            case (not (fun(Target_N68045) -> (erlang:get({Target_N68045, '$class'})):contains(Target_N68045, AdvancedRTSGameLayer) end)(erlang:get({This, targetList}))) of
                true ->
                (fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):addWaypointFromBuilding(Target_N68084, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
                case (erlang:get({AdvancedRTSGameLayer, '$class'})):isDestroyed(AdvancedRTSGameLayer) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", AdvancedRTSGameLayer])});
                    false -> ok
                end,
                (fun(Target_N68200) -> (erlang:get({Target_N68200, '$class'})):add(Target_N68200, AdvancedRTSGameLayer) end)(erlang:get({This, targetList})),
                (fun(Target_N68234) -> (erlang:get({Target_N68234, '$class'})):addWaypointFromBuildingList(Target_N68234, erlang:get({This, associatedAdvancedRTSGameLayer}), AdvancedRTSGameLayer, erlang:get({This, targetList})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP}));
                false -> ok
            end;
            false -> ok
        end.

isWaypointListEmptyOrOnlyTargets(This) ->
        false.

% throws Exception
insertWaypoint(This, Index, RtsLayer) when is_integer(Index) ->
        try
        case (erlang:get({This, '$class'})):canInsertWaypoint(This, Index, RtsLayer) of
            true ->
            (fun(Target_N68450) -> (erlang:get({Target_N68450, '$class'})):insertWaypoint(Target_N68450, erlang:get({This, associatedAdvancedRTSGameLayer}), Index, RtsLayer, (erlang:get({This, '$class'})):getName(This)) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
            case (erlang:get({RtsLayer, '$class'})):isDestroyed(RtsLayer) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["Trying to add a dead: ", RtsLayer])});
                false -> ok
            end,
            (fun(Target_N68585) -> (erlang:get({Target_N68585, '$class'})):addAt(Target_N68585, Index, RtsLayer) end)(erlang:get({This, targetList})),
            (fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):insertWaypointList(Target_N68627, erlang:get({This, associatedAdvancedRTSGameLayer}), Index, RtsLayer, (erlang:get({This, '$class'})):getName(This), erlang:get({This, targetList})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
insertWaypoint(This, Argument1, Argument2) ->
    'WaypointBehaviorBase':insertWaypoint(This, Argument1, Argument2).

move(This) ->
        case (erlang:get({This, '$class'})):isMoving(This) of
            true ->
            (erlang:get({This, '$class'})):setMovingFromStopped(This, false);
            false ->
            (erlang:get({This, '$class'})):setMovingFromStopped(This, true)
        end,
        (erlang:get({This, '$class'})):setMoving(This, false).

% throws Exception
setRandomGeographicMapCellHistory(This, PathsList) ->
        Size = (erlang:get({PathsList, '$class'})):size(PathsList),
        (fun(Target_N68979) -> (erlang:get({Target_N68979, '$class'})):setRandomGeographicMapCellHistoryList(Target_N68979, erlang:get({This, associatedAdvancedRTSGameLayer}), PathsList) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
        case (Size > 0) of
            true ->
            GeographicMapCellPositionBasicArrayList = (fun(Target_N69075) -> (erlang:get({Target_N69075, '$class'})):getRandom(Target_N69075, PathsList) end)('BasicArrayListUtil':getInstance()),
            (erlang:get({This, '$class'})):setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList);
            false -> ok
        end.

% throws Exception
setGeographicMapCellHistoryPath(This, GeographicMapCellPositionBasicArrayList) ->
        erlang:put({This, lastPathGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        case erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), showMoreCaptionStates}) of
            true ->
            (fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):update(Target_N69293, erlang:get({erlang:get({This, unitWaypointStrings}), 'PATHING'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})) end)((fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):getCaptionAnimationHelper(Target_N69300) end)(erlang:get({This, associatedAdvancedRTSGameLayer})));
            false -> ok
        end,
        (fun(Target_N69373) -> (erlang:get({Target_N69373, '$class'})):init(Target_N69373) end)(erlang:get({This, currentGeographicMapCellHistoryP})),
        (fun(Target_N69396) -> (erlang:get({Target_N69396, '$class'})):init(Target_N69396, erlang:get({This, currentGeographicMapCellHistoryP}), GeographicMapCellPositionBasicArrayList) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        (erlang:get({This, '$class'})):setTrackingWaypoint(This, true),
        (fun(Target_N69463) -> (erlang:get({Target_N69463, '$class'})):setStartTimeTNT(Target_N69463) end)((erlang:get({This, '$class'})):getCompleteTimeDelayHelper(This)).

canInsertWaypoint(This, Index, RtsLayer) when is_integer(Index) ->
        try
        case ((fun(Target_N69553) -> (erlang:get({Target_N69553, '$class'})):size(Target_N69553) end)(erlang:get({This, targetList})) > 4) of
            true ->
            ok;
            false ->
            case (fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):contains(Target_N69580, RtsLayer) end)(erlang:get({This, targetList})) of
            true ->
            ok;
            false ->
            throw({'$return', true})
        end
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
canInsertWaypoint(This, Argument1, Argument2) ->
    'WaypointBehaviorBase':canInsertWaypoint(This, Argument1, Argument2).

% throws Exception
addBuildingChase(This, AllbinaryLayer, CellPosition) ->
        ok.

% throws Exception
moveAwayFromBuilding(This, BuildingLayer) ->
        GeographicMapCellPosition = (fun(Target_N69815) -> (erlang:get({Target_N69815, '$class'})):getCurrentGeographicMapCellPosition(Target_N69815) end)(erlang:get({This, associatedAdvancedRTSGameLayer})),
        List = (fun(Target_N69868) -> (erlang:get({Target_N69868, '$class'})):getOccupyingGeographicMapCellPositionList(Target_N69868) end)(erlang:get({BuildingLayer, geographicMapCellPositionAreaBase})),
        case (erlang:get({List, '$class'})):contains(List, GeographicMapCellPosition) of
            true ->
            case (erlang:get({This, '$class'})):insertWaypoint(This, 0, erlang:get({This, 'FAKE_WAYPOINT_LAYER'})) of
                true ->
                (fun(Target_N69983) -> (erlang:get({Target_N69983, '$class'})):moveAwayFromBuilding(Target_N69983, erlang:get({This, associatedAdvancedRTSGameLayer})) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
                (erlang:get({This, '$class'})):setCurrentTargetLayerInterface(This, erlang:get({This, 'FAKE_WAYPOINT_LAYER'})),
                PathsList = (erlang:get({BuildingLayer, '$class'})):getMoveOutOfBuildAreaPath(BuildingLayer, GeographicMapCellPosition),
                (fun(Target_N70130) -> (erlang:get({Target_N70130, '$class'})):setClosestGeographicMapCellHistory(Target_N70130, PathsList) end)(erlang:get({This, associatedAdvancedRTSGameLayer}));
                false -> ok
            end;
            false -> ok
        end.

needToMove(This) ->
        try
        (fun(Target_N70290) -> (erlang:get({Target_N70290, '$class'})):needToMove(Target_N70290, erlang:get({This, associatedAdvancedRTSGameLayer}), This) end)(erlang:get({erlang:get({This, associatedAdvancedRTSGameLayer}), waypointLogHelperP})),
        case (((erlang:get({This, '$class'})):isTrackingWaypoint(This) orelse (erlang:get({This, sensorAction}) =:= erlang:get({'SensorActionFactory':getInstance(), 'EVADE'}))) orelse (((erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) andalso ((erlang:get({This, '$class'})):getCurrentTargetDistance(This) >= (erlang:get({This, longWeaponRange}) + (fun(Target_N70467) -> (erlang:get({Target_N70467, '$class'})):getHalfHeight(Target_N70467) end)(erlang:get({This, currentTargetLayerInterfaceP}))))))) of
            true ->
            (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):setStartTimeTNT(Target_N70499) end)(erlang:get({This, repeatedToLong})),
            throw({'$return', true});
            false -> ok
        end,
        case (fun(Target_N70533) -> (erlang:get({Target_N70533, '$class'})):isTimeTNT(Target_N70533) end)(erlang:get({This, repeatedToLong})) of
            true ->
            Message = allbinary_java:string_concat(["Repeating too long: ", (erlang:get({This, '$class'})):getMovementLogicAsString(This)]),
            'ForcedLogUtil':log(Message, erlang:get({This, associatedAdvancedRTSGameLayer}));
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMovementLogicAsString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "isTrackingWaypoint: "),
        (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, (erlang:get({This, '$class'})):isTrackingWaypoint(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " sensorAction: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sensorAction}), name})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " getCurrentTargetLayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70924) -> (erlang:get({Target_N70924, '$class'})):toString(Target_N70924, erlang:get({This, currentTargetLayerInterfaceP})) end)('StringUtil':getInstance())),
        case (erlang:get({This, currentTargetLayerInterfaceP}) =/= 'CollidableDestroyableDamageableLayer':getNullInstance()) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Target Range: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getCurrentTargetDistance(This)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " >= "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, longWeaponRange}) + (fun(Target_N71128) -> (erlang:get({Target_N71128, '$class'})):getHalfHeight(Target_N71128) end)(erlang:get({This, currentTargetLayerInterfaceP})))));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

isMovingFromStopped(This) ->
        erlang:get({This, movingFromStopped}).

setMovingFromStopped(This, MovingFromStopped) when is_boolean(MovingFromStopped) ->
        erlang:put({This, movingFromStopped}, MovingFromStopped);
setMovingFromStopped(This, Argument1) ->
    'WaypointBehaviorBase':setMovingFromStopped(This, Argument1).

setWaypointPathsList(This, WaypointPathsList) ->
        erlang:put({This, waypointPathsListP}, WaypointPathsList).

getWaypointPathsList(This) ->
        erlang:get({This, waypointPathsListP}).

isMoving(This) ->
        erlang:get({This, moving}).

setMoving(This, Moving) when is_boolean(Moving) ->
        erlang:put({This, moving}, Moving);
setMoving(This, Argument1) ->
    'WaypointBehaviorBase':setMoving(This, Argument1).

isTrackingWaypoint(This) ->
        erlang:get({This, trackingWaypoint}).

getPossibleTargetList(This) ->
        erlang:get({This, possibleTargetList}).

setLastPathGeographicMapCellPosition(This, LastPathGeographicMapCellPosition) ->
        erlang:put({This, lastPathGeographicMapCellPosition}, LastPathGeographicMapCellPosition).

getLastPathGeographicMapCellPosition(This) ->
        erlang:get({This, lastPathGeographicMapCellPosition}).

setCurrentPathGeographicMapCellPosition(This, CurrentPathGeographicMapCellPosition) ->
        erlang:put({This, currentPathGeographicMapCellPosition}, CurrentPathGeographicMapCellPosition).

getCurrentPathGeographicMapCellPosition(This) ->
        erlang:get({This, currentPathGeographicMapCellPosition}).

setSensorAction(This, SensorAction) ->
        erlang:put({This, sensorAction}, SensorAction).

getSensorAction(This) ->
        erlang:get({This, sensorAction}).

setCurrentTargetLayerInterface(This, CurrentTargetLayerInterface) ->
        erlang:put({This, currentTargetLayerInterfaceP}, CurrentTargetLayerInterface).

getCurrentTargetLayerInterface(This) ->
        erlang:get({This, currentTargetLayerInterfaceP}).

setCurrentTargetDistance(This, CurrentTargetDistance) when is_integer(CurrentTargetDistance) ->
        erlang:put({This, currentTargetDistance}, CurrentTargetDistance);
setCurrentTargetDistance(This, Argument1) ->
    'WaypointBehaviorBase':setCurrentTargetDistance(This, Argument1).

getCurrentTargetDistance(This) ->
        erlang:get({This, currentTargetDistance}).

getCompleteTimeDelayHelper(This) ->
        erlang:get({This, completeTimeDelayHelper}).

getCurrentGeographicMapCellHistory(This) ->
        erlang:get({This, currentGeographicMapCellHistoryP}).

setTrackingWaypoint(This, TrackingWaypoint) when is_boolean(TrackingWaypoint) ->
        erlang:put({This, trackingWaypoint}, TrackingWaypoint);
setTrackingWaypoint(This, Argument1) ->
    'WaypointBehaviorBase':setTrackingWaypoint(This, Argument1).

