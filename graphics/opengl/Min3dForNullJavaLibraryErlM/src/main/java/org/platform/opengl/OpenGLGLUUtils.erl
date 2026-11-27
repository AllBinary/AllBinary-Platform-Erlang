% Generated Code Do Not Modify
% package org.platform.opengl
% import java.nio.ByteBuffer
% import javax.microedition.khronos.opengles.GL10
% import org.allbinary.graphics.OpenGLBitmap
% import org.allbinary.image.opengles.OpenGLESImage

-module('OpenGLGLUUtils').
-allbinary_package('org.platform.opengl').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLGLUUtils':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLGLUUtils', instance)).

makeByteBuffer(This, Bmp, Flip) when is_boolean(Flip) ->
        erlang:error({'RuntimeException'}).

texImage2D(This, Gl, GlVersion, Target, Level, GenerateMipMap, OpenGLESImage, Border, Flip) when (is_list(GlVersion) orelse GlVersion =:= undefined), is_integer(Target), is_integer(Level), is_boolean(GenerateMipMap), is_integer(Border), is_boolean(Flip) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(OpenGLESImage, 'OpenGLBitmap')), texImage2D__LGL10_2LString_2IIZLOpenGLBitmap_2IZ}, {false, undefined}]) of
        {true, AllBinaryOverload_N65884} -> apply(?MODULE, AllBinaryOverload_N65884, [This, Gl, GlVersion, Target, Level, GenerateMipMap, OpenGLESImage, Border, Flip]);
        false -> texImage2D__LGL10_2LString_2IIZLOpenGLESImage_2IZ(This, Gl, GlVersion, Target, Level, GenerateMipMap, OpenGLESImage, Border, Flip)
    end
% unreachable Java overload texImage2D(GL10 gl, String glVersion, INT target, INT level, BOOLEAN generateMipMap, OpenGLBitmap bitmap, INT border, BOOLEAN flip) has the same guards as an earlier clause
.

texImage2D__LGL10_2LString_2IIZLOpenGLESImage_2IZ(This, Gl, GlVersion, Target, Level, GenerateMipMap, OpenGLESImage, Border, Flip) when (is_list(GlVersion) orelse GlVersion =:= undefined), is_integer(Target), is_integer(Level), is_boolean(GenerateMipMap), is_integer(Border), is_boolean(Flip) ->
        erlang:error({'RuntimeException'}).

texImage2D__LGL10_2LString_2IIZLOpenGLBitmap_2IZ(This, Gl, GlVersion, Target, Level, GenerateMipMap, Bitmap, Border, Flip) when (is_list(GlVersion) orelse GlVersion =:= undefined), is_integer(Target), is_integer(Level), is_boolean(GenerateMipMap), is_integer(Border), is_boolean(Flip) ->
        erlang:error({'RuntimeException'}).


