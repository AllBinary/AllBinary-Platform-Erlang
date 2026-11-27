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
% import org.allbinary.string.CommonLabels

-module('PathFindingNodeCostInfo').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Comparable
-allbinary_implements(['Comparable']).

init_fields(This) ->
    erlang:put({This, pathFindingNodeCostInfoData}, 'PathFindingNodeCostInfoData':getInstance()),
    allbinary_java:init_field(This, costFromStartP, 0),
    allbinary_java:init_field(This, costToEndP, 0),
    allbinary_java:init_field(This, totalCostP, 0),
    ok.


new(CostFromStart, CostToGoal) when is_integer(CostFromStart), is_integer(CostToGoal) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CostFromStart, CostToGoal),
    This.

'$init'(This, CostFromStart, CostToGoal) when is_integer(CostFromStart), is_integer(CostToGoal) ->
    init_fields(This),
        erlang:put({This, costFromStartP}, CostFromStart),
        erlang:put({This, costToEndP}, CostToGoal),
        (erlang:get({This, '$class'})):setCalculatedTotalCost(This).

setCostToEnd(This, CostToEnd) when is_integer(CostToEnd) ->
        erlang:put({This, costToEndP}, CostToEnd).

setTotalCost(This, TotalCost) when is_integer(TotalCost) ->
        erlang:put({This, totalCostP}, TotalCost).

% throws Exception
setCalculatedTotalCost(This) ->
        erlang:put({This, totalCostP}, (erlang:get({This, costFromStartP}) + erlang:get({This, costToEndP}))),
        case (erlang:get({This, totalCostP}) > erlang:get({erlang:get({This, pathFindingNodeCostInfoData}), 'MAX_NODE_COST'})) of
            true ->
            erlang:error({'Exception', "Max Cost Exceeded"});
            false -> ok
        end.

setCostFromStart(This, Cost) when is_integer(Cost) ->
        erlang:put({This, costFromStartP}, Cost).

addCostFromStart(This, Cost) when is_integer(Cost) ->
        erlang:put({This, costFromStartP}, (erlang:get({This, costFromStartP}) + Cost)).

compareTo(This, PathFindingNodeCostInfo) ->
        try
        case (erlang:get({This, totalCostP}) < erlang:get({PathFindingNodeCostInfo, totalCostP})) of
            true ->
            throw({'$return', (-1)});
            false ->
            case (erlang:get({This, totalCostP}) > erlang:get({PathFindingNodeCostInfo, totalCostP})) of
            true ->
            throw({'$return', 1});
            false -> ok
        end
        end,
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(erlang:get({This, '$class'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "CostFromStart: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({This, costFromStartP})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " CostToEnd: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({This, costToEndP})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " TotalCost: "),
        (erlang:get({StringBuffer, '$class'})):appendlong(StringBuffer, erlang:get({This, totalCostP})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

