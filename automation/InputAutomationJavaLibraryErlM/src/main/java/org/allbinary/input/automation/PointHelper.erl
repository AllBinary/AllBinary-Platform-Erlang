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
% package org.allbinary.input.automation
% import java.awt.Point
% import java.awt.Rectangle

-module('PointHelper').
-allbinary_package('org.allbinary.input.automation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, two}, 2.0),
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
    init_fields(This),
        ok.

getCenterPoint(Rectangle) ->
        X = ((erlang:get({Rectangle, '$class'})):getX(Rectangle) + allbinary_java:divide((erlang:get({Rectangle, '$class'})):getWidth(Rectangle), erlang:get(allbinary_java:static_key('PointHelper', two)))),
        Y = ((erlang:get({Rectangle, '$class'})):getY(Rectangle) + allbinary_java:divide((erlang:get({Rectangle, '$class'})):getHeight(Rectangle), erlang:get(allbinary_java:static_key('PointHelper', two)))),
        'PointFactory':getInstance(trunc(X), trunc(Y)).

