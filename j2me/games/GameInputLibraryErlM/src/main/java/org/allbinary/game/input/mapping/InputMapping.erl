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
% package org.allbinary.game.input.mapping
% import org.allbinary.game.input.Input
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('InputMapping').
-allbinary_package('org.allbinary.game.input.mapping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N65986) -> (erlang:get({Target_N65986, '$class'})):createHashtable(Target_N65986) end)('StdUtil':getInstance())),
    erlang:put({This, mappedList}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getTotalMapped(This) ->
        (fun(Target_N66119) -> (erlang:get({Target_N66119, '$class'})):size(Target_N66119) end)(erlang:get({This, hashtable})).

isDefaultNew(This) ->
        false.

getDefault(This) ->
        'InputToGameKeyMapping':getNullInstance().

removeAll(This) ->
        (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):clear(Target_N66252) end)(erlang:get({This, hashtable})),
        (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):clear(Target_N66275) end)(erlang:get({This, mappedList})).

remove(This, Input, MappedToInput) ->
        StringBuffer = 'StringMaker':new(),
        StringUtil = 'StringUtil':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, Input)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " == "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, MappedToInput)),
        (fun(Target_N66593) -> (erlang:get({Target_N66593, '$class'})):putF(Target_N66593, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "InputMapping::remove") end)(erlang:get({This, logUtil})),
        List = (erlang:get({This, '$class'})):getMappedInput(This, Input),
        case (erlang:get({List, '$class'})):contains(List, MappedToInput) of
            true ->
            (erlang:get({List, '$class'})):remove(List, MappedToInput),
            (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):remove(Target_N67017, MappedToInput) end)(erlang:get({This, mappedList})),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Removed: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, Input)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " == "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, MappedToInput)),
            (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):putF(Target_N67248, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "InputMapping::remove") end)(erlang:get({This, logUtil}));
            false ->
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Not Deleted: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, Input)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " == "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({StringUtil, '$class'})):toString(StringUtil, MappedToInput)),
            (fun(Target_N66930) -> (erlang:get({Target_N66930, '$class'})):putF(Target_N66930, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "InputMapping::remove") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
addMapping(This, InputToGameKeyMapping) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

add(This, Input, MappedToInput) ->
        List = (erlang:get({This, '$class'})):getMappedInput(This, Input),
        case (not (erlang:get({List, '$class'})):contains(List, MappedToInput)) of
            true ->
            (erlang:get({List, '$class'})):add(List, MappedToInput),
            (fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):add(Target_N67601, MappedToInput) end)(erlang:get({This, mappedList}));
            false -> ok
        end.

isMapped(This, Input) ->
        (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):contains(Target_N67714, Input) end)(erlang:get({This, mappedList})).

getMappedInput(This, Id) ->
        try
        MappingInputCanBeNullList = (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):get(Target_N67816, Id) end)(erlang:get({This, hashtable})),
        case (MappingInputCanBeNullList =:= undefined) of
            true ->
            List = 'BasicArrayListD':new(),
            (fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):put(Target_N67935, Id, List) end)(erlang:get({This, hashtable})),
            throw({'$return', List});
            false -> ok
        end,
        MappingInputCanBeNullList
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getHashtable(This) ->
        erlang:get({This, hashtable}).

