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
    allbinary_java:init_field(This, 'customTextBox_pCustomTextBoxIndexedAnimation', undefined),
    erlang:put({This, 'lastText_pCustomTextBoxIndexedAnimation'}, erlang:get({'StringUtil':getInstance(), 'INIT_STRING'})),
    erlang:put({This, hasChanged}, true),
    erlang:put({This, 'textChangeListener_pCustomTextBoxIndexedAnimation'}, 'AnimationTextChangeListener':getInstance()),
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
        erlang:put({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}, CustomTextBox).

setBasicColorP(This, BasicColor) ->
        (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):setForegroundBasicColorP(Target_N66172, BasicColor) end)((fun(Target_N66179) -> (erlang:get({Target_N66179, '$class'})):getTextFieldItem(Target_N66179) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}))).

setBackgroundBasicColorP(This, BasicColor) ->
        (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):setBackgroundBasicColorP(Target_N66277, BasicColor) end)((fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):getTextFieldItem(Target_N66284) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}))).

setTextWithOnMeasure(This, Text, TextChangeListener) when (is_list(Text) orelse Text =:= undefined) ->
        (erlang:get({This, '$class'})):setText(This, Text),
        erlang:put({This, 'textChangeListener_pCustomTextBoxIndexedAnimation'}, TextChangeListener);
setTextWithOnMeasure(This, Argument1, Argument2) ->
    'IndexedAnimation':setTextWithOnMeasure(This, Argument1, Argument2).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N66575) -> (erlang:get({Target_N66575, '$class'})):onMeasure(Target_N66575) end)(erlang:get({This, 'textChangeListener_pCustomTextBoxIndexedAnimation'})),
        erlang:put({This, 'textChangeListener_pCustomTextBoxIndexedAnimation'}, 'AnimationTextChangeListener':getInstance()).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        case (erlang:get({This, 'lastText_pCustomTextBoxIndexedAnimation'}) =/= Text) of
            true ->
            erlang:put({This, hasChanged}, true),
            erlang:put({This, 'lastText_pCustomTextBoxIndexedAnimation'}, Text),
            (fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):setString(Target_N66786, Text) end)((fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):getTextFieldItem(Target_N66793) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'})));
            false -> ok
        end;
setText(This, Argument1) ->
    'IndexedAnimation':setText(This, Argument1).

getText(This) ->
        (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):getString(Target_N66898) end)((fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):getTextFieldItem(Target_N66905) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}))).

onEventRaw(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        (fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):onEventRaw(Target_N66970, KeyCode, DeviceId, Repeated) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}));
onEventRaw(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':onEventRaw(This, Argument1, Argument2, Argument3).

getFontHeight(This) ->
        (fun(Target_N67119) -> (erlang:get({Target_N67119, '$class'})):getFontHeight(Target_N67119) end)((fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):getTextFieldItem(Target_N67126) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67187) -> (erlang:get({Target_N67187, '$class'})):paintXY(Target_N67187, Graphics, X, Y) end)(erlang:get({This, 'customTextBox_pCustomTextBoxIndexedAnimation'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

getWidth(This) ->
        'IndexedAnimation':getWidth(This).

