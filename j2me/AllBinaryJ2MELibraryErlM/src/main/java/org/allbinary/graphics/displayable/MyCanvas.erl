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
% import javax.microedition.lcdui.MidpCanvas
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
-allbinary_super(['MidpCanvas']).
-allbinary_implements(['DisplayableInterface', 'MyCommandInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MidpCanvas', Function, Arguments).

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
    'MidpCanvas':'$init'(This),
    init_fields(This),
        (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):putF(Target_N66480, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):update(Target_N66547, This, erlang:get({erlang:get({This, canvasStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, displayInfo})),
        erlang:put({This, name}, Name),
        erlang:put({This, childNameList}, ChildNameList),
        erlang:put({This, commandStack}, (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):createStack(Target_N66670) end)('StdUtil':getInstance())).

getWidth(This) ->
        'MidpCanvas':getWidth(This).

getHeight(This) ->
        'MidpCanvas':getHeight(This).

setFullScreenMode(This, Mode) when is_boolean(Mode) ->
        'MidpCanvas':setFullScreenMode(This, Mode),
        (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):update(Target_N66918, This, erlang:get({erlang:get({This, canvasStrings}), 'SET_FULL_SCREEN_MODE'})) end)(erlang:get({This, displayInfo}));
setFullScreenMode(This, Argument1) ->
    'MidpCanvas':setFullScreenMode(This, Argument1).

sizeChanged(This, W, H) when is_integer(W), is_integer(H) ->
        (fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):update(Target_N67022, This, erlang:get({erlang:get({This, canvasStrings}), 'SIZE_CHANGED'})) end)(erlang:get({This, displayInfo}));
sizeChanged(This, Argument1, Argument2) ->
    'MidpCanvas':sizeChanged(This, Argument1, Argument2).

getCommandStack(This) ->
        erlang:get({This, commandStack}).

isCommand(This, Command) ->
        (fun(Target_N67191) -> (erlang:get({Target_N67191, '$class'})):contains(Target_N67191, Command) end)(erlang:get({This, commandStack})).

addCommand(This, Command) ->
        case (not (fun(Target_N67279) -> (erlang:get({Target_N67279, '$class'})):contains(Target_N67279, Command) end)(erlang:get({This, commandStack}))) of
            true ->
            (fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):push(Target_N67318, Command) end)(erlang:get({This, commandStack})),
            'MidpCanvas':addCommand(This, Command);
            false -> ok
        end.

removeCommand(This, Command) ->
        (fun(Target_N67441) -> (erlang:get({Target_N67441, '$class'})):removeElement(Target_N67441, Command) end)(erlang:get({This, commandStack})),
        'MidpCanvas':removeCommand(This, Command).

removeAllCommands(This) ->
        Size = (fun(Target_N67573) -> (erlang:get({Target_N67573, '$class'})):size(Target_N67573) end)(erlang:get({This, commandStack})),
        lists:foreach(fun(Index) ->
            'MidpCanvas':removeCommand(This, (fun(Target_N67630) -> (erlang:get({Target_N67630, '$class'})):pop(Target_N67630) end)(erlang:get({This, commandStack})))
        end, lists:seq(0, Size - 1)).

setCommandListener(This, L) ->
        'MidpCanvas':setCommandListener(This, L),
        erlang:put({This, commandListener}, L).

getCustomCommandListener(This) ->
        erlang:get({This, commandListener}).

isPaused(This) ->
        erlang:get({This, paused}).

removePauseCommand(This) ->
        (erlang:get({This, '$class'})):removeCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'PAUSE_COMMAND'})).

pause(This) ->
        (fun(Target_N68037) -> (erlang:get({Target_N68037, '$class'})):putF(Target_N68037, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removePauseCommand(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'RESUME_COMMAND'})),
        (erlang:get({This, '$class'})):setPaused(This, true).

unPause(This) ->
        (fun(Target_N68212) -> (erlang:get({Target_N68212, '$class'})):putF(Target_N68212, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, canvasStrings}), 'UN_PAUSE'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removeCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'RESUME_COMMAND'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'MyCommandsFactory':getInstance(), 'PAUSE_COMMAND'})),
        (erlang:get({This, '$class'})):setPaused(This, false).

% throws Exception
process(This) ->
        (fun(Target_N68414) -> (erlang:get({Target_N68414, '$class'})):process(Target_N68414) end)(erlang:get({This, displayInfo})).

paint(This, Graphics) ->
        ok.

draw(This, Graphics) ->
        ok.

hasChild(This, Displayable) ->
        (fun(Target_N68570) -> (erlang:get({Target_N68570, '$class'})):contains(Target_N68570, erlang:get({Displayable, name})) end)(erlang:get({This, childNameList})).

destroy(This) ->
        (fun(Target_N68658) -> (erlang:get({Target_N68658, '$class'})):putF(Target_N68658, "Destroyed MyCanvas", This, "destroy") end)(erlang:get({This, logUtil})).

setPaused(This, IsPaused) when is_boolean(IsPaused) ->
        erlang:put({This, paused}, IsPaused);
setPaused(This, Argument1) ->
    'MidpCanvas':setPaused(This, Argument1).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyPressedByDevice(This, Argument1, Argument2) ->
    'MidpCanvas':keyPressedByDevice(This, Argument1, Argument2).

keyRepeatedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyRepeatedByDevice(This, Argument1, Argument2) ->
    'MidpCanvas':keyRepeatedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        ok;
keyReleasedByDevice(This, Argument1, Argument2) ->
    'MidpCanvas':keyReleasedByDevice(This, Argument1, Argument2).

pointerDragged(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N68989) -> (erlang:get({Target_N68989, '$class'})):pointerDragged(Target_N68989, X, Y) end)(erlang:get({This, touchME}));
pointerDragged(This, Argument1, Argument2) ->
    'MidpCanvas':pointerDragged(This, Argument1, Argument2).

pointerPressed(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69100) -> (erlang:get({Target_N69100, '$class'})):pointerPressed(Target_N69100, X, Y) end)(erlang:get({This, touchME}));
pointerPressed(This, Argument1, Argument2) ->
    'MidpCanvas':pointerPressed(This, Argument1, Argument2).

pointerReleased(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N69211) -> (erlang:get({Target_N69211, '$class'})):pointerReleased(Target_N69211, X, Y) end)(erlang:get({This, touchME}));
pointerReleased(This, Argument1, Argument2) ->
    'MidpCanvas':pointerReleased(This, Argument1, Argument2).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        ok;
nextSong(This, Argument1, Argument2, Argument3) ->
    'MidpCanvas':nextSong(This, Argument1, Argument2, Argument3).

