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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.building.event.BuildingEventListenerInterface
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.unit.UnitWaypointBehavior
% import org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.pathfinding.MultipassState
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathGenerator
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('MultipassNoCacheWaypoint').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BuildingEventListenerInterface
-allbinary_super(['WaypointBase']).
-allbinary_implements(['BuildingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, ownerLayer, undefined),
    ok.


new(OwnerLayer, Sound) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayer, Sound),
    This.

'$init'(This, OwnerLayer, Sound) ->
        'WaypointBase':'$init'(This, Sound),
        init_fields(This),
        erlang:put({This, ownerLayer}, OwnerLayer).

% throws Exception
setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager) ->
        'WaypointBase':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager).

releaseCachedPaths(This) ->
        ok.

% throws Exception
getPathFindingInfo(This, GeographicMapCellPosition) ->
        try
        StartGeographicMapCellPosition = GeographicMapCellPosition,
        EndGeographicMapCellPosition = (erlang:get({This, '$class'})):getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition),
        case (EndGeographicMapCellPosition =:= undefined) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('PathFindingInfo', 'NULL_PATH_FINDING_INFO'))});
            false -> ok
        end,
        case (StartGeographicMapCellPosition =:= EndGeographicMapCellPosition) of
            true ->
            case (fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):shouldHandleStartSameAsEnd(Target_N67001) end)(erlang:get({This, ownerLayer})) of
                true ->
                throw({'$return', erlang:get(allbinary_java:static_key('PathFindingInfo', 'NULL_PATH_FINDING_INFO'))});
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Start should not be End: ", EndGeographicMapCellPosition])})
            end;
            false -> ok
        end,
        GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        RaceTrackGeographicMap = GeographicMapInterface,
        RaceTrackGeographicMapCellTypeFactory = (erlang:get({RaceTrackGeographicMap, '$class'})):getGeographicMapCellTypeFactory(RaceTrackGeographicMap),
        CustomMapGenerator = (erlang:get({RaceTrackGeographicMap, '$class'})):getCustomMapGenerator(RaceTrackGeographicMap),
        (erlang:get({CustomMapGenerator, '$class'})):copyMapIntoCustomMap(CustomMapGenerator),
        erlang:put({local, ?MODULE, 'N66812', customMapArray}, (erlang:get({CustomMapGenerator, '$class'})):getCustomMapArray(CustomMapGenerator)),
        erlang:put({local, ?MODULE, 'N66812', customMapArray}, array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getColumn(StartGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getStartType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N66812', customMapArray}))), erlang:get({local, ?MODULE, 'N66812', customMapArray}))),
        erlang:put({local, ?MODULE, 'N66812', customMapArray}, array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getColumn(EndGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getEndType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N66812', customMapArray}))), erlang:get({local, ?MODULE, 'N66812', customMapArray}))),
        PathFindingInfo = (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):getInstancePathFindingInfo(Target_N67635, RaceTrackGeographicMap, erlang:get({local, ?MODULE, 'N66812', customMapArray})) end)('PathFindingInfoFactory':getInstance()),
        PathFindingInfo
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getPathsList(This, GeographicMapCellPosition, PathFindingInfo, MultipassState) ->
        try
        try
            case (PathFindingInfo =:= undefined) of
                true ->
                (fun(Target_N67820) -> (erlang:get({Target_N67820, '$class'})):putF(Target_N67820, allbinary_java:string_concat(["pathFindingInfo: ", PathFindingInfo]), This, "getPathsList") end)(erlang:get({This, logUtil})),
                throw({'$return', (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):getImmutableInstance(Target_N67870) end)('BasicArrayListUtil':getInstance())});
                false -> ok
            end,
            GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
            GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
            List = (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):createN(Target_N68035, GeographicMapInterface, PathFindingInfo, 2, MultipassState) end)('PathGenerator':getInstance()),
            case ((List =/= undefined) andalso (List =/= (fun(Target_N68145) -> (erlang:get({Target_N68145, '$class'})):getImmutableInstance(Target_N68145) end)('BasicArrayListUtil':getInstance()))) of
                true ->
                case ((erlang:get({List, '$class'})):size(List) < 1) of
                    true ->
                    erlang:error({'Exception', "Path may have been cleared by clearing caching"});
                    false -> ok
                end,
                throw({'$return', List});
                false -> ok
            end,
            throw({'$return', (fun(Target_N68257) -> (erlang:get({Target_N68257, '$class'})):getImmutableInstance(Target_N68257) end)('BasicArrayListUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):put(Target_N68347, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getPathsList", E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N68404) -> (erlang:get({Target_N68404, '$class'})):getImmutableInstance(Target_N68404) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition) ->
        EndList = (fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):getEndGeographicMapCellPositionList(Target_N68596) end)(erlang:get({This, ownerLayer})),
        erlang:put({local, ?MODULE, 'N68570', endGeographicMapCellPosition}, (fun(Target_N68645) -> (erlang:get({Target_N68645, '$class'})):getRandom(Target_N68645, EndList) end)('BasicArrayListUtil':getInstance())),
        case (StartGeographicMapCellPosition =:= erlang:get({local, ?MODULE, 'N68570', endGeographicMapCellPosition})) of
            true ->
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68570', endGeographicMapCellPosition}, (erlang:get({EndList, '$class'})):get(EndList, Index)),
                case (StartGeographicMapCellPosition =/= erlang:get({local, ?MODULE, 'N68570', endGeographicMapCellPosition})) of
                    true ->
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(((erlang:get({EndList, '$class'})):size(EndList) - 1), 0, -1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68570', endGeographicMapCellPosition}).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onBuildingEvent(This, Event) ->
        ok.

reset(This) ->
        (fun(Target_N69193) -> (erlang:get({Target_N69193, '$class'})):clear(Target_N69193) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)).

% throws Exception
visit(This, UnitLayer) ->
        try
        case (array:get(0, (erlang:get({UnitLayer, '$class'})):getGroupInterface(UnitLayer)) =/= array:get(0, (fun(Target_N69287) -> (erlang:get({Target_N69287, '$class'})):getGroupInterface(Target_N69287) end)(erlang:get({This, ownerLayer})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):size(Target_N69341) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
        case (Size > 0) of
            true ->
            UnitWaypointBehavior = (erlang:get({UnitLayer, '$class'})):getWaypointBehavior(UnitLayer),
            try (fun Loop() -> case ((fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):size(Target_N69693) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)) > 0) of true ->
                RtsLayer = (fun(Target_N69488) -> (erlang:get({Target_N69488, '$class'})):get(Target_N69488, 0) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
                case (erlang:get({RtsLayer, '$class'})):isDestroyed(RtsLayer) of
                    true ->
                    (fun(Target_N69653) -> (erlang:get({Target_N69653, '$class'})):remove(Target_N69653, RtsLayer) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This));
                    false ->
                    (erlang:get({UnitLayer, '$class'})):handleCost(UnitLayer, erlang:get({This, ownerLayer})),
                    (erlang:get({UnitWaypointBehavior, '$class'})):insertWaypoint(UnitWaypointBehavior, 0, RtsLayer),
                    throw('$break')
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

