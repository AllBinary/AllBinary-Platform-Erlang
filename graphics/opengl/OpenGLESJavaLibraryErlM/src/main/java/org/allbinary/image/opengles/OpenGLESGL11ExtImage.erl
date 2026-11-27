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
% import javax.microedition.khronos.opengles.GL11
% import javax.microedition.khronos.opengles.GL11Ext
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.opengles.OpenGLLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
% import org.allbinary.platform.opengles.PlatformTextureBaseFactory

-module('OpenGLESGL11ExtImage').
-allbinary_package('org.allbinary.image.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['OpenGLESImage']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OpenGLESImage', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, a, 0),
    allbinary_java:init_field(This, rectangle, undefined),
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
        (erlang:get({This, '$class'})):onDisplayChangeEvent(This, erlang:get({'DisplayInfoSingleton':getInstance(), displayChangeEvent})),
        erlang:put({This, rectangle}, array:from_list([0, (erlang:get({This, '$class'})):getHeight(This), (erlang:get({This, '$class'})):getWidth(This), (-(erlang:get({This, '$class'})):getHeight(This))])).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        try
            (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):putF(Target_N66323, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onResize") end)(erlang:get({This, logUtil})),
            erlang:put({This, a}, ((fun(Target_N66394) -> (erlang:get({Target_N66394, '$class'})):getLastHeight(Target_N66394) end)('DisplayInfoSingleton':getInstance()) - (erlang:get({This, '$class'})):getHeight(This)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):put(Target_N66447, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onResize", E) end)(erlang:get({This, logUtil}))
        end.

set(This, Gl) ->
        (erlang:get({This, '$class'})):onDisplayChangeEvent(This, erlang:get({'DisplayInfoSingleton':getInstance(), displayChangeEvent})),
        Gl11 = Gl,
        case 'OpenGLESImage':initTexture(This, Gl11) of
            true ->
            (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):load(Target_N66711, Gl11, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), 0, This, 0, true) end)(erlang:get({This, textureFactory})),
            (erlang:get({Gl11, '$class'})):glTexParameteriv(Gl11, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get(allbinary_java:static_key('GL11Ext', 'GL_TEXTURE_CROP_RECT_OES')), erlang:get({This, rectangle}), 0),
            (erlang:get({Gl11, '$class'})):glDisable(Gl11, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
            (fun(Target_N66889) -> (erlang:get({Target_N66889, '$class'})):logError(Target_N66889, Gl11, This) end)('OpenGLLogUtil':getInstance());
            false -> ok
        end.

draw(This, Gl, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (erlang:get({Gl, '$class'})):glEnable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D'))),
        (erlang:get({Gl, '$class'})):glBindTexture(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')), erlang:get({erlang:get({This, openGLESImageProperties}), textureID})),
        Gl11Ext = Gl,
        (erlang:get({Gl11Ext, '$class'})):glDrawTexfOES(Gl11Ext, float(X), float(((erlang:get({This, a}) - Y))), float(Z), float((erlang:get({This, '$class'})):getWidth(This)), float((erlang:get({This, '$class'})):getHeight(This))),
        (erlang:get({Gl, '$class'})):glDisable(Gl, erlang:get(allbinary_java:static_key('GL10', 'GL_TEXTURE_2D')));
draw(This, Argument1, Argument2, Argument3, Argument4) ->
    'OpenGLESImage':draw(This, Argument1, Argument2, Argument3, Argument4).

