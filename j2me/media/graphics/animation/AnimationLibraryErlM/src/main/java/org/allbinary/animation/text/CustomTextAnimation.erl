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
% package org.allbinary.animation.text
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.font.FontDebugFactory
% import org.allbinary.logic.string.StringUtil

-module('CustomTextAnimation').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TextInterface
-allbinary_super(['TextAnimation']).
-allbinary_implements(['TextInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TextAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, fontDebugFactory}, 'FontDebugFactory':getInstance()),
    allbinary_java:init_field(This, fontSize, 0),
    allbinary_java:init_field(This, font, undefined),
    erlang:put({This, lastText}, erlang:get({'StringUtil':getInstance(), 'INIT_STRING'})),
    erlang:put({This, hasChanged}, true),
    allbinary_java:init_field(This, textWidth, 0),
    ok.


new(Text, FontSize, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, FontSize, AnimationBehavior),
    This.

'$init'(This, Text, FontSize, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined), is_integer(FontSize) ->
        'TextAnimation':'$init'(This, Text, AnimationBehavior),
        init_fields(This),
        erlang:put({This, fontSize}, FontSize),
        erlang:put({This, font}, 'Font':getFont(erlang:get(allbinary_java:static_key('Font', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('Font', 'STYLE_PLAIN')), FontSize)).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):process(Target_N66173, Graphics) end)(erlang:get({This, myFontProcessor})),
        ExistingFont = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):setFont(Target_N66257, erlang:get({This, font}), Graphics) end)(erlang:get({This, fontDebugFactory})),
        'TextAnimation':paintXYNoUpdate(This, Graphics, X, Y),
        (fun(Target_N66348) -> (erlang:get({Target_N66348, '$class'})):setFont(Target_N66348, ExistingFont, Graphics) end)(erlang:get({This, fontDebugFactory}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'TextAnimation':paintXY(This, Argument1, Argument2, Argument3).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        case (ScaleX /= ScaleY) of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        erlang:put({This, hasChanged}, true),
        erlang:put({This, font}, 'Font':getFont(erlang:get(allbinary_java:static_key('Font', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('Font', 'STYLE_PLAIN')), trunc(((float(erlang:get({This, fontSize})) * ScaleX)))));
setScale(This, Argument1, Argument2) ->
    'TextAnimation':setScale(This, Argument1, Argument2).

setTextWithOnMeasure(This, Text, TextChangeListener) when (is_list(Text) orelse Text =:= undefined) ->
        'TextAnimation':setTextWithOnMeasure(This, Text, TextChangeListener);
setTextWithOnMeasure(This, Argument1, Argument2) ->
    'TextAnimation':setTextWithOnMeasure(This, Argument1, Argument2).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        case (erlang:get({This, lastText}) =/= Text) of
            true ->
            erlang:put({This, hasChanged}, true),
            erlang:put({This, lastText}, Text),
            'TextAnimation':setText(This, Text);
            false -> ok
        end;
setText(This, Argument1) ->
    'TextAnimation':setText(This, Argument1).

getText(This) ->
        erlang:get({This, lastText}).

getWidth(This) ->
        case erlang:get({This, hasChanged}) of
            true ->
            erlang:put({This, textWidth}, (fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):stringWidth(Target_N67180, array:get(0, erlang:get({This, textArrayP}))) end)(erlang:get({This, font}))),
            erlang:put({This, hasChanged}, false);
            false -> ok
        end,
        erlang:get({This, textWidth}).

getFontHeight(This) ->
        (fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):getHeight(Target_N67305) end)(erlang:get({This, font})).

