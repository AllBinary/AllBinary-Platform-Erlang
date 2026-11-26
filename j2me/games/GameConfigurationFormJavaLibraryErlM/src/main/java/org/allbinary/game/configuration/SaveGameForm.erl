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
% package org.allbinary.game.configuration
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.TextField
% import org.allbinary.MIDPUtil
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.logic.ABSystemWrapper

-module('SaveGameForm').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandForm', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'FORM'}, 'CommandForm':getNullCommandForm()),
    ok.

init_fields(This) ->
    erlang:put({This, meUtil}, 'MIDPUtil':getInstance()),
    ok.


% throws Exception
createForm(CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        erlang:put(allbinary_java:static_key('SaveGameForm', 'FORM'), 'SaveGameForm':new(CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor)),
        erlang:get(allbinary_java:static_key('SaveGameForm', 'FORM'));
createForm(Argument1, Argument2, Argument3, Argument4) ->
    'CommandForm':createForm(Argument1, Argument2, Argument3, Argument4).

getInstance() ->
        erlang:get(allbinary_java:static_key('SaveGameForm', 'FORM')).

new(CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'CommandForm':'$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor),
        init_fields(This),
        (fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):putF(Target_N66197, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        TimeString = allbinary_java:to_string((fun(Target_N66289) -> (erlang:get({Target_N66289, '$class'})):currentTimeMillis(Target_N66289) end)('ABSystemWrapper':getInstance())),
        (fun(Target_N66334) -> (erlang:get({Target_N66334, '$class'})):appendItem(Target_N66334, This, 'TextField':new("Name: ", TimeString, 30, erlang:get(allbinary_java:static_key('TextField', 'ANY')))) end)(erlang:get({This, meUtil})),
        (erlang:get({This, '$class'})):initCommands(This, CommandListener).

initCommands(This, CmdListener) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'SAVE'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

