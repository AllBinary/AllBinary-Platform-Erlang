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
% import java.util.Enumeration
% import javax.microedition.lcdui.ChoiceGroup
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.EnumerationUtil
% import org.allbinary.util.HashtableUtil

-module('GameFeatureUtil').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameFeatureUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, enumerationUtil}, 'EnumerationUtil':getInstance()),
    erlang:put({This, 'ON_GAME_FEATURE_CHANGE'}, "onGameFeatureChange"),
    erlang:put({This, 'GAME_FEATURE_CHANGED'}, "Game Feature Changed: "),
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
        erlang:get(allbinary_java:static_key('GameFeatureUtil', instance)).

% throws Exception
setDefault(This, ChoiceGroup) ->
        StringBuffer = 'StringMaker':new(),
        METHOD_NAME = "setDefault",
        SELECTED_ARRAY_RETURN = "selectedArray_return[",
        SELECTED_SEP = "] = ",
        SelectedArray_return = array:new((erlang:get({ChoiceGroup, '$class'})):size(ChoiceGroup), {default, false}),
        Total = (erlang:get({ChoiceGroup, '$class'})):getSelectedFlags(ChoiceGroup, SelectedArray_return),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Multiple Total Choices: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Total),
        (fun(Target_N66504) -> (erlang:get({Target_N66504, '$class'})):putF(Target_N66504, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
        Features = 'Features':getInstance(),
        lists:foreach(fun(Index) ->
            IsSelected = array:get(Index, SelectedArray_return),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_ARRAY_RETURN),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_SEP),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsSelected),
            (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):putF(Target_N66818, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            SelectedChoiceLabel = (erlang:get({ChoiceGroup, '$class'})):getString(ChoiceGroup, Index),
            GameFeature = 'Feature':getInstance(SelectedChoiceLabel),
            case (erlang:get({Features, '$class'})):isDefault(Features, GameFeature) of
                true ->
                (erlang:get({Features, '$class'})):add(Features, GameFeature),
                (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, Index, true);
                false ->
                (erlang:get({Features, '$class'})):remove(Features, GameFeature),
                (erlang:get({ChoiceGroup, '$class'})):setSelectedIndex(ChoiceGroup, Index, false)
            end
        end, lists:seq(0, array:size(SelectedArray_return) - 1)).

