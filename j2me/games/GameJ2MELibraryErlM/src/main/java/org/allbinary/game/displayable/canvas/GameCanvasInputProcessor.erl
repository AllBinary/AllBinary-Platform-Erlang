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
% import javax.microedition.lcdui.Canvas
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.InputProcessor
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.event.DownGameKeyEventHandler
% import org.allbinary.game.input.event.DownKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.game.input.mapping.InputToGameKeyMapping
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker

-module('GameCanvasInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, allBinaryGameCanvas, undefined),
    erlang:put({This, downGameKeyEventHandler}, 'DownGameKeyEventHandler':getInstance()),
    erlang:put({This, upGameKeyEventHandler}, 'UpGameKeyEventHandler':getInstance()),
    erlang:put({This, downKeyEventHandler}, 'DownKeyEventHandler':getInstance()),
    erlang:put({This, smallIntegerSingletonFactory}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N66382) -> (erlang:get({Target_N66382, '$class'})):getInputMapping(Target_N66382) end)((fun(Target_N66389) -> (erlang:get({Target_N66389, '$class'})):getPersistentInputMappingInstance(Target_N66389) end)('PlatformInputMappingFactory':getInstance()))),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    ok.


new(AllBinaryGameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AllBinaryGameCanvas),
    This.

'$init'(This, AllBinaryGameCanvas) ->
    'InputProcessor':'$init'(This),
    init_fields(This),
        erlang:put({This, allBinaryGameCanvas}, AllBinaryGameCanvas),
        (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):init(Target_N66468, erlang:get({This, allBinaryGameCanvas})) end)(erlang:get({This, inputToGameKeyMapping})).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            GameKey = (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):getInstanceForCanvas(Target_N66685, erlang:get({This, allBinaryGameCanvas}), KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):getInstanceForInput(Target_N66920, erlang:get({This, allBinaryGameCanvas}), GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N66980) -> (erlang:get({Target_N66980, '$class'})):fireEvent(Target_N66980, GameKeyEvent) end)(erlang:get({This, downGameKeyEventHandler})),
                (fun(Target_N67018) -> (erlang:get({Target_N67018, '$class'})):fireEvent(Target_N67018, GameKeyEvent) end)((fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):getInstanceForDevice(Target_N67025, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                false ->
                (fun(Target_N66781) -> (erlang:get({Target_N66781, '$class'})):putF(Target_N66781, (fun(Target_N66801) -> (erlang:get({Target_N66801, '$class'})):toString(Target_N66801) end)((fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):appendint(Target_N66808, KeyCode) end)((fun(Target_N66815) -> (erlang:get({Target_N66815, '$class'})):append(Target_N66815, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end,
            KeyCodeAsInteger = (fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):getAtNoThrow(Target_N67089, KeyCode) end)(erlang:get({This, smallIntegerSingletonFactory})),
            (fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):fireEventI(Target_N67138, KeyCodeAsInteger) end)(erlang:get({This, downKeyEventHandler})),
            (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):fireEventI(Target_N67172, KeyCodeAsInteger) end)((fun(Target_N67179) -> (erlang:get({Target_N67179, '$class'})):getInstanceForDevice(Target_N67179, DeviceId) end)(erlang:get({This, downKeyEventHandler})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):put(Target_N67237, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyPressedByDevice(This, Argument1, Argument2) ->
    'InputProcessor':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, Canvas, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):removeGameKeyEvent(This, Canvas, KeyCode, DeviceId, false);
keyReleasedByDevice(This, Argument1, Argument2, Argument3) ->
    'InputProcessor':keyReleasedByDevice(This, Argument1, Argument2, Argument3).

removeGameKeyEvent(This, Canvas, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):getInstanceForCanvas(Target_N67574, Canvas, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEventSourceInterface = Canvas,
                GameKeyEvent = (fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):getInstanceForInput(Target_N67864, GameKeyEventSourceInterface, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N67921) -> (erlang:get({Target_N67921, '$class'})):fireEvent(Target_N67921, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N67959) -> (erlang:get({Target_N67959, '$class'})):fireEvent(Target_N67959, GameKeyEvent) end)((fun(Target_N67966) -> (erlang:get({Target_N67966, '$class'})):getInstanceForDevice(Target_N67966, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false ->
                (fun(Target_N67667) -> (erlang:get({Target_N67667, '$class'})):putF(Target_N67667, (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):toString(Target_N67687) end)((fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):appendint(Target_N67694, KeyCode) end)((fun(Target_N67701) -> (erlang:get({Target_N67701, '$class'})):append(Target_N67701, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68027) -> (erlang:get({Target_N68027, '$class'})):put(Target_N68027, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'InputProcessor':removeGameKeyEvent(This, Argument1, Argument2, Argument3, Argument4).

