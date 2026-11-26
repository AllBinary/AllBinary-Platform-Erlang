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
% package org.allbinary.media.image.cache
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels

-module('BufferedImageInfo').
-allbinary_package('org.allbinary.media.image.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, type, 0),
    ok.


new(Width, Height, Type) when is_integer(Width), is_integer(Height), is_integer(Type) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Type),
    This.

'$init'(This, Width, Height, Type) when is_integer(Width), is_integer(Height), is_integer(Type) ->
    init_fields(This),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height),
        erlang:put({This, type}, Type).

getWidth(This) ->
        erlang:get({This, width}).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width).

getHeight(This) ->
        erlang:get({This, height}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height).

getType(This) ->
        erlang:get({This, type}).

setType(This, Type) when is_integer(Type) ->
        erlang:put({This, type}, Type).

toString(This) ->
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "BufferedImageInfo -"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getWidth(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getHeight(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Type: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getType(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

