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
% package org.allbinary.data.tables.user.commerce.inventory.item.permissions
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PermissionItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.permissions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PermissionItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['PermissionItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, tableName}, "permissionitems"),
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
            case (fun(Target_N66304) -> (get({Target_N66304, '$class'})):contains(Target_N66304, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66434) -> (get({Target_N66434, '$class'})):contains(Target_N66434, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, get({get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66677) -> (get({Target_N66677, '$class'})):contains(Target_N66677, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66818) -> (get({Target_N66818, '$class'})):contains(Target_N66818, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67061) -> (get({Target_N67061, '$class'})):append(Target_N67061, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67068) -> (get({Target_N67068, '$class'})):append(Target_N67068, get({'EntryData':getInstance(), 'ENABLE'})) end)((fun(Target_N67075) -> (get({Target_N67075, '$class'})):append(Target_N67075, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67082) -> (get({Target_N67082, '$class'})):append(Target_N67082, get({get({This, basicItemData}), 'NUMBER'})) end)((fun(Target_N67089) -> (get({Target_N67089, '$class'})):append(Target_N67089, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67096) -> (get({Target_N67096, '$class'})):append(Target_N67096, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67103) -> (get({Target_N67103, '$class'})):append(Target_N67103, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N67110) -> (get({Target_N67110, '$class'})):append(Target_N67110, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})))))))))),
        (fun(Target_N67331) -> (get({Target_N67331, '$class'})):append(Target_N67331, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67338) -> (get({Target_N67338, '$class'})):append(Target_N67338, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67345) -> (get({Target_N67345, '$class'})):append(Target_N67345, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67352) -> (get({Target_N67352, '$class'})):append(Target_N67352, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67359) -> (get({Target_N67359, '$class'})):append(Target_N67359, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67366) -> (get({Target_N67366, '$class'})):append(Target_N67366, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67373) -> (get({Target_N67373, '$class'})):append(Target_N67373, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67380) -> (get({Target_N67380, '$class'})):append(Target_N67380, " DECIMAL (11,2) NOT NULL,") end)((fun(Target_N67387) -> (get({Target_N67387, '$class'})):append(Target_N67387, get({get({This, basicItemData}), 'PRICE'})) end)((fun(Target_N67394) -> (get({Target_N67394, '$class'})):append(Target_N67394, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67401) -> (get({Target_N67401, '$class'})):append(Target_N67401, get(allbinary_java:static_key('PermissionItemData', 'END_TIME'))) end)((fun(Target_N67408) -> (get({Target_N67408, '$class'})):append(Target_N67408, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67415) -> (get({Target_N67415, '$class'})):append(Target_N67415, get(allbinary_java:static_key('PermissionItemData', 'START_TIME'))) end)((fun(Target_N67422) -> (get({Target_N67422, '$class'})):append(Target_N67422, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67429) -> (get({Target_N67429, '$class'})):append(Target_N67429, get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR'))) end)((fun(Target_N67436) -> (get({Target_N67436, '$class'})):append(Target_N67436, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67443) -> (get({Target_N67443, '$class'})):append(Target_N67443, get(allbinary_java:static_key('PermissionItemData', 'TYPE'))) end)((fun(Target_N67450) -> (get({Target_N67450, '$class'})):append(Target_N67450, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67457) -> (get({Target_N67457, '$class'})):append(Target_N67457, get(allbinary_java:static_key('PermissionItemData', 'WHAT'))) end)((fun(Target_N67464) -> (get({Target_N67464, '$class'})):append(Target_N67464, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('PermissionItemData', 'WHO'))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({get({This, basicItemData}), 'ID'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

