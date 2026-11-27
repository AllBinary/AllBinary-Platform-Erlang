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
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.InputProcessor
% import org.allbinary.game.input.PlatformKeyFactory
% import org.allbinary.game.input.event.DownKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.input.event.UpGameKeyEventHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('FormInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, gameKeyEventFactory}, 'GameKeyEventFactory':getInstance()),
    erlang:put({This, downKeyEventHandler}, 'DownKeyEventHandler':getInstance()),
    erlang:put({This, upGameKeyEventHandler}, 'UpGameKeyEventHandler':getInstance()),
    erlang:put({This, inputFactory}, 'InputFactory':getInstance()),
    erlang:put({This, platformKeyFactory}, 'PlatformKeyFactory':getInstance()),
    allbinary_java:init_field(This, allBinaryGameCanvas, undefined),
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
        erlang:put({This, allBinaryGameCanvas}, AllBinaryGameCanvas).

keyPressedByDevice(This, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            'PreLogUtil':put((fun(Target_N66619) -> (erlang:get({Target_N66619, '$class'})):toString(Target_N66619) end)((fun(Target_N66626) -> (erlang:get({Target_N66626, '$class'})):appendint(Target_N66626, DeviceId) end)((fun(Target_N66633) -> (erlang:get({Target_N66633, '$class'})):append(Target_N66633, erlang:get({erlang:get({This, inputFactory}), 'DEVICE_ID_LABEL'})) end)((fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):append(Target_N66640, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):appendint(Target_N66647, KeyCode) end)((fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):append(Target_N66654, erlang:get({erlang:get({This, inputFactory}), 'KEY_CODE_LABEL'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'})),
            Input = (fun(Target_N66815) -> (erlang:get({Target_N66815, '$class'})):getInstanceById(Target_N66815, KeyCode) end)(erlang:get({This, inputFactory})),
            GameKeyEvent = (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):getInstanceForInput(Target_N66879, erlang:get({This, allBinaryGameCanvas}), Input) end)(erlang:get({This, gameKeyEventFactory})),
            (fun(Target_N66939) -> (erlang:get({Target_N66939, '$class'})):fireEventForGameKeyEvent(Target_N66939, GameKeyEvent) end)(erlang:get({This, downKeyEventHandler}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):put(Target_N66985, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyPressedByDevice(This, Argument1, Argument2) ->
    'InputProcessor':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, Canvas, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            Input = (fun(Target_N67184) -> (erlang:get({Target_N67184, '$class'})):getInstanceById(Target_N67184, KeyCode) end)(erlang:get({This, inputFactory})),
            case (fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):isEnter(Target_N67237, Input) end)(erlang:get({This, platformKeyFactory})) of
                true ->
                'PreLogUtil':put((fun(Target_N67292) -> (erlang:get({Target_N67292, '$class'})):toString(Target_N67292) end)((fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):appendint(Target_N67299, DeviceId) end)((fun(Target_N67306) -> (erlang:get({Target_N67306, '$class'})):append(Target_N67306, erlang:get({erlang:get({This, inputFactory}), 'DEVICE_ID_LABEL'})) end)((fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):append(Target_N67313, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):appendint(Target_N67320, KeyCode) end)((fun(Target_N67327) -> (erlang:get({Target_N67327, '$class'})):append(Target_N67327, erlang:get({erlang:get({This, inputFactory}), 'KEY_CODE_LABEL'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_RELEASED'})),
                GameKey = erlang:get({'GameKeyFactory':getInstance(), 'KEY_NUM0'}),
                GameKeyEventSourceInterface = Canvas,
                GameKeyEvent = (fun(Target_N67604) -> (erlang:get({Target_N67604, '$class'})):getInstanceForInput(Target_N67604, GameKeyEventSourceInterface, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):fireEvent(Target_N67661, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N67695) -> (erlang:get({Target_N67695, '$class'})):fireEvent(Target_N67695, GameKeyEvent) end)((fun(Target_N67702) -> (erlang:get({Target_N67702, '$class'})):getInstanceForDevice(Target_N67702, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67763) -> (erlang:get({Target_N67763, '$class'})):put(Target_N67763, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyReleasedByDevice(This, Argument1, Argument2, Argument3) ->
    'InputProcessor':keyReleasedByDevice(This, Argument1, Argument2, Argument3).

