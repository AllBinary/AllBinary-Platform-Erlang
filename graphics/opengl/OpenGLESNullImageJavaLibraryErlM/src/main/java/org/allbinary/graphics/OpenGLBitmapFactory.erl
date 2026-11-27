% Generated Code Do Not Modify
% package org.allbinary.graphics
% import java.io.IOException
% import java.io.InputStream
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.logic.NullUtil
% import org.allbinary.platform.graphics.PlatformBitmapBase
% import org.allbinary.platform.graphics.PlatformBitmapBaseFactory

-module('OpenGLBitmapFactory').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlatformBitmapBaseFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlatformBitmapBaseFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLBitmapFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ARGB_8888'}, 'OpenGLBitmapConfig':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'PlatformBitmapBaseFactory':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLBitmapFactory', instance)).

createBitmap(This, Width, Height, Config) when is_integer(Width), is_integer(Height) ->
        'OpenGLBitmap':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}));
createBitmap(This, Argument1, Argument2, Argument3) ->
    'PlatformBitmapBaseFactory':createBitmap(This, Argument1, Argument2, Argument3).

% throws IOException
decodeStream(This, InputStream) ->
        'OpenGLBitmap':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})).

createBitmap(This, Image) ->
        'OpenGLBitmap':new(erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})).

