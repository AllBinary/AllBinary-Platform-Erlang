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
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.building.event.BuildingEventListenerInterface
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.unit.UnitWaypointBehavior
% import org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathGenerator
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('Waypoint').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BuildingEventListenerInterface
-allbinary_super(['WaypointBase']).
-allbinary_implements(['BuildingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    allbinary_java:init_field(This, ownerLayer, undefined),
    erlang:put({This, endList}, (fun(Target_N66633) -> (erlang:get({Target_N66633, '$class'})):getImmutableInstance(Target_N66633) end)(erlang:get({This, basicArrayListUtil}))),
    erlang:put({This, paths}, erlang:get({erlang:get({This, basicArrayListUtil}), 'NULL_ARRAY_OF_ARRAY'})),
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
        'WaypointBase':setAllBinaryGameLayerManager(This, AllBinaryGameLayerManager),
        GeographicMapCompositeInterface = AllBinaryGameLayerManager,
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        TiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        case (erlang:get({This, paths}) =/= erlang:get({erlang:get({This, basicArrayListUtil}), 'NULL_ARRAY_OF_ARRAY'})) of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        erlang:put({This, endList}, (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):getEndGeographicMapCellPositionList(Target_N67134) end)(erlang:get({This, ownerLayer}))),
        erlang:put({This, paths}, array:new((erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer), {default, array:new((erlang:get({TiledLayer, '$class'})):getRows(TiledLayer), {default, undefined})})),
        (erlang:get({This, '$class'})):clearPaths(This).

releaseCachedPaths(This) ->
        erlang:put({local, ?MODULE, 'N67311', columnIndex}, array:size(erlang:get({This, paths}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67311', columnIndex}, erlang:get({local, ?MODULE, 'N67311', columnIndex}) - 1), erlang:get({local, ?MODULE, 'N67311', columnIndex}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67311', rowIndex}, array:size(erlang:get({This, paths}))),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67311', rowIndex}, erlang:get({local, ?MODULE, 'N67311', rowIndex}) - 1), erlang:get({local, ?MODULE, 'N67311', rowIndex}) end >= 0) of true ->
                PathsList = array:get(erlang:get({local, ?MODULE, 'N67311', rowIndex}), array:get(erlang:get({local, ?MODULE, 'N67311', columnIndex}), erlang:get({This, paths}))),
                case (PathsList =/= (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):getImmutableInstance(Target_N67419) end)(erlang:get({This, basicArrayListUtil}))) of
                    true ->
                    (fun(Target_N67447) -> (erlang:get({Target_N67447, '$class'})):release(Target_N67447, PathsList) end)('BasicGeographicMapExtractedPathsCacheFactory':getInstance());
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)().

% throws Exception
getPathsListFromCacheOnly(This, GeographicMapCellPosition) ->
        array:get((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition), array:get((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), erlang:get({This, paths}))).

% throws Exception
getPathsListRunnable(This, GeographicMapCellPosition) ->
        erlang:put({local, ?MODULE, 'N67769', pathsList}, array:get((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition), array:get((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), erlang:get({This, paths})))),
        case (erlang:get({local, ?MODULE, 'N67769', pathsList}) =:= (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):getImmutableInstance(Target_N67870) end)(erlang:get({This, basicArrayListUtil}))) of
            true ->
            erlang:put({local, ?MODULE, 'N67769', pathsList}, (erlang:get({This, '$class'})):createPaths(This, GeographicMapCellPosition)),
            erlang:put({This, paths}, array:set((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), array:set((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition), erlang:get({local, ?MODULE, 'N67769', pathsList}), array:get((erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), erlang:get({This, paths}))), erlang:get({This, paths})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67769', pathsList}).

getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition) ->
        erlang:put({local, ?MODULE, 'N68088', endGeographicMapCellPosition}, (fun(Target_N68110) -> (erlang:get({Target_N68110, '$class'})):getRandom(Target_N68110, erlang:get({This, endList})) end)(erlang:get({This, basicArrayListUtil}))),
        case (StartGeographicMapCellPosition =:= erlang:get({local, ?MODULE, 'N68088', endGeographicMapCellPosition})) of
            true ->
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68088', endGeographicMapCellPosition}, (fun(Target_N68223) -> (erlang:get({Target_N68223, '$class'})):get(Target_N68223, Index) end)(erlang:get({This, endList}))),
                case (StartGeographicMapCellPosition =/= erlang:get({local, ?MODULE, 'N68088', endGeographicMapCellPosition})) of
                    true ->
                    throw('$break');
                    false -> ok
                end
            end, lists:seq(((fun(Target_N68332) -> (erlang:get({Target_N68332, '$class'})):size(Target_N68332) end)(erlang:get({This, endList})) - 1), 0, -1)) catch throw:'$break' -> ok end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68088', endGeographicMapCellPosition}).

