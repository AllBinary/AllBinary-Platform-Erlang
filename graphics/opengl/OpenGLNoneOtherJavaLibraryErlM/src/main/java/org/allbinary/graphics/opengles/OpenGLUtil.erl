% Generated Code Do Not Modify
% package org.allbinary.graphics.opengles
% import javax.microedition.lcdui.MidpImage

-module('OpenGLUtil').
-allbinary_package('org.allbinary.graphics.opengles').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLUtil':new()),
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
        erlang:get(allbinary_java:static_key('OpenGLUtil', instance)).

addImage(This, Image) ->
        Image.

clear(This) ->
        ok.

addRunnable(This, Runnable) ->
        ok.

