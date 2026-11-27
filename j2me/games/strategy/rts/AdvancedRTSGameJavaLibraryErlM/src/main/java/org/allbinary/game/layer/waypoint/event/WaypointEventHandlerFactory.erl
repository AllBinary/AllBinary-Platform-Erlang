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
% package org.allbinary.game.layer.waypoint.event
% import org.allbinary.game.identification.GameGroup

-module('WaypointEventHandlerFactory').
-allbinary_package('org.allbinary.game.layer.waypoint.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, eventHandlerArray}, array:from_list(['WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new(), 'WaypointEventHandler':new()])),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance(GroupInterface) ->
        GroupId = trunc((erlang:get({GroupInterface, '$class'})):getGroupId(GroupInterface)),
        array:get(GroupId, erlang:get(allbinary_java:static_key('WaypointEventHandlerFactory', eventHandlerArray))).

removeAll() ->
        lists:foreach(fun(Index) ->
            (fun(Target_N65969) -> (erlang:get({Target_N65969, '$class'})):removeAllListeners(Target_N65969) end)(array:get(Index, erlang:get(allbinary_java:static_key('WaypointEventHandlerFactory', eventHandlerArray))))
        end, lists:seq((array:size(erlang:get(allbinary_java:static_key('WaypointEventHandlerFactory', eventHandlerArray))) - 1), 0, -1)).

