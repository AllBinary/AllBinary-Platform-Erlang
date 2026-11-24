% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.animation

-module('ShapeTypeFactory').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'ShapeTypeFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'KEY_LINE'}, "line"),
    put({This, 'KEY_CIRCLE'}, "circle"),
    put({This, 'KEY_RECTANGLE'}, "rectangle"),
    put({This, 'KEY_RECT'}, "rect"),
    allbinary_java:init_field(This, 'LINE', undefined),
    allbinary_java:init_field(This, 'CIRCLE', undefined),
    allbinary_java:init_field(This, 'RECTANGLE', undefined),
    ok.


getInstance() ->
        get(allbinary_java:static_key('ShapeTypeFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, 'LINE'}, 'ShapeType':new(get({This, 'KEY_LINE'}))),
        put({This, 'CIRCLE'}, 'ShapeType':new(get({This, 'KEY_CIRCLE'}))),
        put({This, 'RECTANGLE'}, 'ShapeType':new(get({This, 'KEY_RECTANGLE'}))).

