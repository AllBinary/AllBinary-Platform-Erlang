% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.animation.text
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.game.input.event.RawKeyEventListener
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.form.item.CustomTextBox
% import org.allbinary.logic.string.StringUtil

-module('CustomTextBoxIndexedAnimation').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RawKeyEventListener
% implements UpdateMyFontInterface
% implements TextInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['RawKeyEventListener', 'UpdateMyFontInterface', 'TextInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, customTextBox, undefined),
    erlang:put({This, lastText}, erlang:get({'StringUtil':getInstance(), 'INIT_STRING'})),
    erlang:put({This, hasChanged}, true),
    erlang:put({This, textChangeListener}, 'TextChangeListener':getInstance()),
    ok.


new(CustomTextBox) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CustomTextBox),
    This.

'$init'(This, CustomTextBox) ->
        'IndexedAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        erlang:put({This, customTextBox}, CustomTextBox).

setBasicColorP(This, BasicColor) ->
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):setForegroundBasicColorP(Target_N66170, BasicColor) end)((fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):getTextFieldItem(Target_N66177) end)(erlang:get({This, customTextBox}))).

setBackgroundBasicColorP(This, BasicColor) ->
        (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):setBackgroundBasicColorP(Target_N66275, BasicColor) end)((fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):getTextFieldItem(Target_N66282) end)(erlang:get({This, customTextBox}))).

setTextWithOnMeasure(This, Text, TextChangeListener) when (is_list(Text) orelse Text =:= undefined) ->
        (erlang:get({This, '$class'})):setText(This, Text),
        erlang:put({This, textChangeListener}, TextChangeListener);
setTextWithOnMeasure(This, Argument1, Argument2) ->
    'IndexedAnimation':setTextWithOnMeasure(This, Argument1, Argument2).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):onMeasure(Target_N66572) end)(erlang:get({This, textChangeListener})),
        erlang:put({This, textChangeListener}, 'TextChangeListener':getInstance()).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        case (erlang:get({This, lastText}) =/= Text) of
            true ->
            erlang:put({This, hasChanged}, true),
            erlang:put({This, lastText}, Text),
            (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):setString(Target_N66782, Text) end)((fun(Target_N66789) -> (erlang:get({Target_N66789, '$class'})):getTextFieldItem(Target_N66789) end)(erlang:get({This, customTextBox})));
            false -> ok
        end;
setText(This, Argument1) ->
    'IndexedAnimation':setText(This, Argument1).

getText(This) ->
        (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):getString(Target_N66894) end)((fun(Target_N66901) -> (erlang:get({Target_N66901, '$class'})):getTextFieldItem(Target_N66901) end)(erlang:get({This, customTextBox}))).

onEventRaw(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):onEventRaw(Target_N66966, KeyCode, DeviceId, Repeated) end)(erlang:get({This, customTextBox}));
onEventRaw(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':onEventRaw(This, Argument1, Argument2, Argument3).

getFontHeight(This) ->
        (fun(Target_N67115) -> (erlang:get({Target_N67115, '$class'})):getFontHeight(Target_N67115) end)((fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):getTextFieldItem(Target_N67122) end)(erlang:get({This, customTextBox}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):paintXY(Target_N67183, Graphics, X, Y) end)(erlang:get({This, customTextBox}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getWidth(This) ->
        'IndexedAnimation':getWidth(This).

