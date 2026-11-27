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
% package org.allbinary.graphics.paint
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor

-module('SimpleTextPaintable').
-allbinary_package('org.allbinary.graphics.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    allbinary_java:init_field(This, text, undefined),
    allbinary_java:init_field(This, basicColor, undefined),
    erlang:put({This, topScoresWidth}, 0),
    erlang:put({This, fontHeight}, 0),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Text, BasicColor) when (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, BasicColor),
    This.

'$init'(This, Text, BasicColor) when (is_list(Text) orelse Text =:= undefined) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, text}, Text),
        erlang:put({This, basicColor}, BasicColor).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, topScoresWidth}, (((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, text})) bsr 1))),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics) ->
        (fun(Target_N66525) -> (erlang:get({Target_N66525, '$class'})):process(Target_N66525, Graphics) end)(erlang:get({This, myFontProcessor})),
        Width = array:get(erlang:get({erlang:get({This, displayInfoSingleton}), 'WIDTH'}), (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):getLast(Target_N66596) end)(erlang:get({This, displayInfoSingleton}))),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N66652) -> (erlang:get({Target_N66652, '$class'})):intValue(Target_N66652) end)((erlang:get({This, '$class'})):getBasicColorP(This))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, text}), (((Width bsr 1)) - erlang:get({This, topScoresWidth})), erlang:get({This, fontHeight}), erlang:get({This, anchor})).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        erlang:put({This, text}, Text),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor}));
setText(This, Argument1) ->
    'Paintable':setText(This, Argument1).

getText(This) ->
        erlang:get({This, text}).

