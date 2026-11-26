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
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.mapping.InputMappingInterface
% import org.allbinary.game.input.mapping.PersistentInputMapping
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.paint.ColorFillBasePaintable
% import org.allbinary.game.paint.ColorFillPaintableFactory
% import org.allbinary.game.paint.help.HelpPaintable
% import org.allbinary.game.paint.help.InputMappingHelpPaintable
% import org.allbinary.graphics.paint.ProcessPaintable
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.util.BasicArrayList

-module('GameInputMappingCanvas').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InputMappingInterface
-allbinary_super(['GameCommandCanvas']).
-allbinary_implements(['InputMappingInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameCommandCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "GameInputMappingCanvas"),
    erlang:put({?MODULE, 'DISPLAY'}, 'Command':new("Controls", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 2)),
    erlang:put({?MODULE, 'DEFAULT'}, 'Command':new("Default", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 2)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, paintable, undefined),
    allbinary_java:init_field(This, helpPaintable, undefined),
    allbinary_java:init_field(This, colorFillPaintable, undefined),
    allbinary_java:init_field(This, inputMapping, undefined),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    allbinary_java:init_field(This, abeClientInformation, undefined),
    erlang:put({This, selectedGameKey}, erlang:get({This, 'NONE'})),
    erlang:put({This, selectedInput}, erlang:get({This, 'NONE'})),
    erlang:put({This, inputFactory}, 'InputFactory':getInstance()),
    ok.


new(AbeClientInformation, CommandListener, AllBinaryGameLayerManager, HelpPaintable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager, HelpPaintable),
    This.

'$init'(This, AbeClientInformation, CommandListener, AllBinaryGameLayerManager, HelpPaintable) ->
        'GameCommandCanvas':'$init'(This, CommandListener, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'NAME')), (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), (erlang:get({AllBinaryGameLayerManager, '$class'})):getForegroundBasicColor(AllBinaryGameLayerManager)),
        init_fields(This),
        (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):putF(Target_N66883, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        case (HelpPaintable =:= undefined) of
            true ->
            erlang:error({'Exception', "Help Paintable Exception"});
            false -> ok
        end,
        erlang:put({This, abeClientInformation}, AbeClientInformation),
        erlang:put({This, helpPaintable}, HelpPaintable),
        erlang:put({This, inputMapping}, (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):getPersistentInputMappingInstance(Target_N67083) end)('PlatformInputMappingFactory':getInstance())),
        erlang:put({This, paintable}, 'ProcessPaintable':new()),
        erlang:put({This, colorFillPaintable}, (fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):getInstance(Target_N67163, (erlang:get({AllBinaryGameLayerManager, '$class'})):getBackgroundBasicColor(AllBinaryGameLayerManager), false) end)('ColorFillPaintableFactory':getInstance())).

% throws Exception
close(This) ->
        'GameCommandCanvas':close(This),
        (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):process(Target_N67366) end)(erlang:get({This, paintable})),
        erlang:put({This, selectedGameKey}, erlang:get({This, 'NONE'})),
        erlang:put({This, selectedInput}, erlang:get({This, 'NONE'})),
        (erlang:get({This, '$class'})):update(This).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('GameInputMappingCanvas', 'DEFAULT'))),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('GameInputMappingInstructionsCanvas', 'DISPLAY'))),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

