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
            'PreLogUtil':put((fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):toString(Target_N66618) end)((fun(Target_N66625) -> (erlang:get({Target_N66625, '$class'})):appendint(Target_N66625, DeviceId) end)((fun(Target_N66632) -> (erlang:get({Target_N66632, '$class'})):append(Target_N66632, erlang:get({erlang:get({This, inputFactory}), 'DEVICE_ID_LABEL'})) end)((fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):append(Target_N66639, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N66646) -> (erlang:get({Target_N66646, '$class'})):appendint(Target_N66646, KeyCode) end)((fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):append(Target_N66653, erlang:get({erlang:get({This, inputFactory}), 'KEY_CODE_LABEL'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_PRESSED'})),
            Input = (fun(Target_N66814) -> (erlang:get({Target_N66814, '$class'})):getInstanceById(Target_N66814, KeyCode) end)(erlang:get({This, inputFactory})),
            GameKeyEvent = (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):getInstanceForInput(Target_N66878, erlang:get({This, allBinaryGameCanvas}), Input) end)(erlang:get({This, gameKeyEventFactory})),
            (fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):fireEventForGameKeyEvent(Target_N66938, GameKeyEvent) end)(erlang:get({This, downKeyEventHandler}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):put(Target_N66984, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyPressedByDevice(This, Argument1, Argument2) ->
    'InputProcessor':keyPressedByDevice(This, Argument1, Argument2).

keyReleasedByDevice(This, Canvas, KeyCode, DeviceId) when is_integer(KeyCode), is_integer(DeviceId) ->
        try
            Input = (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getInstanceById(Target_N67183, KeyCode) end)(erlang:get({This, inputFactory})),
            case (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):isEnter(Target_N67236, Input) end)(erlang:get({This, platformKeyFactory})) of
                true ->
                'PreLogUtil':put((fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):toString(Target_N67291) end)((fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):appendint(Target_N67298, DeviceId) end)((fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):append(Target_N67305, erlang:get({erlang:get({This, inputFactory}), 'DEVICE_ID_LABEL'})) end)((fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):append(Target_N67312, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):appendint(Target_N67319, KeyCode) end)((fun(Target_N67326) -> (erlang:get({Target_N67326, '$class'})):append(Target_N67326, erlang:get({erlang:get({This, inputFactory}), 'KEY_CODE_LABEL'})) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, gameInputStrings}), 'KEY_RELEASED'})),
                GameKey = erlang:get({'GameKeyFactory':getInstance(), 'KEY_NUM0'}),
                GameKeyEventSourceInterface = Canvas,
                GameKeyEvent = (fun(Target_N67603) -> (erlang:get({Target_N67603, '$class'})):getInstanceForInput(Target_N67603, GameKeyEventSourceInterface, GameKey) end)(erlang:get({This, gameKeyEventFactory})),
                (fun(Target_N67660) -> (erlang:get({Target_N67660, '$class'})):fireEvent(Target_N67660, GameKeyEvent) end)(erlang:get({This, upGameKeyEventHandler})),
                (fun(Target_N67694) -> (erlang:get({Target_N67694, '$class'})):fireEvent(Target_N67694, GameKeyEvent) end)((fun(Target_N67701) -> (erlang:get({Target_N67701, '$class'})):getInstanceForDevice(Target_N67701, DeviceId) end)(erlang:get({This, upGameKeyEventHandler})));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67762) -> (erlang:get({Target_N67762, '$class'})):put(Target_N67762, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'ADD_KEY_EVENT'}), E) end)(erlang:get({This, logUtil}))
        end;
keyReleasedByDevice(This, Argument1, Argument2, Argument3) ->
    'InputProcessor':keyReleasedByDevice(This, Argument1, Argument2, Argument3).

