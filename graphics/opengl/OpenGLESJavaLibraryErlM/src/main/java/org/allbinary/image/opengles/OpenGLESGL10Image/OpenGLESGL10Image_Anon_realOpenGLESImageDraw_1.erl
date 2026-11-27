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
% package org.allbinary.image.opengles.OpenGLESGL10Image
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
% import org.allbinary.image.opengles.OpenGLESGL10Image
% import org.allbinary.image.opengles.OpenGLESImageDraw

-module('OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1').
-allbinary_package('org.allbinary.image.opengles.OpenGLESGL10Image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImageDraw']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImageDraw', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, glUtil, undefined),
    allbinary_java:init_field(This, displayInfoSingleton, undefined),
    allbinary_java:init_field(This, textureVertexFloatBuffer, undefined),
    allbinary_java:init_field(This, regionTextureRectangleFloatArray, undefined),
    allbinary_java:init_field(This, regionTextureVertexFloatBuffer, undefined),
    allbinary_java:init_field(This, regionRectangleFloatArray, undefined),
    allbinary_java:init_field(This, regionRectangleVertexFloatBuffer, undefined),
    allbinary_java:init_field(This, openGLESImageProperties, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'OpenGLESImageDraw':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, glUtil}, 'GLUtil':getInstance()),
        erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
        erlang:put({This, textureVertexFloatBuffer}, erlang:get({Jouter, textureVertexFloatBuffer})),
        erlang:put({This, regionTextureRectangleFloatArray}, array:new(8, {default, 0.0})),
        erlang:put({This, regionTextureVertexFloatBuffer}, (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):asFloatBuffer(Target_N66090) end)((fun(Target_N66097) -> (erlang:get({Target_N66097, '$class'})):order(Target_N66097, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2))))),
        erlang:put({This, regionRectangleFloatArray}, array:from_list([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0])),
        erlang:put({This, regionRectangleVertexFloatBuffer}, (fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):asFloatBuffer(Target_N66251) end)((fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):order(Target_N66258, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 3))))),
        erlang:put({This, openGLESImageProperties}, erlang:get({Jouter, openGLESImageProperties})).

