% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor

-module('EnableFacesShaderOpenGLProcessor').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ObjectThreedOpenGLProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ObjectThreedOpenGLProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'EnableFacesShaderOpenGLProcessor':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('EnableFacesShaderOpenGLProcessor', instance)).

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
        ok.

