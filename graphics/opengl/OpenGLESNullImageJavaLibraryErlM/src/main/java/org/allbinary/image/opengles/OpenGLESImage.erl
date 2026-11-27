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
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.platform.graphics.PlatformBitmapBase
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('OpenGLESImage').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OpenGLSurfaceChangedInterface
-allbinary_super(['MidpImage']).
-allbinary_implements(['OpenGLSurfaceChangedInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MidpImage', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_OPENGL_IMAGE'}, 'OpenGLESImage':new(erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')), erlang:get(allbinary_java:static_key('PlatformBitmapBaseFactory', 'NULL_PLATFORM_BITMAP_BASE_FACTORY')), erlang:get(allbinary_java:static_key('PlatformTextureBaseFactory', 'NULL_PLATFORM_TEXTURE_BASE_FACTORY')))),
    erlang:put({?MODULE, texture2dList}, 'BasicArrayListD':new()),
    erlang:put({?MODULE, 'TYPE'}, 4),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, textureFactory, undefined),
    allbinary_java:init_field(This, openGLBitmap, undefined),
    erlang:put({This, openGLESImageProperties}, 'OpenGLESImageProperties':new()),
    erlang:put({This, imageProcessor}, 'OpenGLESImageProcessor':getInstance()),
    erlang:put({This, openGLESImageTranslate}, 'OpenGLESImageTranslate':getInstance()),
    ok.


new(Image, BitmapFactory, TextureFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, BitmapFactory, TextureFactory),
    This.

'$init'(This, Image, BitmapFactory, TextureFactory) ->
    'MidpImage':'$init'(This),
    init_fields(This),
        erlang:put({This, openGLBitmap}, (erlang:get({BitmapFactory, '$class'})):createBitmap(BitmapFactory, Image)),
        erlang:put({This, textureFactory}, TextureFactory).

% throws Exception
set(This, Gl) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

initTexture(This, Gl) ->
        false.

drawRegion(This, Gl, ViewHeight, X_src, Y_src, Width, Height, X, Y, Z) when is_integer(ViewHeight), is_number(X_src), is_number(Y_src), is_number(Width), is_number(Height), is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'MidpImage':drawRegion(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'MidpImage':draw(This, Argument1, Argument2, Argument3, Argument4).

getType(This) ->
        erlang:get(allbinary_java:static_key('OpenGLESImage', 'TYPE')).

