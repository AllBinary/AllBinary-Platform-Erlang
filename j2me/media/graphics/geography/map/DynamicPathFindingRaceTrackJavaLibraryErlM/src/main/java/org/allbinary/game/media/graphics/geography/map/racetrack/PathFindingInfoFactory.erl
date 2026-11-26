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
% package org.allbinary.game.media.graphics.geography.map.racetrack
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
% import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase
% import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapGraph
% import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapPathFinder
% import org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory
% import org.allbinary.util.BasicArrayListS

-module('PathFindingInfoFactory').
-allbinary_package('org.allbinary.game.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasePathFindingInfoFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasePathFindingInfoFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, 'MAX_DIRECTIONS'}, 4),
    allbinary_java:init_field(This, pathFindingInfo, undefined),
    allbinary_java:init_field(This, basicGeographicMapGraph, undefined),
    allbinary_java:init_field(This, basicGeographicMapPathFinder, undefined),
    allbinary_java:init_field(This, pathFinderGraphVisitorFactoryInterface, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PathFindingInfoFactory', instance)).

initMax(Max) when is_integer(Max) ->
        erlang:put(allbinary_java:static_key('PathFindingInfoFactory', instance), 'PathFindingInfoFactory':new('SimplePathFinderGraphVisitorFactory':new(1, 1, 'Integer':'MAX_VALUE'()), Max));
initMax(Argument1) ->
    'BasePathFindingInfoFactory':initMax(Argument1).

new(PathFinderGraphVisitorFactoryInterface, Max) when is_integer(Max) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PathFinderGraphVisitorFactoryInterface, Max),
    This.

'$init'(This, PathFinderGraphVisitorFactoryInterface, Max) when is_integer(Max) ->
    'BasePathFindingInfoFactory':'$init'(This),
    init_fields(This),
        CommonStrings = 'CommonStrings':getInstance(),
        'PreLogUtil':put("Using Dynamic Path Finding", This, erlang:get({CommonStrings, 'GET_INSTANCE'})),
        erlang:put({This, basicGeographicMapPathFinder}, 'BasicGeographicMapPathFinder':new(Max)),
        erlang:put({This, pathFindingInfo}, 'PathFindingInfo':new('PathFindingNodeCostInfoFactory':new(Max), 'BasicArrayListS':new(1), 'BasicArrayListS':new(1))),
        erlang:put({This, basicGeographicMapGraph}, 'BasicGeographicMapGraph':new((fun(Target_N67023) -> (erlang:get({Target_N67023, '$class'})):getPathFindingNodeCostInfoFactoryInterface(Target_N67023) end)(erlang:get({This, pathFindingInfo})))),
        erlang:put({This, pathFinderGraphVisitorFactoryInterface}, PathFinderGraphVisitorFactoryInterface).

% throws Exception
getInstancePathFindingInfo(This, GeographicMapInterface, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
        PathFindingInfo = 'PathFindingInfo':new((fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getPathFindingNodeCostInfoFactoryInterface(Target_N67183) end)(erlang:get({This, pathFindingInfo})), 'BasicArrayListS':new(1), 'BasicArrayListS':new(1)),
        (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):init(Target_N67265) end)('RaceTrackRoadsGeographicMapCellHistoryFactory':getInstance()),
        (erlang:get({This, '$class'})):init(This, GeographicMapInterface, PathFindingInfo, MapArray),
        (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):init(Target_N67335, GeographicMapInterface, erlang:get({This, basicGeographicMapGraph}), (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):getInstance(Target_N67374, GeographicMapInterface) end)(erlang:get({This, pathFinderGraphVisitorFactoryInterface}))) end)(erlang:get({This, basicGeographicMapPathFinder})),
        (erlang:get({PathFindingInfo, '$class'})):setPathFinder(PathFindingInfo, erlang:get({This, basicGeographicMapPathFinder})),
        PathFindingInfo;
getInstancePathFindingInfo(This, Argument1, Argument2) ->
    'BasePathFindingInfoFactory':getInstancePathFindingInfo(This, Argument1, Argument2).

