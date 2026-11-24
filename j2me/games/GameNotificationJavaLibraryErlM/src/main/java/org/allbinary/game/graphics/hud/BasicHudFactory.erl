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
    put({?MODULE, instance}, 'BasicHudFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'DIRECTION_EXCEPTION'}, "Only Horizontal Direction is Allowed Currently"),
    put({This, 'VERTICAL'}, 0),
    put({This, 'HORIZONTAL'}, 1),
    put({This, 'BOTTOMLEFT'}, 0),
    put({This, 'BOTTOMRIGHT'}, 1),
    put({This, 'TOPLEFT'}, 2),
    put({This, 'TOPRIGHT'}, 3),
    put({This, 'BOTTOMCENTER'}, 4),
    put({This, 'TOPCENTER'}, 5),
    put({This, 'ABSOLUTE'}, 6),
    ok.


getInstance() ->
        get(allbinary_java:static_key('BasicHudFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

