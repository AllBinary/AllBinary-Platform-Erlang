%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.media.graphics.geography.map.racetrack.drop
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator
% import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.NullRaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapInterface
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('RaceTrackDropCellPositionGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseDropCellPositionGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseDropCellPositionGenerator', Function, Arguments).

init_fields(This) ->
    erlang:put({This, list}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, 'timeDelayHelper_pRaceTrackDropCellPositionGenerator', undefined),
    erlang:put({This, 'STRAIGHTAWAY_pRaceTrackDropCellPositionGenerator'}, 4),
    erlang:put({This, raceTrackGeographicMap}, erlang:get(allbinary_java:static_key('NullRaceTrackGeographicMap', 'NULL_RACE_TRACK_GEOGRAPHIC_MAP'))),
    erlang:put({This, raceTrackGeographicMapCellTypeFactory}, 'GeographicMapCellTypeFactory':getInstance()),
    erlang:put({This, 'basicArrayListUtil_pRaceTrackDropCellPositionGenerator'}, 'BasicArrayListUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseDropCellPositionGenerator':'$init'(This),
    init_fields(This),
        erlang:put({This, 'timeDelayHelper_pRaceTrackDropCellPositionGenerator'}, 'TimeDelayHelper':new(10000)).

init(This) ->
        (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):clear(Target_N66584) end)(erlang:get({This, list})).

% throws Exception
isDropAllowedAt(This, GeographicMapCellPosition) ->
        try
        RaceTrackGeographicMapCellType = (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getCellTypeAt(Target_N66650, GeographicMapCellPosition) end)(erlang:get({This, raceTrackGeographicMap})),
        RaceTrackGeographicMapCellTypeFactory = erlang:get({This, raceTrackGeographicMapCellTypeFactory}),
        case ((RaceTrackGeographicMapCellType =:= erlang:get({RaceTrackGeographicMapCellTypeFactory, 'HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE'})) orelse (RaceTrackGeographicMapCellType =:= erlang:get({RaceTrackGeographicMapCellTypeFactory, 'VERTICAL_STRAIGHT_ROAD_CELL_TYPE'}))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
update(This, AllBinaryGameLayerManager, GeographicMapInterface) ->
        (erlang:get({This, '$class'})):init(This),
        BaseRaceTrackGeographicMap = GeographicMapInterface,
        erlang:put({This, raceTrackGeographicMap}, BaseRaceTrackGeographicMap),
        erlang:put({This, raceTrackGeographicMapCellTypeFactory}, (erlang:get({BaseRaceTrackGeographicMap, '$class'})):getGeographicMapCellTypeFactory(BaseRaceTrackGeographicMap)),
        RoadGeographicMapCellHistory = 'RaceTrackRoadsGeographicMapCellHistoryFactory':getInstance(),
        TrackedList = (erlang:get({RoadGeographicMapCellHistory, '$class'})):getTracked(RoadGeographicMapCellHistory),
        erlang:put({local, ?MODULE, 'N66923', geographicMapCellPosition}, undefined),
        LastIndex = ((erlang:get({TrackedList, '$class'})):size(TrackedList) - 1),
        erlang:put({local, ?MODULE, 'N66923', total}, 0),
        erlang:put({local, ?MODULE, 'N66923', ahead}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66923', geographicMapCellPosition}, (erlang:get({TrackedList, '$class'})):get(TrackedList, Index)),
            erlang:put({local, ?MODULE, 'N66923', total}, 0),
            erlang:put({local, ?MODULE, 'N66923', ahead}, Index),
            try (fun Loop() -> case (erlang:get({This, '$class'})):isDropAllowedAt(This, (erlang:get({TrackedList, '$class'})):get(TrackedList, erlang:get({local, ?MODULE, 'N66923', ahead}))) of true ->
                erlang:put({local, ?MODULE, 'N66923', total}, erlang:get({local, ?MODULE, 'N66923', total}) + 1),
                case (erlang:get({local, ?MODULE, 'N66923', total}) > erlang:get({This, 'STRAIGHTAWAY_pRaceTrackDropCellPositionGenerator'})) of
                    true ->
                    (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):add(Target_N67486, erlang:get({local, ?MODULE, 'N66923', geographicMapCellPosition})) end)(erlang:get({This, list})),
                    throw('$break');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66923', ahead}, erlang:get({local, ?MODULE, 'N66923', ahead}) + 1),
                case (erlang:get({local, ?MODULE, 'N66923', ahead}) > LastIndex) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end
        end, allbinary_java:seq(LastIndex, 0 + 1, -1)),
        Size = (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):size(Target_N67716) end)(erlang:get({This, list})),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):drop(This, AllBinaryGameLayerManager, Index)
        end, allbinary_java:seq((Size - 1), 0, -1)).

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        case (fun(Target_N68023) -> (erlang:get({Target_N68023, '$class'})):isTime(Target_N68023, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, 'timeDelayHelper_pRaceTrackDropCellPositionGenerator'})) of
            true ->
            Index = (fun(Target_N68085) -> (erlang:get({Target_N68085, '$class'})):getRandomIndex(Target_N68085, erlang:get({This, list})) end)(erlang:get({This, 'basicArrayListUtil_pRaceTrackDropCellPositionGenerator'})),
            (erlang:get({This, '$class'})):drop(This, AllBinaryLayerManager, Index);
            false -> ok
        end.

% throws Exception
drop(This, AllBinaryLayerManager, Index) when is_integer(Index) ->
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})});
drop(This, Argument1, Argument2) ->
    'BaseDropCellPositionGenerator':drop(This, Argument1, Argument2).

