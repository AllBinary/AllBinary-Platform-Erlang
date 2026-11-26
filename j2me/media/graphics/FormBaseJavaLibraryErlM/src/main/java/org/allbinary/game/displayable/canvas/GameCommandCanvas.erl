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
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.canvas.Processor
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.displayable.RepaintBehavior
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.event.DownGameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.Rectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory
% import org.allbinary.graphics.form.FormPaintable
% import org.allbinary.graphics.form.FormTypeFactory
% import org.allbinary.graphics.form.PaintableForm
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory
% import org.allbinary.graphics.form.item.CommandTextItemArrayFactory
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.graphics.form.item.validation.AllCommandsVisitor
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayListD

-module('GameCommandCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MenuListener
% implements DisplayChangeEventListener
% implements UpdateMyFontInterface
-allbinary_super(['MyCanvas']).
-allbinary_implements(['MenuListener', 'DisplayChangeEventListener', 'UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MyCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, id}, 0),
    ok.

init_fields(This) ->
    erlang:put({This, repaintProcessor}, (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):create(Target_N67235, This) end)('ScreenRepaintProcessorFactory':getInstance())),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    allbinary_java:init_field(This, backgroundBasicColor, undefined),
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N67455) -> (erlang:get({Target_N67455, '$class'})):getInputMapping(Target_N67455) end)((fun(Target_N67462) -> (erlang:get({Target_N67462, '$class'})):getPersistentInputMappingInstance(Target_N67462) end)('PlatformInputMappingFactory':getInstance()))),
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, downGameKeyEventHandler}, 'DownGameKeyEventHandler':getInstance()),
    erlang:put({This, upGameKeyEventHandler}, 'UpGameKeyEventHandler':getInstance()),
    allbinary_java:init_field(This, repaintBehavior, undefined),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    allbinary_java:init_field(This, foregroundColor, 0),
    allbinary_java:init_field(This, backgroundColor, 0),
    erlang:put({This, menuInputProcessor}, 'NoMenuInputProcessor':getInstance()),
    erlang:put({This, menuPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, menuForm}, 'PaintableForm':getNullPaintableForm()),
    erlang:put({This, isSingleKeyRepeatableProcessing}, (fun(Target_N68034) -> (erlang:get({Target_N68034, '$class'})):isFeature(Target_N68034, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance())),
    erlang:put({This, fontHeight}, 0),
    ok.


new(CmdListener, Name, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CmdListener, Name, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CmdListener, Name, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Name) orelse Name =:= undefined) ->
        'MyCanvas':'$init'(This, Name, erlang:get({'CanvasStrings':getInstance(), 'EMPTY_CHILD_NAME_LIST'})),
        init_fields(This),
        erlang:put({This, repaintBehavior}, 'RepaintBehavior':getInstance()),
        erlang:put({This, foregroundBasicColor}, ForegroundBasicColor),
        erlang:put({This, backgroundBasicColor}, BackgroundBasicColor),
        erlang:put({This, foregroundColor}, (fun(Target_N68292) -> (erlang:get({Target_N68292, '$class'})):intValue(Target_N68292) end)(erlang:get({This, foregroundBasicColor}))),
        erlang:put({This, backgroundColor}, (fun(Target_N68331) -> (erlang:get({Target_N68331, '$class'})):intValue(Target_N68331) end)(erlang:get({This, backgroundBasicColor}))),
        (erlang:get({This, '$class'})):initCommands(This, CmdListener),
        case (CmdListener =/= erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))) of
            true ->
            try
                (erlang:get({This, '$class'})):initMenu(This),
                (fun(Target_N68441) -> (erlang:get({Target_N68441, '$class'})):process(Target_N68441) end)(erlang:get({This, repaintProcessor}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                erlang:error({'RuntimeException'})
            end;
            false -> ok
        end.

updateMeasurement(This, Graphics) ->
        try
            Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
            (fun(Target_N68696) -> (erlang:get({Target_N68696, '$class'})):putF(Target_N68696, (fun(Target_N68716) -> (erlang:get({Target_N68716, '$class'})):toString(Target_N68716) end)((fun(Target_N68723) -> (erlang:get({Target_N68723, '$class'})):appendint(Target_N68723, trunc((erlang:get({Font, '$class'})):getHeight(Font))) end)((fun(Target_N68730) -> (erlang:get({Target_N68730, '$class'})):append(Target_N68730, erlang:get({erlang:get({This, canvasStrings}), 'FD_HEIGHT'})) end)((fun(Target_N68737) -> (erlang:get({Target_N68737, '$class'})):appendint(Target_N68737, trunc('MyFontProcessor':defaultCharWidth(Font))) end)((fun(Target_N68744) -> (erlang:get({Target_N68744, '$class'})):append(Target_N68744, erlang:get({erlang:get({This, canvasStrings}), 'FD_WIDTH'})) end)((fun(Target_N68751) -> (erlang:get({Target_N68751, '$class'})):append(Target_N68751, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
            Rectangle = (erlang:get({This, '$class'})):createRectangle(This, (fun(Target_N68982) -> (erlang:get({Target_N68982, '$class'})):size(Target_N68982) end)(erlang:get({This, menuForm}))),
            (fun(Target_N69022) -> (erlang:get({Target_N69022, '$class'})):init(Target_N69022, Rectangle, erlang:get({'FormTypeFactory':getInstance(), 'VERTICAL_CENTER_FORM'})) end)(erlang:get({This, menuForm})),
            (erlang:get({This, '$class'})):update(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69111) -> (erlang:get({Target_N69111, '$class'})):put(Target_N69111, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        (fun(Target_N69420) -> (erlang:get({Target_N69420, '$class'})):putF(Target_N69420, (fun(Target_N69440) -> (erlang:get({Target_N69440, '$class'})):toString(Target_N69440) end)((fun(Target_N69447) -> (erlang:get({Target_N69447, '$class'})):append(Target_N69447, (fun(Target_N69498) -> (erlang:get({Target_N69498, '$class'})):toString(Target_N69498) end)('DisplayInfoSingleton':getInstance())) end)((fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):append(Target_N69454, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
initMenu(This) ->
        Form = (erlang:get({This, '$class'})):createForm(This),
        erlang:put({This, menuForm}, Form),
        case (Form =/= 'ScrollSelectionFormNoneFactory':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):setMenuInputProcessor(This, 'ImmediateCommandFormInputProcessor':new('BasicArrayListD':new(), (-1), This, Form)),
            erlang:put({This, menuPaintable}, 'FormPaintable':new(Form));
            false -> ok
        end,
        (fun(Target_N70011) -> (erlang:get({Target_N70011, '$class'})):onChangeRepaint(Target_N70011, This) end)(erlang:get({This, repaintBehavior})).

% throws Exception
createForm(This) ->
        Items = (fun(Target_N70091) -> (erlang:get({Target_N70091, '$class'})):getInstance(Target_N70091, (erlang:get({This, '$class'})):getCommandStack(This), erlang:get({This, backgroundBasicColor}), erlang:get({This, foregroundBasicColor})) end)('CommandTextItemArrayFactory':new('AllCommandsVisitor':new())),
        Rectangle = (erlang:get({This, '$class'})):createRectangle(This, array:size(Items)),
        'CommandCurrentSelectionFormFactory':getInstance(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), Items, Rectangle, erlang:get({'FormTypeFactory':getInstance(), 'VERTICAL_CENTER_FORM'}), 15, false, erlang:get({This, backgroundBasicColor}), erlang:get({This, foregroundBasicColor})).

createRectangle(This, Size) when is_integer(Size) ->
        Height = (Size * erlang:get({This, fontHeight})),
        StartY = ((allbinary_java:divide(((fun(Target_N70496) -> (erlang:get({Target_N70496, '$class'})):getLastHeight(Target_N70496) end)(erlang:get({This, displayInfo})) * 2), 3)) - Height),
        PointFactory = 'PointFactory':getInstance(),
        Rectangle = 'Rectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, 30, StartY), ((fun(Target_N70663) -> (erlang:get({Target_N70663, '$class'})):getLastWidth(Target_N70663) end)(erlang:get({This, displayInfo})) - 30), StartY),
        Rectangle;
createRectangle(This, Argument1) ->
    'MyCanvas':createRectangle(This, Argument1).

open(This) ->
        (fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):putF(Target_N70785, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "open") end)(erlang:get({This, logUtil})),
        (fun(Target_N70837) -> (erlang:get({Target_N70837, '$class'})):addListenerInterface(Target_N70837, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N70879) -> (erlang:get({Target_N70879, '$class'})):addListener(Target_N70879, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()),
        (fun(Target_N70921) -> (erlang:get({Target_N70921, '$class'})):addListenerInterface(Target_N70921, This) end)('DisplayChangeEventHandler':getInstance()).

% throws Exception
close(This) ->
        (fun(Target_N70991) -> (erlang:get({Target_N70991, '$class'})):putF(Target_N70991, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):removeListener(Target_N71058, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N71100) -> (erlang:get({Target_N71100, '$class'})):removeListener(Target_N71100, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()),
        (fun(Target_N71142) -> (erlang:get({Target_N71142, '$class'})):removeListener(Target_N71142, This) end)('DisplayChangeEventHandler':getInstance()).

% throws Exception
update(This) ->
        (fun(Target_N71223) -> (erlang:get({Target_N71223, '$class'})):process(Target_N71223) end)(erlang:get({This, repaintProcessor})).

getSourceId(This) ->
        erlang:get(allbinary_java:static_key('GameCommandCanvas', id)).

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyPressedByDevice(This, KeyCode, 0);
keyPressed(This, Argument1) ->
    'MyCanvas':keyPressed(This, Argument1).

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyReleasedByDevice(This, KeyCode, 0);
keyReleased(This, Argument1) ->
    'MyCanvas':keyReleased(This, Argument1).

keyRepeated(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyRepeatedByDevice(This, KeyCode, 0);
keyRepeated(This, Argument1) ->
    'MyCanvas':keyRepeated(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (fun(Target_N71606) -> (erlang:get({Target_N71606, '$class'})):putF(Target_N71606, (fun(Target_N71626) -> (erlang:get({Target_N71626, '$class'})):toString(Target_N71626) end)((fun(Target_N71633) -> (erlang:get({Target_N71633, '$class'})):appendint(Target_N71633, KeyCode) end)((fun(Target_N71640) -> (erlang:get({Target_N71640, '$class'})):append(Target_N71640, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):addGameKeyEvent(This, KeyCode, 0, false);
keyPressedByDevice(This, Argument1, Argument2) ->
    'MyCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):removeGameKeyEvent(This, KeyCode, DeviceId, false);
keyReleasedByDevice(This, Argument1, Argument2) ->
    'MyCanvas':keyReleasedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        case erlang:get({This, isSingleKeyRepeatableProcessing}) of
            true ->
            (erlang:get({This, '$class'})):addGameKeyEvent(This, KeyCode, DeviceId, true);
            false -> ok
        end;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'MyCanvas':keyRepeatedByDevice(This, Argument1, Argument2).

addGameKeyEvent(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N72128) -> (erlang:get({Target_N72128, '$class'})):getInstanceForCanvas(Target_N72128, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N72363) -> (erlang:get({Target_N72363, '$class'})):getInstanceForInput(Target_N72363, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N72415) -> (erlang:get({Target_N72415, '$class'})):fireEvent(Target_N72415, GameKeyEvent) end)(erlang:get({This, downGameKeyEventHandler})),
                (fun(Target_N72453) -> (erlang:get({Target_N72453, '$class'})):fireEvent(Target_N72453, GameKeyEvent) end)((fun(Target_N72460) -> (erlang:get({Target_N72460, '$class'})):getInstanceForDevice(Target_N72460, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                false ->
                (fun(Target_N72224) -> (erlang:get({Target_N72224, '$class'})):putF(Target_N72224, (fun(Target_N72244) -> (erlang:get({Target_N72244, '$class'})):toString(Target_N72244) end)((fun(Target_N72251) -> (erlang:get({Target_N72251, '$class'})):appendint(Target_N72251, KeyCode) end)((fun(Target_N72258) -> (erlang:get({Target_N72258, '$class'})):append(Target_N72258, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72525) -> (erlang:get({Target_N72525, '$class'})):put(Target_N72525, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
addGameKeyEvent(This, Argument1, Argument2, Argument3) ->
    'MyCanvas':addGameKeyEvent(This, Argument1, Argument2, Argument3).

removeGameKeyEvent(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N72718) -> (erlang:get({Target_N72718, '$class'})):getInstanceForCanvas(Target_N72718, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N72953) -> (erlang:get({Target_N72953, '$class'})):getInstanceForInput(Target_N72953, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N73005) -> (erlang:get({Target_N73005, '$class'})):fireEvent(Target_N73005, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N73043) -> (erlang:get({Target_N73043, '$class'})):fireEvent(Target_N73043, GameKeyEvent) end)((fun(Target_N73050) -> (erlang:get({Target_N73050, '$class'})):getInstanceForDevice(Target_N73050, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false ->
                (fun(Target_N72814) -> (erlang:get({Target_N72814, '$class'})):putF(Target_N72814, (fun(Target_N72834) -> (erlang:get({Target_N72834, '$class'})):toString(Target_N72834) end)((fun(Target_N72841) -> (erlang:get({Target_N72841, '$class'})):appendint(Target_N72841, KeyCode) end)((fun(Target_N72848) -> (erlang:get({Target_N72848, '$class'})):append(Target_N72848, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73115) -> (erlang:get({Target_N73115, '$class'})):put(Target_N73115, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2, Argument3) ->
    'MyCanvas':removeGameKeyEvent(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        (fun(Target_N73285) -> (erlang:get({Target_N73285, '$class'})):process(Target_N73285, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N73319) -> (erlang:get({Target_N73319, '$class'})):paint(Target_N73319, Graphics) end)(erlang:get({This, menuPaintable})),
        (fun(Target_N73353) -> (erlang:get({Target_N73353, '$class'})):repaint(Target_N73353, This) end)(erlang:get({This, repaintBehavior})).

setMenuInputProcessor(This, MenuInputProcessor) ->
        erlang:put({This, menuInputProcessor}, MenuInputProcessor).

getMenuInputProcessor(This) ->
        erlang:get({This, menuInputProcessor}).

