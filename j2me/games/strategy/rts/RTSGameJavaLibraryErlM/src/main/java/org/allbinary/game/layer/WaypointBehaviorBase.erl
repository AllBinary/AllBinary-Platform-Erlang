% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.layer.waypoint.WaypointBase
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.tick.TickableInterface
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.util.BasicArrayListS

-module('WaypointBehaviorBase').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TickableInterface
-allbinary_implements(['TickableInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, ownedWaypointList, undefined),
    erlang:put({This, waypointOverridesAttacking}, true),
    erlang:put({This, waypoint}, erlang:get(allbinary_java:static_key('WaypointBase', 'NULL_WAYPOINT_BASE'))),
    erlang:put({This, steeringVisitorList}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, ownedWaypointList}, 'BasicArrayListS':new(1)).

getName(This) ->
        'Class':getName(erlang:get({This, '$class'})).

isRunning(This) ->
        false.

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        ok.

getOwnedWaypointList(This) ->
        erlang:get({This, ownedWaypointList}).

getWaypoint(This) ->
        erlang:get({This, waypoint}).

setWaypoint(This, Waypoint) ->
        erlang:put({This, waypoint}, Waypoint).

getSteeringVisitorList(This) ->
        erlang:get({This, steeringVisitorList}).

getMovementLogicAsString(This) ->
        erlang:error({'RuntimeException'}).

isWaypointListEmptyOrOnlyTargets(This) ->
        erlang:error({'RuntimeException'}).

isInSensorRange(This, LayerInterface, TargetDistance) when is_integer(TargetDistance) ->
        erlang:error({'RuntimeException'}).

getCurrentTargetLayerInterface(This) ->
        erlang:error({'RuntimeException'}).

getCurrentTargetingStateString(This) ->
        erlang:error({'RuntimeException'}).

isTrackingWaypoint(This) ->
        erlang:error({'RuntimeException'}).

getCurrentPathGeographicMapCellPosition(This) ->
        erlang:error({'RuntimeException'}).

getCurrentGeographicMapCellHistory(This) ->
        erlang:error({'RuntimeException'}).

isWaypointOverridesAttacking(This) ->
        erlang:get({This, waypointOverridesAttacking}).

getNextUnvisitedPathGeographicMapCellPosition(This) ->
        erlang:error({'RuntimeException'}).

needToMove(This) ->
        erlang:error({'RuntimeException'}).

setWaypointPathsList(This, WaypointPathsList) ->
        erlang:error({'RuntimeException'}).

getWaypointPathsList(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
setTarget(This, LayerInterface) ->
        erlang:error({'RuntimeException'}).

% throws Exception
setTargetWithDistance(This, LayerInterface, AnotherTargetDistance) when is_integer(AnotherTargetDistance) ->
        erlang:error({'RuntimeException'}).

% throws Exception
clearTarget(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
updatePathOnTargetMove(This, Reason) when (is_list(Reason) orelse Reason =:= undefined) ->
        ok.

