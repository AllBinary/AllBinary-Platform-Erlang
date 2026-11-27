% Generated Code Do Not Modify
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.color.BasicColor

-module('ABCustomImageItem').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABCustomItem']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABCustomItem', Function, Arguments).

init_fields(This) ->
    erlang:put({This, yOffset}, 0),
    ok.


new(Label, Image, Layout, AltText, BasicColor, YOffset) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined), is_integer(YOffset) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Image, Layout, AltText, BasicColor, YOffset),
    This.

'$init'(This, Label, Image, Layout, AltText, BasicColor, YOffset) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined), is_integer(YOffset) ->
        'ABCustomItem':'$init'(This, Label, BasicColor, BasicColor),
        init_fields(This).

getImage(This) ->
        erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')).

