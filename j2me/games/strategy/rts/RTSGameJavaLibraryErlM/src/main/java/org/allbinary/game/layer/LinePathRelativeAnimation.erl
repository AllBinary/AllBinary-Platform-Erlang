% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.GPoint
% import org.allbinary.layer.Layer

-module('LinePathRelativeAnimation').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LinePathAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LinePathAnimation', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'LinePathRelativeAnimation':new()),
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
    'LinePathAnimation':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('LinePathRelativeAnimation', instanceC)).

paint(This, Graphics, Point, NextPoint, TiledLayer) ->
        (erlang:get({Graphics, '$class'})):drawLine(Graphics, ((erlang:get({NextPoint, '$class'})):getX(NextPoint) - (erlang:get({TiledLayer, '$class'})):getXP(TiledLayer)), ((erlang:get({NextPoint, '$class'})):getY(NextPoint) - (erlang:get({TiledLayer, '$class'})):getYP(TiledLayer)), ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({TiledLayer, '$class'})):getXP(TiledLayer)), ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({TiledLayer, '$class'})):getYP(TiledLayer))).