drawRegion(This, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) when is_integer(ViewHeight), is_number(X_src), is_number(Y_src), is_number(Width), is_number(Height), is_integer(X), is_integer(Y), is_integer(Z) ->
        ImageWidth = (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):getWidth(Target_N66677) end)(erlang:get({This, jouter})),
        ImageHeight = (fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):getHeight(Target_N66725) end)(erlang:get({This, jouter})),
        erlang:put({This, regionRectangleFloatArray}, array:set(7, float(ViewHeight), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(1, (array:get(7, erlang:get({This, regionRectangleFloatArray})) - Height), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(3, Width, erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(4, array:get(1, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(9, array:get(3, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(10, array:get(7, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(0, (X_src / float(ImageWidth)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(1, (((Y_src + Height)) / float(ImageHeight)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(2, (((X_src + Width)) / float(ImageWidth)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(3, array:get(1, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(4, array:get(0, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(5, (Y_src / float(ImageHeight)), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(6, array:get(2, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(7, array:get(5, erlang:get({This, regionTextureRectangleFloatArray})), erlang:get({This, regionTextureRectangleFloatArray}))),
        U_center = (((array:get(0, erlang:get({This, regionTextureRectangleFloatArray})) + array:get(2, erlang:get({This, regionTextureRectangleFloatArray})))) / 2.0),
        V_center = (((array:get(5, erlang:get({This, regionTextureRectangleFloatArray})) + array:get(1, erlang:get({This, regionTextureRectangleFloatArray})))) / 2.0),
        (fun(Target_N67633) -> (erlang:get({Target_N67633, '$class'})):rotateUVs(Target_N67633, erlang:get({This, regionTextureRectangleFloatArray}), float((-erlang:get({erlang:get({This, openGLESImageProperties}), angle}))), U_center, V_center) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glPushMatrix(Gl),
        ImageProcessor = erlang:get({erlang:get({This, jouter}), imageProcessor}),
        (fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):translate(Target_N67794, Gl, erlang:get({This, jouter}), float(X), float((-Y))) end)(erlang:get({erlang:get({This, jouter}), openGLESImageTranslate})),
        (erlang:get({ImageProcessor, '$class'})):scale(ImageProcessor, Gl, erlang:get({erlang:get({This, openGLESImageProperties}), scaleX}), erlang:get({erlang:get({This, openGLESImageProperties}), scaleY})),
        (erlang:get({ImageProcessor, '$class'})):colorMask(ImageProcessor, Gl, erlang:get({erlang:get({This, openGLESImageProperties}), redf}), erlang:get({erlang:get({This, openGLESImageProperties}), greenf}), erlang:get({erlang:get({This, openGLESImageProperties}), bluef}), erlang:get({erlang:get({This, openGLESImageProperties}), alphaf})),
        (fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):translate2(Target_N68054, Gl, erlang:get({This, jouter})) end)(erlang:get({erlang:get({This, jouter}), openGLESImageTranslate})),
        (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):put(Target_N68097, erlang:get({This, regionRectangleFloatArray})) end)(erlang:get({This, regionRectangleVertexFloatBuffer})),
        (fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):position(Target_N68134, erlang:get({This, regionRectangleVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glVertexPointer(Gl, 3, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionRectangleVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (fun(Target_N68408) -> (erlang:get({Target_N68408, '$class'})):put(Target_N68408, erlang:get({This, regionTextureRectangleFloatArray})) end)(erlang:get({This, regionTextureVertexFloatBuffer})),
        (fun(Target_N68445) -> (erlang:get({Target_N68445, '$class'})):position(Target_N68445, erlang:get({This, regionTextureVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glTexCoordPointer(Gl, 2, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionTextureVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glDrawArrays(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TRIANGLE_STRIP')), 0, 4),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glPopMatrix(Gl);
drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'OpenGLESImageDraw':drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        Width = (fun(Target_N68973) -> (erlang:get({Target_N68973, '$class'})):getWidth(Target_N68973) end)(erlang:get({This, jouter})),
        Height = (fun(Target_N69021) -> (erlang:get({Target_N69021, '$class'})):getHeight(Target_N69021) end)(erlang:get({This, jouter})),
        erlang:put({This, regionRectangleFloatArray}, array:set(7, float((fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):getLastHeight(Target_N69076) end)(erlang:get({This, displayInfoSingleton}))), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(1, (array:get(7, erlang:get({This, regionRectangleFloatArray})) - float(Height)), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(3, float(Width), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(4, array:get(1, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(9, array:get(3, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionRectangleFloatArray}, array:set(10, array:get(7, erlang:get({This, regionRectangleFloatArray})), erlang:get({This, regionRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(0, 0.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(1, 1.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(2, 1.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(3, 1.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(4, 0.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(5, 0.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(6, 1.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        erlang:put({This, regionTextureRectangleFloatArray}, array:set(7, 0.0, erlang:get({This, regionTextureRectangleFloatArray}))),
        (erlang:get({Gl, '$class'})):glPushMatrix(Gl),
        (fun(Target_N69638) -> (erlang:get({Target_N69638, '$class'})):translate(Target_N69638, Gl, erlang:get({This, jouter}), float(X), float((-Y))) end)(erlang:get({erlang:get({This, jouter}), openGLESImageTranslate})),
        ImageProcessor = erlang:get({erlang:get({This, jouter}), imageProcessor}),
        (erlang:get({ImageProcessor, '$class'})):scale(ImageProcessor, Gl, erlang:get({erlang:get({This, openGLESImageProperties}), scaleX}), erlang:get({erlang:get({This, openGLESImageProperties}), scaleY})),
        (erlang:get({ImageProcessor, '$class'})):colorMask(ImageProcessor, Gl, erlang:get({erlang:get({This, openGLESImageProperties}), redf}), erlang:get({erlang:get({This, openGLESImageProperties}), greenf}), erlang:get({erlang:get({This, openGLESImageProperties}), bluef}), erlang:get({erlang:get({This, openGLESImageProperties}), alphaf})),
        (fun(Target_N69950) -> (erlang:get({Target_N69950, '$class'})):translate2(Target_N69950, Gl, erlang:get({This, jouter})) end)(erlang:get({erlang:get({This, jouter}), openGLESImageTranslate})),
        (fun(Target_N69993) -> (erlang:get({Target_N69993, '$class'})):put(Target_N69993, erlang:get({This, regionRectangleFloatArray})) end)(erlang:get({This, regionRectangleVertexFloatBuffer})),
        (fun(Target_N70030) -> (erlang:get({Target_N70030, '$class'})):position(Target_N70030, erlang:get({This, regionRectangleVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glVertexPointer(Gl, 3, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, regionRectangleVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
        (erlang:get({Gl, '$class'})):glEnableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (fun(Target_N70304) -> (erlang:get({Target_N70304, '$class'})):rotateUVs(Target_N70304, erlang:get({This, regionTextureRectangleFloatArray}), float((-erlang:get({erlang:get({This, openGLESImageProperties}), angle}))), 0.5, 0.5) end)(erlang:get({This, glUtil})),
        (fun(Target_N70381) -> (erlang:get({Target_N70381, '$class'})):position(Target_N70381, erlang:get({This, textureVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (fun(Target_N70422) -> (erlang:get({Target_N70422, '$class'})):put(Target_N70422, erlang:get({This, regionTextureRectangleFloatArray})) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N70459) -> (erlang:get({Target_N70459, '$class'})):position(Target_N70459, erlang:get({This, textureVertexFloatBuffer}), 0) end)(erlang:get({This, glUtil})),
        (erlang:get({Gl, '$class'})):glTexCoordPointer(Gl, 2, erlang:get(allbinary_java:static_key('GL10', 'GL_FLOAT')), 0, erlang:get({This, textureVertexFloatBuffer})),
        (erlang:get({Gl, '$class'})):glDrawArrays(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TRIANGLE_STRIP')), 0, 4),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_VERTEX_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisableClientState(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_COORD_ARRAY'))),
        (erlang:get({Gl, '$class'})):glDisable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glPopMatrix(Gl);
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImageDraw':draw(This, Argument1, Argument2, Argument3, Argument4).

