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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "permissionitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'InventoryDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):contains(Target_N66304, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):putF(Target_N66363, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):contains(Target_N66434, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):put(Target_N66493, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):contains(Target_N66677, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):putF(Target_N66736, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):contains(Target_N66818, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):put(Target_N66877, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):append(Target_N67061, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):append(Target_N67068, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):append(Target_N67075, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):append(Target_N67082, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'})) end)((fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):append(Target_N67089, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):append(Target_N67096, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):append(Target_N67103, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):append(Target_N67110, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})))))))))),
        (fun(Target_N67331) -> (erlang:get({Target_N67331, '$class'})):append(Target_N67331, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67338) -> (erlang:get({Target_N67338, '$class'})):append(Target_N67338, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):append(Target_N67345, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):append(Target_N67352, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):append(Target_N67359, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):append(Target_N67366, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):append(Target_N67373, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67380) -> (erlang:get({Target_N67380, '$class'})):append(Target_N67380, " DECIMAL (11,2) NOT NULL,") end)((fun(Target_N67387) -> (erlang:get({Target_N67387, '$class'})):append(Target_N67387, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})) end)((fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):append(Target_N67394, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):append(Target_N67401, erlang:get(allbinary_java:static_key('PermissionItemData', 'END_TIME'))) end)((fun(Target_N67408) -> (erlang:get({Target_N67408, '$class'})):append(Target_N67408, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67415) -> (erlang:get({Target_N67415, '$class'})):append(Target_N67415, erlang:get(allbinary_java:static_key('PermissionItemData', 'START_TIME'))) end)((fun(Target_N67422) -> (erlang:get({Target_N67422, '$class'})):append(Target_N67422, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67429) -> (erlang:get({Target_N67429, '$class'})):append(Target_N67429, erlang:get(allbinary_java:static_key('PermissionItemData', 'REMOTE_ADDR'))) end)((fun(Target_N67436) -> (erlang:get({Target_N67436, '$class'})):append(Target_N67436, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67443) -> (erlang:get({Target_N67443, '$class'})):append(Target_N67443, erlang:get(allbinary_java:static_key('PermissionItemData', 'TYPE'))) end)((fun(Target_N67450) -> (erlang:get({Target_N67450, '$class'})):append(Target_N67450, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67457) -> (erlang:get({Target_N67457, '$class'})):append(Target_N67457, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHAT'))) end)((fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):append(Target_N67464, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('PermissionItemData', 'WHO'))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({erlang:get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

