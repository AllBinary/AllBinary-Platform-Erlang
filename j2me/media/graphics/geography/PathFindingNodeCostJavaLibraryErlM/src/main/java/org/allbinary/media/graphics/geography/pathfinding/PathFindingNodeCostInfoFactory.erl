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
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

-module('PathFindingNodeCostInfoFactory').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PathFindingNodeCostInfoFactoryBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PathFindingNodeCostInfoFactoryBase', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, pathFindingNodeCostInfoAdjacencyList, undefined),
    ok.


new(Max) when is_integer(Max) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Max),
    This.

'$init'(This, Max) when is_integer(Max) ->
    'PathFindingNodeCostInfoFactoryBase':'$init'(This),
    init_fields(This),
        erlang:put({This, pathFindingNodeCostInfoAdjacencyList}, array:new(Max, {default, array:new(Max, {default, undefined})})).

% throws Exception
create(This, GeographicMapInterface, GoingToGeographicMapCellPosition, GeographicMapCellPosition, CostFromStart, CostToEnd) when is_integer(CostFromStart), is_integer(CostToEnd) ->
        (erlang:get({This, '$class'})):getInstance(This, GoingToGeographicMapCellPosition, GeographicMapCellPosition, CostFromStart, CostToEnd);
create(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PathFindingNodeCostInfoFactoryBase':create(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
getInstance(This, GoingToGeographicMapCellPosition, GeographicMapCellPosition, CostFromStart, CostToEnd) when is_integer(CostFromStart), is_integer(CostToEnd) ->
        erlang:put({local, ?MODULE, 'N66045', pathFindingNodeCostInfo}, (erlang:get({This, '$class'})):getInstance(This, GoingToGeographicMapCellPosition, GeographicMapCellPosition)),
        case (erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66045', pathFindingNodeCostInfo}, 'PathFindingNodeCostInfo':new(CostFromStart, CostToEnd)),
            (fun(Target_N66278) -> (erlang:get({Target_N66278, '$class'})):setCalculatedTotalCost(Target_N66278) end)(erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo})),
            erlang:put({This, pathFindingNodeCostInfoAdjacencyList}, array:set((erlang:get({GeographicMapCellPosition, '$class'})):getId(GeographicMapCellPosition), array:set((erlang:get({GoingToGeographicMapCellPosition, '$class'})):getId(GoingToGeographicMapCellPosition), erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo}), array:get((erlang:get({GeographicMapCellPosition, '$class'})):getId(GeographicMapCellPosition), erlang:get({This, pathFindingNodeCostInfoAdjacencyList}))), erlang:get({This, pathFindingNodeCostInfoAdjacencyList})));
            false ->
            (fun(Target_N66137) -> (erlang:get({Target_N66137, '$class'})):setCostFromStart(Target_N66137, CostFromStart) end)(erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo})),
            (fun(Target_N66168) -> (erlang:get({Target_N66168, '$class'})):setCostToEnd(Target_N66168, CostToEnd) end)(erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo})),
            (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):setCalculatedTotalCost(Target_N66199) end)(erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo}))
        end,
        erlang:get({local, ?MODULE, 'N66045', pathFindingNodeCostInfo});
getInstance(This, Argument1, Argument2, Argument3, Argument4) ->
    'PathFindingNodeCostInfoFactoryBase':getInstance(This, Argument1, Argument2, Argument3, Argument4).

getInstance(This, GoingToFromGeographicMapCellPosition, GeographicMapCellPosition) ->
        array:get((erlang:get({GoingToFromGeographicMapCellPosition, '$class'})):getId(GoingToFromGeographicMapCellPosition), array:get((erlang:get({GeographicMapCellPosition, '$class'})):getId(GeographicMapCellPosition), erlang:get({This, pathFindingNodeCostInfoAdjacencyList}))).

getTotalCost(This, GeographicMapInterface, ComingFromGeographicMapCellPosition, GeographicMapCellPosition) ->
        erlang:get({(erlang:get({This, '$class'})):getInstance(This, ComingFromGeographicMapCellPosition, GeographicMapCellPosition), totalCostP}).

