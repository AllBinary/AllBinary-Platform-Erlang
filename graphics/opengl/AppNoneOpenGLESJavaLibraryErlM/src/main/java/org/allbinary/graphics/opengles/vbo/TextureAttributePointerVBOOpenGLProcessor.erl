% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.graphics.opengles.vbo
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor

-module('TextureAttributePointerVBOOpenGLProcessor').
-allbinary_package('org.allbinary.graphics.opengles.vbo').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ObjectThreedOpenGLProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ObjectThreedOpenGLProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'TextureAttributePointerVBOOpenGLProcessor':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TextureAttributePointerVBOOpenGLProcessor', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'ObjectThreedOpenGLProcessor':'$init'(This),
    init_fields(This),
        ok.

process(This, Gl, AnyType) ->
        erlang:error({'RuntimeException'}).

