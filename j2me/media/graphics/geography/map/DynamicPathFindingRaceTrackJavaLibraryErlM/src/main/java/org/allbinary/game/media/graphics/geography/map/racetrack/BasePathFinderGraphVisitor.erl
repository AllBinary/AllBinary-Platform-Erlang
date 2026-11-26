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
% import org.jgrapht.graph.SimpleWeightedGraph
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode
% import org.allbinary.util.BasicArrayList

-module('BasePathFinderGraphVisitor').
-allbinary_package('org.allbinary.game.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PathFinderGraphVisitorBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PathFinderGraphVisitorBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, geographicMapInterface, undefined),
    allbinary_java:init_field(This, edgeMinimum, 0),
    allbinary_java:init_field(This, minPathWeight, 0),
    allbinary_java:init_field(This, maxPathWeight, 0),
    ok.


new(GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight) when is_integer(EdgeMinimum), is_integer(MinPathWeight), is_integer(MaxPathWeight) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight),
    This.

'$init'(This, GeographicMapInterface, EdgeMinimum, MinPathWeight, MaxPathWeight) when is_integer(EdgeMinimum), is_integer(MinPathWeight), is_integer(MaxPathWeight) ->
    'PathFinderGraphVisitorBase':'$init'(This),
    init_fields(This),
        erlang:put({This, geographicMapInterface}, GeographicMapInterface),
        erlang:put({This, edgeMinimum}, EdgeMinimum),
        erlang:put({This, minPathWeight}, MinPathWeight),
        erlang:put({This, maxPathWeight}, MaxPathWeight).

% throws Exception
visit(This, Graph, StartPathFindingNodeList, EndPathFindingNodeList) ->
        ok.

% throws Exception
fixPath(This, StartPathFindingNodeList, EndPathFindingNodeList, PathList) ->
        lists:foreach(fun(Index) ->
            StartPathFindingNode = (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, Index),
            (erlang:get({PathList, '$class'})):remove(PathList, erlang:get({StartPathFindingNode, geographicMapCellPosition})),
            (erlang:get({PathList, '$class'})):addAt(PathList, 0, erlang:get({StartPathFindingNode, geographicMapCellPosition}))
        end, lists:seq(((erlang:get({StartPathFindingNodeList, '$class'})):size(StartPathFindingNodeList) - 1), 0, -1)).

isValid(This, GraphPath) ->
        try
        case ((((fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):size(Target_N66620) end)((erlang:get({GraphPath, '$class'})):getEdgeList(GraphPath)) > erlang:get({This, edgeMinimum})) andalso ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) < erlang:get({This, maxPathWeight}))) andalso ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) > erlang:get({This, minPathWeight}))) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInvalidReason(This, GraphPath) ->
        StringBuffer = 'StringMaker':new(),
        case ((fun(Target_N66852) -> (erlang:get({Target_N66852, '$class'})):size(Target_N66852) end)((erlang:get({GraphPath, '$class'})):getEdgeList(GraphPath)) < erlang:get({This, edgeMinimum})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat(["Ignoring Small: ", (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):size(Target_N66921) end)((erlang:get({GraphPath, '$class'})):getEdgeList(GraphPath))]));
            false -> ok
        end,
        case ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) =< erlang:get({This, minPathWeight})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([" Low Weighted Path: ", (erlang:get({GraphPath, '$class'})):getWeight(GraphPath)]));
            false -> ok
        end,
        case ((erlang:get({GraphPath, '$class'})):getWeight(GraphPath) >= erlang:get({This, maxPathWeight})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([" To High Weighted Path: ", (erlang:get({GraphPath, '$class'})):getWeight(GraphPath)]));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

