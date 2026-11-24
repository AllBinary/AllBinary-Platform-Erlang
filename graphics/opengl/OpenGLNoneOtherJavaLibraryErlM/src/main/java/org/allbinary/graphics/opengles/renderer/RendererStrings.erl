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
% package org.allbinary.graphics.opengles.renderer

-module('RendererStrings').
-allbinary_package('org.allbinary.graphics.opengles.renderer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'RendererStrings':new()),
    ok.

init_fields(This) ->
    put({This, 'ON_SURFACE_CREATED'}, "onSurfaceCreated"),
    put({This, 'ON_SURFACE_CHANGED'}, "onSurfaceChanged"),
    put({This, 'ON_DRAW_FRAME'}, "onDrawFrame"),
    put({This, 'ON_DRAW_FRAME_THREED'}, "onDrawFrameThreed"),
    put({This, 'ON_DRAW_FRAME_2D'}, "onDrawFrame2d"),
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
        get(allbinary_java:static_key('RendererStrings', instance)).

