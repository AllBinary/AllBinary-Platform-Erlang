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
% package org.allbinary.data.tables.advertisement.campaign.internal
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaign
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaigns
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.time.TimeData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdvertisementCampaignInternalEntity').
-allbinary_package('org.allbinary.data.tables.advertisement.campaign.internal').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementCampaignInternalEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['AdvertisementCampaignInternalEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "adCampaignInternal"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), Value),
            case (fun(Target_N66443) -> (erlang:get({Target_N66443, '$class'})):contains(Target_N66443, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66502) -> (erlang:get({Target_N66502, '$class'})):putF(Target_N66502, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):contains(Target_N66584, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66643) -> (erlang:get({Target_N66643, '$class'})):put(Target_N66643, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

getCampaignsInStore(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):createHashMap(Target_N66800) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (erlang:get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({HashMapVector, '$class'})):get(HashMapVector, Index),
            case (HashMap =/= undefined) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, 'AdvertisementCampaign':new(HashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        'AdvertisementCampaigns':new(Vector);
getCampaignsInStore(This, Argument1) ->
    'AbSqlBean':getCampaignsInStore(This, Argument1).

get(This, StoreName, Name) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        try
        KeysAndValues = (fun(Target_N67354) -> (erlang:get({Target_N67354, '$class'})):createHashMap(Target_N67354) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'AdvertisementCampaignData':getInstance(), 'NAME'}), Name),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        case (HashMap =/= undefined) of
            true ->
            throw({'$return', 'AdvertisementCampaign':new(HashMap)});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({(fun(Target_N67722) -> (erlang:get({Target_N67722, '$class'})):getInstance(Target_N67722) end)('EntryData':getInstance()), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({(fun(Target_N67774) -> (erlang:get({Target_N67774, '$class'})):getInstance(Target_N67774) end)('EntryData':getInstance()), 'ID'})), UpdatedValues).

createTableStatement(This) ->
        EntryData = (fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):getInstance(Target_N67877) end)('EntryData':getInstance()),
        AdvertisementCampaignData = 'AdvertisementCampaignData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (fun(Target_N68120) -> (erlang:get({Target_N68120, '$class'})):append(Target_N68120, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N68127) -> (erlang:get({Target_N68127, '$class'})):append(Target_N68127, erlang:get({EntryData, 'ID'})) end)((fun(Target_N68134) -> (erlang:get({Target_N68134, '$class'})):append(Target_N68134, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N68141) -> (erlang:get({Target_N68141, '$class'})):append(Target_N68141, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68148) -> (erlang:get({Target_N68148, '$class'})):append(Target_N68148, erlang:get({EntryData, 'LASTMODIFIED'})) end)((fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):append(Target_N68155, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68162) -> (erlang:get({Target_N68162, '$class'})):append(Target_N68162, erlang:get({EntryData, 'TIMECREATED'})) end)((fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):append(Target_N68169, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):append(Target_N68176, erlang:get({'TimeData':getInstance(), 'END'})) end)((fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):append(Target_N68183, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68190) -> (erlang:get({Target_N68190, '$class'})):append(Target_N68190, erlang:get({'TimeData':getInstance(), 'START'})) end)((fun(Target_N68197) -> (erlang:get({Target_N68197, '$class'})):append(Target_N68197, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N68204) -> (erlang:get({Target_N68204, '$class'})):append(Target_N68204, erlang:get({AdvertisementCampaignData, 'CONFIG'})) end)((fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):append(Target_N68211, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):append(Target_N68218, erlang:get({AdvertisementCampaignData, 'DESCRIPTION'})) end)((fun(Target_N68225) -> (erlang:get({Target_N68225, '$class'})):append(Target_N68225, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):append(Target_N68232, erlang:get({AdvertisementCampaignData, 'NAME'})) end)((fun(Target_N68239) -> (erlang:get({Target_N68239, '$class'})):append(Target_N68239, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68246) -> (erlang:get({Target_N68246, '$class'})):append(Target_N68246, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N68253) -> (erlang:get({Target_N68253, '$class'})):append(Target_N68253, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({EntryData, 'ID'})))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

