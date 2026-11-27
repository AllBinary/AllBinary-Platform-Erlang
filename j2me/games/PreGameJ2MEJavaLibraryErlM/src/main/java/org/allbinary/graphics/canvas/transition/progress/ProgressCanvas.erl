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
% package org.allbinary.graphics.canvas.transition.progress
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCanvas
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.canvas.Processor
% import org.allbinary.canvas.RunnableCanvas
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.item.ABCustomGaugeItem
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.PaintableInterface
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.midlet.AllBinaryMidlet
% import org.allbinary.thread.PathFindingThreadPool
% import org.allbinary.thread.ThreadPool
% import org.allbinary.graphics.canvas.transition.progress.ProgressPaintable
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1
% import org.allbinary.graphics.canvas.transition.progress.ProgressEndListener

-module('ProgressCanvas').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PaintableInterface
% implements UpdateMyFontInterface
-allbinary_super(['RunnableCanvas']).
-allbinary_implements(['PaintableInterface', 'UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RunnableCanvas', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, hasPainted, false),
    allbinary_java:init_field(This, backgroundBasicColor, undefined),
    erlang:put({This, 'GAUGE_PAINTABLE'}, 'ProgressPaintable':new(This)),
    erlang:put({This, maxValue}, 100.0),
    allbinary_java:init_field(This, gauge, undefined),
    erlang:put({This, 'TEXT'}, erlang:get({erlang:get({This, commonStrings}), 'LOADING'})),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, allbinaryMidlet}, 'AllBinaryMidlet':getNullInstance()),
    allbinary_java:init_field(This, value, 0.0),
    erlang:put({This, text}, erlang:get({This, 'TEXT'})),
    erlang:put({This, background}, true),
    erlang:put({This, paintable}, erlang:get({This, 'GAUGE_PAINTABLE'})),
    erlang:put({This, inProgress}, false),
    erlang:put({This, 'IN_GAME_PROCESSOR'}, 'ProgressCanvas_Anon_IN_GAME_PROCESSOR_1':new()),
    erlang:put({This, inGameProcessor}, 'Processor':getInstance()),
    erlang:put({This, progressEndListener}, erlang:get(allbinary_java:static_key('ProgressEndListener', instance))),
    erlang:put({This, backgroundLabel}, "Background AI Game Loading..."),
    erlang:put({This, 'START_BACKGROUND'}, "startBackground"),
    erlang:put({This, 'ADD_PORTION'}, "addPortion"),
    erlang:put({This, 'ADD_EARLY_PORTION'}, "addEarlyPortion"),
    ok.


new(Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'RunnableCanvas':'$init'(This, erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER')), erlang:get({'CanvasStrings':getInstance(), 'EMPTY_CHILD_NAME_LIST'}), false),
        init_fields(This),
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor),
        erlang:put({This, gauge}, 'ABCustomGaugeItem':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), trunc(erlang:get({This, maxValue})), 0, BackgroundBasicColor, ForegroundBasicColor)).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        (fun(Target_N67398) -> (erlang:get({Target_N67398, '$class'})):setHeight(Target_N67398, ((erlang:get({Font, '$class'})):getHeight(Font) + 2)) end)(erlang:get({This, gauge})),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

init(This, GameMidlet) ->
        erlang:put({This, allbinaryMidlet}, GameMidlet).

% throws Exception
update(This, Graphics) ->
        ok.

initCommands(This, CmdListener) ->
        ok.

getMaxValue(This) ->
        erlang:get({This, maxValue}).

