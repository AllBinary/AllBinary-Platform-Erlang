% Generated Code Do Not Modify
% package org.platform.opengl
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory

-module('OpenGLTextureFactory').
-allbinary_package('org.platform.opengl').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlatformTextureBaseFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlatformTextureBaseFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLTextureFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, gluUtils}, 'OpenGLGLUUtils':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLTextureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'PlatformTextureBaseFactory':'$init'(This),
    init_fields(This),
        ok.

load(This, Gl, Target, Level, Image, Border, Flip) when is_integer(Target), is_integer(Level), is_integer(Border), is_boolean(Flip) ->
        erlang:error({'RuntimeException'});
load(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'PlatformTextureBaseFactory':load(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

