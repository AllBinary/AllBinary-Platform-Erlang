% Generated Code Do Not Modify
% package org.allbinary.media.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.graphics.opengles.OpenGLUtil
% import org.allbinary.image.opengles.OpenGLESImage
% import org.allbinary.image.opengles.OpenGLESImageExclusionUtil

-module('SwtOpenGLESImageBridge').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

addImage(Util, Image) ->
        (erlang:get({Util, '$class'})):addImage(Util, Image).

isCustomScaling(Util, Image) ->
        (erlang:get({Util, '$class'})):isCustomScaling(Util, Image).

getOpenGLESImage(Image) ->
        Image.

getBitmapImage(Image) ->
        (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):getImage(Target_N66033) end)(erlang:get({Image, openGLBitmap})).

asImage(Image) ->
        Image.

