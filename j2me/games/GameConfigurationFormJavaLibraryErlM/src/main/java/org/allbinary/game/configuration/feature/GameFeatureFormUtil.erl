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
% package org.allbinary.game.configuration.feature
% import javax.microedition.lcdui.ChoiceGroup
% import javax.microedition.lcdui.Item
% import javax.microedition.lcdui.NullImage
% import org.allbinary.MIDPUtil
% import org.allbinary.game.configuration.GameConfigurationGauge
% import org.allbinary.game.configuration.GameConfigurationUtil
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.HashtableUtil

-module('GameFeatureFormUtil').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'GameFeatureFormUtil':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, meUtil}, 'MIDPUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('GameFeatureFormUtil', instance)).

getChoiceGroup(This, Hashtable, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        StringMaker = 'StringMaker':new(),
        ChoiceGroup = 'ChoiceGroup':new(Name, Option, (fun(Target_N66253) -> (get({Target_N66253, '$class'})):getArrayInstance(Target_N66253) end)('StringUtil':getInstance()), get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
        List = (get({Hashtable, '$class'})):get(Hashtable, Name),
        Features = 'Features':getInstance(),
        ADD_CHOICE = ": Adding Choice: ",
        GET_CHOICE_GROUP = "getChoiceGroup",
        Size = (get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            GameFeature = array:get(Index, get({List, objectArray})),
            (get({StringMaker, '$class'})):delete(StringMaker, 0, (get({StringMaker, '$class'})):length(StringMaker)),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N66716) -> (get({Target_N66716, '$class'})):toString(Target_N66716) end)((fun(Target_N66723) -> (get({Target_N66723, '$class'})):append(Target_N66723, (get({GameFeature, '$class'})):toString(GameFeature)) end)((fun(Target_N66730) -> (get({Target_N66730, '$class'})):append(Target_N66730, ADD_CHOICE) end)((get({StringMaker, '$class'})):append(StringMaker, Name)))), This, GET_CHOICE_GROUP),
            (get({ChoiceGroup, '$class'})):append(ChoiceGroup, (get({GameFeature, '$class'})):toString(GameFeature), get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
            case (get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                (get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, Index, true);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        ChoiceGroup.

addChoiceGroup(This, Form, Hashtable, Option) when is_integer(Option) ->
        StringMaker = 'StringMaker':new(),
        ADDING_CHOICE_GROUP = "Adding Choice Group: ",
        ADD_CHOICE_GROUP = "addChoiceGroup",
        Size = (get({Hashtable, '$class'})):size(Hashtable),
        ObjectArray = (fun(Target_N67302) -> (get({Target_N67302, '$class'})):getKeysAsArray(Target_N67302, Hashtable) end)('HashtableUtil':getInstance()),
        put({local, name}, undefined),
        lists:foreach(fun(Index) ->
            put({local, name}, array:get(Index, ObjectArray)),
            (get({StringMaker, '$class'})):delete(StringMaker, 0, (get({StringMaker, '$class'})):length(StringMaker)),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N67508) -> (get({Target_N67508, '$class'})):toString(Target_N67508) end)((fun(Target_N67515) -> (get({Target_N67515, '$class'})):append(Target_N67515, get({local, name})) end)((get({StringMaker, '$class'})):append(StringMaker, ADDING_CHOICE_GROUP))), This, ADD_CHOICE_GROUP),
            (get({get({This, meUtil}), '$class'})):appendItem(get({This, meUtil}), Form, (get({This, '$class'})):getChoiceGroup(This, Hashtable, get({local, name}), Option))
        end, lists:seq(0, Size - 1)).

% throws Exception
setDefault(This, Form) ->
        Size = (get({Form, '$class'})):size(Form),
        lists:foreach(fun(Index) ->
            Item = (get({Form, '$class'})):get(Form, Index),
            case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                true ->
                (fun(Target_N68050) -> (get({Target_N68050, '$class'})):setDefault(Target_N68050, Item) end)('GameConfigurationUtil':getInstance());
                false ->
                case allbinary_java:instance_of(Item, 'ChoiceGroup') of
                true ->
                (fun(Target_N67991) -> (get({Target_N67991, '$class'})):setDefault(Target_N67991, Item) end)('GameFeatureUtil':getInstance());
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)).

