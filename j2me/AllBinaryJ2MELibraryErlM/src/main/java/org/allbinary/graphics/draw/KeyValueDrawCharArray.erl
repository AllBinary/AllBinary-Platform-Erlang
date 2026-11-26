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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.java.character.CharArrayFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor

-module('KeyValueDrawCharArray').
-allbinary_package('org.allbinary.graphics.draw').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_implements(['UpdateMyFontInterface']).

init_fields(This) ->
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, 'LABEL', undefined),
    allbinary_java:init_field(This, labelX, 0),
    allbinary_java:init_field(This, valueX, 0),
    erlang:put({This, value}, (fun(Target_N65897) -> (erlang:get({Target_N65897, '$class'})):getZeroCharArray(Target_N65897) end)('CharArrayFactory':getInstance())),
    allbinary_java:init_field(This, len, 0),
    ok.


new(Label, X) when (is_list(Label) orelse Label =:= undefined), is_integer(X) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Label, X),
    This.

'$init'(This, Label, X) when (is_list(Label) orelse Label =:= undefined), is_integer(X) ->
    init_fields(This),
        erlang:put({This, 'LABEL'}, Label),
        erlang:put({This, labelX}, X).

updateMeasurement(This, Graphics) ->
        LabelWidth = ((fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):stringWidth(Target_N66101, erlang:get({This, 'LABEL'})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) - string:length(erlang:get({This, 'LABEL'}))),
        erlang:put({This, valueX}, (LabelWidth + erlang:get({This, labelX}))),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics, Y) when is_integer(Y) ->
        (fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):process(Target_N66317, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'LABEL'}), erlang:get({This, labelX}), Y, 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, value}), 0, erlang:get({This, len}), erlang:get({This, valueX}), Y, 0).

update(This, Value, Len) when (is_tuple(Value) orelse Value =:= undefined), is_integer(Len) ->
        erlang:put({This, value}, Value),
        erlang:put({This, len}, Len).

