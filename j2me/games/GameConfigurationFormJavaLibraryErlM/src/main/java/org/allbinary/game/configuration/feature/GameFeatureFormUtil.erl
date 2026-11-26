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
    erlang:put({?MODULE, instance}, 'GameFeatureFormUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, meUtil}, 'MIDPUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameFeatureFormUtil', instance)).

getChoiceGroup(This, Hashtable, Name, Option) when (is_list(Name) orelse Name =:= undefined), is_integer(Option) ->
        StringMaker = 'StringMaker':new(),
        ChoiceGroup = 'ChoiceGroup':new(Name, Option, (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):getArrayInstance(Target_N66253) end)('StringUtil':getInstance()), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE_ARRAY'))),
        List = (erlang:get({Hashtable, '$class'})):get(Hashtable, Name),
        Features = 'Features':getInstance(),
        ADD_CHOICE = ": Adding Choice: ",
        GET_CHOICE_GROUP = "getChoiceGroup",
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            GameFeature = array:get(Index, erlang:get({List, objectArray})),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            (fun(Target_N66696) -> (erlang:get({Target_N66696, '$class'})):putF(Target_N66696, (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):toString(Target_N66716) end)((fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):append(Target_N66723, (erlang:get({GameFeature, '$class'})):toString(GameFeature)) end)((fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):append(Target_N66730, ADD_CHOICE) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, Name)))), This, GET_CHOICE_GROUP) end)(erlang:get({This, logUtil})),
            (erlang:get({ChoiceGroup, '$class'})):append(ChoiceGroup, (erlang:get({GameFeature, '$class'})):toString(GameFeature), erlang:get(allbinary_java:static_key('NullImage', 'NULL_IMAGE'))),
            case (erlang:get({Features, '$class'})):isFeature(Features, GameFeature) of
                true ->
                (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, Index, true);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        ChoiceGroup.

addChoiceGroup(This, Form, Hashtable, Option) when is_integer(Option) ->
        StringMaker = 'StringMaker':new(),
        ADDING_CHOICE_GROUP = "Adding Choice Group: ",
        ADD_CHOICE_GROUP = "addChoiceGroup",
        Size = (erlang:get({Hashtable, '$class'})):size(Hashtable),
        ObjectArray = (fun(Target_N67302) -> (erlang:get({Target_N67302, '$class'})):getKeysAsArray(Target_N67302, Hashtable) end)('HashtableUtil':getInstance()),
        erlang:put({local, ?MODULE, 'N67108', name}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67108', name}, array:get(Index, ObjectArray)),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            (fun(Target_N67488) -> (erlang:get({Target_N67488, '$class'})):putF(Target_N67488, (fun(Target_N67508) -> (erlang:get({Target_N67508, '$class'})):toString(Target_N67508) end)((fun(Target_N67515) -> (erlang:get({Target_N67515, '$class'})):append(Target_N67515, erlang:get({local, ?MODULE, 'N67108', name})) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, ADDING_CHOICE_GROUP))), This, ADD_CHOICE_GROUP) end)(erlang:get({This, logUtil})),
            (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):appendItem(Target_N67579, Form, (erlang:get({This, '$class'})):getChoiceGroup(This, Hashtable, erlang:get({local, ?MODULE, 'N67108', name}), Option)) end)(erlang:get({This, meUtil}))
        end, lists:seq(0, Size - 1)).

% throws Exception
setDefault(This, Form) ->
        Size = (erlang:get({Form, '$class'})):size(Form),
        lists:foreach(fun(Index) ->
            Item = (erlang:get({Form, '$class'})):get(Form, Index),
            case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                true ->
                (fun(Target_N68050) -> (erlang:get({Target_N68050, '$class'})):setDefault(Target_N68050, Item) end)('GameConfigurationUtil':getInstance());
                false ->
                case allbinary_java:instance_of(Item, 'ChoiceGroup') of
                true ->
                (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):setDefault(Target_N67991, Item) end)('GameFeatureUtil':getInstance());
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)).

