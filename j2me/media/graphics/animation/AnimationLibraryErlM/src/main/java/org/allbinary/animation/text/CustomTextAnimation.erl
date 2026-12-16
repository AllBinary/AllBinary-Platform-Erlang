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
% import javax.microedition.lcdui.MidpFont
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
    erlang:put({This, 'lastText_pCustomTextAnimation'}, erlang:get({'StringUtil':getInstance(), 'INIT_STRING'})),
    erlang:put({This, hasChanged}, true),
    allbinary_java:init_field(This, 'textWidth_pCustomTextAnimation', 0),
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
        erlang:put({This, font}, 'MidpFont':getFont(erlang:get(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), FontSize)).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):process(Target_N66178, Graphics) end)(erlang:get({This, myFontProcessor})),
        ExistingFont = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):setFont(Target_N66263, erlang:get({This, font}), Graphics) end)(erlang:get({This, fontDebugFactory})),
        'TextAnimation':paintXYNoUpdate(This, Graphics, X, Y),
        (fun(Target_N66354) -> (erlang:get({Target_N66354, '$class'})):setFont(Target_N66354, ExistingFont, Graphics) end)(erlang:get({This, fontDebugFactory}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'TextAnimation':paintXY(This, Argument1, Argument2, Argument3).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        case (ScaleX /= ScaleY) of
            true ->
            erlang:error({'RuntimeException'});
            false -> ok
        end,
        erlang:put({This, hasChanged}, true),
        erlang:put({This, font}, 'MidpFont':getFont(erlang:get(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), erlang:get(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), trunc(((float(erlang:get({This, fontSize})) * ScaleX)))));
setScale(This, Argument1, Argument2) ->
    'TextAnimation':setScale(This, Argument1, Argument2).

setTextWithOnMeasure(This, Text, TextChangeListener) when (is_list(Text) orelse Text =:= undefined) ->
        'TextAnimation':setTextWithOnMeasure(This, Text, TextChangeListener);
setTextWithOnMeasure(This, Argument1, Argument2) ->
    'TextAnimation':setTextWithOnMeasure(This, Argument1, Argument2).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        case (erlang:get({This, 'lastText_pCustomTextAnimation'}) =/= Text) of
            true ->
            erlang:put({This, hasChanged}, true),
            erlang:put({This, 'lastText_pCustomTextAnimation'}, Text),
            'TextAnimation':setText(This, Text);
            false -> ok
        end;
setText(This, Argument1) ->
    'TextAnimation':setText(This, Argument1).

getText(This) ->
        erlang:get({This, 'lastText_pCustomTextAnimation'}).

getWidth(This) ->
        case erlang:get({This, hasChanged}) of
            true ->
            erlang:put({This, 'textWidth_pCustomTextAnimation'}, (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):stringWidth(Target_N67190, array:get(0, erlang:get({This, textArrayP}))) end)(erlang:get({This, font}))),
            erlang:put({This, hasChanged}, false);
            false -> ok
        end,
        erlang:get({This, 'textWidth_pCustomTextAnimation'}).

getFontHeight(This) ->
        (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):getHeight(Target_N67315) end)(erlang:get({This, font})).

