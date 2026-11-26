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
% import org.jgrapht.GraphPath
% import org.jgrapht.graph.DefaultWeightedEdge
% import org.jgrapht.graph.SimpleWeightedGraph
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.CellPosition
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode

-module('PathFinderGraphHackVisitor').
-allbinary_package('org.allbinary.game.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasePathFinderGraphVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasePathFinderGraphVisitor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight) when is_integer(EdgeMinimum), is_integer(MinPathWeight), is_integer(MaxPathWeight) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight),
    This.

'$init'(This, GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight) when is_integer(EdgeMinimum), is_integer(MinPathWeight), is_integer(MaxPathWeight) ->
        'BasePathFinderGraphVisitor':'$init'(This, GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight),
        init_fields(This).

% throws Exception
visit(This, Graph, StartPathFindingNodeList, EndPathFindingNodeList) ->
        (erlang:get({This, '$class'})):fixStart(This, Graph, StartPathFindingNodeList),
        (erlang:get({This, '$class'})):fixEnd(This, Graph, EndPathFindingNodeList),
        (erlang:get({This, '$class'})):fixOverPassEdges(This, Graph).

% throws Exception
fixStart(This, Graph, StartPathFindingNodeList) ->
        GeographicMapCellPositionFactory = (fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):getGeographicMapCellPositionFactory(Target_N66471) end)(erlang:get({This, geographicMapInterface})),
        TiledLayer = (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):getAllBinaryTiledLayer(Target_N66517) end)(erlang:get({This, geographicMapInterface})),
        lists:foreach(fun(Index) ->
            StartPathFindingNode = (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, Index),
            GeographicMapCellPosition = erlang:get({StartPathFindingNode, geographicMapCellPosition}),
            Column = (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition),
            Row = (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition),
            NextRow = (Row + 1),
            case (erlang:get({TiledLayer, '$class'})):isOnTileLayer(TiledLayer, Column, NextRow) of
                true ->
                GeographicMapCellPositionNeighbor = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, NextRow),
                (erlang:get({Graph, '$class'})):removeEdge(Graph, GeographicMapCellPosition, GeographicMapCellPositionNeighbor);
                false -> ok
            end
        end, lists:seq(((erlang:get({StartPathFindingNodeList, '$class'})):size(StartPathFindingNodeList) - 1), 0, -1)).

% throws Exception
fixEnd(This, Graph, EndPathFindingNodeList) ->
        GeographicMapCellPositionFactory = (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):getGeographicMapCellPositionFactory(Target_N67128) end)(erlang:get({This, geographicMapInterface})),
        TiledLayer = (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):getAllBinaryTiledLayer(Target_N67174) end)(erlang:get({This, geographicMapInterface})),
        lists:foreach(fun(Index) ->
            EndPathFindingNode = (erlang:get({EndPathFindingNodeList, '$class'})):get(EndPathFindingNodeList, Index),
            GeographicMapCellPosition = erlang:get({EndPathFindingNode, geographicMapCellPosition}),
            (erlang:get({Graph, '$class'})):addVertex(Graph, GeographicMapCellPosition),
            Column = (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition),
            Row = (erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition),
            NextRow = (Row + 1),
            case (erlang:get({TiledLayer, '$class'})):isOnTileLayer(TiledLayer, Column, NextRow) of
                true ->
                GeographicMapCellPositionNeighbor = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, Column, NextRow),
                (erlang:get({Graph, '$class'})):addEdge(Graph, GeographicMapCellPosition, GeographicMapCellPositionNeighbor);
                false -> ok
            end
        end, lists:seq(((erlang:get({EndPathFindingNodeList, '$class'})):size(EndPathFindingNodeList) - 1), 0, -1)).

