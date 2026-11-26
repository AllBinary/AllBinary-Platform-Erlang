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

-module('RTSGameStrings').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RTSGameStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'DRAG_TO_SPOT'}, "Please Drag"),
    erlang:put({This, 'NOT_YOURS'}, "Not Yours"),
    erlang:put({This, 'NEW_UNIT'}, "New Unit"),
    erlang:put({This, 'NEW_WAYPOINT'}, "New Waypoint"),
    erlang:put({This, 'BUILDING'}, "Building"),
    erlang:put({This, 'UPGRADE'}, "Upgrading"),
    erlang:put({This, 'DOWNGRADE'}, "Downgrading"),
    erlang:put({This, 'NO_MONEY'}, "Not Enough Money"),
    erlang:put({This, 'SPOT_TAKEN'}, "Spot Taken"),
    erlang:put({This, 'BUILDING_COLLISION'}, "Building Collision"),
    erlang:put({This, 'STRUCTURE_TO_CLOSE'}, "Building To Close"),
    erlang:put({This, 'MAP_EDGE'}, "Map Edge"),
    erlang:put({This, 'ROAD_COLLISION'}, "Road Collision"),
    erlang:put({This, 'SELECT_BUILD_SPOT'}, "Select Build Spot"),
    erlang:put({This, 'BUILD_ON_PATH'}, "Not On Path"),
    erlang:put({This, 'DRAGGABLE'}, "Draggable"),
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
        erlang:get(allbinary_java:static_key('RTSGameStrings', instance)).