start(This) ->
        (fun(Target_N67778) -> (erlang:get({Target_N67778, '$class'})):putF(Target_N67778, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setBackground(This, true),
        (fun(Target_N67867) -> (erlang:get({Target_N67867, '$class'})):setHeight(Target_N67867, 30) end)(erlang:get({This, gauge})),
        (fun(Target_N67897) -> (erlang:get({Target_N67897, '$class'})):setLabel(Target_N67897, erlang:get({erlang:get({This, commonStrings}), 'PLEASE_WAIT'})) end)(erlang:get({This, gauge})),
        (erlang:get({This, '$class'})):setText(This, erlang:get({This, 'TEXT'})),
        (erlang:get({This, '$class'})):setValue(This, 0),
        erlang:put({This, inGameProcessor}, 'Processor':getInstance()),
        erlang:put({This, paintable}, erlang:get({This, 'GAUGE_PAINTABLE'})),
        erlang:put({This, inProgress}, true).

startBackground(This, Background) when is_boolean(Background) ->
        (fun(Target_N68189) -> (erlang:get({Target_N68189, '$class'})):putF(Target_N68189, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'START_BACKGROUND'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setBackground(This, Background),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
        (fun(Target_N68305) -> (erlang:get({Target_N68305, '$class'})):setLabel(Target_N68305, erlang:get({This, backgroundLabel})) end)(erlang:get({This, gauge})),
        (erlang:get({This, '$class'})):setText(This, erlang:get({This, 'TEXT'})),
        (erlang:get({This, '$class'})):setValue(This, 0),
        erlang:put({This, inGameProcessor}, 'Processor':getInstance()),
        erlang:put({This, paintable}, erlang:get({This, 'GAUGE_PAINTABLE'}));
startBackground(This, Argument1) ->
    'RunnableCanvas':startBackground(This, Argument1).

endActual(This) ->
        (fun(Target_N68501) -> (erlang:get({Target_N68501, '$class'})):commandAction(Target_N68501, erlang:get({'GameCommandsFactory':getInstance(), 'SHOW_GAME_CANVAS'}), erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) end)(erlang:get({This, allbinaryMidlet})),
        erlang:put({This, inProgress}, false),
        (erlang:get({This, '$class'})):inGame(This).

inGame(This) ->
        (fun(Target_N68635) -> (erlang:get({Target_N68635, '$class'})):onEndEvent(Target_N68635) end)(erlang:get({This, progressEndListener})),
        erlang:put({This, inGameProcessor}, erlang:get({This, 'IN_GAME_PROCESSOR'})).

'end'(This) ->
        (fun(Target_N68714) -> (erlang:get({Target_N68714, '$class'})):putF(Target_N68714, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'END_METHOD_NAME'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N68781) -> (erlang:get({Target_N68781, '$class'})):setValue(Target_N68781, (erlang:get({This, '$class'})):getMaxValue(This)) end)(erlang:get({This, gauge})),
        (erlang:get({This, '$class'})):endActual(This),
        erlang:put({This, paintable}, 'NullPaintable':getInstance()).

endFromInitialLazyLoadingComplete(This) ->
        (fun(Target_N68894) -> (erlang:get({Target_N68894, '$class'})):onEndEvent(Target_N68894) end)(erlang:get({This, progressEndListener})),
        (fun(Target_N68921) -> (erlang:get({Target_N68921, '$class'})):setValue(Target_N68921, (erlang:get({This, '$class'})):getMaxValue(This)) end)(erlang:get({This, gauge})),
        erlang:put({This, inGameProcessor}, erlang:get({This, 'IN_GAME_PROCESSOR'})).

isInGame(This) ->
        try
        case (erlang:get({This, inGameProcessor}) =:= erlang:get({This, 'IN_GAME_PROCESSOR'})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

endIfPaintedSinceStart(This) ->
        ok.

addEarlyPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        (erlang:get({This, '$class'})):setText(This, (fun(Target_N69203) -> (erlang:get({Target_N69203, '$class'})):toString(Target_N69203) end)((fun(Target_N69210) -> (erlang:get({Target_N69210, '$class'})):append(Target_N69210, (fun(Target_N69250) -> (erlang:get({Target_N69250, '$class'})):toString(Target_N69250) end)((fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):getAt(Target_N69257, Index) end)('SmallIntegerSingletonFactory':getInstance()))) end)((fun(Target_N69217) -> (erlang:get({Target_N69217, '$class'})):append(Target_N69217, Text) end)('StringMaker':new())))),
        (fun(Target_N69306) -> (erlang:get({Target_N69306, '$class'})):setValue(Target_N69306, ((fun(Target_N69330) -> (erlang:get({Target_N69330, '$class'})):getValue(Target_N69330) end)(erlang:get({This, gauge})) + ((erlang:get({This, '$class'})):getMaxValue(This) / float(Value)))) end)(erlang:get({This, gauge}));
addEarlyPortion(This, Argument1, Argument2, Argument3) ->
    'RunnableCanvas':addEarlyPortion(This, Argument1, Argument2, Argument3).

addPortion(This, Value, Text, Index) when is_integer(Value), (is_list(Text) orelse Text =:= undefined), is_integer(Index) ->
        (erlang:get({This, '$class'})):setText(This, (fun(Target_N69463) -> (erlang:get({Target_N69463, '$class'})):toString(Target_N69463) end)((fun(Target_N69470) -> (erlang:get({Target_N69470, '$class'})):append(Target_N69470, (fun(Target_N69510) -> (erlang:get({Target_N69510, '$class'})):toString(Target_N69510) end)((fun(Target_N69517) -> (erlang:get({Target_N69517, '$class'})):getAt(Target_N69517, Index) end)('SmallIntegerSingletonFactory':getInstance()))) end)((fun(Target_N69477) -> (erlang:get({Target_N69477, '$class'})):append(Target_N69477, Text) end)('StringMaker':new())))),
        'PreLogUtil':put(erlang:get({This, text}), This, erlang:get({This, 'ADD_PORTION'})),
        (fun(Target_N69614) -> (erlang:get({Target_N69614, '$class'})):setValue(Target_N69614, ((fun(Target_N69638) -> (erlang:get({Target_N69638, '$class'})):getValue(Target_N69638) end)(erlang:get({This, gauge})) + ((erlang:get({This, '$class'})):getMaxValue(This) / float(Value)))) end)(erlang:get({This, gauge}));
addPortion(This, Argument1, Argument2, Argument3) ->
    'RunnableCanvas':addPortion(This, Argument1, Argument2, Argument3).

addNormalPortion(This, Value, Text) when is_integer(Value), (is_list(Text) orelse Text =:= undefined) ->
        case (erlang:get({This, text}) =/= Text) of
            true ->
            'PreLogUtil':put(Text, This, erlang:get({This, 'ADD_PORTION'}));
            false -> ok
        end,
        (erlang:get({This, '$class'})):setText(This, Text),
        (fun(Target_N69869) -> (erlang:get({Target_N69869, '$class'})):setValue(Target_N69869, ((fun(Target_N69893) -> (erlang:get({Target_N69893, '$class'})):getValue(Target_N69893) end)(erlang:get({This, gauge})) + ((erlang:get({This, '$class'})):getMaxValue(This) / float(Value)))) end)(erlang:get({This, gauge}));
addNormalPortion(This, Argument1, Argument2) ->
    'RunnableCanvas':addNormalPortion(This, Argument1, Argument2).

setValue(This, Value) when is_integer(Value) ->
        erlang:put({This, value}, float(Value)),
        (fun(Target_N70037) -> (erlang:get({Target_N70037, '$class'})):setValue(Target_N70037, float(Value)) end)(erlang:get({This, gauge}));
setValue(This, Argument1) ->
    'RunnableCanvas':setValue(This, Argument1).

paint(This, Graphics) ->
        (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):paint(Target_N70120, Graphics) end)(erlang:get({This, paintable})).

paint2(This, Graphics) ->
        (fun(Target_N70210) -> (erlang:get({Target_N70210, '$class'})):process(Target_N70210, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N70261) -> (erlang:get({Target_N70261, '$class'})):intValue(Target_N70261) end)(erlang:get({This, backgroundBasicColor}))),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, 0, 0, (fun(Target_N70311) -> (erlang:get({Target_N70311, '$class'})):getLastWidth(Target_N70311) end)(erlang:get({This, displayInfo})), (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):getLastHeight(Target_N70330) end)(erlang:get({This, displayInfo}))),
        (fun(Target_N70355) -> (erlang:get({Target_N70355, '$class'})):paintXY(Target_N70355, Graphics, 0, 0) end)(erlang:get({This, gauge})),
        erlang:put({This, hasPainted}, true).

paintThreed(This, Graphics) ->
        ok.

getValue(This) ->
        erlang:get({This, value}).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        erlang:put({This, text}, Text);
setText(This, Argument1) ->
    'RunnableCanvas':setText(This, Argument1).

getText(This) ->
        erlang:get({This, text}).

setBackground(This, Background) when is_boolean(Background) ->
        erlang:put({This, background}, Background);
setBackground(This, Argument1) ->
    'RunnableCanvas':setBackground(This, Argument1).

isBackground(This) ->
        erlang:get({This, background}).

