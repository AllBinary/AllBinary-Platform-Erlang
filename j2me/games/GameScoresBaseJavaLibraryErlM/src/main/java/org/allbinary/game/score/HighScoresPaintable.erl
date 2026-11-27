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
% package org.allbinary.game.score
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.ColorChangeEvent
% import org.allbinary.graphics.color.ColorChangeListener
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.util.BasicArrayList

-module('HighScoresPaintable').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorChangeListener
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['ColorChangeListener', 'UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, basicColor}, erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})),
    erlang:put({This, highScores}, 'NullHighScoresSingletonFactory':getInstance()),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, charHeight, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Paintable':'$init'(This),
    init_fields(This),
        ok.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

onEvent(This, EventObject) ->
        ColorChangeEvent = EventObject,
        erlang:put({This, basicColor}, (erlang:get({ColorChangeEvent, '$class'})):getBasicColorP(ColorChangeEvent)).

paint(This, Graphics) ->
        (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):process(Target_N66654, Graphics) end)(erlang:get({This, myFontProcessor})),
        Width = (fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):getLastWidth(Target_N66703) end)(erlang:get({This, displayInfoSingleton})),
        Height = (fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):getLastHeight(Target_N66756) end)(erlang:get({This, displayInfoSingleton})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):intValue(Target_N66807) end)((erlang:get({This, '$class'})):getBasicColorP(This))),
        Heading = (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):getHeading(Target_N66840) end)(erlang:get({This, highScores})),
        TopScoresWidth = (((fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):stringWidth(Target_N66900, Heading) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        CharHeight = erlang:get({This, charHeight}),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, Heading, (((Width bsr 1)) - TopScoresWidth), CharHeight, erlang:get({This, anchor})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):getColumnOneHeading(Target_N67098) end)(erlang:get({This, highScores})), 10, (CharHeight * 3), erlang:get({This, anchor})),
        ColumnTwoHeading = (fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):getColumnTwoHeading(Target_N67163) end)(erlang:get({This, highScores})),
        ColumnTwoHeadingWidth = (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):stringWidth(Target_N67216, ColumnTwoHeading) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, ColumnTwoHeading, ((Width - 10) - ColumnTwoHeadingWidth), (CharHeight * 3), erlang:get({This, anchor})),
        erlang:put({local, ?MODULE, 'N66643', index}, 4),
        erlang:put({local, ?MODULE, 'N66643', largestSecondColumnWidth}, ColumnTwoHeadingWidth),
        List = (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):getList(Target_N67421) end)(erlang:get({This, highScores})),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66643', vectorIndex}, 0),
        erlang:put({local, ?MODULE, 'N66643', highScore}, undefined),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66643', vectorIndex}) < Size) andalso ((CharHeight * erlang:get({local, ?MODULE, 'N66643', index})) < (Height - ((CharHeight * 2))))) of true ->
            erlang:put({local, ?MODULE, 'N66643', highScore}, array:get(erlang:get({local, ?MODULE, 'N66643', vectorIndex}), erlang:get({List, objectArray}))),
            NextScoreWidth = (fun(Target_N67625) -> (erlang:get({Target_N67625, '$class'})):stringWidth(Target_N67625, (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):getScoreString(Target_N67650) end)(erlang:get({local, ?MODULE, 'N66643', highScore}))) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
            case (NextScoreWidth > erlang:get({local, ?MODULE, 'N66643', largestSecondColumnWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N66643', largestSecondColumnWidth}, NextScoreWidth);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66643', vectorIndex}, erlang:get({local, ?MODULE, 'N66643', vectorIndex}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66643', vectorIndex}, 0),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66643', vectorIndex}) < Size) andalso ((CharHeight * erlang:get({local, ?MODULE, 'N66643', index})) < (Height - ((CharHeight * 2))))) of true ->
            erlang:put({local, ?MODULE, 'N66643', highScore}, array:get(erlang:get({local, ?MODULE, 'N66643', vectorIndex}), erlang:get({List, objectArray}))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):getName(Target_N67949) end)(erlang:get({local, ?MODULE, 'N66643', highScore})), 10, (CharHeight * erlang:get({local, ?MODULE, 'N66643', index})), erlang:get({This, anchor})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N68028) -> (erlang:get({Target_N68028, '$class'})):getScoreString(Target_N68028) end)(erlang:get({local, ?MODULE, 'N66643', highScore})), ((Width - 10) - erlang:get({local, ?MODULE, 'N66643', largestSecondColumnWidth})), (CharHeight * erlang:get({local, ?MODULE, 'N66643', index})), erlang:get({This, anchor})),
            erlang:put({local, ?MODULE, 'N66643', index}, erlang:get({local, ?MODULE, 'N66643', index}) + 1),
            erlang:put({local, ?MODULE, 'N66643', vectorIndex}, erlang:get({local, ?MODULE, 'N66643', vectorIndex}) + 1),
            Loop();
        false -> ok end end)().

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setHighScores(This, HighScores) ->
        erlang:put({This, highScores}, HighScores).

