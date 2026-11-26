% Generated Code Do Not Modify
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor

-module('ABTextItem').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ABCustomItemInterface
-allbinary_super(['CustomCustomItem']).
-allbinary_implements(['ABCustomItemInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomCustomItem', Function, Arguments).

init_fields(This) ->
    ok.


new(Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
        'CustomCustomItem':'$init'(This, Label, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This).

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        ok;
keyPressed(This, Argument1) ->
    'CustomCustomItem':keyPressed(This, Argument1).

paintUnselected(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
paintUnselected(This, Argument1, Argument2, Argument3) ->
    'CustomCustomItem':paintUnselected(This, Argument1, Argument2, Argument3).

getLabelStringComponent(This) ->
        erlang:get(allbinary_java:static_key('ABStringComponent', 'NULL_STRING_COMPONENT')).

getMinimumWidth(This) ->
        'CustomCustomItem':getMinimumWidth(This).

getMinimumHeight(This) ->
        'CustomCustomItem':getMinimumHeight(This).

getLabel(This) ->
        'CustomCustomItem':getLabel(This).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'CustomCustomItem':paintXY(This, Graphics, X, Y);
paintXY(This, Argument1, Argument2, Argument3) ->
    'CustomCustomItem':paintXY(This, Argument1, Argument2, Argument3).

