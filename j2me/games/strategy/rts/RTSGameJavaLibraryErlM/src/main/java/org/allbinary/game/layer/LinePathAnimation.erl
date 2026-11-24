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

-module('LinePathAnimation').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'LinePathAnimation':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('LinePathAnimation', instance)).

paint(This, Graphics, Point, NextPoint, TiledLayer) ->
        (get({Graphics, '$class'})):drawLine(Graphics, (get({NextPoint, '$class'})):getX(NextPoint), (get({NextPoint, '$class'})):getY(NextPoint), (get({Point, '$class'})):getX(Point), (get({Point, '$class'})):getY(Point)).

