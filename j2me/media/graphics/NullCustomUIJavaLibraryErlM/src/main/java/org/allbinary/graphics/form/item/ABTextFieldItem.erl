% Generated Code Do Not Modify
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.visitor.Visitor

-module('ABTextFieldItem').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABTextItem']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABTextItem', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, font, undefined),
    ok.


new(Canvas, Visitor, Label, Value, MaxSize, Layout, AltText, Font, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), (is_list(Value) orelse Value =:= undefined), is_integer(MaxSize), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Canvas, Visitor, Label, Value, MaxSize, Layout, AltText, Font, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Canvas, Visitor, Label, Value, MaxSize, Layout, AltText, Font, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), (is_list(Value) orelse Value =:= undefined), is_integer(MaxSize), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
        'ABTextItem':'$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        erlang:put({This, font}, Font).

getLabel(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

setLabel(This, Label) when (is_list(Label) orelse Label =:= undefined) ->
        ok;
setLabel(This, Argument1) ->
    'ABTextItem':setLabel(This, Argument1).

getString(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

setString(This, String) when (is_list(String) orelse String =:= undefined) ->
        ok;
setString(This, Argument1) ->
    'ABTextItem':setString(This, Argument1).

setFocus(This, State) when is_boolean(State) ->
        ok;
setFocus(This, Argument1) ->
    'ABTextItem':setFocus(This, Argument1).

getFontHeight(This) ->
        (fun(Target_N66313) -> (erlang:get({Target_N66313, '$class'})):getHeight(Target_N66313) end)(erlang:get({This, font})).

setBackgroundBasicColorP(This, BasicColor) ->
        ok.

setForegroundBasicColorP(This, BasicColor) ->
        ok.