% throws Exception
createPaths(This, StartGeographicMapCellPosition) ->
        try
        case ((fun(Target_N68468) -> (erlang:get({Target_N68468, '$class'})):size(Target_N68468) end)(erlang:get({This, endList})) =:= 0) of
            true ->
            throw({'$return', (fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):getImmutableInstance(Target_N68500) end)(erlang:get({This, basicArrayListUtil}))});
            false -> ok
        end,
        EndGeographicMapCellPosition = (erlang:get({This, '$class'})):getEndGeographicMapCellPosition(This, StartGeographicMapCellPosition),
        case (EndGeographicMapCellPosition =:= undefined) of
            true ->
            throw({'$return', (fun(Target_N68610) -> (erlang:get({Target_N68610, '$class'})):getImmutableInstance(Target_N68610) end)(erlang:get({This, basicArrayListUtil}))});
            false -> ok
        end,
        case (StartGeographicMapCellPosition =:= EndGeographicMapCellPosition) of
            true ->
            case (fun(Target_N68669) -> (erlang:get({Target_N68669, '$class'})):shouldHandleStartSameAsEnd(Target_N68669) end)(erlang:get({This, ownerLayer})) of
                true ->
                throw({'$return', (fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):getImmutableInstance(Target_N68754) end)(erlang:get({This, basicArrayListUtil}))});
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Start should not be End: ", (fun(Target_N68717) -> (erlang:get({Target_N68717, '$class'})):size(Target_N68717) end)(erlang:get({This, endList}))])})
            end;
            false -> ok
        end,
        GeographicMapCompositeInterface = erlang:get({This, allBinaryGameLayerManagerP}),
        GeographicMapInterface = array:get(0, (erlang:get({GeographicMapCompositeInterface, '$class'})):getGeographicMapInterface(GeographicMapCompositeInterface)),
        RaceTrackGeographicMap = GeographicMapInterface,
        RaceTrackGeographicMapCellTypeFactory = (erlang:get({RaceTrackGeographicMap, '$class'})):getGeographicMapCellTypeFactory(RaceTrackGeographicMap),
        CustomMapGenerator = (erlang:get({RaceTrackGeographicMap, '$class'})):getCustomMapGenerator(RaceTrackGeographicMap),
        (erlang:get({CustomMapGenerator, '$class'})):copyMapIntoCustomMap(CustomMapGenerator),
        erlang:put({local, ?MODULE, 'N68453', customMapArray}, (erlang:get({CustomMapGenerator, '$class'})):getCustomMapArray(CustomMapGenerator)),
        erlang:put({local, ?MODULE, 'N68453', customMapArray}, array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), array:set((erlang:get({StartGeographicMapCellPosition, '$class'})):getColumn(StartGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getStartType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({StartGeographicMapCellPosition, '$class'})):getRow(StartGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N68453', customMapArray}))), erlang:get({local, ?MODULE, 'N68453', customMapArray}))),
        erlang:put({local, ?MODULE, 'N68453', customMapArray}, array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), array:set((erlang:get({EndGeographicMapCellPosition, '$class'})):getColumn(EndGeographicMapCellPosition), (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):getEndType(RaceTrackGeographicMapCellTypeFactory), array:get((erlang:get({EndGeographicMapCellPosition, '$class'})):getRow(EndGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N68453', customMapArray}))), erlang:get({local, ?MODULE, 'N68453', customMapArray}))),
        PathFindingInfo = (fun(Target_N69317) -> (erlang:get({Target_N69317, '$class'})):getInstancePathFindingInfo(Target_N69317, RaceTrackGeographicMap, erlang:get({local, ?MODULE, 'N68453', customMapArray})) end)('PathFindingInfoFactory':getInstance()),
        List = (fun(Target_N69394) -> (erlang:get({Target_N69394, '$class'})):getInstanceNoCache(Target_N69394, GeographicMapInterface, PathFindingInfo, 2) end)('PathGenerator':getInstance()),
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
        (erlang:get({This, '$class'})):clearPaths(This).

clearPaths(This) ->
        erlang:put({local, ?MODULE, 'N69810', columnIndex}, array:size(erlang:get({This, paths}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N69810', columnIndex}, erlang:get({local, ?MODULE, 'N69810', columnIndex}) - 1), erlang:get({local, ?MODULE, 'N69810', columnIndex}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N69810', rowIndex}, array:size(erlang:get({This, paths}))),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N69810', rowIndex}, erlang:get({local, ?MODULE, 'N69810', rowIndex}) - 1), erlang:get({local, ?MODULE, 'N69810', rowIndex}) end >= 0) of true ->
                erlang:put({This, paths}, array:set(erlang:get({local, ?MODULE, 'N69810', columnIndex}), array:set(erlang:get({local, ?MODULE, 'N69810', rowIndex}), (fun(Target_N69876) -> (erlang:get({Target_N69876, '$class'})):getImmutableInstance(Target_N69876) end)(erlang:get({This, basicArrayListUtil})), array:get(erlang:get({local, ?MODULE, 'N69810', columnIndex}), erlang:get({This, paths}))), erlang:get({This, paths}))),
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)().

reset(This) ->
        (fun(Target_N70057) -> (erlang:get({Target_N70057, '$class'})):clear(Target_N70057) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
        (erlang:get({This, '$class'})):releaseCachedPaths(This).

% throws Exception
visit(This, UnitLayer) ->
        try
        case (array:get(0, (erlang:get({UnitLayer, '$class'})):getGroupInterface(UnitLayer)) =/= array:get(0, (fun(Target_N70166) -> (erlang:get({Target_N70166, '$class'})):getGroupInterface(Target_N70166) end)(erlang:get({This, ownerLayer})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (fun(Target_N70220) -> (erlang:get({Target_N70220, '$class'})):size(Target_N70220) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
        case (Size > 0) of
            true ->
            UnitWaypointBehavior = (erlang:get({UnitLayer, '$class'})):getWaypointBehavior(UnitLayer),
            try (fun Loop() -> case ((fun(Target_N70572) -> (erlang:get({Target_N70572, '$class'})):size(Target_N70572) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)) > 0) of true ->
                RtsLayer = (fun(Target_N70367) -> (erlang:get({Target_N70367, '$class'})):get(Target_N70367, 0) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This)),
                case (erlang:get({RtsLayer, '$class'})):isDestroyed(RtsLayer) of
                    true ->
                    (fun(Target_N70532) -> (erlang:get({Target_N70532, '$class'})):remove(Target_N70532, RtsLayer) end)((erlang:get({This, '$class'})):getConnectedWaypointList(This));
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

