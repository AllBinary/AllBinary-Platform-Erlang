% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import javax.microedition.khronos.opengles.GL10
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.image.opengles.OpenGLStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.PreLogUtil

-module('OpenGLLogUtil').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLLogUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MAX_TEXTURE'}, " Max Texture Size: "),
    erlang:put({This, 'LOG_ERROR'}, "logError"),
    erlang:put({This, 'IMAGE'}, " Image: "),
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
        erlang:get(allbinary_java:static_key('OpenGLLogUtil', instance)).

logError(This, Gl) ->
        Error = (erlang:get({Gl, '$class'})):glGetError(Gl),
        case (Error =/= erlang:get(allbinary_java:static_key('GL10', 'GL_NO_ERROR'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'OpenGLStrings':getInstance(), 'GL_ERROR_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Error),
            case (Error =:= 1281) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'MAX_TEXTURE'})),
                MaxTextureSize = array:new(1, {default, 0}),
                (erlang:get({Gl, '$class'})):glGetIntegerv(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_MAX_TEXTURE_SIZE')), MaxTextureSize, 0),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(0, MaxTextureSize));
                false -> ok
            end,
            case (Error =:= 1280) of
                true ->
                'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({'OpenGLStrings':getInstance(), 'SET'}));
                false ->
                'ForcedLogUtil':log((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This)
            end;
            false -> ok
        end.

logError(This, Gl, Image) ->
        Error = (erlang:get({Gl, '$class'})):glGetError(Gl),
        case (Error =/= erlang:get(allbinary_java:static_key('GL10', 'GL_NO_ERROR'))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'OpenGLStrings':getInstance(), 'GL_ERROR_LABEL'})),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Error),
            case (Error =:= 1281) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'MAX_TEXTURE'})),
                MaxTextureSize = array:new(1, {default, 0}),
                (erlang:get({Gl, '$class'})):glGetIntegerv(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_MAX_TEXTURE_SIZE')), MaxTextureSize, 0),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(0, MaxTextureSize));
                false -> ok
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IMAGE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Image, '$class'})):toString(Image)),
            'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'LOG_ERROR'}));
            false -> ok
        end.

