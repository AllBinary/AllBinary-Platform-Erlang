% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.NullUtil

-module('MultiSelectPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SelectionHudPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SelectionHudPaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, rootNameList}, 'BasicArrayListD':new()),
    erlang:put({This, totalCharArray}, erlang:get({'NullUtil':getInstance(), 'NULL_CHAR_ARRAY'})),
    erlang:put({This, rootNamesString}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'TOTAL'}, "Total Selected: "),
    erlang:put({This, backgroundColor}, (fun(Target_N66051) -> (erlang:get({Target_N66051, '$class'})):intValue(Target_N66051) end)(erlang:get({'BasicColorFactory':getInstance(), 'GREY'}))),
    allbinary_java:init_field(This, totalWidth, 0),
    allbinary_java:init_field(This, textLine2Y, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        ok.

updateMeasurement(This, Graphics) ->
        'SelectionHudPaintable':updateMeasurement(This, Graphics),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, totalWidth}, (erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'TOTAL'}))),
        erlang:put({This, textLine2Y}, ((erlang:get({This, y}) + (erlang:get({Font, '$class'})):getHeight(Font)))).

update(This, List) ->
        (erlang:get({This, '$class'})):clear(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({This, totalCharArray}, (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):getCharArray(Target_N66494, Size) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This))),
        lists:foreach(fun(Index) ->
            RtsLayer = (erlang:get({List, '$class'})):get(List, Index),
            case (not (fun(Target_N66607) -> (erlang:get({Target_N66607, '$class'})):contains(Target_N66607, (erlang:get({RtsLayer, '$class'})):getRootName(RtsLayer)) end)(erlang:get({This, rootNameList}))) of
                true ->
                (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):add(Target_N66654, (erlang:get({RtsLayer, '$class'})):getRootName(RtsLayer)) end)(erlang:get({This, rootNameList}));
                false -> ok
            end
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        COMMA_SEP = erlang:get({'CommonSeps':getInstance(), 'COMMA_SEP'}),
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            RootName = (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):get(Target_N66905, Index) end)(erlang:get({This, rootNameList})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, RootName),
            case (Index =/= 0) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, COMMA_SEP);
                false -> ok
            end
        end, lists:seq(((fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):size(Target_N67083) end)(erlang:get({This, rootNameList})) - 1), 0, -1)),
        erlang:put({This, rootNamesString}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

clear(This) ->
        (fun(Target_N67220) -> (erlang:get({Target_N67220, '$class'})):clear(Target_N67220) end)(erlang:get({This, rootNameList})).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, backgroundColor})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, (erlang:get({This, '$class'})):getX(This), erlang:get({This, y}), (erlang:get({This, '$class'})):getWidth(This), (erlang:get({This, '$class'})):getHeight(This)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (erlang:get({This, '$class'})):getColor(This)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'TOTAL'}), erlang:get({This, textX}), erlang:get({This, y}), 0),
        (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({This, totalCharArray}), 0, (fun(Target_N67499) -> (erlang:get({Target_N67499, '$class'})):getCurrentTotalDigits(Target_N67499) end)((erlang:get({This, '$class'})):getPrimitiveLongUtil(This)), (erlang:get({This, textX}) + erlang:get({This, totalWidth})), erlang:get({This, y}), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, rootNamesString}), erlang:get({This, textX}), erlang:get({This, textLine2Y}), 0).

