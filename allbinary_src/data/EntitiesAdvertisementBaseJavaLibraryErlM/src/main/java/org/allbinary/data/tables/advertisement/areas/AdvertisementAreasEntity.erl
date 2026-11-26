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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "advertisements"),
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
            'AbSqlBean':deleteWhere(This, erlang:get({'EntryData':getInstance(), 'ID'}), Value),
            case (fun(Target_N66373) -> (erlang:get({Target_N66373, '$class'})):contains(Target_N66373, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66432) -> (erlang:get({Target_N66432, '$class'})):putF(Target_N66432, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):contains(Target_N66514, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):put(Target_N66573, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

% throws Exception
get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):createHashMap(Target_N66730) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (erlang:get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({HashMapVector, '$class'})):get(HashMapVector, Index),
            case (HashMap =/= undefined) of
                true ->
                (erlang:get({Vector, '$class'})):add(Vector, 'AdvertisementArea':new(HashMap));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        Vector;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

% throws Exception
get(This, StoreName, AdvertisementAreaName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(AdvertisementAreaName) orelse AdvertisementAreaName =:= undefined) ->
        try
        KeysAndValues = (fun(Target_N67276) -> (erlang:get({Target_N67276, '$class'})):createHashMap(Target_N67276) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'AdvertisementAreaData':getInstance(), 'NAME'}), AdvertisementAreaName),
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
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (fun(Target_N67836) -> (erlang:get({Target_N67836, '$class'})):append(Target_N67836, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):append(Target_N67843, erlang:get({AdvertisementAreaData, 'NAME'})) end)((fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):append(Target_N67850, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):append(Target_N67857, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):append(Target_N67864, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):append(Target_N67871, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67878) -> (erlang:get({Target_N67878, '$class'})):append(Target_N67878, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67885) -> (erlang:get({Target_N67885, '$class'})):append(Target_N67885, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67892) -> (erlang:get({Target_N67892, '$class'})):append(Target_N67892, erlang:get({'AdvertisementCampaignData':getInstance(), 'NAME'})) end)((fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):append(Target_N67899, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N67906) -> (erlang:get({Target_N67906, '$class'})):append(Target_N67906, erlang:get({AdvertisementAreaData, 'CONSTRAINTS'})) end)((fun(Target_N67913) -> (erlang:get({Target_N67913, '$class'})):append(Target_N67913, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67920) -> (erlang:get({Target_N67920, '$class'})):append(Target_N67920, erlang:get({AdvertisementAreaData, 'DESCRIPTION'})) end)((fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):append(Target_N67927, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67934) -> (erlang:get({Target_N67934, '$class'})):append(Target_N67934, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67941) -> (erlang:get({Target_N67941, '$class'})):append(Target_N67941, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({AdvertisementAreaData, 'NAME'})))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({'AdvertisementAreaData':getInstance(), 'NAME'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'AdvertisementAreaData':getInstance(), 'NAME'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

