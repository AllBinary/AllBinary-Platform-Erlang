% Generated Code Do Not Modify
% package org.allbinary.graphics.displayable
% import javax.microedition.lcdui.MidpImage

-module('ScreenRelationalUtil').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ScreenRelationalUtil':new()),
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
        erlang:get(allbinary_java:static_key('ScreenRelationalUtil', instance)).

getScaleImage(This, Image) ->
        (erlang:get({This, '$class'})):getScaleWH(This, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image)).

getScaleWH(This, AWidth, AHeight) when is_integer(AWidth), is_integer(AHeight) ->
        (erlang:get({This, '$class'})):getScaleWHA(This, AWidth, AHeight, 20).

getScaleWHA(This, AWidth, AHeight, Add) when is_integer(AWidth), is_integer(AHeight), is_integer(Add) ->
        DisplayInfoSingleton = 'DisplayInfoSingleton':getInstance(),
        Last = (erlang:get({DisplayInfoSingleton, '$class'})):getLast(DisplayInfoSingleton),
        Width = float(array:get(erlang:get({DisplayInfoSingleton, 'WIDTH'}), Last)),
        Height = float(array:get(erlang:get({DisplayInfoSingleton, 'HEIGHT'}), Last)),
        erlang:put({local, ?MODULE, 'N65920', largestSize}, Width),
        case (erlang:get({local, ?MODULE, 'N65920', largestSize}) < Height) of
            true ->
            erlang:put({local, ?MODULE, 'N65920', largestSize}, Height);
            false -> ok
        end,
        Scale = ((erlang:get({local, ?MODULE, 'N65920', largestSize})) / float(AWidth)),
        Scale.

getScaledHeight(This, AWidth, AHeight) when is_integer(AWidth), is_integer(AHeight) ->
        trunc((((erlang:get({This, '$class'})):getScaleWH(This, AWidth, AHeight) * float(AHeight)))).

getScaledHeightAdd(This, AWidth, AHeight, Add) when is_integer(AWidth), is_integer(AHeight), is_integer(Add) ->
        trunc((((erlang:get({This, '$class'})):getScaleWHA(This, AWidth, AHeight, Add) * float(AHeight)))).

