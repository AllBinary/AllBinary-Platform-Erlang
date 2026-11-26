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
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps

-module('GPoint').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'POINT_LABEL'}, "Point: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, z, 0),
    ok.


getInstance(Point) ->
        'GPoint':new((erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point), (erlang:get({Point, '$class'})):getZ(Point)).

new(X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, X, Y, Z),
    This.

'$init'(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
    init_fields(This),
        erlang:put({This, x}, X),
        erlang:put({This, y}, Y),
        erlang:put({This, z}, Z).

getX(This) ->
        erlang:get({This, x}).

getY(This) ->
        erlang:get({This, y}).

getZ(This) ->
        erlang:get({This, z}).

getRawX(This) ->
        erlang:get({This, x}).

getRawY(This) ->
        erlang:get({This, y}).

getRawZ(This) ->
        erlang:get({This, z}).

toString(This) ->
        'GPoint':toStringStatic((erlang:get({This, '$class'})):getX(This), (erlang:get({This, '$class'})):getY(This), (erlang:get({This, '$class'})):getZ(This)).

toStringStatic(X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        StringBuffer = 'StringMaker':new(),
        PositionStrings = 'PositionStrings':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('GPoint', 'POINT_LABEL'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'X_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, X),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Y_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Y),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({PositionStrings, 'Z_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Z),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

