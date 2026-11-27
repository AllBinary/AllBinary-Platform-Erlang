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
% package org.allbinary.image.opengles
% import java.nio.ByteBuffer
% import java.nio.ByteOrder
% import java.nio.FloatBuffer
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.opengles.OpenGLLogUtil
% import org.allbinary.opengles.GLUtil
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory
% import org.allbinary.image.opengles.OpenGLESGL10Image.OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1
% import org.allbinary.image.opengles.OpenGLESImageDraw

-module('OpenGLESGL10Image').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImage']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImage', Function, Arguments).

init_fields(This) ->
    erlang:put({This, textureVertexFloatBuffer}, (fun(Target_N65949) -> (erlang:get({Target_N65949, '$class'})):asFloatBuffer(Target_N65949) end)((fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):order(Target_N65956, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2))))),
    erlang:put({This, realOpenGLESImageDraw}, 'OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1':new(This)),
    erlang:put({This, openGLESImageDraw}, 'OpenGLESImageDraw':getInstance()),
    ok.


new(Image, BitmapFactory, TextureFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, BitmapFactory, TextureFactory),
    This.

'$init'(This, Image, BitmapFactory, TextureFactory) ->
        'OpenGLESImage':'$init'(This, Image, BitmapFactory, TextureFactory),
        init_fields(This),
        (erlang:get({This, '$class'})):initVertices(This).

initVertices(This) ->
        (fun(Target_N66291) -> (erlang:get({Target_N66291, '$class'})):put(Target_N66291, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66321) -> (erlang:get({Target_N66321, '$class'})):put(Target_N66321, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):put(Target_N66351, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66381) -> (erlang:get({Target_N66381, '$class'})):put(Target_N66381, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):put(Target_N66411, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66441) -> (erlang:get({Target_N66441, '$class'})):put(Target_N66441, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):put(Target_N66471, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):put(Target_N66501, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66531) -> (erlang:get({Target_N66531, '$class'})):rewind(Target_N66531) end)(erlang:get({This, textureVertexFloatBuffer})).

set(This, Gl) ->
        Gl10 = Gl,
        case 'OpenGLESImage':initTexture(This, Gl10) of
            true ->
            (fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):load(Target_N66667, Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), 0, This, 0, true) end)(erlang:get({This, textureFactory})),
            (erlang:get({Gl10, '$class'})):glDisable(Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
            erlang:put({This, openGLESImageDraw}, erlang:get({This, realOpenGLESImageDraw})),
            (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):logError(Target_N66806, Gl10, This) end)('OpenGLLogUtil':getInstance());
            false -> ok
        end.

drawRegion(This, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) when is_integer(ViewHeight), is_number(X_src), is_number(Y_src), is_number(Width), is_number(Height), is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):drawRegion(Target_N66914, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) end)(erlang:get({This, openGLESImageDraw}));
drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'OpenGLESImage':drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):draw(Target_N67235, Gl, X, Y, Z) end)(erlang:get({This, openGLESImageDraw}));
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImage':draw(This, Argument1, Argument2, Argument3, Argument4).

