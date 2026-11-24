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
% package org.allbinary.data.tables.user.commerce.inventory.item.customs
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.customs').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CustomItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['CustomItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, tableName}, "customitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'InventoryDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66329) -> (get({Target_N66329, '$class'})):contains(Target_N66329, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (get({Target_N66459, '$class'})):contains(Target_N66459, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, get({get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66702) -> (get({Target_N66702, '$class'})):contains(Target_N66702, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66843) -> (get({Target_N66843, '$class'})):contains(Target_N66843, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67086) -> (get({Target_N67086, '$class'})):append(Target_N67086, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67093) -> (get({Target_N67093, '$class'})):append(Target_N67093, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67100) -> (get({Target_N67100, '$class'})):append(Target_N67100, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67107) -> (get({Target_N67107, '$class'})):append(Target_N67107, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67114) -> (get({Target_N67114, '$class'})):append(Target_N67114, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67121) -> (get({Target_N67121, '$class'})):append(Target_N67121, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67128) -> (get({Target_N67128, '$class'})):append(Target_N67128, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67135) -> (get({Target_N67135, '$class'})):append(Target_N67135, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67142) -> (get({Target_N67142, '$class'})):append(Target_N67142, get(allbinary_java:static_key('CustomItemData', 'PACKAGE'))) end)((fun(Target_N67149) -> (get({Target_N67149, '$class'})):append(Target_N67149, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67156) -> (get({Target_N67156, '$class'})):append(Target_N67156, get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)((fun(Target_N67163) -> (get({Target_N67163, '$class'})):append(Target_N67163, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67170) -> (get({Target_N67170, '$class'})):append(Target_N67170, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67177) -> (get({Target_N67177, '$class'})):append(Target_N67177, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N67184) -> (get({Target_N67184, '$class'})):append(Target_N67184, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({get({This, basicItemData}), 'ID'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

