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
% package org.allbinary.graphics.form.item
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor

-module('SelectableTextItem').
-allbinary_package('org.allbinary.graphics.form.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABTextItem']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABTextItem', Function, Arguments).

init_fields(This) ->
    ok.


new(Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Label) orelse Label =:= undefined), is_integer(Layout), (is_list(AltText) orelse AltText =:= undefined) ->
        'ABTextItem':'$init'(This, Label, Layout, AltText, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This).

isFocusable(This) ->
        true.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N65864) -> (erlang:get({Target_N65864, '$class'})):process(Target_N65864, Graphics) end)(erlang:get({This, myFontProcessor})),
        StringComponent = (erlang:get({This, '$class'})):getLabelStringComponent(This),
        case (StringComponent =/= undefined) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N65977) -> (erlang:get({Target_N65977, '$class'})):intValue(Target_N65977) end)((erlang:get({StringComponent, '$class'})):getForegroundBasicColor(StringComponent)));
            false -> ok
        end,
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getLabel(This), (X + 2), Y, 0);
paintXY(This, Argument1, Argument2, Argument3) ->
    'ABTextItem':paintXY(This, Argument1, Argument2, Argument3).

