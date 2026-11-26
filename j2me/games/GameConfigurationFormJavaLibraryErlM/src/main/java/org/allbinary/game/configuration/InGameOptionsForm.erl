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
% import javax.microedition.lcdui.Choice
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.feature.GameFeatureFormUtil
% import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.logic.string.StringUtil

-module('InGameOptionsForm').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandForm', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DISPLAY'}, 'Command':new("Options In Game", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({?MODULE, 'SAVE'}, 'Command':new("Save", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    erlang:put({?MODULE, 'DEFAULT'}, 'Command':new("Default", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('Command', 'SCREEN')), 1)),
    ok.

init_fields(This) ->
    ok.


new(CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'CommandForm':'$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor),
        init_fields(This),
        (fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):putF(Target_N66218, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        GameFeatureFormUtil = 'GameFeatureFormUtil':getInstance(),
        (erlang:get({GameFeatureFormUtil, '$class'})):addChoiceGroup(GameFeatureFormUtil, This, (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):get(Target_N66355) end)('InGameFeatureChoiceGroups':getExclusiveInstance()), erlang:get(allbinary_java:static_key('Choice', 'EXCLUSIVE'))),
        (erlang:get({GameFeatureFormUtil, '$class'})):addChoiceGroup(GameFeatureFormUtil, This, (fun(Target_N66421) -> (erlang:get({Target_N66421, '$class'})):get(Target_N66421) end)('InGameFeatureChoiceGroups':getMultipleInstance()), erlang:get(allbinary_java:static_key('Choice', 'MULTIPLE'))),
        (erlang:get({This, '$class'})):initCommands(This, CommandListener).

initCommands(This, CmdListener) ->
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({'GameCommandsFactory':getInstance(), 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get(allbinary_java:static_key('InGameOptionsForm', 'DEFAULT'))),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