% throws Exception
init(This, GeographicMapInterface, PathFindingInfo, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
        'BasePathFindingInfoFactory':init(This, GeographicMapInterface, PathFindingInfo, MapArray),
        (erlang:get({This, '$class'})):buildPathFindingNodes(This, GeographicMapInterface, PathFindingInfo, MapArray);
init(This, Argument1, Argument2, Argument3) ->
    'BasePathFindingInfoFactory':init(This, Argument1, Argument2, Argument3).

% throws Exception
buildPathFindingNodesForCellPosition(This, GeographicMapInterface, PathFindingInfo, MapArray, CellPosition) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
        GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        CellTypeId = array:get((erlang:get({CellPosition, '$class'})):getColumn(CellPosition), array:get((erlang:get({CellPosition, '$class'})):getRow(CellPosition), MapArray)),
        GeographicMapCellType = (fun(Target_N67917) -> (erlang:get({Target_N67917, '$class'})):get(Target_N67917, (erlang:get({GeographicMapInterface, '$class'})):getCellTypeFromMapCellTypeInt(GeographicMapInterface, CellTypeId)) end)('GeographicMapCellTypeFactory':getInstance()),
        RaceTrackGeographicMapCellType = GeographicMapCellType,
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        PathFindingNodeCostInfoFactoryInterface = (erlang:get({PathFindingInfo, '$class'})):getPathFindingNodeCostInfoFactoryInterface(PathFindingInfo),
        BasicGeographicMapUtil = 'BasicGeographicMapUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67763', row}, 0),
        erlang:put({local, ?MODULE, 'N67763', column}, 0),
        erlang:put({local, ?MODULE, 'N67763', goingToGeographicMapCellPosition}, undefined),
        erlang:put({local, ?MODULE, 'N67763', costFromStart}, 0),
        erlang:put({local, ?MODULE, 'N67763', costToEnd}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67763', row}, (erlang:get({BasicGeographicMapUtil, '$class'})):getBorderingRow(BasicGeographicMapUtil, Index, CellPosition)),
            erlang:put({local, ?MODULE, 'N67763', column}, (erlang:get({BasicGeographicMapUtil, '$class'})):getBorderingColumn(BasicGeographicMapUtil, Index, CellPosition)),
            case ((((erlang:get({local, ?MODULE, 'N67763', row}) < (erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer)) andalso (erlang:get({local, ?MODULE, 'N67763', column}) < (erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer))) andalso (erlang:get({local, ?MODULE, 'N67763', row}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N67763', column}) >= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67763', goingToGeographicMapCellPosition}, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, erlang:get({local, ?MODULE, 'N67763', column}), erlang:get({local, ?MODULE, 'N67763', row}))),
                erlang:put({local, ?MODULE, 'N67763', costFromStart}, (erlang:get({RaceTrackGeographicMapCellType, '$class'})):getTravelCost(RaceTrackGeographicMapCellType)),
                erlang:put({local, ?MODULE, 'N67763', costToEnd}, erlang:get({local, ?MODULE, 'N67763', costFromStart})),
                (erlang:get({PathFindingNodeCostInfoFactoryInterface, '$class'})):create(PathFindingNodeCostInfoFactoryInterface, GeographicMapInterface, erlang:get({local, ?MODULE, 'N67763', goingToGeographicMapCellPosition}), CellPosition, erlang:get({local, ?MODULE, 'N67763', costFromStart}), erlang:get({local, ?MODULE, 'N67763', costToEnd}));
                false -> ok
            end
        end, lists:seq(0, erlang:get({This, 'MAX_DIRECTIONS'}) - 1));
buildPathFindingNodesForCellPosition(This, Argument1, Argument2, Argument3, Argument4) ->
    'BasePathFindingInfoFactory':buildPathFindingNodesForCellPosition(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
buildPathFindingNodes(This, GeographicMapInterface, PathFindingInfo, MapArray) when (is_tuple(MapArray) orelse MapArray =:= undefined) ->
        GeographicMapCellPositionFactory = (erlang:get({GeographicMapInterface, '$class'})):getGeographicMapCellPositionFactory(GeographicMapInterface),
        AllBinaryTiledLayer = (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface),
        TotalColumns = (erlang:get({AllBinaryTiledLayer, '$class'})):getColumns(AllBinaryTiledLayer),
        TotalRows = (erlang:get({AllBinaryTiledLayer, '$class'})):getRows(AllBinaryTiledLayer),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                (erlang:get({This, '$class'})):buildPathFindingNodesForCellPosition(This, GeographicMapInterface, PathFindingInfo, MapArray, (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, Row))
            end, lists:seq(0, TotalRows - 1))
        end, lists:seq(0, TotalColumns - 1));
buildPathFindingNodes(This, Argument1, Argument2, Argument3) ->
    'BasePathFindingInfoFactory':buildPathFindingNodes(This, Argument1, Argument2, Argument3).

