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
% package org.allbinary.business.init
% import java.sql.Connection
% import java.sql.DriverManager
% import java.sql.ResultSet
% import java.sql.ResultSetMetaData
% import java.sql.SQLException
% import java.sql.Statement
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.init.db.DatabaseConnectionInfoInterface
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.communication.sql.SqlStrings
% import org.allbinary.logic.communication.sql.SqlTypeStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('InitSql').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, sqlTypeStrings}, 'SqlTypeStrings':getInstance()),
    erlang:put({This, sqlStrings}, 'SqlStrings':getInstance()),
    erlang:put({This, stdUtil}, 'StdUtil':getInstance()),
    erlang:put({This, 'INSERT'}, "insert"),
    erlang:put({This, 'UPDATE'}, "update"),
    allbinary_java:init_field(This, databaseConnectionInfoInterface, undefined),
    allbinary_java:init_field(This, userid, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, tableName, undefined),
    allbinary_java:init_field(This, conn, undefined),
    allbinary_java:init_field(This, useridAndPassword, false),
    erlang:put({This, 'SUCCESS_SQL_STATEMENT'}, "Success\nSQL Statement: "),
    erlang:put({This, 'FAILED_SQL_STATEMENT'}, "Failed\nSQL Statement: "),
    erlang:put({This, 'INIT_SQL'}, "InitSql"),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'EQUAL_QUOTE'}, "=\""),
    erlang:put({This, 'METHOD_GET_ROW'}, "getRow()"),
    erlang:put({This, 'METHOD_UPDATE_WHERE'}, "updateWhere()"),
    erlang:put({This, 'ROW_VALUE_LABEL'}, "Row Value: "),
    erlang:put({This, 'NO_RESULTS_IN_RESULT_SET'}, "No Results in ResultSet"),
    erlang:put({This, 'INSERT_END'}, "')"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setDatabaseConnectionInfoInterface(This, DatabaseConnectionInfoInterface).

setTable(This, TableName) when (is_list(TableName) orelse TableName =:= undefined) ->
        erlang:put({This, tableName}, TableName).

setDatabaseConnectionInfoInterface(This, DatabaseConnectionInfoInterface) ->
        erlang:put({This, databaseConnectionInfoInterface}, DatabaseConnectionInfoInterface).

createTable(This, TableData) when (is_list(TableData) orelse TableData =:= undefined) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Creating Table: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, TableData),
            'PreLogUtil':put((erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({This, 'INIT_SQL'}), "createTable()"),
            (erlang:get({This, '$class'})):executeSQLStatement(This, TableData),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):contains(Target_N67559, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'INIT_SQL'}), "createTable()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

