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
% package org.allbinary.game.score.displayable
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.TextField
% import org.allbinary.PostGameCommandFactory
% import org.allbinary.game.GameInfo
% import org.allbinary.game.score.HighScore
% import org.allbinary.game.score.HighScoresHelperBaseInterface
% import org.allbinary.game.score.HighScoresFactoryInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.item.CustomTextBox
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.graphics.paint.SimpleTextPaintable
% import org.allbinary.input.event.VirtualKeyboardEventHandler
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory

-module('HighScoreTextBox').
-allbinary_package('org.allbinary.game.score.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CustomTextBox']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CustomTextBox', Function, Arguments).

init_fields(This) ->
    erlang:put({This, virtualKeyboardEventHandler}, 'VirtualKeyboardEventHandler':getInstance()),
    allbinary_java:init_field(This, highScoreUtil, undefined),
    erlang:put({This, pleaseWait}, 'SimpleTextPaintable':new(erlang:get({erlang:get({This, commonStrings}), 'PLEASE_WAIT'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'}))),
    erlang:put({This, paintable}, 'NullPaintable':getInstance()),
    erlang:put({This, submitted}, false),
    ok.


new(HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Name) orelse Name =:= undefined) ->
        'CustomTextBox':'$init'(This, CmdListener, "New High Score Enter Name:", Name, 12, erlang:get(allbinary_java:static_key('TextField', 'ANY')), 'MidpFont':getDefaultFont(), BackgrounBasicColor, ForegroundBasicColor),
        init_fields(This),
        erlang:put({This, highScoreUtil}, 'HighScoreUtil':new(HighScoresFactoryInterface, HighScoresHelper, AbeClientInformation, GameInfo, CmdListener, Name, HighScore)),
        OperatingSystemInterface = (fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):getOperatingSystemInstance(Target_N66662) end)('OperatingSystemFactory':getInstance()),
        case (erlang:get({OperatingSystemInterface, '$class'})):isOverScan(OperatingSystemInterface) of
            true ->
            Username = (fun(Target_N66741) -> (erlang:get({Target_N66741, '$class'})):getUserName(Target_N66741) end)('InApplicationPurchaseFactory':getInstance()),
            (fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):setString(Target_N66784, Username) end)((erlang:get({This, '$class'})):getTextFieldItem(This));
            false -> ok
        end.

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):addCommands(Target_N67092, This) end)('PostGameCommandFactory':getInstance()),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'))),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

open(This) ->
        (fun(Target_N67242) -> (erlang:get({Target_N67242, '$class'})):open(Target_N67242) end)(erlang:get({This, virtualKeyboardEventHandler})),
        erlang:put({This, paintable}, 'NullPaintable':getInstance()),
        'CustomTextBox':open(This).

% throws Exception
close(This) ->
        (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):close(Target_N67352) end)(erlang:get({This, virtualKeyboardEventHandler})),
        erlang:put({This, paintable}, erlang:get({This, pleaseWait})),
        (fun(Target_N67406) -> (erlang:get({Target_N67406, '$class'})):onChangeRepaint(Target_N67406, This) end)(erlang:get({This, repaintBehavior})),
        'CustomTextBox':close(This),
        (erlang:get({This, '$class'})):removeCommand(This, erlang:get(allbinary_java:static_key('HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND'))),
        (erlang:get({This, '$class'})):update(This),
        case erlang:get({This, submitted}) of
            true ->
            (fun(Target_N67521) -> (erlang:get({Target_N67521, '$class'})):saveHighScore(Target_N67521) end)(erlang:get({This, highScoreUtil}));
            false ->
            ok
        end,
        erlang:put({This, paintable}, 'NullPaintable':getInstance()),
        (fun(Target_N67587) -> (erlang:get({Target_N67587, '$class'})):onChangeRepaint(Target_N67587, This) end)(erlang:get({This, repaintBehavior})).

% throws Exception
update(This) ->
        Name = (fun(Target_N67678) -> (erlang:get({Target_N67678, '$class'})):getString(Target_N67678) end)((erlang:get({This, '$class'})):getTextFieldItem(This)),
        (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):update(Target_N67716, Name) end)(erlang:get({This, highScoreUtil})),
        'CustomTextBox':update(This).

paint(This, Graphics) ->
        'CustomTextBox':paint(This, Graphics),
        (fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):paint(Target_N67838, Graphics) end)(erlang:get({This, paintable})).

saveHighScore(This) ->
        (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):saveHighScore(Target_N67928) end)(erlang:get({This, highScoreUtil})).

submit(This) ->
        (fun(Target_N67976) -> (erlang:get({Target_N67976, '$class'})):submit(Target_N67976, This) end)(erlang:get({This, highScoreUtil})).

