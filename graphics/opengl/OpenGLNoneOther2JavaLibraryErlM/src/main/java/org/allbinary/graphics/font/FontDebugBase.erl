% Generated Code Do Not Modify
% package org.allbinary.graphics.font
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.logic.string.StringMaker

-module('FontDebugBase').
-allbinary_package('org.allbinary.graphics.font').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instanceBase}, 'FontDebugBase':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SET_FONT'}, "setFont"),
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
        erlang:get(allbinary_java:static_key('FontDebugBase', instanceBase)).

debugMetrics(This, CurrentFont, ConvertedTextSize, DisplayMetrics, StringBuffer) when is_number(ConvertedTextSize) ->
        ok.

debugDpi(This, DensityDpi, StringBuffer) when is_integer(DensityDpi) ->
        ok.

debugDimension(This, CurrentFont, ConvertedTextSize, LongestDimensionTotalPixels, StringBuffer) when is_number(ConvertedTextSize), is_integer(LongestDimensionTotalPixels) ->
        ok.

