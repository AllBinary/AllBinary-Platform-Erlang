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
% package org.allbinary.game.score.displayable
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.GameInfo
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.displayable.canvas.GameCommandCanvas
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.paint.ColorFillBasePaintable
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.game.score.HighScoreCommandsFactory
% import org.allbinary.game.score.HighScores
% import org.allbinary.game.score.HighScoresCanvasInputProcessor
% import org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface
% import org.allbinary.game.score.HighScoresFactoryInterface
% import org.allbinary.game.score.HighScoresHelperBase
% import org.allbinary.game.score.HighScoresPaintable
% import org.allbinary.game.score.HighScoresResultsListener
% import org.allbinary.game.score.NoHighScoresFactory
% import org.allbinary.game.score.NullHighScoresSingletonFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.SimpleTextPaintable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.SecondaryThreadPool

-module('HighScoresCanvas').
-allbinary_package('org.allbinary.game.score.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HighScoresResultsListener
-allbinary_super(['GameCommandCanvas']).
-allbinary_implements(['HighScoresResultsListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameCommandCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "HighScoresCanvas"),
    ok.

init_fields(This) ->
    erlang:put({This, paintable}, 'NullPaintable':getInstance()),
    erlang:put({This, highScoreCommandsFactory}, 'HighScoreCommandsFactory':getInstance()),
    erlang:put({This, waitPaintable}, 'SimpleTextPaintable':new(erlang:get({erlang:get({This, commonStrings}), 'PLEASE_WAIT_FOR_SERVER'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
    allbinary_java:init_field(This, highScoresPaintable, undefined),
    allbinary_java:init_field(This, highScoresFactoryInterface, undefined),
    allbinary_java:init_field(This, colorFillPaintable, undefined),
    erlang:put({This, highScoresHelper}, 'HighScoresHelperBase':new()),
    allbinary_java:init_field(This, gameInfo, undefined),
    allbinary_java:init_field(This, highScoresCanvasInputProcessor, undefined),
    erlang:put({This, currentCommand}, array:get(0, erlang:get({erlang:get({This, highScoreCommandsFactory}), 'HIGH_SCORE_COMMANDS'}))),
    erlang:put({This, hasPainted}, false),
    ok.


new(CommandListener, AllBinaryGameLayerManager, GameInfo, Paintable, HighScoresFactoryInterface, HighScoresCanvasInputProcessorFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, AllBinaryGameLayerManager, GameInfo, Paintable, HighScoresFactoryInterface, HighScoresCanvasInputProcessorFactoryInterface),
    This.

'$init'(This, CommandListener, AllBinaryGameLayerManager, GameInfo, Paintable, HighScoresFactoryInterface, HighScoresCanvasInputProcessorFactoryInterface) ->
        'GameCommandCanvas':'$init'(This, CommandListener, erlang:get(allbinary_java:static_key('HighScoresCanvas', 'NAME')), (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)),
        init_fields(This),
        (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):putF(Target_N66997, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, highScoresPaintable}, Paintable),
        erlang:put({This, highScoresFactoryInterface}, HighScoresFactoryInterface),
        erlang:put({This, highScoresCanvasInputProcessor}, (erlang:get({HighScoresCanvasInputProcessorFactoryInterface, '$class'})):getInstance(HighScoresCanvasInputProcessorFactoryInterface, This)),
        erlang:put({This, gameInfo}, GameInfo),
        (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):setBasicColorP(Target_N67190, (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)) end)(erlang:get({This, waitPaintable})),
        (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):setBasicColorP(Target_N67236, (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)) end)((erlang:get({This, '$class'})):getHighScoresPaintable(This)),
        erlang:put({This, colorFillPaintable}, (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):getInstance(Target_N67293, (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), false) end)('ColorFillPaintableFactory':getInstance())),
        case (array:size((fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):getHighScoresArray(Target_N67356) end)(erlang:get({This, highScoresHelper}))) =:= array:size(erlang:get({'NoHighScoresFactory':getInstance(), 'NO_HIGH_SCORES'}))) of
            true ->
            (erlang:get({This, '$class'})):setPaintable(This, erlang:get({This, waitPaintable}));
            false ->
            (fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):putF(Target_N67417, "Show HighScores that are already loaded", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):updateCommand(This, erlang:get({This, currentCommand})),
            (erlang:get({This, '$class'})):setPaintable(This, (erlang:get({This, '$class'})):getHighScoresPaintable(This))
        end,
        (fun(Target_N67570) -> (erlang:get({Target_N67570, '$class'})):runTask(Target_N67570, 'HighScoreRunnable':new(This)) end)('SecondaryThreadPool':getInstance()).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

open(This) ->
        'GameCommandCanvas':open(This),
        (fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):open(Target_N67957) end)(erlang:get({This, highScoresCanvasInputProcessor})).

% throws Exception
close(This) ->
        'GameCommandCanvas':close(This),
        (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):close(Target_N68031) end)(erlang:get({This, highScoresCanvasInputProcessor})).

paint(This, Graphics) ->
        (fun(Target_N68101) -> (erlang:get({Target_N68101, '$class'})):paint(Target_N68101, Graphics) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):paint(Target_N68135, Graphics) end)(erlang:get({This, paintable})),
        case (erlang:get({This, waitPaintable}) =/= erlang:get({This, paintable})) of
            true ->
            (fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):paint(Target_N68204, Graphics) end)(erlang:get({This, highScoresCanvasInputProcessor}));
            false -> ok
        end,
        'GameCommandCanvas':paint(This, Graphics),
        erlang:put({This, hasPainted}, true).

