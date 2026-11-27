% Generated Code Do Not Modify
% package org.allbinary.device
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.font.FontDebugBase
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
% import org.allbinary.string.CommonStrings

-module('OpenGLESGraphics').
-allbinary_package('org.allbinary.device').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OpenGLSurfaceChangedInterface
% implements GraphicsInterface
-allbinary_super(['Graphics']).
-allbinary_implements(['OpenGLSurfaceChangedInterface', 'GraphicsInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Graphics', Function, Arguments).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, gl}, erlang:get(allbinary_java:static_key('NullGL10', 'NULL_GL10'))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Graphics':'$init'(This),
    init_fields(This),
        ok.

updateGL(This, Gl) ->
        ok.

set(This, Gl) ->
        ok.

% throws Exception
init(This) ->
        ok.

% throws Exception
update(This) ->
        ok.

setOrthoginalMode(This) ->
        ok.

setCameraMode(This) ->
        ok.

getGl10(This) ->
        erlang:get({This, gl}).

setFontDebug(This, Font, FontDebug) ->
        erlang:error({'RuntimeException'}).

