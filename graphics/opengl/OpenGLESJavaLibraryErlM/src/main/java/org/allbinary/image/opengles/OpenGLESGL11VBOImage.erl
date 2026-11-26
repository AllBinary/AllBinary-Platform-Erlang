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
% import javax.microedition.lcdui.Image
% import org.allbinary.graphics.opengles.OpenGLLogUtil
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.opengles.GLUtil
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory

-module('OpenGLESGL11VBOImage').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImage']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImage', Function, Arguments).

init_fields(This) ->
    erlang:put({This, glUtil}, 'GLUtil':getInstance()),
    erlang:put({This, textureVertexFloatBuffer}, (fun(Target_N65957) -> (erlang:get({Target_N65957, '$class'})):asFloatBuffer(Target_N65957) end)((fun(Target_N65964) -> (erlang:get({Target_N65964, '$class'})):order(Target_N65964, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2))))),
    erlang:put({This, regionRectangleFloatArray}, array:from_list([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0])),
    erlang:put({This, regionRectangleVertexFloatBuffer}, (fun(Target_N66967) -> (erlang:get({Target_N66967, '$class'})):asFloatBuffer(Target_N66967) end)((fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):order(Target_N66974, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 3))))),
    erlang:put({This, regionTextureRectangleFloatArray}, array:new(8, {default, 0.0})),
    erlang:put({This, regionTextureVertexFloatBuffer}, (fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):asFloatBuffer(Target_N67131) end)((fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):order(Target_N67138, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2))))),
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
        (erlang:get({This, '$class'})):initVertices(This),
        (fun(Target_N66106) -> (erlang:get({Target_N66106, '$class'})):put(Target_N66106, erlang:get({This, regionRectangleFloatArray})) end)(erlang:get({This, regionRectangleVertexFloatBuffer})),
        (fun(Target_N66143) -> (erlang:get({Target_N66143, '$class'})):put(Target_N66143, erlang:get({This, regionTextureRectangleFloatArray})) end)(erlang:get({This, regionTextureVertexFloatBuffer})).

initVertices(This) ->
        (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):put(Target_N66277, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):put(Target_N66307, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66337) -> (erlang:get({Target_N66337, '$class'})):put(Target_N66337, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):put(Target_N66367, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66397) -> (erlang:get({Target_N66397, '$class'})):put(Target_N66397, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):put(Target_N66427, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):put(Target_N66457, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):put(Target_N66487, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N66517) -> (erlang:get({Target_N66517, '$class'})):rewind(Target_N66517) end)(erlang:get({This, textureVertexFloatBuffer})).

set(This, Gl) ->
        Gl10 = Gl,
        case 'OpenGLESImage':initTexture(This, Gl10) of
            true ->
            (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):load(Target_N66653, Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), 0, This, 0, true) end)(erlang:get({This, textureFactory})),
            (erlang:get({Gl10, '$class'})):glDisable(Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
            (fun(Target_N66761) -> (erlang:get({Target_N66761, '$class'})):logError(Target_N66761, Gl10, This) end)('OpenGLLogUtil':getInstance());
            false -> ok
        end.

drawRegion(This, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) when is_integer(ViewHeight), is_number(X_src), is_number(Y_src), is_number(Width), is_number(Height), is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, regionRectangleFloatArray}, array:set(0, float(X), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(7, float((ViewHeight - Y)), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(1, (array:get(7, erlang:get({This, regionRectangleFloatArray})) - Height), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(3, (float(X) + Width), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(4, array:get(1, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(6, float(X), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(9, array:get(3, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(10, array:get(7, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(0, (X_src / (erlang:get({This, '$class'})):getWidth(This)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(1, (((Y_src + Height)) / (erlang:get({This, '$class'})):getHeight(This)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(2, (((X_src + Width)) / (erlang:get({This, '$class'})):getWidth(This)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(3, array:get(1, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(4, array:get(0, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(5, (Y_src / (erlang:get({This, '$class'})):getHeight(This)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(6, array:get(2, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(7, array:get(5, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        (fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):position(Target_N68042, erlang:get({This, regionRectangleVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glVertexPointer(Gl, 3, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionRectangleVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (fun(Target_N68320) -> (erlang:get({Target_N68320, '$class'})):position(Target_N68320, erlang:get({This, regionTextureVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glTexCoordPointer(Gl, 2, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionTextureVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glDrawArrays(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TRIANGLE_STRIP')), 0, 4),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')));
drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'OpenGLESImage':drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        erlang:put({This, regionRectangleFloatArray}, array:set(0, float(X), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(7, float((((fun(Target_N68879) -> (erlang:get({Target_N68879, '$class'})):getLastHeight(Target_N68879) end)('DisplayInfoSingleton':getInstance()) - Y))), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(1, (array:get(7, erlang:get({This, regionRectangleFloatArray})) - (erlang:get({This, '$class'})):getHeight(This)), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(3, float(((X + (erlang:get({This, '$class'})):getWidth(This)))), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(4, array:get(1, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(6, float(X), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(9, array:get(3, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(10, array:get(7, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        (fun(Target_N69231) -> (erlang:get({Target_N69231, '$class'})):position(Target_N69231, erlang:get({This, regionRectangleVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glVertexPointer(Gl, 3, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionRectangleVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (fun(Target_N69509) -> (erlang:get({Target_N69509, '$class'})):position(Target_N69509, erlang:get({This, textureVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glTexCoordPointer(Gl, 2, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, textureVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glDrawArrays(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TRIANGLE_STRIP')), 0, 4),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')));
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImage':draw(This, Argument1, Argument2, Argument3, Argument4).

