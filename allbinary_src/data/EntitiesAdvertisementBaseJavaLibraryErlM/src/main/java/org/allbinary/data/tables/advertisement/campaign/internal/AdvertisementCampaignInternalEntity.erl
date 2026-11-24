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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "adCampaignInternal"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, get({'StoreFrontData':getInstance(), 'NAME'}), Value),
            case (fun(Target_N66443) -> (get({Target_N66443, '$class'})):contains(Target_N66443, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66584) -> (get({Target_N66584, '$class'})):contains(Target_N66584, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

getCampaignsInStore(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66800) -> (get({Target_N66800, '$class'})):createHashMap(Target_N66800) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (get({HashMapVector, '$class'})):get(HashMapVector, Index),
            case (HashMap =/= undefined) of
                true ->
                (get({Vector, '$class'})):add(Vector, 'AdvertisementCampaign':new(HashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        'AdvertisementCampaigns':new(Vector);
getCampaignsInStore(This, Argument1) ->
    'AbSqlBean':getCampaignsInStore(This, Argument1).

get(This, StoreName, Name) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        try
        KeysAndValues = (fun(Target_N67354) -> (get({Target_N67354, '$class'})):createHashMap(Target_N67354) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'AdvertisementCampaignData':getInstance(), 'NAME'}), Name),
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
        'AbSqlBean':updateWhere(This, get({(fun(Target_N67722) -> (get({Target_N67722, '$class'})):getInstance(Target_N67722) end)('EntryData':getInstance()), 'ID'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({(fun(Target_N67774) -> (get({Target_N67774, '$class'})):getInstance(Target_N67774) end)('EntryData':getInstance()), 'ID'})), UpdatedValues).

createTableStatement(This) ->
        EntryData = (fun(Target_N67877) -> (get({Target_N67877, '$class'})):getInstance(Target_N67877) end)('EntryData':getInstance()),
        AdvertisementCampaignData = 'AdvertisementCampaignData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'START'})),
        (fun(Target_N68120) -> (get({Target_N68120, '$class'})):append(Target_N68120, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N68127) -> (get({Target_N68127, '$class'})):append(Target_N68127, get({EntryData, 'ID'})) end)((fun(Target_N68134) -> (get({Target_N68134, '$class'})):append(Target_N68134, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N68141) -> (get({Target_N68141, '$class'})):append(Target_N68141, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68148) -> (get({Target_N68148, '$class'})):append(Target_N68148, get({EntryData, 'LASTMODIFIED'})) end)((fun(Target_N68155) -> (get({Target_N68155, '$class'})):append(Target_N68155, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68162) -> (get({Target_N68162, '$class'})):append(Target_N68162, get({EntryData, 'TIMECREATED'})) end)((fun(Target_N68169) -> (get({Target_N68169, '$class'})):append(Target_N68169, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68176) -> (get({Target_N68176, '$class'})):append(Target_N68176, get({'TimeData':getInstance(), 'END'})) end)((fun(Target_N68183) -> (get({Target_N68183, '$class'})):append(Target_N68183, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68190) -> (get({Target_N68190, '$class'})):append(Target_N68190, get({'TimeData':getInstance(), 'START'})) end)((fun(Target_N68197) -> (get({Target_N68197, '$class'})):append(Target_N68197, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N68204) -> (get({Target_N68204, '$class'})):append(Target_N68204, get({AdvertisementCampaignData, 'CONFIG'})) end)((fun(Target_N68211) -> (get({Target_N68211, '$class'})):append(Target_N68211, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68218) -> (get({Target_N68218, '$class'})):append(Target_N68218, get({AdvertisementCampaignData, 'DESCRIPTION'})) end)((fun(Target_N68225) -> (get({Target_N68225, '$class'})):append(Target_N68225, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68232) -> (get({Target_N68232, '$class'})):append(Target_N68232, get({AdvertisementCampaignData, 'NAME'})) end)((fun(Target_N68239) -> (get({Target_N68239, '$class'})):append(Target_N68239, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68246) -> (get({Target_N68246, '$class'})):append(Target_N68246, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N68253) -> (get({Target_N68253, '$class'})):append(Target_N68253, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({EntryData, 'ID'})))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

