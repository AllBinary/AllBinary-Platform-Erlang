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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.string.CommonLabels

-module('PathFindingNodeCost').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Comparable
-allbinary_super(['PathFindingNode']).
-allbinary_implements(['Comparable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PathFindingNode', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY'}, array:new(0, {default, array:new(0, {default, undefined})})),
    ok.

init_fields(This) ->
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    allbinary_java:init_field(This, pathFindingNodeCostInfoP, undefined),
    ok.


new(Parent, GeographicMapCellPosition, PathFindingNodeCostInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, GeographicMapCellPosition, PathFindingNodeCostInfo),
    This.

'$init'(This, Parent, GeographicMapCellPosition, PathFindingNodeCostInfo) ->
        'PathFindingNode':'$init'(This, Parent, GeographicMapCellPosition),
        init_fields(This),
        erlang:put({This, pathFindingNodeCostInfoP}, PathFindingNodeCostInfo),
        case (erlang:get({This, geographicMapCellPosition}) =:= undefined) of
            true ->
            erlang:error({'Exception', "No GeographicMapCellPosition"});
            false -> ok
        end,
        case ((erlang:get({This, '$class'})):getPathFindingNodeCostInfo(This) =:= undefined) of
            true ->
            erlang:error({'Exception', "No PathFindingNodeCostInfo"});
            false -> ok
        end.

getPathFindingNodeCostInfo(This) ->
        erlang:get({This, pathFindingNodeCostInfoP}).

setPathFindingNodeCostInfo(This, PathFindingNodeCostInfo) ->
        erlang:put({This, pathFindingNodeCostInfoP}, PathFindingNodeCostInfo).

compareTo(This, PathFindingNodeCost) ->
        (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):compareTo(Target_N66308, erlang:get({PathFindingNodeCost, pathFindingNodeCostInfoP})) end)(erlang:get({This, pathFindingNodeCostInfoP})).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66559) -> (erlang:get({Target_N66559, '$class'})):toString(Target_N66559) end)((erlang:get({This, '$class'})):getPathFindingNodeCostInfo(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Path: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):toString(Target_N66628) end)(erlang:get({This, geographicMapCellPosition}))),
        erlang:put({local, ?MODULE, 'N66396', pathFindingNode}, erlang:get({This, parent})),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66396', pathFindingNode}) =/= undefined) of true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):toString(Target_N66728) end)(erlang:get({erlang:get({local, ?MODULE, 'N66396', pathFindingNode}), geographicMapCellPosition}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
            erlang:put({local, ?MODULE, 'N66396', pathFindingNode}, erlang:get({erlang:get({local, ?MODULE, 'N66396', pathFindingNode}), parent})),
            Loop();
        false -> ok end end)(),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

