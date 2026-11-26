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
% package org.allbinary.game.graphics.hud

-module('BasicHudFactory').
-allbinary_package('org.allbinary.game.graphics.hud').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicHudFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'DIRECTION_EXCEPTION'}, "Only Horizontal Direction is Allowed Currently"),
    erlang:put({This, 'VERTICAL'}, 0),
    erlang:put({This, 'HORIZONTAL'}, 1),
    erlang:put({This, 'BOTTOMLEFT'}, 0),
    erlang:put({This, 'BOTTOMRIGHT'}, 1),
    erlang:put({This, 'TOPLEFT'}, 2),
    erlang:put({This, 'TOPRIGHT'}, 3),
    erlang:put({This, 'BOTTOMCENTER'}, 4),
    erlang:put({This, 'TOPCENTER'}, 5),
    erlang:put({This, 'ABSOLUTE'}, 6),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicHudFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

