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
% import javax.microedition.lcdui.MidpItem
% import javax.microedition.lcdui.NullImage
% import javax.microedition.lcdui.StringItem
% import org.allbinary.MIDPUtil
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.persistance.GamePersistanceSingleton
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList

-module('LoadGameForm').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandForm', Function, Arguments).

init_fields(This) ->
    erlang:put({This, meUtil}, 'MIDPUtil':getInstance()),
    allbinary_java:init_field(This, areChoices, false),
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
        (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):putF(Target_N66107, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):update(This),
        (erlang:get({This, '$class'})):initCommands(This, CommandListener).

initCommands(This, CmdListener) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'LOAD_FILE'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'DELETE_FILE'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'CLOSE_AND_SHOW_GAME_CANVAS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
update(This) ->
        List = (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):getIds(Target_N66618) end)('GamePersistanceSingleton':getInstance()),
        (erlang:get({This, '$class'})):deleteAll(This),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            (erlang:get({This, '$class'})):add(This, List, "Select A Saved Game", erlang:get(allbinary_java:static_key('Choice', 'EXCLUSIVE'))),
            erlang:put({This, areChoices}, true);
            false ->
            (fun(Target_N66709) -> (erlang:get({Target_N66709, '$class'})):appendItem(Target_N66709, This, 'StringItem':new("No Saved Games", erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('MidpItem', 'PLAIN')))) end)(erlang:get({This, meUtil})),
            erlang:put({This, areChoices}, false)
        end,
        'CommandForm':update(This).

add(This, List, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        ChoiceGroup = (erlang:get({This, '$class'})):getChoiceGroup(This, List, Name, Option),
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, 0, true);
            false -> ok
        end,
        (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):appendItem(Target_N67096, This, ChoiceGroup) end)(erlang:get({This, meUtil}));
add(This, Argument1, Argument2, Argument3) ->
    'CommandForm':add(This, Argument1, Argument2, Argument3).

getChoiceGroup(This, List, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        METHOD_NAME = "getChoiceGroup",
        ADDING_CHOICE = "Adding Choice: ",
        ChoiceGroup = 'ChoiceGroup':new(Name, Option, (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):getArrayInstance(Target_N67349) end)('StringUtil':getInstance()), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            AnyType = array:get(Index, erlang:get({List, objectArray})),
            (fun(Target_N67519) -> (erlang:get({Target_N67519, '$class'})):putF(Target_N67519, (fun(Target_N67539) -> (erlang:get({Target_N67539, '$class'})):toString(Target_N67539) end)((fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):append(Target_N67546, (erlang:get({AnyType, '$class'})):toString(AnyType)) end)((fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):append(Target_N67553, ADDING_CHOICE) end)('StringMaker':new()))), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            (erlang:get({ChoiceGroup, '$class'})):append(ChoiceGroup, (erlang:get({AnyType, '$class'})):toString(AnyType), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE')))
        end, lists:seq(0, Size - 1)),
        ChoiceGroup;
getChoiceGroup(This, Argument1, Argument2, Argument3) ->
    'CommandForm':getChoiceGroup(This, Argument1, Argument2, Argument3).

getSelectedId(This) ->
        try
        case erlang:get({This, areChoices}) of
            true ->
            ChoiceGroup = (erlang:get({This, '$class'})):get(This, 0),
            throw({'$return', (erlang:get({ChoiceGroup, '$class'})):getSelectedIndex(ChoiceGroup)});
            false ->
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getSelectedText(This) ->
        try
        case erlang:get({This, areChoices}) of
            true ->
            ChoiceGroup = (erlang:get({This, '$class'})):get(This, 0),
            Value = (fun(Target_N68126) -> (erlang:get({Target_N68126, '$class'})):intValue(Target_N68126) end)(allbinary_java:to_string((erlang:get({ChoiceGroup, '$class'})):getString(ChoiceGroup, (erlang:get({ChoiceGroup, '$class'})):getSelectedIndex(ChoiceGroup)))),
            throw({'$return', Value});
            false ->
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

