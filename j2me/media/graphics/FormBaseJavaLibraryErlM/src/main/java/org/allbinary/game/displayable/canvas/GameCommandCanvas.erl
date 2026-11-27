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
% import javax.microedition.lcdui.MidpFont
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
% import org.allbinary.graphics.GameRectangle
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
    erlang:put({This, repaintProcessor}, (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):create(Target_N67237, This) end)('ScreenRepaintProcessorFactory':getInstance())),
    erlang:put({This, gameInputStrings}, 'GameInputStrings':getInstance()),
    allbinary_java:init_field(This, foregroundBasicColor, undefined),
    allbinary_java:init_field(This, backgroundBasicColor, undefined),
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):getInputMapping(Target_N67457) end)((fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):getPersistentInputMappingInstance(Target_N67464) end)('PlatformInputMappingFactory':getInstance()))),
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
    erlang:put({This, isSingleKeyRepeatableProcessing}, (fun(Target_N68036) -> (erlang:get({Target_N68036, '$class'})):isFeature(Target_N68036, erlang:get({'InputFeatureFactory':getInstance(), 'SINGLE_KEY_REPEAT_PRESS'})) end)('Features':getInstance())),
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
        erlang:put({This, foregroundColor}, (fun(Target_N68294) -> (erlang:get({Target_N68294, '$class'})):intValue(Target_N68294) end)(erlang:get({This, foregroundBasicColor}))),
        erlang:put({This, backgroundColor}, (fun(Target_N68333) -> (erlang:get({Target_N68333, '$class'})):intValue(Target_N68333) end)(erlang:get({This, backgroundBasicColor}))),
        (erlang:get({This, '$class'})):initCommands(This, CmdListener),
        case (CmdListener =/= erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))) of
            true ->
            try
                (erlang:get({This, '$class'})):initMenu(This),
                (fun(Target_N68443) -> (erlang:get({Target_N68443, '$class'})):process(Target_N68443) end)(erlang:get({This, repaintProcessor}))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                erlang:error({'RuntimeException'})
            end;
            false -> ok
        end.

