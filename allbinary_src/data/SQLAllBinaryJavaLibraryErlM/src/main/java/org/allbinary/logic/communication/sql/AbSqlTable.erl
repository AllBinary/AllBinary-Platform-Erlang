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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, tableName, undefined),
    erlang:put({This, 'METHOD_CREATED_TABLE'}, "createTable()"),
    erlang:put({This, 'METHOD_DROP_TABLE'}, "dropTable()"),
    erlang:put({This, 'TABLE_CREATION_SUCCESS'}, "Table Creation Successful: "),
    erlang:put({This, 'DROPPED_SUCCESS'}, " Dropped Successfully"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlBasic':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

setTableName(This, TableName) when (is_list(TableName) orelse TableName =:= undefined) ->
        erlang:put({This, tableName}, TableName);
setTableName(This, Argument1) ->
    'AbSqlBasic':setTableName(This, Argument1).

getTableName(This) ->
        erlang:get({This, tableName}).

createTable(This, Data) when (is_list(Data) orelse Data =:= undefined) ->
        try
        try
            (erlang:get({This, '$class'})):executeSQLStatement(This, Data),
            case (fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):contains(Target_N66212, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66271) -> (erlang:get({Target_N66271, '$class'})):putF(Target_N66271, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'TABLE_CREATION_SUCCESS'}), erlang:get({This, tableName})]), " with statement: "]), Data]), This, erlang:get({This, 'METHOD_CREATED_TABLE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, tableName}), erlang:get({erlang:get({This, sqlStrings}), 'CREATE_RETURN'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):contains(Target_N66414, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):put(Target_N66473, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Table Creation Failed: ", erlang:get({This, tableName})]), " with statement: "]), Data]), This, erlang:get({This, 'METHOD_CREATED_TABLE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Create ", erlang:get({This, tableName})]), " table."])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
createTable(This, Argument1) ->
    'AbSqlBasic':createTable(This, Argument1).

dropTable(This) ->
        try
        SqlStatement = allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'DROP_TABLE'}), erlang:get({This, tableName})]),
        try
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N66771) -> (erlang:get({Target_N66771, '$class'})):contains(Target_N66771, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):putF(Target_N66830, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_DROP_TABLE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, tableName}), erlang:get({This, 'DROPPED_SUCCESS'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):contains(Target_N66937, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):put(Target_N66996, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_DROP_TABLE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([allbinary_java:string_concat(["Failed to Drop ", erlang:get({This, tableName})]), " table."])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

