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
% package org.allbinary.logic.communication.sql
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlTable').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbSqlBasic']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBasic', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, tableName, undefined),
    put({This, 'METHOD_CREATED_TABLE'}, "createTable()"),
    put({This, 'METHOD_DROP_TABLE'}, "dropTable()"),
    put({This, 'TABLE_CREATION_SUCCESS'}, "Table Creation Successful: "),
    put({This, 'DROPPED_SUCCESS'}, " Dropped Successfully"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlBasic':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

setTableName(This, TableName) when (is_list(TableName) orelse TableName =:= undefined) ->
        put({This, tableName}, TableName);
setTableName(This, Argument1) ->
    'AbSqlBasic':setTableName(This, Argument1).

getTableName(This) ->
        get({This, tableName}).

createTable(This, Data) when (is_list(Data) orelse Data =:= undefined) ->
        try
        try
            (get({This, '$class'})):executeSQLStatement(This, Data),
            case (fun(Target_N66212) -> (get({Target_N66212, '$class'})):contains(Target_N66212, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([get({This, 'TABLE_CREATION_SUCCESS'}), get({This, tableName})]), " with statement: "]), Data]), This, get({This, 'METHOD_CREATED_TABLE'}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, tableName}), get({get({This, sqlStrings}), 'CREATE_RETURN'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66414) -> (get({Target_N66414, '$class'})):contains(Target_N66414, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Table Creation Failed: ", get({This, tableName})]), " with statement: "]), Data]), This, get({This, 'METHOD_CREATED_TABLE'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Create ", get({This, tableName})]), " table."])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
createTable(This, Argument1) ->
    'AbSqlBasic':createTable(This, Argument1).

dropTable(This) ->
        try
        SqlStatement = allbinary_java:string_concat([get({get({This, sqlStrings}), 'DROP_TABLE'}), get({This, tableName})]),
        try
            (get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N66771) -> (get({Target_N66771, '$class'})):contains(Target_N66771, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, get({This, 'METHOD_DROP_TABLE'}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, tableName}), get({This, 'DROPPED_SUCCESS'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66937) -> (get({Target_N66937, '$class'})):contains(Target_N66937, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, get({This, 'METHOD_DROP_TABLE'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Drop ", get({This, tableName})]), " table."])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

