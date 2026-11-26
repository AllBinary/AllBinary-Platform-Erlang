% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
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
% package org.allbinary.graphics.displayable.screen
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.Form
% import javax.microedition.lcdui.NullCommandListener
% import org.allbinary.canvas.Processor
% import org.allbinary.game.displayable.canvas.MenuListener
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.command.MyCommandInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABStack

-module('CommandForm').
-allbinary_package('org.allbinary.graphics.displayable.screen').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements MyCommandInterface
% implements MenuListener
-allbinary_super(['Form']).
-allbinary_implements(['MyCommandInterface', 'MenuListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Form', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_COMMAND_FORM'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, repaintProcessor}, (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):create(Target_N66465, This) end)('ScreenRepaintProcessorFactory':getInstance())),
    allbinary_java:init_field(This, commandStack, undefined),
    ok.


getNullCommandForm() ->
        case (erlang:get(allbinary_java:static_key('CommandForm', 'NULL_COMMAND_FORM')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('CommandForm', 'NULL_COMMAND_FORM'), 'CommandForm':new(erlang:get(allbinary_java:static_key('NullCommandListener', 'NULL_COMMAND_LISTENER')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('CommandForm', 'NULL_COMMAND_FORM')).

new(CommandListener, FormTitle, BackgrounBasicColor, ForegroundBasicColor) when (is_list(FormTitle) orelse FormTitle =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, FormTitle, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CommandListener, FormTitle, BackgrounBasicColor, ForegroundBasicColor) when (is_list(FormTitle) orelse FormTitle =:= undefined) ->
        'Form':'$init'(This, FormTitle),
        init_fields(This),
        erlang:put({This, commandStack}, (fun(Target_N66593) -> (erlang:get({Target_N66593, '$class'})):createStack(Target_N66593) end)('StdUtil':getInstance())),
        try
            (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):process(Target_N66630) end)(erlang:get({This, repaintProcessor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66665) -> (erlang:get({Target_N66665, '$class'})):put(Target_N66665, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

initCommands(This, CmdListener) ->
        ok.

open(This) ->
        (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):putF(Target_N66903, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "open") end)(erlang:get({This, logUtil})).

% throws Exception
close(This) ->
        (fun(Target_N66991) -> (erlang:get({Target_N66991, '$class'})):putF(Target_N66991, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CLOSE'})) end)(erlang:get({This, logUtil})).

% throws Exception
update(This) ->
        (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):process(Target_N67105) end)(erlang:get({This, repaintProcessor})).

getSourceId(This) ->
        0.

addCommand(This, Command) ->
        (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):push(Target_N67209, Command) end)(erlang:get({This, commandStack})),
        'Form':addCommand(This, Command).

removeAllCommands(This) ->
        Size = (fun(Target_N67340) -> (erlang:get({Target_N67340, '$class'})):size(Target_N67340) end)(erlang:get({This, commandStack})),
        lists:foreach(fun(Index) ->
            'Form':removeCommand(This, (fun(Target_N67397) -> (erlang:get({Target_N67397, '$class'})):pop(Target_N67397) end)(erlang:get({This, commandStack})))
        end, lists:seq(0, Size - 1)).

