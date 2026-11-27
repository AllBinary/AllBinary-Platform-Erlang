%
% AllBinary Open License Version 1
% Copyright (c) 2026 AllBinary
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
% package org.allbinary
% import java.io.IOException
% import java.io.InputStream
% import javax.microedition.lcdui.Form
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.MidpItem
% import javax.microedition.media.Manager
% import javax.microedition.media.MediaException
% import javax.microedition.media.Player

-module('MIDPUtil').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MIDPUtil':new()),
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
        erlang:get(allbinary_java:static_key('MIDPUtil', instance)).

createImageWH(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        'MidpImage':createImage(Width, Height).

createImageFromByteArray(This, ImageData, ImageOffset, ImageLength) when (is_tuple(ImageData) orelse ImageData =:= undefined), is_integer(ImageOffset), is_integer(ImageLength) ->
        'MidpImage':createImage(ImageData, ImageOffset, ImageLength).

% throws IOException
createImageFromInputStream(This, InputStream) ->
        'MidpImage':createImage(InputStream).

% throws IOException, MediaException
createPlayerFromInputStream(This, InputStream, Type) when (is_list(Type) orelse Type =:= undefined) ->
        'Manager':createPlayer(InputStream, Type).

appendItem(This, Form, Item) ->
        (erlang:get({Form, '$class'})):append(Form, Item).

