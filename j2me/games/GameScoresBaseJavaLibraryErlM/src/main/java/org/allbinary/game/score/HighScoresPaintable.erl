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
% import javax.microedition.lcdui.Font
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
        (fun(Target_N66652) -> (erlang:get({Target_N66652, '$class'})):process(Target_N66652, Graphics) end)(erlang:get({This, myFontProcessor})),
        Width = (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):getLastWidth(Target_N66701) end)(erlang:get({This, displayInfoSingleton})),
        Height = (fun(Target_N66754) -> (erlang:get({Target_N66754, '$class'})):getLastHeight(Target_N66754) end)(erlang:get({This, displayInfoSingleton})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N66805) -> (erlang:get({Target_N66805, '$class'})):intValue(Target_N66805) end)((erlang:get({This, '$class'})):getBasicColorP(This))),
        Heading = (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):getHeading(Target_N66838) end)(erlang:get({This, highScores})),
        TopScoresWidth = (((fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):stringWidth(Target_N66898, Heading) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        CharHeight = erlang:get({This, charHeight}),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, Heading, (((Width bsr 1)) - TopScoresWidth), CharHeight, erlang:get({This, anchor})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):getColumnOneHeading(Target_N67096) end)(erlang:get({This, highScores})), 10, (CharHeight * 3), erlang:get({This, anchor})),
        ColumnTwoHeading = (fun(Target_N67161) -> (erlang:get({Target_N67161, '$class'})):getColumnTwoHeading(Target_N67161) end)(erlang:get({This, highScores})),
        ColumnTwoHeadingWidth = (fun(Target_N67214) -> (erlang:get({Target_N67214, '$class'})):stringWidth(Target_N67214, ColumnTwoHeading) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, ColumnTwoHeading, ((Width - 10) - ColumnTwoHeadingWidth), (CharHeight * 3), erlang:get({This, anchor})),
        erlang:put({local, ?MODULE, 'N66641', index}, 4),
        erlang:put({local, ?MODULE, 'N66641', largestSecondColumnWidth}, ColumnTwoHeadingWidth),
        List = (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):getList(Target_N67419) end)(erlang:get({This, highScores})),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N66641', vectorIndex}, 0),
        erlang:put({local, ?MODULE, 'N66641', highScore}, undefined),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66641', vectorIndex}) < Size) andalso ((CharHeight * erlang:get({local, ?MODULE, 'N66641', index})) < (Height - ((CharHeight * 2))))) of true ->
            erlang:put({local, ?MODULE, 'N66641', highScore}, array:get(erlang:get({local, ?MODULE, 'N66641', vectorIndex}), erlang:get({List, objectArray}))),
            NextScoreWidth = (fun(Target_N67623) -> (erlang:get({Target_N67623, '$class'})):stringWidth(Target_N67623, (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):getScoreString(Target_N67648) end)(erlang:get({local, ?MODULE, 'N66641', highScore}))) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
            case (NextScoreWidth > erlang:get({local, ?MODULE, 'N66641', largestSecondColumnWidth})) of
                true ->
                erlang:put({local, ?MODULE, 'N66641', largestSecondColumnWidth}, NextScoreWidth);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66641', vectorIndex}, erlang:get({local, ?MODULE, 'N66641', vectorIndex}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66641', vectorIndex}, 0),
        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66641', vectorIndex}) < Size) andalso ((CharHeight * erlang:get({local, ?MODULE, 'N66641', index})) < (Height - ((CharHeight * 2))))) of true ->
            erlang:put({local, ?MODULE, 'N66641', highScore}, array:get(erlang:get({local, ?MODULE, 'N66641', vectorIndex}), erlang:get({List, objectArray}))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N67947) -> (erlang:get({Target_N67947, '$class'})):getName(Target_N67947) end)(erlang:get({local, ?MODULE, 'N66641', highScore})), 10, (CharHeight * erlang:get({local, ?MODULE, 'N66641', index})), erlang:get({This, anchor})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (fun(Target_N68026) -> (erlang:get({Target_N68026, '$class'})):getScoreString(Target_N68026) end)(erlang:get({local, ?MODULE, 'N66641', highScore})), ((Width - 10) - erlang:get({local, ?MODULE, 'N66641', largestSecondColumnWidth})), (CharHeight * erlang:get({local, ?MODULE, 'N66641', index})), erlang:get({This, anchor})),
            erlang:put({local, ?MODULE, 'N66641', index}, erlang:get({local, ?MODULE, 'N66641', index}) + 1),
            erlang:put({local, ?MODULE, 'N66641', vectorIndex}, erlang:get({local, ?MODULE, 'N66641', vectorIndex}) + 1),
            Loop();
        false -> ok end end)().

setBasicColorP(This, BasicColor) ->
        erlang:put({This, basicColor}, BasicColor).

getBasicColorP(This) ->
        erlang:get({This, basicColor}).

setHighScores(This, HighScores) ->
        erlang:put({This, highScores}, HighScores).

