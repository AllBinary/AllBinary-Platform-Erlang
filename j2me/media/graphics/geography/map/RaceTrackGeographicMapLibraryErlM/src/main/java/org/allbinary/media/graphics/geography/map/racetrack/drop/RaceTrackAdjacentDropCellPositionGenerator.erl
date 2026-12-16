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
% import org.allbinary.game.identification.GroupCommonFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.StdUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface
% import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
% import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory
% import org.allbinary.util.ABHashtable

-module('RaceTrackAdjacentDropCellPositionGenerator').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RaceTrackDropCellPositionGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RaceTrackDropCellPositionGenerator', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'RaceTrackAdjacentDropCellPositionGenerator':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator'}, 'LayerCoveringCellPositionsUtil':getInstance()),
    erlang:put({This, 'groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator'}, 'GroupCommonFactory':getInstance()),
    erlang:put({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}, array:new(4, {default, undefined})),
    erlang:put({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'}, (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):createHashtable(Target_N67650) end)('StdUtil':getInstance())),
    erlang:put({This, 'geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator'}, 'GeographicMapDirectionUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RaceTrackAdjacentDropCellPositionGenerator', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RaceTrackDropCellPositionGenerator':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
getFirstNonRoadAdjacentCellPosition(This, Column, Row) when is_integer(Column), is_integer(Row) ->
        erlang:put({local, ?MODULE, 'N66722', nonRoadGeographicMapCellPosition}, erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))),
        GeographicMapCellPositionFactory = (fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):getGeographicMapCellPositionFactory(Target_N66791) end)(erlang:get({This, raceTrackGeographicMap})),
        erlang:put({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}, array:set(0, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, (Row - 1)), erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
        erlang:put({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}, array:set(1, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, (Row + 1)), erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
        erlang:put({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}, array:set(2, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (Column - 1), Row), erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
        erlang:put({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}, array:set(3, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (Column + 1), Row), erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
        BaseRaceTrackGeographicMap = erlang:get({This, raceTrackGeographicMap}),
        RaceTrackGeographicMapCellTypeFactory = (erlang:get({BaseRaceTrackGeographicMap, '$class'})):getGeographicMapCellTypeFactory(BaseRaceTrackGeographicMap),
        erlang:put({local, ?MODULE, 'N66722', geographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N66722', raceTrackGeographicMapCellType}, undefined),
        erlang:put({local, ?MODULE, 'N66722', index}, array:size(erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
        try (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66722', index}, erlang:get({local, ?MODULE, 'N66722', index}) - 1), erlang:get({local, ?MODULE, 'N66722', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66722', geographicMapCellPosition}, array:get(erlang:get({local, ?MODULE, 'N66722', index}), erlang:get({This, 'surroundingCellPositions_pRaceTrackAdjacentDropCellPositionGenerator'}))),
            erlang:put({local, ?MODULE, 'N66722', raceTrackGeographicMapCellType}, (fun(Target_N67361) -> (erlang:get({Target_N67361, '$class'})):getCellTypeAt(Target_N67361, erlang:get({local, ?MODULE, 'N66722', geographicMapCellPosition})) end)(erlang:get({This, raceTrackGeographicMap}))),
            case (not (erlang:get({RaceTrackGeographicMapCellTypeFactory, '$class'})):isPath(RaceTrackGeographicMapCellTypeFactory, erlang:get({local, ?MODULE, 'N66722', raceTrackGeographicMapCellType}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66722', nonRoadGeographicMapCellPosition}, erlang:get({local, ?MODULE, 'N66722', geographicMapCellPosition})),
                throw('$break');
                false -> ok
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        erlang:get({local, ?MODULE, 'N66722', nonRoadGeographicMapCellPosition});
getFirstNonRoadAdjacentCellPosition(This, Argument1, Argument2) ->
    'RaceTrackDropCellPositionGenerator':getFirstNonRoadAdjacentCellPosition(This, Argument1, Argument2).

% throws Exception
update(This, AllBinaryGameLayerManager, GeographicMapInterface) ->
        (fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):put(Target_N67719, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')), AllBinaryGameLayerManager) end)(erlang:get({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'})),
        'RaceTrackDropCellPositionGenerator':update(This, AllBinaryGameLayerManager, GeographicMapInterface).

% throws Exception
drop(This, AllBinaryLayerManager, Index) when is_integer(Index) ->
        try
        GeographicMapCellPosition = (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):get(Target_N67969, Index) end)(erlang:get({This, list})),
        RandomGeographicMapCellPosition = (erlang:get({This, '$class'})):getFirstNonRoadAdjacentCellPosition(This, (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition)),
        case (RandomGeographicMapCellPosition =:= undefined) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        DropCellPositionHistory = 'DropCellPositionHistory':getInstance(),
        case (not (erlang:get({DropCellPositionHistory, '$class'})):isCellPositionWithDrop(DropCellPositionHistory, GeographicMapCellPosition)) of
            true ->
            Direction = (fun(Target_N68246) -> (erlang:get({Target_N68246, '$class'})):getDirectionFromCellPositionToAdjacentCellPosition(Target_N68246, RandomGeographicMapCellPosition, GeographicMapCellPosition) end)(erlang:get({This, 'geographicMapDirectionUtil_pRaceTrackAdjacentDropCellPositionGenerator'})),
            ObjectCanBeNull = (fun(Target_N68318) -> (erlang:get({Target_N68318, '$class'})):get(Target_N68318, erlang:get({erlang:get({This, 'groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator'}), 'ID'})) end)(erlang:get({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'})),
            case (ObjectCanBeNull =/= undefined) of
                true ->
                ok;
                false ->
                (fun(Target_N68406) -> (erlang:get({Target_N68406, '$class'})):put(Target_N68406, erlang:get({erlang:get({This, 'groupCommonFactory_pRaceTrackAdjacentDropCellPositionGenerator'}), 'ID'}), erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'})) end)(erlang:get({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'}))
            end,
            (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):put(Target_N68481, erlang:get({'DirectionFactory':getInstance(), 'NAME'}), Direction) end)(erlang:get({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'})),
            Point = (erlang:get({RandomGeographicMapCellPosition, '$class'})):getPoint(RandomGeographicMapCellPosition),
            X = (erlang:get({Point, '$class'})):getX(Point),
            Y = (erlang:get({Point, '$class'})):getY(Point),
            Z = (erlang:get({Point, '$class'})):getZ(Point),
            LayerInterface = (fun(Target_N68742) -> (erlang:get({Target_N68742, '$class'})):getNextInstance(Target_N68742, erlang:get({This, 'hashtable_pRaceTrackAdjacentDropCellPositionGenerator'}), X, Y, Z) end)((fun(Target_N68749) -> (erlang:get({Target_N68749, '$class'})):getRandomInstance(Target_N68749) end)('RaceTrackAdjacentDropLayerFactory':getInstance())),
            BaseRaceTrackGeographicMap = erlang:get({This, raceTrackGeographicMap}),
            List = (fun(Target_N68904) -> (erlang:get({Target_N68904, '$class'})):getAll(Target_N68904, BaseRaceTrackGeographicMap, RandomGeographicMapCellPosition, LayerInterface, 'BasicArrayListD':new()) end)(erlang:get({This, 'layerCoveringCellPositionsUtil_pRaceTrackAdjacentDropCellPositionGenerator'})),
            case (erlang:get({DropCellPositionHistory, '$class'})):anyCellPositionWithDrop(DropCellPositionHistory, List) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67940', geographicMapCellType}, undefined),
            erlang:put({local, ?MODULE, 'N67940', index2}, (erlang:get({List, '$class'})):size(List)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67940', index2}, erlang:get({local, ?MODULE, 'N67940', index2}) - 1), erlang:get({local, ?MODULE, 'N67940', index2}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N67940', geographicMapCellType}, (fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):getCellTypeAt(Target_N69074, (erlang:get({List, '$class'})):get(List, erlang:get({local, ?MODULE, 'N67940', index2}))) end)(erlang:get({This, raceTrackGeographicMap}))),
                case (fun(Target_N69140) -> (erlang:get({Target_N69140, '$class'})):isPath(Target_N69140, erlang:get({local, ?MODULE, 'N67940', geographicMapCellType})) end)(erlang:get({This, raceTrackGeographicMapCellTypeFactory})) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            (erlang:get({DropCellPositionHistory, '$class'})):addAll(DropCellPositionHistory, List, LayerInterface),
            (erlang:get({AllBinaryLayerManager, '$class'})):append(AllBinaryLayerManager, LayerInterface);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
drop(This, Argument1, Argument2) ->
    'RaceTrackDropCellPositionGenerator':drop(This, Argument1, Argument2).