% throws Exception
fixOverPassEdges(This, Graph) ->
        GeographicMapCellPositionFactory = (fun(Target_N67812) -> (erlang:get({Target_N67812, '$class'})):getGeographicMapCellPositionFactory(Target_N67812) end)(erlang:get({This, geographicMapInterface})),
        RaceTrackGeographicMap = erlang:get({This, geographicMapInterface}),
        CellPositionArray = (fun(Target_N67908) -> (erlang:get({Target_N67908, '$class'})):getOverPassGeographicMapCellPositionArray(Target_N67908) end)((erlang:get({RaceTrackGeographicMap, '$class'})):getRaceTrackData(RaceTrackGeographicMap)),
        lists:foreach(fun(Index) ->
            OverPassGeographicMapCellPosition = array:get(Index, CellPositionArray),
            (fun(Target_N68015) -> (erlang:get({Target_N68015, '$class'})):putF(Target_N68015, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Fixing Over Pass: ", (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getColumn(OverPassGeographicMapCellPosition)]), ", "]), (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getRow(OverPassGeographicMapCellPosition)]), This, "fixOverPassEdges") end)(erlang:get({This, logUtil})),
            UnderPassGeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getColumn(OverPassGeographicMapCellPosition), (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getRow(OverPassGeographicMapCellPosition)),
            RightUnderPassGeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, ((erlang:get({OverPassGeographicMapCellPosition, '$class'})):getColumn(OverPassGeographicMapCellPosition) + 1), (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getRow(OverPassGeographicMapCellPosition)),
            LeftUnderPassGeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, ((erlang:get({OverPassGeographicMapCellPosition, '$class'})):getColumn(OverPassGeographicMapCellPosition) - 1), (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getRow(OverPassGeographicMapCellPosition)),
            (erlang:get({Graph, '$class'})):removeEdge(Graph, UnderPassGeographicMapCellPosition, RightUnderPassGeographicMapCellPosition),
            (erlang:get({Graph, '$class'})):removeEdge(Graph, UnderPassGeographicMapCellPosition, LeftUnderPassGeographicMapCellPosition),
            (erlang:get({Graph, '$class'})):addVertex(Graph, OverPassGeographicMapCellPosition),
            (erlang:get({Graph, '$class'})):addEdge(Graph, OverPassGeographicMapCellPosition, RightUnderPassGeographicMapCellPosition),
            (erlang:get({Graph, '$class'})):addEdge(Graph, OverPassGeographicMapCellPosition, LeftUnderPassGeographicMapCellPosition)
        end, lists:seq((array:size(CellPositionArray) - 1), 0, -1)).

% throws Exception
fixPath(This, StartPathFindingNodeList, EndPathFindingNodeList, PathList) ->
        lists:foreach(fun(Index) ->
            EndPathFindingNode = (erlang:get({EndPathFindingNodeList, '$class'})):get(EndPathFindingNodeList, Index),
            StartPathFindingNode = (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, Index),
            case (fun(Target_N68844) -> (erlang:get({Target_N68844, '$class'})):isSameCellPosition(Target_N68844, erlang:get({StartPathFindingNode, geographicMapCellPosition}), erlang:get({EndPathFindingNode, geographicMapCellPosition})) end)('BasicGeographicMapUtil':getInstance()) of
                true ->
                case (erlang:get({PathList, '$class'})):remove(PathList, erlang:get({EndPathFindingNode, geographicMapCellPosition})) of
                    true ->
                    (erlang:get({PathList, '$class'})):remove(PathList, erlang:get({StartPathFindingNode, geographicMapCellPosition})),
                    (erlang:get({PathList, '$class'})):addAt(PathList, 0, erlang:get({StartPathFindingNode, geographicMapCellPosition}));
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(((erlang:get({StartPathFindingNodeList, '$class'})):size(StartPathFindingNodeList) - 1), 0, -1)),
        (erlang:get({This, '$class'})):removeOverPassEdges(This, PathList).

% throws Exception
removeOverPassEdges(This, PathList) ->
        GeographicMapCellPositionFactory = (fun(Target_N69261) -> (erlang:get({Target_N69261, '$class'})):getGeographicMapCellPositionFactory(Target_N69261) end)(erlang:get({This, geographicMapInterface})),
        RaceTrackGeographicMap = erlang:get({This, geographicMapInterface}),
        CellPositionArray = (fun(Target_N69357) -> (erlang:get({Target_N69357, '$class'})):getOverPassGeographicMapCellPositionArray(Target_N69357) end)((erlang:get({RaceTrackGeographicMap, '$class'})):getRaceTrackData(RaceTrackGeographicMap)),
        lists:foreach(fun(Index) ->
            OverPassGeographicMapCellPosition = array:get(Index, CellPositionArray),
            UnderPassGeographicMapCellPosition = (erlang:get({GeographicMapCellPositionFactory, '$class'})):getAt(GeographicMapCellPositionFactory, (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getColumn(OverPassGeographicMapCellPosition), (erlang:get({OverPassGeographicMapCellPosition, '$class'})):getRow(OverPassGeographicMapCellPosition)),
            IndexOf = (erlang:get({PathList, '$class'})):indexOf(PathList, OverPassGeographicMapCellPosition),
            case (IndexOf =/= (-1)) of
                true ->
                (erlang:get({PathList, '$class'})):set(PathList, IndexOf, UnderPassGeographicMapCellPosition);
                false -> ok
            end
        end, lists:seq((array:size(CellPositionArray) - 1), 0, -1)).

isValid(This, GraphPath) ->
        try
        case ((((fun(Target_N69815) -> (erlang:get({Target_N69815, '$class'})):size(Target_N69815) end)((erlang:get({GraphPath, '$class'})):getEdgeList(GraphPath)) > erlang:get({This, edgeMinimum})) andalso ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) < erlang:get({This, maxPathWeight}))) andalso ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) > erlang:get({This, minPathWeight}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