% throws Exception
updateMultiple(This, ChoiceGroup) ->
        StringBuffer = 'StringMaker':new(),
        METHOD_NAME = "updateMultiple",
        SELECTED_ARRAY_RETURN = "selectedArray_return[",
        SELECTED_SEP = "] = ",
        SelectedArray_return = array:new((erlang:get({ChoiceGroup, '$class'})):size(ChoiceGroup), {default, false}),
        Total = (erlang:get({ChoiceGroup, '$class'})):getSelectedFlags(ChoiceGroup, SelectedArray_return),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Multiple Total Choices: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Total),
        (fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):putF(Target_N67606, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
        Features = 'Features':getInstance(),
        lists:foreach(fun(Index) ->
            IsSelected = array:get(Index, SelectedArray_return),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_ARRAY_RETURN),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_SEP),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsSelected),
            (fun(Target_N67920) -> (erlang:get({Target_N67920, '$class'})):putF(Target_N67920, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            SelectedChoiceLabel = (erlang:get({ChoiceGroup, '$class'})):getString(ChoiceGroup, Index),
            GameFeature = 'Feature':getInstance(SelectedChoiceLabel),
            case ((not IsSelected) andalso (erlang:get({Features, '$class'})):isFeature(Features, GameFeature)) of
                true ->
                (erlang:get({Features, '$class'})):remove(Features, GameFeature);
                false ->
                case (IsSelected andalso (not (erlang:get({Features, '$class'})):isFeature(Features, GameFeature))) of
                true ->
                (erlang:get({Features, '$class'})):add(Features, GameFeature);
                false -> ok
            end
            end
        end, lists:seq(0, array:size(SelectedArray_return) - 1)).

% throws Exception
updateExclusiveForChoiceGroup(This, ChoiceGroup) ->
        StringBuffer = 'StringMaker':new(),
        METHOD_NAME = "updateExclusive",
        SELECTED_ARRAY_RETURN = "selectedArray_return[",
        SELECTED_SEP = "] = ",
        SelectedArray_return = array:new((erlang:get({ChoiceGroup, '$class'})):size(ChoiceGroup), {default, false}),
        Total = (erlang:get({ChoiceGroup, '$class'})):getSelectedFlags(ChoiceGroup, SelectedArray_return),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Exclusive Total Choices: 1=="),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Total),
        (fun(Target_N68705) -> (erlang:get({Target_N68705, '$class'})):putF(Target_N68705, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
        lists:foreach(fun(Index) ->
            IsSelected = array:get(Index, SelectedArray_return),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_ARRAY_RETURN),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SELECTED_SEP),
            (erlang:get({StringBuffer, '$class'})):appendboolean(StringBuffer, IsSelected),
            (fun(Target_N68976) -> (erlang:get({Target_N68976, '$class'})):putF(Target_N68976, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            case IsSelected of
                true ->
                SelectedChoiceLabel = (erlang:get({ChoiceGroup, '$class'})):getString(ChoiceGroup, Index),
                (erlang:get({This, '$class'})):updateExclusive(This, SelectedChoiceLabel);
                false -> ok
            end
        end, lists:seq(0, array:size(SelectedArray_return) - 1)).

isExclusive(This, ItemLabel) when (is_list(ItemLabel) orelse ItemLabel =:= undefined) ->
        try
        Enumeration = (fun(Target_N69273) -> (erlang:get({Target_N69273, '$class'})):keys(Target_N69273) end)((fun(Target_N69280) -> (erlang:get({Target_N69280, '$class'})):get(Target_N69280) end)('GameFeatureChoiceGroups':getExclusiveInstance())),
        erlang:put({local, ?MODULE, 'N69247', name}, undefined),
        (fun Loop() -> case (fun(Target_N69483) -> (erlang:get({Target_N69483, '$class'})):hasMoreElements(Target_N69483, Enumeration) end)(erlang:get({This, enumerationUtil})) of true ->
            erlang:put({local, ?MODULE, 'N69247', name}, (fun(Target_N69374) -> (erlang:get({Target_N69374, '$class'})):nextElement(Target_N69374, Enumeration) end)(erlang:get({This, enumerationUtil}))),
            case ((fun(Target_N69422) -> (erlang:get({Target_N69422, '$class'})):compareTo(Target_N69422, ItemLabel, erlang:get({local, ?MODULE, 'N69247', name})) end)(erlang:get({This, tsUtil})) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
updateExclusive(This, SelectedChoiceLabel) when (is_list(SelectedChoiceLabel) orelse SelectedChoiceLabel =:= undefined) ->
        (fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):putF(Target_N69571, (fun(Target_N69591) -> (erlang:get({Target_N69591, '$class'})):toString(Target_N69591) end)((fun(Target_N69598) -> (erlang:get({Target_N69598, '$class'})):append(Target_N69598, SelectedChoiceLabel) end)((fun(Target_N69605) -> (erlang:get({Target_N69605, '$class'})):append(Target_N69605, erlang:get({'CommonLabels':getInstance(), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, "updateExclusive") end)(erlang:get({This, logUtil})),
        GameFeature = 'Feature':getInstance(SelectedChoiceLabel),
        Hashtable = (fun(Target_N69754) -> (erlang:get({Target_N69754, '$class'})):get(Target_N69754) end)('GameFeatureChoiceGroups':getExclusiveInstance()),
        ObjectArray = (fun(Target_N69831) -> (erlang:get({Target_N69831, '$class'})):getKeysAsArray(Target_N69831, Hashtable) end)('HashtableUtil':getInstance()),
        erlang:put({local, ?MODULE, 'N69560', basicArrayList}, undefined),
        erlang:put({local, ?MODULE, 'N69560', anyType}, undefined),
        Size = array:size(ObjectArray),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N69560', anyType}, array:get(Index, ObjectArray)),
            erlang:put({local, ?MODULE, 'N69560', basicArrayList}, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get({local, ?MODULE, 'N69560', anyType}))),
            (erlang:get({This, '$class'})):updateExclusiveList(This, GameFeature, erlang:get({local, ?MODULE, 'N69560', basicArrayList}))
        end, lists:seq(0, Size - 1)).

% throws Exception
updateExclusiveList(This, GameFeature, List) ->
        case (erlang:get({List, '$class'})):contains(List, GameFeature) of
            true ->
            Features = 'Features':getInstance(),
            AddIndex = (erlang:get({List, '$class'})):indexOf(List, GameFeature),
            Size = (erlang:get({List, '$class'})):size(List),
            lists:foreach(fun(Index) ->
                case (AddIndex =/= Index) of
                    true ->
                    (erlang:get({Features, '$class'})):remove(Features, array:get(Index, erlang:get({List, objectArray})));
                    false ->
                    (erlang:get({Features, '$class'})):add(Features, array:get(Index, erlang:get({List, objectArray})))
                end
            end, lists:seq(0, Size - 1));
            false -> ok
        end.

