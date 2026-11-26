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
% import javax.microedition.lcdui.Item
% import javax.microedition.lcdui.TextField
% import org.allbinary.MIDPUtil
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups
% import org.allbinary.game.configuration.feature.GameFeatureFormUtil
% import org.allbinary.game.configuration.feature.GameFeatureItemCommandListener
% import org.allbinary.game.configuration.feature.GameFeatureItemStateListener
% import org.allbinary.game.configuration.feature.SensorFeatureFactory
% import org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton
% import org.allbinary.game.configuration.persistance.KeyValuePersistance
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.command.MyCommandsFactory
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.input.gyro.OrientationData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.HashtableUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('GameOptionsForm').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CommandForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CommandForm', Function, Arguments).

init_fields(This) ->
    erlang:put({This, meUtil}, 'MIDPUtil':getInstance()),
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
        (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):putF(Target_N66419, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):addConfiguration(This),
        GameFeatureFormUtil = 'GameFeatureFormUtil':getInstance(),
        (erlang:get({GameFeatureFormUtil, '$class'})):addChoiceGroup(GameFeatureFormUtil, This, (fun(Target_N66571) -> (erlang:get({Target_N66571, '$class'})):get(Target_N66571) end)('GameFeatureChoiceGroups':getExclusiveInstance()), erlang:get(allbinary_java:static_key('Choice', 'EXCLUSIVE'))),
        (erlang:get({GameFeatureFormUtil, '$class'})):addChoiceGroup(GameFeatureFormUtil, This, (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):get(Target_N66637) end)('GameFeatureChoiceGroups':getMultipleInstance()), erlang:get(allbinary_java:static_key('Choice', 'MULTIPLE'))),
        (erlang:get({This, '$class'})):initCommands(This, CommandListener),
        (erlang:get({This, '$class'})):setItemStateListener(This, 'GameFeatureItemStateListener':new(This)),
        (erlang:get({This, '$class'})):addTextFieldsIfSimulated(This).

% throws Exception
closeClientInformation(This, AbeClientInformation) ->
        'CommandForm':close(This),
        (erlang:get({This, '$class'})):save(This, AbeClientInformation).

addTextFieldsIfSimulated(This) ->
        Key = erlang:get({'OrientationData':getInstance(), 'ORIENTATION_SENSOR_INPUT'}),
        Hashtable = (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):get(Target_N67066) end)('GameFeatureChoiceGroups':getExclusiveInstance()),
        case (Hashtable =/= undefined) of
            true ->
            ListCanBeNull = (erlang:get({Hashtable, '$class'})):get(Hashtable, Key),
            case (ListCanBeNull =/= undefined) of
                true ->
                List = ListCanBeNull,
                case (erlang:get({List, '$class'})):contains(List, erlang:get({'SensorFeatureFactory':getInstance(), 'SIMULATED_ORIENTATION_SENSORS'})) of
                    true ->
                    (erlang:get({This, '$class'})):addTextFields(This);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end.

addTextFields(This) ->
        Hashtable = 'GameConfigurationTextInput':getHashtable(),
        Size = (erlang:get({Hashtable, '$class'})):size(Hashtable),
        ObjectArray = (fun(Target_N67514) -> (erlang:get({Target_N67514, '$class'})):getKeysAsArray(Target_N67514, Hashtable) end)('HashtableUtil':getInstance()),
        erlang:put({local, ?MODULE, 'N67373', gameConfigurationTextInput}, undefined),
        erlang:put({local, ?MODULE, 'N67373', textField}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67373', gameConfigurationTextInput}, (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, ObjectArray))),
            erlang:put({local, ?MODULE, 'N67373', textField}, 'TextField':new((fun(Target_N67740) -> (erlang:get({Target_N67740, '$class'})):getLabel(Target_N67740) end)(erlang:get({local, ?MODULE, 'N67373', gameConfigurationTextInput})), (fun(Target_N67756) -> (erlang:get({Target_N67756, '$class'})):getText(Target_N67756) end)(erlang:get({local, ?MODULE, 'N67373', gameConfigurationTextInput})), 30, erlang:get(allbinary_java:static_key('TextField', 'ANY')))),
            (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):appendItem(Target_N67799, This, erlang:get({local, ?MODULE, 'N67373', textField})) end)(erlang:get({This, meUtil}))
        end, lists:seq(0, Size - 1)).

