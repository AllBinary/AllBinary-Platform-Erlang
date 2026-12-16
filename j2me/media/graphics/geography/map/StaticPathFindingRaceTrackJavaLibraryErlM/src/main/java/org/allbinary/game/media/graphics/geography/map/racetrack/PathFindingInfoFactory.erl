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
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase
% import org.allbinary.util.BasicArrayListS

-module('PathFindingInfoFactory').
-allbinary_package('org.allbinary.game.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasePathFindingInfoFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasePathFindingInfoFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'PathFindingInfoFactory':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('PathFindingInfoFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasePathFindingInfoFactory':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
getInstancePathFindingInfo(This, GeographicMapInterface, GraphArray) when (is_tuple(GraphArray) orelse GraphArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66043', graphArray}, GraphArray),
        CommonStrings = 'CommonStrings':getInstance(),
        'PreLogUtil':put(erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'GET_INSTANCE'})),
        PathFindingInfo = 'PathFindingInfo':new('PathFindingNodeCostInfoFactoryBase':new(), 'BasicArrayListS':new(1), 'BasicArrayListS':new(1)),
        (fun(Target_N66261) -> (erlang:get({Target_N66261, '$class'})):init(Target_N66261) end)('RaceTrackRoadsGeographicMapCellHistoryFactory':getInstance()),
        begin erlang:erase({'$out_array', 'init', 3, 3}), erlang:put({'$out_array_taking', 'init', 3, 3}, true), OutArrayCall_N66289 = (erlang:get({This, '$class'})):init(This, GeographicMapInterface, PathFindingInfo, erlang:get({local, ?MODULE, 'N66043', graphArray})), erlang:erase({'$out_array_taking', 'init', 3, 3}), case erlang:erase({'$out_array', 'init', 3, 3}) of undefined -> ok; OutArray_N66317 -> erlang:put({local, ?MODULE, 'N66043', graphArray}, OutArray_N66317), erlang:put({'$out_array', 'getInstancePathFindingInfo', 2, 2}, OutArray_N66317) end, OutArrayCall_N66289 end,
        PathFindingInfo;
getInstancePathFindingInfo(This, Argument1, Argument2) ->
    'BasePathFindingInfoFactory':getInstancePathFindingInfo(This, Argument1, Argument2).

