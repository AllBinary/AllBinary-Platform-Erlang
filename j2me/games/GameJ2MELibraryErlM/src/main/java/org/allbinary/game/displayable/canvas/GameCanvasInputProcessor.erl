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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({This, inputToGameKeyMapping}, (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):getInputMapping(Target_N66383) end)((fun(Target_N66390) -> (erlang:get({Target_N66390, '$class'})):getPersistentInputMappingInstance(Target_N66390) end)('PlatformInputMappingFactory':getInstance()))),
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
        (fun(Target_N66469) -> (erlang:get({Target_N66469, '$class'})):init(Target_N66469, erlang:get({This, allBinaryGameCanvas})) end)(erlang:get({This, inputToGameKeyMapping})).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            GameKey = (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):getInstanceForCanvas(Target_N66686, erlang:get({This, allBinaryGameCanvas}), KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEvent = (fun(Target_N66921) -> (erlang:get({Target_N66921, '$class'})):getInstanceForInput(Target_N66921, erlang:get({This, allBinaryGameCanvas}), GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N66981) -> (erlang:get({Target_N66981, '$class'})):fireEvent(Target_N66981, GameKeyEvent) end)(erlang:get({This, downGameKeyEventHandler})),
                (fun(Target_N67019) -> (erlang:get({Target_N67019, '$class'})):fireEvent(Target_N67019, GameKeyEvent) end)((fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):getInstanceForDevice(Target_N67026, DeviceId) end)(erlang:get({This, downGameKeyEventHandler})));
                false ->
                (fun(Target_N66782) -> (erlang:get({Target_N66782, '$class'})):putF(Target_N66782, (fun(Target_N66802) -> (erlang:get({Target_N66802, '$class'})):toString(Target_N66802) end)((fun(Target_N66809) -> (erlang:get({Target_N66809, '$class'})):appendint(Target_N66809, KeyCode) end)((fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):append(Target_N66816, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end,
            KeyCodeAsInteger = (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):getAtNoThrow(Target_N67090, KeyCode) end)(erlang:get({This, smallIntegerSingletonFactory})),
            (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):fireEventI(Target_N67139, KeyCodeAsInteger) end)(erlang:get({This, downKeyEventHandler})),
            (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):fireEventI(Target_N67173, KeyCodeAsInteger) end)((fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):getInstanceForDevice(Target_N67180, DeviceId) end)(erlang:get({This, downKeyEventHandler})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67238) -> (erlang:get({Target_N67238, '$class'})):put(Target_N67238, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyPressedByDevice(This, Argument1, Argument2) ->
    'InputProcessor':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, Canvas, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        (erlang:get({This, '$class'})):removeGameKeyEvent(This, Canvas, KeyCode, DeviceId, false);
keyReleasedByDevice(This, Argument1, Argument2, Argument3) ->
    'InputProcessor':keyReleasedByDevice(This, Argument1, Argument2, Argument3).

removeGameKeyEvent(This, Canvas, KeyCode, DeviceId, Repeated) when is_integer(KeyCode), is_integer(DeviceId), is_boolean(Repeated) ->
        try
            GameKey = (fun(Target_N67576) -> (erlang:get({Target_N67576, '$class'})):getInstanceForCanvas(Target_N67576, Canvas, KeyCode) end)(erlang:get({This, inputToGameKeyMapping})),
            case (GameKey =/= erlang:get({This, 'NONE'})) of
                true ->
                GameKeyEventSourceInterface = Canvas,
                GameKeyEvent = (fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):getInstanceForInput(Target_N67866, GameKeyEventSourceInterface, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N67923) -> (erlang:get({Target_N67923, '$class'})):fireEvent(Target_N67923, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N67961) -> (erlang:get({Target_N67961, '$class'})):fireEvent(Target_N67961, GameKeyEvent) end)((fun(Target_N67968) -> (erlang:get({Target_N67968, '$class'})):getInstanceForDevice(Target_N67968, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false ->
                (fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):putF(Target_N67669, (fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):toString(Target_N67689) end)((fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):appendint(Target_N67696, KeyCode) end)((fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):append(Target_N67703, erlang:get({erlang:get({This, gameInputStrings}), 'NO_KEY'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'})) end)(erlang:get({This, logUtil}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68029) -> (erlang:get({Target_N68029, '$class'})):put(Target_N68029, "Key Event Error", This, erlang:get({erlang:get({This, gameInputStrings}), 'REMOVE_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
removeGameKeyEvent(This, Argument1, Argument2, Argument3, Argument4) ->
    'InputProcessor':removeGameKeyEvent(This, Argument1, Argument2, Argument3, Argument4).

