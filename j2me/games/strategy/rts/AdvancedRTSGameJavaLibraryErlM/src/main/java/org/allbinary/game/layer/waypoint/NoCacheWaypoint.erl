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
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathGenerator
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('NoCacheWaypoint').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BuildingEventListenerInterface
-allbinary_super(['WaypointBase']).
-allbinary_implements(['BuildingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointBase', Function, Arguments).

init_fields(This) ->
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
getPathsListFromCacheOnly(This, GeographicMapCellPosition) ->
        (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):getImmutableInstance(Target_N66677) end)('BasicArrayListUtil':getInstance()).

% throws Exception
getPathsListRunnable(This, GeographicMapCellPosition) ->
        (erlang:get({This, '$class'})):createPaths(This, GeographicMapCellPosition).

% throws Exception
getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition) ->
        EndList = (fun(Target_N66904) -> (erlang:get({Target_N66904, '$class'})):getEndGeographicMapCellPositionList(Target_N66904) end)(erlang:get({This, ownerLayer})),
        erlang:put({local, ?MODULE, 'N66878', endGeographicMapCellPosition}, (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):getRandom(Target_N66953, EndList) end)('BasicArrayListUtil':getInstance())),
        case (StartGeographicMapCellPosition =:= erlang:get({local, ?MODULE, 'N66878', endGeographicMapCellPosition})) of
            true ->
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66878', endGeographicMapCellPosition}, (erlang:get({EndList, '$class'})):get(EndList, Index)),
                case (StartGeographicMapCellPosition =/= erlang:get({local, ?MODULE, 'N66878', endGeographicMapCellPosition})) of
                    true ->
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(((erlang:get({EndList, '$class'})):size(EndList) - 1), 0, -1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66878', endGeographicMapCellPosition}).

% throws Exception
createPaths(This, StartGeographicMapCellPosition) ->
        try
        EndGeographicMapCellPosition = (erlang:get({This, '$class'})):getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition),
        case (EndGeographicMapCellPosition =:= undefined) of
            true ->
            throw({'$return', (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):getImmutableInstance(Target_N67398) end)('BasicArrayListUtil':getInstance())});
            false -> ok
        end,
        case (StartGeographicMapCellPosition =:= EndGeographicMapCellPosition) of
            true ->
            case (fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):shouldHandleStartSameAsEnd(Target_N67462) end)(erlang:get({This, ownerLayer})) of
                true ->
                throw({'$return', (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):getImmutableInstance(Target_N67536) end)('BasicArrayListUtil':getInstance())});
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
        erlang:put({local, ?MODULE, 'N67303', customMapArray}, (erlang:get({CustomMapGenerator, '$class'})):getCustomMapArray(CustomMapGenerator)),
        erlang:put({local, ?MODULE, 'N67303', customMapArray}, array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getColumn(StartGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getStartType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N67303', customMapArray}))), erlang:get({local, ?MODULE, 'N67303', customMapArray}))),
        erlang:put({local, ?MODULE, 'N67303', customMapArray}, array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getColumn(EndGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getEndType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N67303', customMapArray}))), erlang:get({local, ?MODULE, 'N67303', customMapArray}))),
        PathFindingInfo = (fun(Target_N68112) -> (erlang:get({Target_N68112, '$class'})):getInstancePathFindingInfo(Target_N68112, RaceTrackGeographicMap, erlang:get({local, ?MODULE, 'N67303', customMapArray})) end)('PathFindingInfoFactory':getInstance()),
        List = (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):getInstanceNoCache(Target_N68189, GeographicMapInterface, PathFindingInfo, 2) end)('PathGenerator':getInstance()),
        case ((erlang:get({List, '$class'})):size(List) < 1) of
            true ->
            erlang:error({'Exception', "Path may have been cleared by clearing caching"});
            false -> ok
        end,
        List
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

% throws Exception
onBuildingEvent(This, Event) ->
        ok.

reset(This) ->
        (fun(Target_N68593) -> (erlang:get({Target_N68593, '$class'})):clear(Target_N68593) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)).

% throws Exception
visit(This, UnitLayer) ->
        try
        case (array:get(0, (erlang:get({UnitLayer, '$class'})):getGroupInterface(UnitLayer)) =/= array:get(0, (fun(Target_N68687) -> (erlang:get({Target_N68687, '$class'})):getGroupInterface(Target_N68687) end)(erlang:get({This, ownerLayer})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):size(Target_N68741) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
        case (Size > 0) of
            true ->
            UnitWaypointBehavior = (erlang:get({UnitLayer, '$class'})):getWaypointBehavior(UnitLayer),
            try (fun Loop() -> case ((fun(Target_N69093) -> (erlang:get({Target_N69093, '$class'})):size(Target_N69093) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)) > 0) of true ->
                RtsLayer = (fun(Target_N68888) -> (erlang:get({Target_N68888, '$class'})):get(Target_N68888, 0) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
                case (erlang:get({RtsLayer, '$class'})):isDestroyed(RtsLayer) of
                    true ->
                    (fun(Target_N69053) -> (erlang:get({Target_N69053, '$class'})):remove(Target_N69053, RtsLayer) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This));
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

