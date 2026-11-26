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
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.opengles.OpenGLLogUtil
% import org.allbinary.opengles.GLUtil
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory

-module('OpenGLESGL10Image').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImage']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImage', Function, Arguments).

init_fields(This) ->
    erlang:put({This, textureVertexFloatBuffer}, (fun(Target_N65907) -> (erlang:get({Target_N65907, '$class'})):asFloatBuffer(Target_N65907) end)((fun(Target_N65914) -> (erlang:get({Target_N65914, '$class'})):order(Target_N65914, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2))))),
    erlang:put({This, realOpenGLESImageDraw}, 'OpenGLESImageDraw':new() % Java anonymous class body: implement it as a module
%         erlang:put({This, glUtil}, 'GLUtil':getInstance())
%         erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance())
%         erlang:put({This, textureVertexFloatBuffer}, erlang:get({This, textureVertexFloatBuffer}))
%         erlang:put({This, regionTextureRectangleFloatArray}, array:new(8, {default, 0.0}))
%         erlang:put({This, regionTextureVertexFloatBuffer}, (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):asFloatBuffer(Target_N66253) end)((fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):order(Target_N66260, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 2)))))
%         erlang:put({This, regionRectangleFloatArray}, array:from_list([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]))
%         erlang:put({This, regionRectangleVertexFloatBuffer}, (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):asFloatBuffer(Target_N66465) end)((fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):order(Target_N66472, 'ByteOrder':nativeOrder()) end)('ByteBuffer':allocateDirect(((4 * 4) * 3)))))
%         erlang:put({This, openGLESImageProperties}, erlang:get({This, openGLESImageProperties}))
%         ok % drawRegion
%         ok % draw
),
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
        (fun(Target_N71069) -> (erlang:get({Target_N71069, '$class'})):put(Target_N71069, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71099) -> (erlang:get({Target_N71099, '$class'})):put(Target_N71099, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71129) -> (erlang:get({Target_N71129, '$class'})):put(Target_N71129, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71159) -> (erlang:get({Target_N71159, '$class'})):put(Target_N71159, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71189) -> (erlang:get({Target_N71189, '$class'})):put(Target_N71189, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71219) -> (erlang:get({Target_N71219, '$class'})):put(Target_N71219, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71249) -> (erlang:get({Target_N71249, '$class'})):put(Target_N71249, 1.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71279) -> (erlang:get({Target_N71279, '$class'})):put(Target_N71279, 0.0) end)(erlang:get({This, textureVertexFloatBuffer})),
        (fun(Target_N71309) -> (erlang:get({Target_N71309, '$class'})):rewind(Target_N71309) end)(erlang:get({This, textureVertexFloatBuffer})).

set(This, Gl) ->
        Gl10 = Gl,
        case 'OpenGLESImage':initTexture(This, Gl10) of
            true ->
            (fun(Target_N71445) -> (erlang:get({Target_N71445, '$class'})):load(Target_N71445, Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), 0, This, 0, true) end)(erlang:get({This, textureFactory})),
            (erlang:get({Gl10, '$class'})):glDisable(Gl10, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
            erlang:put({This, openGLESImageDraw}, erlang:get({This, realOpenGLESImageDraw})),
            (fun(Target_N71584) -> (erlang:get({Target_N71584, '$class'})):logError(Target_N71584, Gl10, This) end)('OpenGLLogUtil':getInstance());
            false -> ok
        end.

drawRegion(This, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) when is_integer(ViewHeight), is_number(X_src), is_number(Y_src), is_number(Width), is_number(Height), is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N71692) -> (erlang:get({Target_N71692, '$class'})):drawRegion(Target_N71692, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) end)(erlang:get({This, openGLESImageDraw}));
drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'OpenGLESImage':drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N72013) -> (erlang:get({Target_N72013, '$class'})):draw(Target_N72013, Gl, X, Y, Z) end)(erlang:get({This, openGLESImageDraw}));
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImage':draw(This, Argument1, Argument2, Argument3, Argument4).