updateMeasurement(This, Graphics) ->
        try
            Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
            (fun(Target_N68699) -> (erlang:get({Target_N68699, '$class'})):putF(Target_N68699, (fun(Target_N68719) -> (erlang:get({Target_N68719, '$class'})):toString(Target_N68719) end)((fun(Target_N68726) -> (erlang:get({Target_N68726, '$class'})):appendint(Target_N68726, trunc((erlang:get({Font, '$class'})):getHeight(Font))) end)((fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):append(Target_N68733, erlang:get({erlang:get({This, canvasStrings}), 'FD_HEIGHT'})) end)((fun(Target_N68740) -> (erlang:get({Target_N68740, '$class'})):appendint(Target_N68740, trunc('MyFontProcessor':defaultCharWidth(Font))) end)((fun(Target_N68747) -> (erlang:get({Target_N68747, '$class'})):append(Target_N68747, erlang:get({erlang:get({This, canvasStrings}), 'FD_WIDTH'})) end)((fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):append(Target_N68754, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, canvasStrings}), 'UPDATE_MEASUREMENT'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
            Rectangle = (erlang:get({This, '$class'})):createRectangle(This, (fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):size(Target_N68985) end)(erlang:get({This, menuForm}))),
            (fun(Target_N69026) -> (erlang:get({Target_N69026, '$class'})):init(Target_N69026, Rectangle, erlang:get({'FormTypeFactory':getInstance(), 'VERTICAL_CENTER_FORM'})) end)(erlang:get({This, menuForm})),
            (erlang:get({This, '$class'})):update(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N69115) -> (erlang:get({Target_N69115, '$class'})):put(Target_N69115, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onDisplayChangeEvent(This, DisplayChangeEvent) ->
        (fun(Target_N69424) -> (erlang:get({Target_N69424, '$class'})):putF(Target_N69424, (fun(Target_N69444) -> (erlang:get({Target_N69444, '$class'})):toString(Target_N69444) end)((fun(Target_N69451) -> (erlang:get({Target_N69451, '$class'})):append(Target_N69451, (fun(Target_N69502) -> (erlang:get({Target_N69502, '$class'})):toString(Target_N69502) end)('DisplayInfoSingleton':getInstance())) end)((fun(Target_N69458) -> (erlang:get({Target_N69458, '$class'})):append(Target_N69458, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'ON_DISPLAY_CHANGE_EVENT'})) end)(erlang:get({This, logUtil})),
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
        (fun(Target_N70015) -> (erlang:get({Target_N70015, '$class'})):onChangeRepaint(Target_N70015, This) end)(erlang:get({This, repaintBehavior})).

% throws Exception
createForm(This) ->
        Items = (fun(Target_N70095) -> (erlang:get({Target_N70095, '$class'})):getInstance(Target_N70095, (erlang:get({This, '$class'})):getCommandStack(This), erlang:get({This, backgroundBasicColor}), erlang:get({This, foregroundBasicColor})) end)('CommandTextItemArrayFactory':new('AllCommandsVisitor':new())),
        Rectangle = (erlang:get({This, '$class'})):createRectangle(This, array:size(Items)),
        'CommandCurrentSelectionFormFactory':getInstance(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), Items, Rectangle, erlang:get({'FormTypeFactory':getInstance(), 'VERTICAL_CENTER_FORM'}), 15, false, erlang:get({This, backgroundBasicColor}), erlang:get({This, foregroundBasicColor})).

createRectangle(This, Size) when is_integer(Size) ->
        Height = (Size * erlang:get({This, fontHeight})),
        StartY = ((allbinary_java:divide(((fun(Target_N70501) -> (erlang:get({Target_N70501, '$class'})):getLastHeight(Target_N70501) end)(erlang:get({This, displayInfo})) * 2), 3)) - Height),
        PointFactory = 'PointFactory':getInstance(),
        Rectangle = 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, 30, StartY), ((fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):getLastWidth(Target_N70669) end)(erlang:get({This, displayInfo})) - 30), StartY),
        Rectangle;
createRectangle(This, Argument1) ->
    'MyCanvas':createRectangle(This, Argument1).

open(This) ->
        (fun(Target_N70793) -> (erlang:get({Target_N70793, '$class'})):putF(Target_N70793, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "open") end)(erlang:get({This, logUtil})),
        (fun(Target_N70845) -> (erlang:get({Target_N70845, '$class'})):addListenerInterface(Target_N70845, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N70887) -> (erlang:get({Target_N70887, '$class'})):addListener(Target_N70887, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()),
        (fun(Target_N70929) -> (erlang:get({Target_N70929, '$class'})):addListenerInterface(Target_N70929, This) end)('DisplayChangeEventHandler':getInstance()).

% throws Exception
close(This) ->
        (fun(Target_N70999) -> (erlang:get({Target_N70999, '$class'})):putF(Target_N70999, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N71066) -> (erlang:get({Target_N71066, '$class'})):removeListener(Target_N71066, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('BasicMotionGesturesHandler':getInstance()),
        (fun(Target_N71108) -> (erlang:get({Target_N71108, '$class'})):removeListener(Target_N71108, (erlang:get({This, '$class'})):getMenuInputProcessor(This)) end)('GameKeyEventHandler':getInstance()),
        (fun(Target_N71150) -> (erlang:get({Target_N71150, '$class'})):removeListener(Target_N71150, This) end)('DisplayChangeEventHandler':getInstance()).

% throws Exception
update(This) ->
        (fun(Target_N71231) -> (erlang:get({Target_N71231, '$class'})):process(Target_N71231) end)(erlang:get({This, repaintProcessor})).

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
        (fun(Target_N71614) -> (erlang:get({Target_N71614, '$class'})):putF(Target_N71614, (fun(Target_N71634) -> (erlang:get({Target_N71634, '$class'})):toString(Target_N71634) end)((fun(Target_N71641) -> (erlang:get({Target_N71641, '$class'})):appendint(Target_N71641, KeyCode) end)((fun(Target_N71648) -> (erlang:get({Target_N71648, '$class'})):append(Target_N71648, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'})) end)(erlang:get({This, logUtil})),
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
            GameKey = (fun(Target_N72136) -> (erlang:get({Target_N72136, '$class'})):getInstanceForCanvas(Target_N72136, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N72371) -> (erlang:get({Target_N72371, '$class'})):getInstanceForInput(Target_N72371, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N72423) -> (erlang:get({Target_N72423, '$class'})):fireEvent(Target_N72423, GameKeyEvent) end)(erlang:get({This, downGameKeyEventHandler})),
                (fun(Target_N72461) -> (erlang:get({Target_N72461, '$class'})):fireEvent(Target_N72461, GameKeyEvent) end)((fun(Target_N72468) -> (erlang:get({Target_N72468, '$class'})):getInstanceForDevice(Target_N72468, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                false ->
                (fun(Target_N72232) -> (erlang:get({Target_N72232, '$class'})):putF(Target_N72232, (fun(Target_N72252) -> (erlang:get({Target_N72252, '$class'})):toString(Target_N72252) end)((fun(Target_N72259) -> (erlang:get({Target_N72259, '$class'})):appendint(Target_N72259, KeyCode) end)((fun(Target_N72266) -> (erlang:get({Target_N72266, '$class'})):append(Target_N72266, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72533) -> (erlang:get({Target_N72533, '$class'})):put(Target_N72533, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
addGameKeyEvent(This, Argument1, Argument2, Argument3) ->
    'MyCanvas':addGameKeyEvent(This, Argument1, Argument2, Argument3).

removeGameKeyEvent(This, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N72726) -> (erlang:get({Target_N72726, '$class'})):getInstanceForCanvas(Target_N72726, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N72961) -> (erlang:get({Target_N72961, '$class'})):getInstanceForInput(Target_N72961, This, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N73013) -> (erlang:get({Target_N73013, '$class'})):fireEvent(Target_N73013, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N73051) -> (erlang:get({Target_N73051, '$class'})):fireEvent(Target_N73051, GameKeyEvent) end)((fun(Target_N73058) -> (erlang:get({Target_N73058, '$class'})):getInstanceForDevice(Target_N73058, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false ->
                (fun(Target_N72822) -> (erlang:get({Target_N72822, '$class'})):putF(Target_N72822, (fun(Target_N72842) -> (erlang:get({Target_N72842, '$class'})):toString(Target_N72842) end)((fun(Target_N72849) -> (erlang:get({Target_N72849, '$class'})):appendint(Target_N72849, KeyCode) end)((fun(Target_N72856) -> (erlang:get({Target_N72856, '$class'})):append(Target_N72856, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73123) -> (erlang:get({Target_N73123, '$class'})):put(Target_N73123, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2, Argument3) ->
    'MyCanvas':removeGameKeyEvent(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        (fun(Target_N73293) -> (erlang:get({Target_N73293, '$class'})):process(Target_N73293, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N73327) -> (erlang:get({Target_N73327, '$class'})):paint(Target_N73327, Graphics) end)(erlang:get({This, menuPaintable})),
        (fun(Target_N73361) -> (erlang:get({Target_N73361, '$class'})):repaint(Target_N73361, This) end)(erlang:get({This, repaintBehavior})).

setMenuInputProcessor(This, MenuInputProcessor) ->
        erlang:put({This, menuInputProcessor}, MenuInputProcessor).

getMenuInputProcessor(This) ->
        erlang:get({This, menuInputProcessor}).

