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
% import org.allbinary.logic.string.StringUtil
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
        erlang:put({local, ?MODULE, 'N66278', startPathFindingNode}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66278', startPathFindingNode}, (erlang:get({StartPathFindingNodeList, '$class'})):get(StartPathFindingNodeList, Index)),
            (erlang:get({PathList, '$class'})):remove(PathList, erlang:get({erlang:get({local, ?MODULE, 'N66278', startPathFindingNode}), geographicMapCellPosition})),
            (erlang:get({PathList, '$class'})):addAt(PathList, 0, erlang:get({erlang:get({local, ?MODULE, 'N66278', startPathFindingNode}), geographicMapCellPosition}))
        end, lists:seq(((erlang:get({StartPathFindingNodeList, '$class'})):size(StartPathFindingNodeList) - 1), 0, -1)).

isValid(This, GraphPath) ->
        false.

getInvalidReason(This, GraphPath) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

