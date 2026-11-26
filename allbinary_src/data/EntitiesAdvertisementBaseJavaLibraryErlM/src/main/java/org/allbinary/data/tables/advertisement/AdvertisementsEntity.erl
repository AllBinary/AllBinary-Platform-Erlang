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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "advertisements"),
    erlang:put({This, '_INDEX'}, "_index"),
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
            case (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):contains(Target_N66351, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):putF(Target_N66410, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66492) -> (erlang:get({Target_N66492, '$class'})):contains(Target_N66492, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66551) -> (erlang:get({Target_N66551, '$class'})):put(Target_N66551, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        KeysAndValues = (fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):createHashMap(Target_N66708) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
        Vector = 'BasicArrayListD':new(),
        Size = (erlang:get({HashMapVector, '$class'})):size(HashMapVector),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({HashMapVector, '$class'})):get(HashMapVector, Index)
        end, lists:seq(0, Size - 1)),
        Vector;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

get(This, StoreName, AdvertismentName) when (is_list(StoreName) orelse StoreName =:= undefined), (is_list(AdvertismentName) orelse AdvertismentName =:= undefined) ->
        KeysAndValues = (fun(Target_N67154) -> (erlang:get({Target_N67154, '$class'})):createHashMap(Target_N67154) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'AdvertisementData':getInstance(), 'NAME'}), AdvertismentName),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        undefined;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

createTableStatement(This) ->
        AdvertisementData = 'AdvertisementData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (fun(Target_N67565) -> (erlang:get({Target_N67565, '$class'})):append(Target_N67565, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):append(Target_N67572, erlang:get({AdvertisementData, 'DESCRIPTION'})) end)((fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):append(Target_N67579, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67586) -> (erlang:get({Target_N67586, '$class'})):append(Target_N67586, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N67593) -> (erlang:get({Target_N67593, '$class'})):append(Target_N67593, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67600) -> (erlang:get({Target_N67600, '$class'})):append(Target_N67600, erlang:get({AdvertisementData, 'NAME'})) end)((fun(Target_N67607) -> (erlang:get({Target_N67607, '$class'})):append(Target_N67607, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):append(Target_N67614, erlang:get({This, '_INDEX'})) end)((fun(Target_N67621) -> (erlang:get({Target_N67621, '$class'})):append(Target_N67621, erlang:get({AdvertisementData, 'NAME'})) end)((fun(Target_N67628) -> (erlang:get({Target_N67628, '$class'})):append(Target_N67628, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)))))))))))),
        (fun(Target_N67884) -> (erlang:get({Target_N67884, '$class'})):append(Target_N67884, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):append(Target_N67891, erlang:get({AdvertisementData, 'NAME'})) end)((fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):append(Target_N67898, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):append(Target_N67905, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):append(Target_N67912, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67919) -> (erlang:get({Target_N67919, '$class'})):append(Target_N67919, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):append(Target_N67926, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67933) -> (erlang:get({Target_N67933, '$class'})):append(Target_N67933, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        ReturnStr = 'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)),
        ReturnStr.

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({'EntryData':getInstance(), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'EntryData':getInstance(), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

insert(This, Values) ->
        'AbSqlBean':insert(This, Values).

