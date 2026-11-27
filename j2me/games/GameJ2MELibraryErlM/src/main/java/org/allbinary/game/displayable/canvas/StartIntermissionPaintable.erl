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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.FontDebugFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('StartIntermissionPaintable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['InitUpdatePaintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, fontDebugFactory}, 'FontDebugFactory':getInstance()),
    erlang:put({This, basicSetColorUtil}, 'BasicColorSetUtil':getInstance()),
    allbinary_java:init_field(This, gameCanvas, undefined),
    allbinary_java:init_field(This, stringArray, undefined),
    allbinary_java:init_field(This, fontSize, 0),
    allbinary_java:init_field(This, font, undefined),
    allbinary_java:init_field(This, lastWidth, undefined),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
    allbinary_java:init_field(This, color, 0),
    erlang:put({This, lineYOffsetArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    erlang:put({This, hasChanged}, true),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, fontHeightP, 0),
    erlang:put({This, 'BEGIN_LEVEL'}, "Begin Level "),
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(GameCanvas, StringArray, BasicColor, Font) when (is_tuple(StringArray) orelse StringArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas, StringArray, BasicColor, Font),
    This.

'$init'(This, GameCanvas, StringArray, BasicColor, Font) when (is_tuple(StringArray) orelse StringArray =:= undefined) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas),
        erlang:put({This, stringArray}, StringArray),
        erlang:put({This, lastWidth}, array:new(array:size(erlang:get({This, stringArray})), {default, 0})),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor),
        erlang:put({This, color}, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)),
        erlang:put({This, fontSize}, (erlang:get({Font, '$class'})):getSize(Font)),
        erlang:put({This, font}, Font).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeightP}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

paint(This, Graphics) ->
        (fun(Target_N67204) -> (erlang:get({Target_N67204, '$class'})):process(Target_N67204, Graphics) end)(erlang:get({This, myFontProcessor})),
        ExistingFont = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):setFont(Target_N67293, erlang:get({This, font}), Graphics) end)(erlang:get({This, fontDebugFactory})),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):setBasicColorP3(Target_N67388, Graphics, erlang:get({This, basicColor}), erlang:get({This, color})) end)(erlang:get({This, basicSetColorUtil})),
        erlang:put({local, ?MODULE, 'N67193', beginWidth}, 0),
        lists:foreach(fun(Index) ->
            case erlang:get({This, hasChanged}) of
                true ->
                erlang:put({This, lastWidth}, array:set(Index, (((fun(Target_N67528) -> (erlang:get({Target_N67528, '$class'})):stringWidth(Target_N67528, array:get(Index, erlang:get({This, stringArray}))) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)), erlang:get({This, lastWidth})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67193', beginWidth}, array:get(Index, erlang:get({This, lastWidth}))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, stringArray})), ((erlang:get({DisplayInfo, '$class'})):getLastHalfWidth(DisplayInfo) - erlang:get({local, ?MODULE, 'N67193', beginWidth})), ((erlang:get({DisplayInfo, '$class'})):getLastHalfHeight(DisplayInfo) - array:get(Index, erlang:get({This, lineYOffsetArray}))), erlang:get({This, anchor}))
        end, lists:seq((array:size(erlang:get({This, lineYOffsetArray})) - 1), 0, -1)),
        erlang:put({This, hasChanged}, false),
        (fun(Target_N67872) -> (erlang:get({Target_N67872, '$class'})):setFont(Target_N67872, ExistingFont, Graphics) end)(erlang:get({This, fontDebugFactory})).

update(This) ->
        Level = (fun(Target_N68074) -> (erlang:get({Target_N68074, '$class'})):getCurrentLevel(Target_N68074) end)((fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):getGameInfo(Target_N68081) end)((fun(Target_N68088) -> (erlang:get({Target_N68088, '$class'})):getLayerManager(Target_N68088) end)(erlang:get({This, gameCanvas})))),
        erlang:put({This, stringArray}, array:set(0, (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):toString(Target_N68147) end)((fun(Target_N68154) -> (erlang:get({Target_N68154, '$class'})):appendint(Target_N68154, Level) end)((fun(Target_N68161) -> (erlang:get({Target_N68161, '$class'})):append(Target_N68161, erlang:get({This, 'BEGIN_LEVEL'})) end)('StringMaker':new()))), erlang:get({This, stringArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({This, stringArray}, array:set(Index, erlang:get({This, 'EMPTY_STRING'}), erlang:get({This, stringArray})))
        end, lists:seq((array:size(erlang:get({This, stringArray})) - 1), 1, -1)).

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

