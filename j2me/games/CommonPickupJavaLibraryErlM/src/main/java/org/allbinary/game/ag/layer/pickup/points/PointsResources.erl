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
% package org.allbinary.game.ag.layer.pickup.points

-module('PointsResources').
-allbinary_package('org.allbinary.game.ag.layer.pickup.points').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'PointsResources':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'RESOURCE'}, "points_drop_20_by_20.png"),
    erlang:put({This, 'RESOURCE_2'}, "points_2_drop_20_by_20.png"),
    erlang:put({This, 'RESOURCE_3'}, "points_3_drop_20_by_20.png"),
    erlang:put({This, 'RESOURCE_4'}, "points_4_drop_20_by_20.png"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('PointsResources', 'SINGLETON')).

