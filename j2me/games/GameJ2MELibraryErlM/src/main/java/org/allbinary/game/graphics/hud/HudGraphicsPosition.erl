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
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory

-module('HudGraphicsPosition').
-allbinary_package('org.allbinary.game.graphics.hud').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_HUD_GRAPHICS_POSITION'}, 'HudGraphicsPosition':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), 9)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, anchor, 0),
    erlang:put({This, point}, erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'})),
    ok.


new(Point, Anchor) when is_integer(Anchor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Point, Anchor),
    This.

'$init'(This, Point, Anchor) when is_integer(Anchor) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setAnchor(This, Anchor),
        (erlang:get({This, '$class'})):setPoint(This, Point).

getAnchor(This) ->
        erlang:get({This, anchor}).

setAnchor(This, Anchor) when is_integer(Anchor) ->
        erlang:put({This, anchor}, Anchor).

getPoint(This) ->
        erlang:get({This, point}).

setPoint(This, Point) ->
        erlang:put({This, point}, Point).

