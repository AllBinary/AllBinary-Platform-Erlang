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
% import javax.microedition.lcdui.ChoiceGroup
% import javax.microedition.lcdui.CommandListener
% import javax.microedition.lcdui.NullImage
% import org.allbinary.MIDPUtil
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.persistance.GameDifficultyFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList

-module('GameDifficultyOptions').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandForm', Function, Arguments).

init_fields(This) ->
    erlang:put({This, meUtil}, 'MIDPUtil':getInstance()),
    allbinary_java:init_field(This, list, undefined),
    ok.


new(CommandListener, Title, List, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, Title, List, BackgrounBasicColor, ForegroundBasicColor),
    This.

'$init'(This, CommandListener, Title, List, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        'CommandForm':'$init'(This, CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor),
        init_fields(This),
        (fun(Target_N66064) -> (erlang:get({Target_N66064, '$class'})):putF(Target_N66064, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, list}, List),
        (erlang:get({This, '$class'})):update(This),
        (erlang:get({This, '$class'})):initCommands(This, CommandListener),
        GameDifficultyFactory = 'GameDifficultyFactory':getInstance(),
        (erlang:get({This, '$class'})):setSelectedId(This, (erlang:get({GameDifficultyFactory, '$class'})):getLevel(GameDifficultyFactory)).

open(This) ->
        'CommandForm':open(This).

% throws Exception
close(This) ->
        'CommandForm':close(This),
        (erlang:get({This, '$class'})):save(This).

% throws Exception
save(This) ->
        GameDifficultyFactory = 'GameDifficultyFactory':getInstance(),
        (erlang:get({GameDifficultyFactory, '$class'})):setLevel(GameDifficultyFactory, (erlang:get({This, '$class'})):getSelectedId(This)).

initCommands(This, CmdListener) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
update(This) ->
        (erlang:get({This, '$class'})):deleteAll(This),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, list}), "Difficulty", erlang:get(allbinary_java:static_key('Choice', 'EXCLUSIVE'))),
        'CommandForm':update(This).

add(This, List, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        ChoiceGroup = (erlang:get({This, '$class'})):getChoiceGroup(This, List, Name, Option),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, 0, true);
            false -> ok
        end,
        (fun(Target_N67141) -> (erlang:get({Target_N67141, '$class'})):appendItem(Target_N67141, This, ChoiceGroup) end)(erlang:get({This, meUtil}));
add(This, Argument1, Argument2, Argument3) ->
    'CommandForm':add(This, Argument1, Argument2, Argument3).

getChoiceGroup(This, List, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        METHOD_NAME = "addChoiceGroup",
        NAME = "Adding Choice: ",
        ChoiceGroup = 'ChoiceGroup':new(Name, Option, (fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):getArrayInstance(Target_N67394) end)('StringUtil':getInstance()), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N67263', anyType}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67263', anyType}, array:get(Index, erlang:get({List, objectArray}))),
            (fun(Target_N67581) -> (erlang:get({Target_N67581, '$class'})):putF(Target_N67581, (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):toString(Target_N67601) end)((fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):append(Target_N67608, (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):toString(Target_N67648) end)(erlang:get({local, ?MODULE, 'N67263', anyType}))) end)((fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):append(Target_N67615, NAME) end)('StringMaker':new()))), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            (erlang:get({ChoiceGroup, '$class'})):append(ChoiceGroup, (fun(Target_N67701) -> (erlang:get({Target_N67701, '$class'})):toString(Target_N67701) end)(erlang:get({local, ?MODULE, 'N67263', anyType})), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')))
        end, lists:seq(0, Size - 1)),
        ChoiceGroup;
getChoiceGroup(This, Argument1, Argument2, Argument3) ->
    'CommandForm':getChoiceGroup(This, Argument1, Argument2, Argument3).

setSelectedId(This, Id) when is_integer(Id) ->
        ChoiceGroup = (erlang:get({This, '$class'})):get(This, 0),
        (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, Id, true);
setSelectedId(This, Argument1) ->
    'CommandForm':setSelectedId(This, Argument1).

getSelectedId(This) ->
        ChoiceGroup = (erlang:get({This, '$class'})):get(This, 0),
        (erlang:get({ChoiceGroup, '$class'})):getSelectedIndex(ChoiceGroup).

getSelectedText(This) ->
        ChoiceGroup = (erlang:get({This, '$class'})):get(This, 0),
        Value = (fun(Target_N68254) -> (erlang:get({Target_N68254, '$class'})):intValue(Target_N68254) end)(allbinary_java:to_string((erlang:get({ChoiceGroup, '$class'})):getString(ChoiceGroup, (erlang:get({ChoiceGroup, '$class'})):getSelectedIndex(ChoiceGroup)))),
        Value.

