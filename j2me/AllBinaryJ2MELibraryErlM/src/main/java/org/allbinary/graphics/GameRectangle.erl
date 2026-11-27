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
% package org.allbinary.graphics
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps

-module('GameRectangle').
-allbinary_package('org.allbinary.graphics').
-allbinary_java_name('Rectangle').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, point, undefined),
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    ok.


new(Point, Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Point, Width, Height),
    This.

'$init'(This, Point, Width, Height) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        erlang:put({This, point}, Point),
        erlang:put({This, width}, Width),
        erlang:put({This, height}, Height).

getPoint(This) ->
        erlang:get({This, point}).

setPoint(This, Point) ->
        erlang:put({This, point}, Point).

getMaxX(This) ->
        ((fun(Target_N66041) -> (erlang:get({Target_N66041, '$class'})):getX(Target_N66041) end)(erlang:get({This, point})) + erlang:get({This, width})).

getMaxY(This) ->
        ((fun(Target_N66106) -> (erlang:get({Target_N66106, '$class'})):getY(Target_N66106) end)(erlang:get({This, point})) + erlang:get({This, height})).

getWidth(This) ->
        erlang:get({This, width}).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width).

getHeight(This) ->
        erlang:get({This, height}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):toString(Target_N66450) end)((erlang:get({This, '$class'})):getPoint(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'WIDTH_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getWidth(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'HEIGHT_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getHeight(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " MaxX: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMaxX(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " MaxY: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getMaxY(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

