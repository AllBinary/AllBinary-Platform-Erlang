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
% import javax.microedition.lcdui.OpenGLESPostLoadPlatformImage
% import javax.microedition.lcdui.PostLoadImageProcessor
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, textureFactory, undefined),
    allbinary_java:init_field(This, openGLBitmap, undefined),
    erlang:put({This, imageProcessor}, 'OpenGLESImageProcessor':getInstance()),
    erlang:put({This, openGLESImageTranslate}, 'OpenGLESImageTranslate':getInstance()),
    erlang:put({This, openGLESImageProperties}, 'OpenGLESImageProperties':new()),
    ok.


new(Image, BitmapFactory, TextureFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, BitmapFactory, TextureFactory),
    This.

'$init'(This, Image, BitmapFactory, TextureFactory) ->
        'MidpImage':'$init'(This, (erlang:get({Image, '$class'})):getName(Image), erlang:get(allbinary_java:static_key('PostLoadImageProcessor', 'NULL_POST_LOAD_IMAGE_PROCESSOR'))),
        init_fields(This),
        erlang:put({This, openGLBitmap}, (erlang:get({BitmapFactory, '$class'})):createBitmap(BitmapFactory, Image)),
        erlang:put({This, textureFactory}, TextureFactory),
        (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):init(Target_N66613, This) end)('OpenGLImageCacheFactory':getInstance()),
        erlang:put({This, platformImage}, 'OpenGLESPostLoadPlatformImage':getInstance()).

getHeight(This) ->
        trunc((((fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):getHeight(Target_N66795) end)(erlang:get({This, openGLBitmap})) * erlang:get({erlang:get({This, openGLESImageProperties}), scaleY2})))).

getWidth(This) ->
        trunc((((fun(Target_N66884) -> (erlang:get({Target_N66884, '$class'})):getWidth(Target_N66884) end)(erlang:get({This, openGLBitmap})) * erlang:get({erlang:get({This, openGLESImageProperties}), scaleX2})))).

% throws Exception
set(This, Gl) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

initTexture(This, Gl) ->
        try
        case (not (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):contains(Target_N67061, This) end)(erlang:get(allbinary_java:static_key('OpenGLESImage', texture2dList)))) of
            true ->
            (fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):add(Target_N67100, This) end)(erlang:get(allbinary_java:static_key('OpenGLESImage', texture2dList))),
            erlang:put({local, ?MODULE, 'N67046', textures}, array:new(1, {default, 0})),
            (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
            case (erlang:get({erlang:get({This, openGLESImageProperties}), textureID}) =/= (-1)) of
                true ->
                erlang:put({local, ?MODULE, 'N67046', textures}, array:set(0, erlang:get({erlang:get({This, openGLESImageProperties}), textureID}), erlang:get({local, ?MODULE, 'N67046', textures}))),
                (erlang:get({Gl, '$class'})):glDeleteTextures(Gl, 1, erlang:get({local, ?MODULE, 'N67046', textures}), 0);
                false -> ok
            end,
            (erlang:get({Gl, '$class'})):glGenTextures(Gl, 1, erlang:get({local, ?MODULE, 'N67046', textures}), 0),
            erlang:put({erlang:get({This, openGLESImageProperties}), textureID}, array:get(0, erlang:get({local, ?MODULE, 'N67046', textures}))),
            (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
            (erlang:get({Gl, '$class'})):glTexParameterf(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_MIN_FILTER')), erlang:get(allbinary_java:static_key('GL10', 'GL_NEAREST'))),
            (erlang:get({Gl, '$class'})):glTexParameterf(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_WRAP_S')), erlang:get(allbinary_java:static_key('GL10', 'GL_CLAMP_TO_EDGE'))),
            (erlang:get({Gl, '$class'})):glTexParameterf(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_WRAP_T')), erlang:get(allbinary_java:static_key('GL10', 'GL_CLAMP_TO_EDGE'))),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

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

toString(This) ->
        GraphicsStrings = 'GraphicsStrings':getInstance(),
        (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):toString(Target_N68156) end)((fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):appendfloat(Target_N68163, float(erlang:get({erlang:get({This, openGLESImageProperties}), alphaf}))) end)((fun(Target_N68170) -> (erlang:get({Target_N68170, '$class'})):append(Target_N68170, erlang:get({GraphicsStrings, 'OPACITY'})) end)((fun(Target_N68177) -> (erlang:get({Target_N68177, '$class'})):append(Target_N68177, 'MidpImage':toString(This)) end)((fun(Target_N68184) -> (erlang:get({Target_N68184, '$class'})):append(Target_N68184, (erlang:get({This, '$class'})):getName(This)) end)('StringMaker':new()))))).