executeUpdate(This) ->
        try
            (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):fetchHighScores(Target_N68355, (erlang:get({This, '$class'})):getGameInfo(This), This) end)(erlang:get({This, highScoresFactoryInterface}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68407) -> (erlang:get({Target_N68407, '$class'})):put(Target_N68407, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

getHighScoresPaintable(This) ->
        erlang:get({This, highScoresPaintable}).

setHighScoresArray(This, HighScoresArray) when (is_tuple(HighScoresArray) orelse HighScoresArray =:= undefined) ->
        try
            case (HighScoresArray =/= undefined) of
                true ->
                (fun(Target_N68665) -> (erlang:get({Target_N68665, '$class'})):putF(Target_N68665, (fun(Target_N68685) -> (erlang:get({Target_N68685, '$class'})):toString(Target_N68685) end)((fun(Target_N68692) -> (erlang:get({Target_N68692, '$class'})):appendint(Target_N68692, array:size(HighScoresArray)) end)((fun(Target_N68699) -> (erlang:get({Target_N68699, '$class'})):append(Target_N68699, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, "setHighScoresArray") end)(erlang:get({This, logUtil}));
                false ->
                (fun(Target_N68606) -> (erlang:get({Target_N68606, '$class'})):putF(Target_N68606, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "setHighScoresArray") end)(erlang:get({This, logUtil}))
            end,
            (fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):setHighScoresArray(Target_N68778, HighScoresArray) end)(erlang:get({This, highScoresHelper})),
            (erlang:get({This, '$class'})):updateCommand(This, erlang:get({This, currentCommand})),
            (erlang:get({This, '$class'})):setPaintable(This, (erlang:get({This, '$class'})):getHighScoresPaintable(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68882) -> (erlang:get({Target_N68882, '$class'})):put(Target_N68882, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end;
setHighScoresArray(This, Argument1) ->
    'GameCommandCanvas':setHighScoresArray(This, Argument1).

% throws Exception
updateCommand(This, Command) ->
        (fun(Target_N69047) -> (erlang:get({Target_N69047, '$class'})):putF(Target_N69047, (fun(Target_N69067) -> (erlang:get({Target_N69067, '$class'})):toString(Target_N69067) end)((fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):append(Target_N69074, (fun(Target_N69125) -> (erlang:get({Target_N69125, '$class'})):toString(Target_N69125, Command) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69081) -> (erlang:get({Target_N69081, '$class'})):append(Target_N69081, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'})) end)(erlang:get({This, logUtil})),
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        case (fun(Target_N69236) -> (erlang:get({Target_N69236, '$class'})):isHighScoreCommand(Target_N69236, Command) end)(erlang:get({This, highScoreCommandsFactory})) of
            true ->
            Index = (fun(Target_N69289) -> (erlang:get({Target_N69289, '$class'})):getIndex(Target_N69289, Command) end)(erlang:get({This, highScoreCommandsFactory})),
            erlang:put({local, ?MODULE, 'N69036', nextIndex}, (Index + 1)),
            HighScoresArray = (fun(Target_N69393) -> (erlang:get({Target_N69393, '$class'})):getHighScoresArray(Target_N69393) end)(erlang:get({This, highScoresHelper})),
            case (erlang:get({local, ?MODULE, 'N69036', nextIndex}) >= array:size(HighScoresArray)) of
                true ->
                erlang:put({local, ?MODULE, 'N69036', nextIndex}, 0);
                false -> ok
            end,
            case (array:size(HighScoresArray) > 0) of
                true ->
                (fun(Target_N69579) -> (erlang:get({Target_N69579, '$class'})):setHighScores(Target_N69579, array:get(Index, HighScoresArray)) end)((erlang:get({This, '$class'})):getHighScoresPaintable(This));
                false ->
                (fun(Target_N69530) -> (erlang:get({Target_N69530, '$class'})):setHighScores(Target_N69530, 'NullHighScoresSingletonFactory':getInstance()) end)((erlang:get({This, '$class'})):getHighScoresPaintable(This))
            end,
            case (Index =/= erlang:get({local, ?MODULE, 'N69036', nextIndex})) of
                true ->
                (erlang:get({This, '$class'})):removeAllCommands(This),
                (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})),
                (erlang:get({This, '$class'})):addCommand(This, array:get(erlang:get({local, ?MODULE, 'N69036', nextIndex}), erlang:get({erlang:get({This, highScoreCommandsFactory}), 'HIGH_SCORE_COMMANDS'})));
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({This, currentCommand}, Command),
        (erlang:get({This, '$class'})):close(This),
        'GameCommandCanvas':initMenu(This),
        (erlang:get({This, '$class'})):open(This),
        (fun(Target_N69834) -> (erlang:get({Target_N69834, '$class'})):onChangeRepaint(Target_N69834, This) end)(erlang:get({This, repaintBehavior})).

getGameInfo(This) ->
        erlang:get({This, gameInfo}).

setPaintable(This, Paintable) ->
        erlang:put({This, paintable}, Paintable),
        (fun(Target_N69999) -> (erlang:get({Target_N69999, '$class'})):onChangeRepaint(Target_N69999, This) end)(erlang:get({This, repaintBehavior})).

