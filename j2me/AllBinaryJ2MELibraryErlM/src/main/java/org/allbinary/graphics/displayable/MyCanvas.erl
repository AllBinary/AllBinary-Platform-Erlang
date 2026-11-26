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
% package org.allbinary.graphics.displayable
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.graphics.displayable.command.MyCommandInterface
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.input.TouchJ2ME
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABStack

-module('MyCanvas').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DisplayableInterface
% implements MyCommandInterface
-allbinary_super(['Canvas']).
-allbinary_implements(['DisplayableInterface', 'MyCommandInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Canvas', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, displayInfo}, 'DisplayInfoSingleton':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, childNameList, undefined),
    allbinary_java:init_field(This, commandStack, undefined),
    erlang:put({This, commandListener}, erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER'))),
    allbinary_java:init_field(This, paused, false),
    erlang:put({This, touchME}, 'TouchJ2ME':new()),
    ok.


new(Name, ChildNameList) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, ChildNameList),
    This.

'$init'(This, Name, ChildNameList) when (is_list(Name) orelse Name =:= undefined) ->
    'Canvas':'$init'(This),
    init_fields(This),
        (fun(Target_N66478) -> (erlang:get({Target_N66478, '$class'})):putF(Target_N66478, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66545) -> (erlang:get({Target_N66545, '$class'})):update(Target_N66545, This, erlang:get({erlang:get({This, canvasStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, displayInfo})),
        erlang:put({This, name}, Name),
        erlang:put({This, childNameList}, ChildNameList),
        erlang:put({This, commandStack}, (fun(Target_N66668) -> (erlang:get({Target_N66668, '$class'})):createStack(Target_N66668) end)('StdUtil':getInstance())).

getWidth(This) ->
        'Canvas':getWidth(This).

getHeight(This) ->
        'Canvas':getHeight(This).

setFullScreenMode(This, Mode) when is_boolean(Mode) ->
        'Canvas':setFullScreenMode(This, Mode),
        (fun(Target_N66916) -> (erlang:get({Target_N66916, '$class'})):update(Target_N66916, This, erlang:get({erlang:get({This, canvasStrings}), 'SET_FULL_SCREEN_MODE'})) end)(erlang:get({This, displayInfo}));
setFullScreenMode(This, Argument1) ->
    'Canvas':setFullScreenMode(This, Argument1).

sizeChanged(This, W, H) when is_integer(W), is_integer(H) ->
        (fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):update(Target_N67020, This, erlang:get({erlang:get({This, canvasStrings}), 'SIZE_CHANGED'})) end)(erlang:get({This, displayInfo}));
sizeChanged(This, Argument1, Argument2) ->
    'Canvas':sizeChanged(This, Argument1, Argument2).

getCommandStack(This) ->
        erlang:get({This, commandStack}).

isCommand(This, Command) ->
        (fun(Target_N67189) -> (erlang:get({Target_N67189, '$class'})):contains(Target_N67189, Command) end)(erlang:get({This, commandStack})).

addCommand(This, Command) ->
        case (not (fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):contains(Target_N67277, Command) end)(erlang:get({This, commandStack}))) of
            true ->
            (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):push(Target_N67316, Command) end)(erlang:get({This, commandStack})),
            'Canvas':addCommand(This, Command);
            false -> ok
        end.

removeCommand(This, Command) ->
        (fun(Target_N67439) -> (erlang:get({Target_N67439, '$class'})):removeElement(Target_N67439, Command) end)(erlang:get({This, commandStack})),
        'Canvas':removeCommand(This, Command).

removeAllCommands(This) ->
        Size = (fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):size(Target_N67571) end)(erlang:get({This, commandStack})),
        lists:foreach(fun(Index) ->
            'Canvas':removeCommand(This, (fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):pop(Target_N67628) end)(erlang:get({This, commandStack})))
        end, lists:seq(0, Size - 1)).

setCommandListener(This, L) ->
        'Canvas':setCommandListener(This, L),
        erlang:put({This, commandListener}, L).

getCustomCommandListener(This) ->
        erlang:get({This, commandListener}).

isPaused(This) ->
        erlang:get({This, paused}).

removePauseCommand(This) ->
        (erlang:get({This, '$class'})):removeCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'PAUSE_COMMAND'})).

pause(This) ->
        (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):putF(Target_N68035, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removePauseCommand(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'RESUME_COMMAND'})),
        (erlang:get({This, '$class'})):setPaused(This, true).

unPause(This) ->
        (fun(Target_N68210) -> (erlang:get({Target_N68210, '$class'})):putF(Target_N68210, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, canvasStrings}), 'UN_PAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removeCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'RESUME_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'PAUSE_COMMAND'})),
        (erlang:get({This, '$class'})):setPaused(This, false).

% throws Exception
process(This) ->
        (fun(Target_N68412) -> (erlang:get({Target_N68412, '$class'})):process(Target_N68412) end)(erlang:get({This, displayInfo})).

paint(This, Graphics) ->
        ok.

draw(This, Graphics) ->
        ok.

hasChild(This, Displayable) ->
        (fun(Target_N68568) -> (erlang:get({Target_N68568, '$class'})):contains(Target_N68568, erlang:get({Displayable, name})) end)(erlang:get({This, childNameList})).

destroy(This) ->
        (fun(Target_N68656) -> (erlang:get({Target_N68656, '$class'})):putF(Target_N68656, "Destroyed MyCanvas", This, "destroy") end)(erlang:get({This, logUtil})).

setPaused(This, IsPaused) when is_boolean(IsPaused) ->
        erlang:put({This, paused}, IsPaused);
setPaused(This, Argument1) ->
    'Canvas':setPaused(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyPressedByDevice(This, Argument1, Argument2) ->
    'Canvas':keyPressedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'Canvas':keyRepeatedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyReleasedByDevice(This, Argument1, Argument2) ->
    'Canvas':keyReleasedByDevice(This, Argument1, Argument2).

pointerDragged(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N68987) -> (erlang:get({Target_N68987, '$class'})):pointerDragged(Target_N68987, X, Y) end)(erlang:get({This, touchME}));
pointerDragged(This, Argument1, Argument2) ->
    'Canvas':pointerDragged(This, Argument1, Argument2).

pointerPressed(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69098) -> (erlang:get({Target_N69098, '$class'})):pointerPressed(Target_N69098, X, Y) end)(erlang:get({This, touchME}));
pointerPressed(This, Argument1, Argument2) ->
    'Canvas':pointerPressed(This, Argument1, Argument2).

pointerReleased(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69209) -> (erlang:get({Target_N69209, '$class'})):pointerReleased(Target_N69209, X, Y) end)(erlang:get({This, touchME}));
pointerReleased(This, Argument1, Argument2) ->
    'Canvas':pointerReleased(This, Argument1, Argument2).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        ok;
nextSong(This, Argument1, Argument2, Argument3) ->
    'Canvas':nextSong(This, Argument1, Argument2, Argument3).

