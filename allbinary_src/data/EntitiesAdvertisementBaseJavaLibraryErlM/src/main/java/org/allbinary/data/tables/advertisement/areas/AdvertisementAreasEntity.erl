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
% package org.allbinary.data.tables.advertisement.areas
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.advertisement.area.AdvertisementArea
% import org.allbinary.business.advertisement.area.AdvertisementAreaData
% import org.allbinary.business.advertisement.area.AdvertisementAreaInterface
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdvertisementAreasEntity').
-allbinary_package('org.allbinary.data.tables.advertisement.areas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementAreasEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['AdvertisementAreasEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "advertisements"),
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
            'AbSqlBean':deleteWhere(This, get({'EntryData':getInstance(), 'ID'}), Value),
            case (fun(Target_N66373) -> (get({Target_N66373, '$class'})):contains(Target_N66373, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66514) -> (get({Target_N66514, '$class'})):contains(Target_N66514, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

% throws Exception
get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66730) -> (get({Target_N66730, '$class'})):createHashMap(Target_N66730) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (get({HashMapVector, '$class'})):get(HashMapVector, Index),
            case (HashMap =/= undefined) of
                true ->
                (get({Vector, '$class'})):add(Vector, 'AdvertisementArea':new(HashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Vector;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

% throws Exception
get(This, StoreName, AdvertisementAreaName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(AdvertisementAreaName) orelse AdvertisementAreaName =:= undefined) ->
        try
        KeysAndValues = (fun(Target_N67276) -> (get({Target_N67276, '$class'})):createHashMap(Target_N67276) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'AdvertisementAreaData':getInstance(), 'NAME'}), AdvertisementAreaName),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        case (HashMap =/= undefined) of
            true ->
            throw({'$return', 'AdvertisementArea':new(HashMap)});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

createTableStatement(This) ->
        AdvertisementAreaData = 'AdvertisementAreaData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'START'})),
        (fun(Target_N67836) -> (get({Target_N67836, '$class'})):append(Target_N67836, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67843) -> (get({Target_N67843, '$class'})):append(Target_N67843, get({AdvertisementAreaData, 'NAME'})) end)((fun(Target_N67850) -> (get({Target_N67850, '$class'})):append(Target_N67850, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67857) -> (get({Target_N67857, '$class'})):append(Target_N67857, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67864) -> (get({Target_N67864, '$class'})):append(Target_N67864, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67871) -> (get({Target_N67871, '$class'})):append(Target_N67871, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67878) -> (get({Target_N67878, '$class'})):append(Target_N67878, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67885) -> (get({Target_N67885, '$class'})):append(Target_N67885, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67892) -> (get({Target_N67892, '$class'})):append(Target_N67892, get({'AdvertisementCampaignData':getInstance(), 'NAME'})) end)((fun(Target_N67899) -> (get({Target_N67899, '$class'})):append(Target_N67899, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N67906) -> (get({Target_N67906, '$class'})):append(Target_N67906, get({AdvertisementAreaData, 'CONSTRAINTS'})) end)((fun(Target_N67913) -> (get({Target_N67913, '$class'})):append(Target_N67913, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67920) -> (get({Target_N67920, '$class'})):append(Target_N67920, get({AdvertisementAreaData, 'DESCRIPTION'})) end)((fun(Target_N67927) -> (get({Target_N67927, '$class'})):append(Target_N67927, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67934) -> (get({Target_N67934, '$class'})):append(Target_N67934, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67941) -> (get({Target_N67941, '$class'})):append(Target_N67941, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({AdvertisementAreaData, 'NAME'})))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({'AdvertisementAreaData':getInstance(), 'NAME'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({'AdvertisementAreaData':getInstance(), 'NAME'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

