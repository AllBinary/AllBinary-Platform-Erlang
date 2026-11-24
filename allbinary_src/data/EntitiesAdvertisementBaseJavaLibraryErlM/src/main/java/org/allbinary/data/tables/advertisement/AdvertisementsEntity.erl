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
% package org.allbinary.data.tables.advertisement
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.advertisement.AdvertisementData
% import org.allbinary.business.advertisement.AdvertisementInterface
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdvertisementsEntity').
-allbinary_package('org.allbinary.data.tables.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['AdvertisementsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, tableName}, "advertisements"),
    put({This, '_INDEX'}, "_index"),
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
            case (fun(Target_N66351) -> (get({Target_N66351, '$class'})):contains(Target_N66351, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66492) -> (get({Target_N66492, '$class'})):contains(Target_N66492, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66708) -> (get({Target_N66708, '$class'})):createHashMap(Target_N66708) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (get({HashMapVector, '$class'})):get(HashMapVector, Index)
        end, lists:seq(0, Size - 1)),
        Vector;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

get(This, StoreName, AdvertismentName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(AdvertismentName) orelse AdvertismentName =:= undefined) ->
        KeysAndValues = (fun(Target_N67154) -> (get({Target_N67154, '$class'})):createHashMap(Target_N67154) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'AdvertisementData':getInstance(), 'NAME'}), AdvertismentName),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        undefined;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

createTableStatement(This) ->
        AdvertisementData = 'AdvertisementData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})),
        (fun(Target_N67565) -> (get({Target_N67565, '$class'})):append(Target_N67565, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67572) -> (get({Target_N67572, '$class'})):append(Target_N67572, get({AdvertisementData, 'DESCRIPTION'})) end)((fun(Target_N67579) -> (get({Target_N67579, '$class'})):append(Target_N67579, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67586) -> (get({Target_N67586, '$class'})):append(Target_N67586, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67593) -> (get({Target_N67593, '$class'})):append(Target_N67593, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67600) -> (get({Target_N67600, '$class'})):append(Target_N67600, get({AdvertisementData, 'NAME'})) end)((fun(Target_N67607) -> (get({Target_N67607, '$class'})):append(Target_N67607, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67614) -> (get({Target_N67614, '$class'})):append(Target_N67614, get({This, '_INDEX'})) end)((fun(Target_N67621) -> (get({Target_N67621, '$class'})):append(Target_N67621, get({AdvertisementData, 'NAME'})) end)((fun(Target_N67628) -> (get({Target_N67628, '$class'})):append(Target_N67628, get({get({This, sqlStrings}), 'START'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)))))))))))),
        (fun(Target_N67884) -> (get({Target_N67884, '$class'})):append(Target_N67884, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67891) -> (get({Target_N67891, '$class'})):append(Target_N67891, get({AdvertisementData, 'NAME'})) end)((fun(Target_N67898) -> (get({Target_N67898, '$class'})):append(Target_N67898, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67905) -> (get({Target_N67905, '$class'})):append(Target_N67905, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67912) -> (get({Target_N67912, '$class'})):append(Target_N67912, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67919) -> (get({Target_N67919, '$class'})):append(Target_N67919, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67926) -> (get({Target_N67926, '$class'})):append(Target_N67926, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67933) -> (get({Target_N67933, '$class'})):append(Target_N67933, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('DynamicObjectData', 'NAME'))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({'EntryData':getInstance(), 'ID'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({'EntryData':getInstance(), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