keyPressed(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyPressedByDevice(This, KeyCode, 0);
keyPressed(This, Argument1) ->
    'GameCommandCanvas':keyPressed(This, Argument1).

keyReleased(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyReleasedByDevice(This, KeyCode, 0);
keyReleased(This, Argument1) ->
    'GameCommandCanvas':keyReleased(This, Argument1).

keyRepeated(This, KeyCode) when is_integer(KeyCode) ->
        (erlang:get({This, '$class'})):keyRepeatedByDevice(This, KeyCode, 0);
keyRepeated(This, Argument1) ->
    'GameCommandCanvas':keyRepeated(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):addGameKey(This, KeyCode, false),
        'GameCommandCanvas':keyPressedByDevice(This, KeyCode, 0);
keyPressedByDevice(This, Argument1, Argument2) ->
    'GameCommandCanvas':keyPressedByDevice(This, Argument1, Argument2).

addGameKey(This, KeyCode, Repeated) when is_integer(KeyCode), is_boolean(Repeated) ->
        try
            (fun(Target_N68192) -> (erlang:get({Target_N68192, '$class'})):putF(Target_N68192, (fun(Target_N68212) -> (erlang:get({Target_N68212, '$class'})):toString(Target_N68212) end)((fun(Target_N68219) -> (erlang:get({Target_N68219, '$class'})):append(Target_N68219, integer_to_list(KeyCode, 16)) end)((fun(Target_N68226) -> (erlang:get({Target_N68226, '$class'})):append(Target_N68226, "Raw Device Key Code: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil})),
            GameKey = (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):getInstanceForCanvas(Target_N68321, This, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            Input = (fun(Target_N68381) -> (erlang:get({Target_N68381, '$class'})):getInstanceById(Target_N68381, KeyCode) end)(erlang:get({This, inputFactory})),
            (erlang:get({This, '$class'})):processInputMapping(This, GameKey, Input)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68480) -> (erlang:get({Target_N68480, '$class'})):put(Target_N68480, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
addGameKey(This, Argument1, Argument2) ->
    'GameCommandCanvas':addGameKey(This, Argument1, Argument2).

% throws Exception
processInputMapping(This, GameKey, Input) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Start Passed GameKey: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68720) -> (erlang:get({Target_N68720, '$class'})):toString(Target_N68720, GameKey) end)(erlang:get({This, stringUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Input: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68800) -> (erlang:get({Target_N68800, '$class'})):toString(Target_N68800, Input) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N68836) -> (erlang:get({Target_N68836, '$class'})):putF(Target_N68836, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({This, selectedGameKey}) =/= erlang:get({This, 'NONE'})) of
            true ->
            (erlang:get({This, '$class'})):gameActionCrud(This, GameKey, Input);
            false ->
            (erlang:get({This, '$class'})):setSelectedAction(This, GameKey)
        end.

setSelectedAction(This, GameKey) ->
        (fun(Target_N69103) -> (erlang:get({Target_N69103, '$class'})):putF(Target_N69103, (fun(Target_N69123) -> (erlang:get({Target_N69123, '$class'})):toString(Target_N69123) end)((fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):append(Target_N69130, (fun(Target_N69166) -> (erlang:get({Target_N69166, '$class'})):toString(Target_N69166, GameKey) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):append(Target_N69137, "Selected GameKey: ") end)('StringMaker':new()))), This, "setSelectedAction") end)(erlang:get({This, logUtil})),
        erlang:put({This, selectedGameKey}, GameKey),
        erlang:put({This, selectedInput}, erlang:get({This, 'NONE'})),
        (fun(Target_N69271) -> (erlang:get({Target_N69271, '$class'})):update(Target_N69271, erlang:get({This, selectedGameKey}), erlang:get({This, selectedInput})) end)(erlang:get({This, helpPaintable})),
        (fun(Target_N69319) -> (erlang:get({Target_N69319, '$class'})):onChangeRepaint(Target_N69319, This) end)(erlang:get({This, repaintBehavior})).

% throws Exception
gameActionCrud(This, GameKey, Input) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Start GameKey: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69490) -> (erlang:get({Target_N69490, '$class'})):toString(Target_N69490, erlang:get({This, selectedGameKey})) end)(erlang:get({This, stringUtil}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Input: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69573) -> (erlang:get({Target_N69573, '$class'})):toString(Target_N69573, erlang:get({This, selectedInput})) end)(erlang:get({This, stringUtil}))),
        (fun(Target_N69612) -> (erlang:get({Target_N69612, '$class'})):putF(Target_N69612, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "gameActionCrud") end)(erlang:get({This, logUtil})),
        case (erlang:get({This, selectedInput}) =:= erlang:get({This, 'NONE'})) of
            true ->
            List = (fun(Target_N69797) -> (erlang:get({Target_N69797, '$class'})):getMappedInput(Target_N69797, erlang:get({This, selectedGameKey})) end)((fun(Target_N69804) -> (erlang:get({Target_N69804, '$class'})):getInputMapping(Target_N69804) end)(erlang:get({This, inputMapping}))),
            IsInputAlreadyMappedToSelectedAction = (erlang:get({List, '$class'})):contains(List, Input),
            case IsInputAlreadyMappedToSelectedAction of
                true ->
                (fun(Target_N69968) -> (erlang:get({Target_N69968, '$class'})):putF(Target_N69968, (fun(Target_N69988) -> (erlang:get({Target_N69988, '$class'})):toString(Target_N69988) end)((fun(Target_N69995) -> (erlang:get({Target_N69995, '$class'})):append(Target_N69995, (fun(Target_N70031) -> (erlang:get({Target_N70031, '$class'})):toString(Target_N70031, Input) end)(erlang:get({This, stringUtil}))) end)((fun(Target_N70002) -> (erlang:get({Target_N70002, '$class'})):append(Target_N70002, "Already Mapped Input: ") end)('StringMaker':new()))), This, "gameActionCrud") end)(erlang:get({This, logUtil})),
                erlang:put({This, selectedInput}, Input),
                (fun(Target_N70105) -> (erlang:get({Target_N70105, '$class'})):update(Target_N70105, erlang:get({This, selectedGameKey}), erlang:get({This, selectedInput})) end)(erlang:get({This, helpPaintable})),
                (fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):onChangeRepaint(Target_N70153, This) end)(erlang:get({This, repaintBehavior}));
                false ->
                (erlang:get({This, '$class'})):addNewMapping(This, GameKey, Input)
            end;
            false ->
            case (fun(Target_N69691) -> (erlang:get({Target_N69691, '$class'})):isDelete(Target_N69691, Input) end)(erlang:get({This, inputMapping})) of
            true ->
            (erlang:get({This, '$class'})):deleteCurrentMapping(This);
            false ->
            (erlang:get({This, '$class'})):setSelectedAction(This, GameKey)
        end
        end.

% throws Exception
addNewMapping(This, GameKey, Input) ->
        METHOD_NAME = "addNewMapping",
        (fun(Target_N70317) -> (erlang:get({Target_N70317, '$class'})):putF(Target_N70317, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
        IsInputAlreadyMapped = (fun(Target_N70385) -> (erlang:get({Target_N70385, '$class'})):isMapped(Target_N70385, Input) end)((fun(Target_N70392) -> (erlang:get({Target_N70392, '$class'})):getInputMapping(Target_N70392) end)(erlang:get({This, inputMapping}))),
        case ((not IsInputAlreadyMapped) andalso (not (fun(Target_N70459) -> (erlang:get({Target_N70459, '$class'})):isSystemInput(Target_N70459, Input) end)(erlang:get({This, inputMapping})))) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Add Key Mapping : GameKey: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70663) -> (erlang:get({Target_N70663, '$class'})):toString(Target_N70663, erlang:get({This, selectedGameKey})) end)(erlang:get({This, stringUtil}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Input: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70746) -> (erlang:get({Target_N70746, '$class'})):toString(Target_N70746, erlang:get({This, selectedInput})) end)(erlang:get({This, stringUtil}))),
            (fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):putF(Target_N70785, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            (fun(Target_N70838) -> (erlang:get({Target_N70838, '$class'})):add(Target_N70838, erlang:get({This, selectedGameKey}), Input) end)((fun(Target_N70845) -> (erlang:get({Target_N70845, '$class'})):getInputMapping(Target_N70845) end)(erlang:get({This, inputMapping}))),
            erlang:put({This, selectedInput}, Input),
            (erlang:get({This, '$class'})):update(This);
            false ->
            (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):putF(Target_N70499, "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setSelectedAction(This, GameKey)
        end.

% throws Exception
deleteCurrentMapping(This) ->
        METHOD_NAME = "deleteCurrentMapping",
        List = (fun(Target_N71070) -> (erlang:get({Target_N71070, '$class'})):getMappedInput(Target_N71070, erlang:get({This, selectedGameKey})) end)((fun(Target_N71077) -> (erlang:get({Target_N71077, '$class'})):getInputMapping(Target_N71077) end)(erlang:get({This, inputMapping}))),
        case ((erlang:get({List, '$class'})):size(List) > 1) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Start GameKey: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Remove Key Mapping: GameKey: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71328) -> (erlang:get({Target_N71328, '$class'})):toString(Target_N71328, erlang:get({This, selectedGameKey})) end)(erlang:get({This, stringUtil}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Input: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71411) -> (erlang:get({Target_N71411, '$class'})):toString(Target_N71411, erlang:get({This, selectedInput})) end)(erlang:get({This, stringUtil}))),
            (fun(Target_N71450) -> (erlang:get({Target_N71450, '$class'})):putF(Target_N71450, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            (fun(Target_N71503) -> (erlang:get({Target_N71503, '$class'})):remove(Target_N71503, erlang:get({This, selectedGameKey}), erlang:get({This, selectedInput})) end)((fun(Target_N71510) -> (erlang:get({Target_N71510, '$class'})):getInputMapping(Target_N71510) end)(erlang:get({This, inputMapping}))),
            erlang:put({This, selectedInput}, erlang:get({This, 'NONE'})),
            (erlang:get({This, '$class'})):update(This);
            false ->
            (fun(Target_N71163) -> (erlang:get({Target_N71163, '$class'})):putF(Target_N71163, "Can't Remove Last Key Mapping", This, METHOD_NAME) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
setDefault(This) ->
        (fun(Target_N71644) -> (erlang:get({Target_N71644, '$class'})):setDefault(Target_N71644, erlang:get({This, abeClientInformation})) end)(erlang:get({This, inputMapping})),
        (fun(Target_N71681) -> (erlang:get({Target_N71681, '$class'})):update(Target_N71681, erlang:get({This, 'NONE'}), erlang:get({This, 'NONE'})) end)(erlang:get({This, helpPaintable})),
        (fun(Target_N71733) -> (erlang:get({Target_N71733, '$class'})):onChangeRepaint(Target_N71733, This) end)(erlang:get({This, repaintBehavior})).

% throws Exception
update(This) ->
        (fun(Target_N71798) -> (erlang:get({Target_N71798, '$class'})):update(Target_N71798, erlang:get({This, abeClientInformation})) end)(erlang:get({This, inputMapping})),
        (fun(Target_N71835) -> (erlang:get({Target_N71835, '$class'})):update(Target_N71835, erlang:get({This, selectedGameKey}), erlang:get({This, selectedInput})) end)(erlang:get({This, helpPaintable})),
        (fun(Target_N71887) -> (erlang:get({Target_N71887, '$class'})):onChangeRepaint(Target_N71887, This) end)(erlang:get({This, repaintBehavior})).

paint(This, Graphics) ->
        (fun(Target_N71963) -> (erlang:get({Target_N71963, '$class'})):paint(Target_N71963, Graphics) end)(erlang:get({This, colorFillPaintable})),
        (fun(Target_N71997) -> (erlang:get({Target_N71997, '$class'})):paint(Target_N71997, Graphics) end)(erlang:get({This, helpPaintable})),
        (fun(Target_N72031) -> (erlang:get({Target_N72031, '$class'})):paint(Target_N72031, Graphics) end)(erlang:get({This, paintable})),
        'GameCommandCanvas':paint(This, Graphics).

