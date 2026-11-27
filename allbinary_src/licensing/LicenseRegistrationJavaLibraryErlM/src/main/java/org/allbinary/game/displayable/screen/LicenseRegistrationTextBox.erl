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
% package org.allbinary.game.displayable.screen
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.TextField
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.item.CustomTextBox
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.SimpleTextPaintable
% import org.allbinary.input.event.VirtualKeyboardEventHandler

-module('LicenseRegistrationTextBox').
-allbinary_package('org.allbinary.game.displayable.screen').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTextBox']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTextBox', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DISPLAY_COMMAND'}, 'Command':new("Register", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    erlang:put({?MODULE, 'SUBMIT_COMMAND'}, 'Command':new("Submit", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 3)),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, pleaseWaitPaintable}, 'SimpleTextPaintable':new(erlang:get({erlang:get({This, commonStrings}), 'PLEASE_WAIT'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
    erlang:put({This, paintable}, 'NullPaintable':getInstance()),
    ok.


new(CmdListener, BackgrounBasicColor, ForegroundBasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CmdListener, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CmdListener, BackgrounBasicColor, ForegroundBasicColor) ->
        'CustomTextBox':'$init'(This, CmdListener, "Enter Registration Code:", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 60, erlang:get(allbinary_java:static_key('TextField', 'ANY')), 'MidpFont':getDefaultFont(), BackgrounBasicColor, ForegroundBasicColor),
        init_fields(This).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'TOGGLE_KEYBOARD'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('LicenseRegistrationTextBox', 'SUBMIT_COMMAND'))),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

open(This) ->
        try
            VirtualKeyboardEventHandler = 'VirtualKeyboardEventHandler':getInstance(),
            (erlang:get({VirtualKeyboardEventHandler, '$class'})):fireEvent(VirtualKeyboardEventHandler, erlang:get({VirtualKeyboardEventHandler, 'SHOW_EVENT'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):put(Target_N66944, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "open", E) end)(erlang:get({This, logUtil}))
        end,
        'CustomTextBox':open(This),
        erlang:put({This, paintable}, 'NullPaintable':getInstance()),
        (erlang:get({This, '$class'})):repaint(This).

% throws Exception
close(This) ->
        try
            VirtualKeyboardEventHandler = 'VirtualKeyboardEventHandler':getInstance(),
            (erlang:get({VirtualKeyboardEventHandler, '$class'})):fireEvent(VirtualKeyboardEventHandler, erlang:get({VirtualKeyboardEventHandler, 'HIDE_EVENT'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):put(Target_N67216, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "open", E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, paintable}, erlang:get({This, pleaseWaitPaintable})),
        (erlang:get({This, '$class'})):repaint(This),
        'CustomTextBox':close(This).

paint(This, Graphics) ->
        'CustomTextBox':paint(This, Graphics),
        (fun(Target_N67418) -> (erlang:get({Target_N67418, '$class'})):paint(Target_N67418, Graphics) end)(erlang:get({This, paintable})).

submit(This) ->
        CommandListener = (erlang:get({This, '$class'})):getCustomCommandListener(This),
        (erlang:get({CommandListener, '$class'})):commandAction(CommandListener, erlang:get(allbinary_java:static_key('LicenseRegistrationTextBox', 'SUBMIT_COMMAND')), This).