addConfiguration(This) ->
        METHOD_NAME = "addConfiguration",
        NAME = "Name: ",
        List = (fun(Target_N68018) -> (erlang:get({Target_N68018, '$class'})):getOptionsBasicArrayList(Target_N68018) end)('GameConfigurationSingleton':getInstance()),
        GAUGE_CHANGE = erlang:get({'MyCommandsFactory':getInstance(), 'GAUGE_CHANGE'}),
        StringMaker = 'StringMaker':new(),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N67916', gameConfiguration}, undefined),
        erlang:put({local, ?MODULE, 'N67916', gauge}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67916', gameConfiguration}, array:get(Index, erlang:get({List, objectArray}))),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            (fun(Target_N68373) -> (erlang:get({Target_N68373, '$class'})):putF(Target_N68373, (fun(Target_N68393) -> (erlang:get({Target_N68393, '$class'})):toString(Target_N68393) end)((fun(Target_N68400) -> (erlang:get({Target_N68400, '$class'})):append(Target_N68400, (fun(Target_N68436) -> (erlang:get({Target_N68436, '$class'})):toString(Target_N68436) end)(erlang:get({local, ?MODULE, 'N67916', gameConfiguration}))) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, NAME))), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N67916', gauge}, 'GameConfigurationGauge':new(erlang:get({local, ?MODULE, 'N67916', gameConfiguration}))),
            (fun(Target_N68512) -> (erlang:get({Target_N68512, '$class'})):setDefaultCommand(Target_N68512, GAUGE_CHANGE) end)(erlang:get({local, ?MODULE, 'N67916', gauge})),
            (fun(Target_N68543) -> (erlang:get({Target_N68543, '$class'})):setItemCommandListener(Target_N68543, 'GameFeatureItemCommandListener':new(This)) end)(erlang:get({local, ?MODULE, 'N67916', gauge})),
            (fun(Target_N68584) -> (erlang:get({Target_N68584, '$class'})):appendItem(Target_N68584, This, erlang:get({local, ?MODULE, 'N67916', gauge})) end)(erlang:get({This, meUtil}))
        end, lists:seq(0, Size - 1)).

initCommands(This, CmdListener) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        (erlang:get({This, '$class'})):removeAllCommands(This),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'CLOSE_OPTIONS'})),
        (erlang:get({This, '$class'})):addCommand(This, erlang:get({GameCommandsFactory, 'DEFAULT_OPTIONS'})),
        (erlang:get({This, '$class'})):setCommandListener(This, CmdListener).

% throws Exception
save(This, AbeClientInformation) ->
        Size = (erlang:get({This, '$class'})):size(This),
        erlang:put({local, ?MODULE, 'N68927', item}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68927', item}, (erlang:get({This, '$class'})):get(This, Index)),
            case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N68927', item}), 'GameConfigurationGauge') of
                true ->
                (fun(Target_N69155) -> (erlang:get({Target_N69155, '$class'})):update(Target_N69155, erlang:get({local, ?MODULE, 'N68927', item})) end)('GameConfigurationUtil':getInstance());
                false ->
                case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N68927', item}), 'TextField') of
                true ->
                'GameConfigurationTextInput':update(erlang:get({local, ?MODULE, 'N68927', item}));
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)),
        (fun(Target_N69275) -> (erlang:get({Target_N69275, '$class'})):updateCompetitionValue(Target_N69275) end)('GameConfigurationUtil':getInstance()),
        Hashtable = (fun(Target_N69318) -> (erlang:get({Target_N69318, '$class'})):createHashtable(Target_N69318) end)('StdUtil':getInstance()),
        SCALE = erlang:get({'GameConfigurationCentral':getInstance(), 'SCALE'}),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, (erlang:get({SCALE, '$class'})):getName(SCALE), allbinary_java:to_string((fun(Target_N69488) -> (erlang:get({Target_N69488, '$class'})):intValue(Target_N69488) end)((erlang:get({SCALE, '$class'})):getValue(SCALE)))),
        KeyValuePersistance = 'GameConfigurationPersistanceSingleton':getInstance(),
        (erlang:get({KeyValuePersistance, '$class'})):clear(KeyValuePersistance),
        (erlang:get({KeyValuePersistance, '$class'})):loadAll(KeyValuePersistance, AbeClientInformation),
        List = (erlang:get({KeyValuePersistance, '$class'})):getIds(KeyValuePersistance),
        (erlang:get({KeyValuePersistance, '$class'})):save(KeyValuePersistance, AbeClientInformation, Hashtable),
        Size2 = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N68927', integer}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68927', integer}, array:get(Index, erlang:get({List, objectArray}))),
            (erlang:get({KeyValuePersistance, '$class'})):delete(KeyValuePersistance, AbeClientInformation, (fun(Target_N69873) -> (erlang:get({Target_N69873, '$class'})):intValue(Target_N69873) end)(erlang:get({local, ?MODULE, 'N68927', integer})))
        end, lists:seq(0, Size2 - 1)).