dropTable(This) ->
        try
        SqlStatement = allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'DROP_TABLE'}), erlang:get({This, tableName})]),
        try
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):contains(Target_N67875, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'INIT_SQL'}), "dropTables()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRow(This, KeysAndValues) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        try
            erlang:put({local, ?MODULE, 'N68044', result}, undefined),
            Set = (erlang:get({KeysAndValues, '$class'})):keySet(KeysAndValues),
            KeyArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            lists:foreach(fun(I) ->
                Key = array:get(I, KeyArray),
                Value = allbinary_java:to_string((erlang:get({KeysAndValues, '$class'})):get(KeysAndValues, Key)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, Value)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (I < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N68880) -> (erlang:get({Target_N68880, '$class'})):contains(Target_N68880, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put(allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}), SqlStatement]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_GET_ROW'}));
                false -> ok
            end,
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N68044', result}, (fun(Target_N69131) -> (erlang:get({Target_N69131, '$class'})):createHashMap(Target_N69131) end)(erlang:get({This, stdUtil}))),
                ColumnCount = (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData),
                lists:foreach(fun(Index) ->
                    ColumnName = (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index),
                    Field = (erlang:get({Rset, '$class'})):getString(Rset, ColumnName),
                    (fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):put(Target_N69311, ColumnName, Field) end)(erlang:get({local, ?MODULE, 'N68044', result}))
                end, lists:seq(1, ColumnCount)),
                case (fun(Target_N69416) -> (erlang:get({Target_N69416, '$class'})):contains(Target_N69416, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put(allbinary_java:string_concat([erlang:get({This, 'ROW_VALUE_LABEL'}), (fun(Target_N69507) -> (erlang:get({Target_N69507, '$class'})):toString(Target_N69507) end)(erlang:get({local, ?MODULE, 'N68044', result}))]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_GET_ROW'}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N68044', result})}),
                Loop();
            false -> ok end end)(),
            case (fun(Target_N69586) -> (erlang:get({Target_N69586, '$class'})):contains(Target_N69586, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put(erlang:get({This, 'NO_RESULTS_IN_RESULT_SET'}), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_GET_ROW'}));
                false -> ok
            end,
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69723) -> (erlang:get({Target_N69723, '$class'})):contains(Target_N69723, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), StringBuffer]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_GET_ROW'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateWhere(This, Key, Value, UpdatedKeyValuePairs) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'UPDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SET'})),
        try
            ColumnArray = (fun(Target_N70114) -> (erlang:get({Target_N70114, '$class'})):toArray(Target_N70114) end)((erlang:get({UpdatedKeyValuePairs, '$class'})):keySet(UpdatedKeyValuePairs)),
            Size = array:size(ColumnArray),
            lists:foreach(fun(I) ->
                ColumnName = (fun(Target_N70217) -> (erlang:get({Target_N70217, '$class'})):toString(Target_N70217) end)(array:get(I, ColumnArray)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EQUAL_QUOTE'})),
                erlang:put({local, ?MODULE, 'N69930', columnValue}, (erlang:get({UpdatedKeyValuePairs, '$class'})):get(UpdatedKeyValuePairs, ColumnName)),
                case (erlang:get({local, ?MODULE, 'N69930', columnValue}) =:= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69930', columnValue}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                    false ->
                    ok
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, erlang:get({local, ?MODULE, 'N69930', columnValue}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (I < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'COMMA'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, Value)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N71010) -> (erlang:get({Target_N71010, '$class'})):contains(Target_N71010, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put(allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_UPDATE_WHERE'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71150) -> (erlang:get({Target_N71150, '$class'})):contains(Target_N71150, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), StringBuffer]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'METHOD_UPDATE_WHERE'}), E);
                false -> ok
            end
        end.

insert(This, Values) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'INSERT_INTO'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'VALUES'})),
        try
            Size = (erlang:get({Values, '$class'})):size(Values),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N71380', value}, (erlang:get({This, '$class'})):getValue(This, (erlang:get({Values, '$class'})):get(Values, I))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N71380', value})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SINGLE_QUOTE_COMMA_SEP'}))
            end, lists:seq(0, (Size - 1) - 1)),
            erlang:put({local, ?MODULE, 'N71380', value}, (erlang:get({This, '$class'})):getValue(This, (erlang:get({Values, '$class'})):get(Values, ((erlang:get({Values, '$class'})):size(Values) - 1)))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N71380', value})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'INSERT_END'})),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N72098) -> (erlang:get({Target_N72098, '$class'})):contains(Target_N72098, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put(allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'INSERT'}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72238) -> (erlang:get({Target_N72238, '$class'})):contains(Target_N72238, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), erlang:get({This, 'INIT_SQL'}), erlang:get({This, 'INSERT'}), E);
                false -> ok
            end
        end.

getValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        case (fun(Target_N72449) -> (erlang:get({Target_N72449, '$class'})):isEmpty(Target_N72449, Value) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})});
            false ->
            throw({'$return', Value})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception, SQLException
