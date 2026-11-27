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
% package org.allbinary.graphics.draw
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor

-module('CanvasDrawLineString').
-allbinary_package('org.allbinary.graphics.draw').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_implements(['UpdateMyFontInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_CANVAS_DRAW_LINE_STRING'}, 'CanvasDrawLineString':new(0, 0)),
    ok.

init_fields(This) ->
    erlang:put({This, drawStringUtil}, 'DrawStringUtil':getInstance()),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    erlang:put({This, fontHeight}, 0),
    ok.


new(X, Y) when is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, X, Y),
    This.

'$init'(This, X, Y) when is_integer(X), is_integer(Y) ->
    init_fields(This),
        erlang:put({This, x}, X),
        erlang:put({This, y}, Y).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics, String, Line) when (is_list(String) orelse String =:= undefined), is_integer(Line) ->
        (fun(Target_N66280) -> (erlang:get({Target_N66280, '$class'})):process(Target_N66280, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):drawCenterString(Target_N66314, Graphics, String, 0, string:length(String), erlang:get({This, x}), (erlang:get({This, y}) + ((Line * erlang:get({This, fontHeight}))))) end)(erlang:get({This, drawStringUtil})).

