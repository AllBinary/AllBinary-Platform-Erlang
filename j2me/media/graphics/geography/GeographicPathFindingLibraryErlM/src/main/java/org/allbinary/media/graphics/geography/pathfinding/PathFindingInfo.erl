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
% package org.allbinary.media.graphics.geography.pathfinding
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('PathFindingInfo').
-allbinary_package('org.allbinary.media.graphics.geography.pathfinding').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PathFindingInfoInterface
-allbinary_implements(['PathFindingInfoInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_PATH_FINDING_INFO'}, 'PathFindingInfo':new(erlang:get(allbinary_java:static_key('PathFindingNodeCostInfoFactoryBase', 'NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE')), (fun(Target_N65706) -> (erlang:get({Target_N65706, '$class'})):getImmutableInstance(Target_N65706) end)('BasicArrayListUtil':getInstance()), (fun(Target_N65730) -> (erlang:get({Target_N65730, '$class'})):getImmutableInstance(Target_N65730) end)('BasicArrayListUtil':getInstance()))),
    ok.

init_fields(This) ->
    erlang:put({This, pathFinder}, erlang:get(allbinary_java:static_key('GeographicPathFinderBase', 'NULL_GEOGRAPHIC_PATH_FINDER_BASE'))),
    allbinary_java:init_field(This, startPathFindingNodeList, undefined),
    allbinary_java:init_field(This, endPathFindingNodeList, undefined),
    allbinary_java:init_field(This, pathFindingNodeCostInfoFactoryInterface, undefined),
    ok.


new(PathFindingNodeCostInfoFactoryInterface, StartPathFindingNodeList, EndPathFindingNodeList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PathFindingNodeCostInfoFactoryInterface, StartPathFindingNodeList, EndPathFindingNodeList),
    This.

'$init'(This, PathFindingNodeCostInfoFactoryInterface, StartPathFindingNodeList, EndPathFindingNodeList) ->
    init_fields(This),
        erlang:put({This, pathFindingNodeCostInfoFactoryInterface}, PathFindingNodeCostInfoFactoryInterface),
        erlang:put({This, startPathFindingNodeList}, StartPathFindingNodeList),
        erlang:put({This, endPathFindingNodeList}, EndPathFindingNodeList).

getStartPathFindingNodeList(This) ->
        erlang:get({This, startPathFindingNodeList}).

getEndPathFindingNodeList(This) ->
        erlang:get({This, endPathFindingNodeList}).

getPathFinder(This) ->
        erlang:get({This, pathFinder}).

addStartPathFindingNode(This, StartPathFindingNode) ->
        (fun(Target_N66279) -> (erlang:get({Target_N66279, '$class'})):add(Target_N66279, StartPathFindingNode) end)(erlang:get({This, startPathFindingNodeList})).

addEndPathFindingNode(This, EndPathFindingNode) ->
        (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):add(Target_N66358, EndPathFindingNode) end)(erlang:get({This, endPathFindingNodeList})).

setPathFinder(This, PathFinder) ->
        erlang:put({This, pathFinder}, PathFinder).

getPathFindingNodeCostInfoFactoryInterface(This) ->
        erlang:get({This, pathFindingNodeCostInfoFactoryInterface}).