executeSQLStatement(This, Statement) when (is_list(Statement) orelse Statement =:= undefined) ->
        try
        try
            case (erlang:get({This, conn}) =:= undefined) of
                true ->
                (erlang:get({This, '$class'})):initialize(This);
                false -> ok
            end,
            Stmt = (fun(Target_N72652) -> (erlang:get({Target_N72652, '$class'})):createStatement(Target_N72652) end)(erlang:get({This, conn})),
            (erlang:get({Stmt, '$class'})):execute(Stmt, Statement),
            Rset = (erlang:get({Stmt, '$class'})):getResultSet(Stmt),
            (erlang:get({Stmt, '$class'})):close(Stmt),
            throw({'$return', Rset})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72812) -> (erlang:get({Target_N72812, '$class'})):contains(Target_N72812, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'INIT_SQL'}), "executeSQLStatement()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws SQLException
createConnection(This) ->
        try
            case (erlang:get({This, useridAndPassword}) =:= true) of
                true ->
                erlang:put({This, conn}, 'DriverManager':getConnection((fun(Target_N73336) -> (erlang:get({Target_N73336, '$class'})):getUrl(Target_N73336) end)(erlang:get({This, databaseConnectionInfoInterface})), erlang:get({This, userid}), erlang:get({This, password})));
                false ->
                erlang:put({This, conn}, 'DriverManager':getConnection((fun(Target_N73271) -> (erlang:get({Target_N73271, '$class'})):getUrl(Target_N73271) end)(erlang:get({This, databaseConnectionInfoInterface}))))
            end
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'INIT_SQL'}), "createConnection()", Se),
            erlang:error(Se)
        end.

% throws Exception
initialize(This) ->
        try
            try
                JdbcDriver = (fun(Target_N73562) -> (erlang:get({Target_N73562, '$class'})):getJdbcDriver(Target_N73562) end)(erlang:get({This, databaseConnectionInfoInterface})),
                'PreLogUtil':put((fun(Target_N73617) -> (erlang:get({Target_N73617, '$class'})):toString(Target_N73617) end)((fun(Target_N73624) -> (erlang:get({Target_N73624, '$class'})):append(Target_N73624, JdbcDriver) end)((fun(Target_N73631) -> (erlang:get({Target_N73631, '$class'})):append(Target_N73631, " Driver: ") end)((fun(Target_N73638) -> (erlang:get({Target_N73638, '$class'})):append(Target_N73638, 'Class':getName(erlang:get({erlang:get({This, databaseConnectionInfoInterface}), '$class'}))) end)((fun(Target_N73645) -> (erlang:get({Target_N73645, '$class'})):append(Target_N73645, "Loading DbConnnectionInfo: ") end)('StringMaker':new()))))), erlang:get({This, 'INIT_SQL'}), "initialize()"),
                (fun(Target_N73745) -> (erlang:get({Target_N73745, '$class'})):newInstance(Target_N73745) end)('Class':forName(JdbcDriver))
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N73796) -> (erlang:get({Target_N73796, '$class'})):contains(Target_N73796, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':putOE(allbinary_java:string_concat(["LoadDriver Failed: ", (fun(Target_N73880) -> (erlang:get({Target_N73880, '$class'})):getJdbcDriver(Target_N73880) end)(erlang:get({This, databaseConnectionInfoInterface}))]), erlang:get({This, 'INIT_SQL'}), "initialize()", E);
                    false -> ok
                end,
                erlang:error(E)
            end,
            case ((erlang:get({This, userid}) =:= undefined) andalso (erlang:get({This, password}) =:= undefined)) of
                true ->
                erlang:put({This, useridAndPassword}, true);
                false -> ok
            end,
            (erlang:get({This, '$class'})):createConnection(This)
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            case (fun(Target_N74071) -> (erlang:get({Target_N74071, '$class'})):contains(Target_N74071, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'INIT_SQL'}), "initialize()", Se);
                false -> ok
            end,
            erlang:error(Se)
        end.

getDatabaseConnectionInfoInterface(This) ->
        erlang:get({This, databaseConnectionInfoInterface}).

