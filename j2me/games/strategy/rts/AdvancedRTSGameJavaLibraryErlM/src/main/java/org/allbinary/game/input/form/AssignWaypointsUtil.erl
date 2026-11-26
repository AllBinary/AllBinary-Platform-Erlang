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
% package org.allbinary.game.input.form
% import org.allbinary.game.layer.AdvancedRTSGameLayer
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.RTSLayerEvent
% import org.allbinary.game.layer.unit.UnitLayer
% import org.allbinary.game.layer.unit.UnitWaypointBehavior
% import org.allbinary.util.BasicArrayList
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil

-module('AssignWaypointsUtil').
-allbinary_package('org.allbinary.game.input.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AssignWaypointsUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'WAYPOINT_EVENT'}, 'RTSLayerEvent':new(erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AssignWaypointsUtil', instance)).

set(This, UnitLayer, OwnerAdvancedRTSGameLayer) ->
        try
            List = (fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):getOwnedWaypointList(Target_N66139) end)((erlang:get({OwnerAdvancedRTSGameLayer, '$class'})):getWaypointBehavior(OwnerAdvancedRTSGameLayer)),
            UnitWaypointBehavior = (erlang:get({UnitLayer, '$class'})):getWaypointBehavior(UnitLayer),
            lists:foreach(fun(Index) ->
                OwnedWaypointLayer = (erlang:get({List, '$class'})):get(List, Index),
                (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):setRtsLayer(Target_N66311, OwnedWaypointLayer) end)(erlang:get({This, 'WAYPOINT_EVENT'})),
                (erlang:get({UnitWaypointBehavior, '$class'})):onWaypointEvent(UnitWaypointBehavior, erlang:get({This, 'WAYPOINT_EVENT'}))
            end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
            WaypointLayer = (fun(Target_N66477) -> (erlang:get({Target_N66477, '$class'})):getWaypointLayer(Target_N66477) end)('PrimaryWaypointHelper':getInstance()),
            case (WaypointLayer =/= erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))) of
                true ->
                (fun(Target_N66557) -> (erlang:get({Target_N66557, '$class'})):setRtsLayer(Target_N66557, WaypointLayer) end)(erlang:get({This, 'WAYPOINT_EVENT'})),
                (erlang:get({UnitWaypointBehavior, '$class'})):onWaypointEvent(UnitWaypointBehavior, erlang:get({This, 'WAYPOINT_EVENT'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):put(Target_N66690, erlang:get({CommonStrings, 'EXCEPTION'}), This, "set", E) end)(erlang:get({This, logUtil}))
        end.

