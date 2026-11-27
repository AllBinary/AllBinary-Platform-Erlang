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
% package org.allbinary.game.paint.help
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil

-module('HelpPaintable').
-allbinary_package('org.allbinary.game.paint.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, title, undefined),
    erlang:put({This, inputInfo}, (fun(Target_N66155) -> (erlang:get({Target_N66155, '$class'})):getArrayInstance(Target_N66155) end)('StringUtil':getInstance())),
    allbinary_java:init_field(This, basicColor, undefined),
    allbinary_java:init_field(This, titleBeginWidth, 0),
    erlang:put({This, beginWidthArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    allbinary_java:init_field(This, charHeight, 0),
    ok.


new(Title, BackgroundBasicColor, BasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, BackgroundBasicColor, BasicColor),
    This.

'$init'(This, Title, BackgroundBasicColor, BasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, title}, Title),
        erlang:put({This, basicColor}, BasicColor).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, titleBeginWidth}, (((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, title})) bsr 1))),
        erlang:put({This, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        Size = array:size(erlang:get({This, inputInfo})),
        lists:foreach(fun(Index) ->
            erlang:put({This, beginWidthArray}, array:set(Index, (((erlang:get({Font, '$class'})):stringWidth(Font, array:get(Index, erlang:get({This, inputInfo}))) bsr 1)), erlang:get({This, beginWidthArray})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

setInputInfoP(This, InputInfo) when (is_tuple(InputInfo) orelse InputInfo =:= undefined) ->
        erlang:put({This, inputInfo}, InputInfo),
        erlang:put({This, beginWidthArray}, array:new(array:size(erlang:get({This, inputInfo})), {default, 0})),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor}));
setInputInfoP(This, Argument1) ->
    'Paintable':setInputInfoP(This, Argument1).

paint(This, Graphics) ->
        (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):process(Target_N67141, Graphics) end)(erlang:get({This, myFontProcessor})),
        HalfWidth = (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):getLastHalfWidth(Target_N67190) end)(erlang:get({This, displayInfo})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):intValue(Target_N67241) end)(erlang:get({This, basicColor}))),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, title}), (HalfWidth - erlang:get({This, titleBeginWidth})), erlang:get({This, charHeight}), erlang:get({This, anchor})),
        Size = array:size(erlang:get({This, inputInfo})),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, inputInfo})), (HalfWidth - array:get(Index, erlang:get({This, beginWidthArray}))), (((Index + 3)) * erlang:get({This, charHeight})), erlang:get({This, anchor}))
        end, lists:seq(0, Size - 1)).

