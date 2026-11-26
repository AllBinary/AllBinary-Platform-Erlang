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
% import java.sql.ResultSet
% import java.sql.ResultSetMetaData
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlRow').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbSqlColumn']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlColumn', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'EQUAL_QUOTE'}, "=\""),
    erlang:put({This, 'ESCAPE_QUOTES'}, "\\\""),
    erlang:put({This, 'GET_ROW'}, "Row Value: "),
    erlang:put({This, 'METHOD_GET_ROW'}, "getRow()"),
    erlang:put({This, 'METHOD_GET_ROWS'}, "getRows()"),
    erlang:put({This, 'METHOD_GET_ALL_ROWS'}, "getAllRows()"),
    erlang:put({This, 'METHOD_UPDATE_WHERE'}, "updateWhere()"),
    erlang:put({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'}, "getRowsWhereBetween()"),
    erlang:put({This, 'METHOD_DELETE_WHERE'}, "deleteWhere()"),
    erlang:put({This, 'ROW_VALUE_LABEL'}, "Row Value: "),
    erlang:put({This, 'ROW_VALUES_LABEL'}, "Row Values: "),
    erlang:put({This, 'NO_RESULTS_IN_RESULT_SET'}, "No Results in ResultSet"),
    erlang:put({This, 'COLUMN_NAME_LABEL'}, "columnName: "),
    erlang:put({This, 'INSERT_END'}, "')"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlColumn':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

getValue(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        case (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):isEmpty(Target_N66677, Value) end)('StringValidationUtil':getInstance()) of
            true ->
            throw({'$return', erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})});
            false ->
            throw({'$return', Value})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getValue(This, Argument1) ->
    'AbSqlColumn':getValue(This, Argument1).

updateWhere(This, Key, Value, UpdatedKeyValuePairs) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'UPDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SET'})),
        try
            KeyArray = (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):toArray(Target_N67017) end)((erlang:get({UpdatedKeyValuePairs, '$class'})):keySet(UpdatedKeyValuePairs)),
            Size = array:size(KeyArray),
            lists:foreach(fun(I) ->
                ColumnName = (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):toString(Target_N67134) end)(array:get(I, KeyArray)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EQUAL_QUOTE'})),
                erlang:put({local, ?MODULE, 'N66819', columnValue}, (erlang:get({UpdatedKeyValuePairs, '$class'})):get(UpdatedKeyValuePairs, ColumnName)),
                case (erlang:get({local, ?MODULE, 'N66819', columnValue}) =:= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66819', columnValue}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                    false ->
                    erlang:put({local, ?MODULE, 'N66819', columnValue}, (fun(Target_N67390) -> (erlang:get({Target_N67390, '$class'})):all(Target_N67390, erlang:get({local, ?MODULE, 'N66819', columnValue})) end)('Replace':new(erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'}), erlang:get({This, 'ESCAPE_QUOTES'}))))
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, erlang:get({local, ?MODULE, 'N66819', columnValue}))),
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
            case (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):contains(Target_N68019, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):putF(Target_N68078, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_UPDATE_WHERE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68157) -> (erlang:get({Target_N68157, '$class'})):contains(Target_N68157, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68216) -> (erlang:get({Target_N68216, '$class'})):put(Target_N68216, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_UPDATE_WHERE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
updateWhere(This, Argument1, Argument2, Argument3) ->
    'AbSqlColumn':updateWhere(This, Argument1, Argument2, Argument3).

% throws Exception
updateWhere(This, WhereKeyValuePairs, UpdatedKeyValuePairs) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'UPDATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SET'})),
        try
            KeyArray = (fun(Target_N68601) -> (erlang:get({Target_N68601, '$class'})):toArray(Target_N68601) end)((erlang:get({UpdatedKeyValuePairs, '$class'})):keySet(UpdatedKeyValuePairs)),
            Size = array:size(KeyArray),
            lists:foreach(fun(I) ->
                ColumnName = (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):toString(Target_N68718) end)(array:get(I, KeyArray)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EQUAL_QUOTE'})),
                case (fun(Target_N68872) -> (erlang:get({Target_N68872, '$class'})):contains(Target_N68872, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68931) -> (erlang:get({Target_N68931, '$class'})):putF(Target_N68931, allbinary_java:string_concat([erlang:get({This, 'COLUMN_NAME_LABEL'}), ColumnName]), This, erlang:get({This, 'METHOD_UPDATE_WHERE'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68403', columnValue}, (erlang:get({UpdatedKeyValuePairs, '$class'})):get(UpdatedKeyValuePairs, ColumnName)),
                case (erlang:get({local, ?MODULE, 'N68403', columnValue}) =:= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68403', columnValue}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'}));
                    false ->
                    erlang:put({local, ?MODULE, 'N68403', columnValue}, (fun(Target_N69100) -> (erlang:get({Target_N69100, '$class'})):all(Target_N69100, erlang:get({local, ?MODULE, 'N68403', columnValue})) end)('Replace':new(erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'}), erlang:get({This, 'ESCAPE_QUOTES'}))))
                end,
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, erlang:get({local, ?MODULE, 'N68403', columnValue}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (I < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'COMMA'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
            Set = (erlang:get({WhereKeyValuePairs, '$class'})):keySet(WhereKeyValuePairs),
            KeyArray2 = (erlang:get({Set, '$class'})):toArray(Set),
            Size2 = array:size(KeyArray2),
            lists:foreach(fun(I) ->
                Key = array:get(I, KeyArray2),
                Value = (erlang:get({WhereKeyValuePairs, '$class'})):get(WhereKeyValuePairs, Key),
                begin
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, Value)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                    case (I < (Size2 - 1)) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}));
                        false -> ok
                    end
                end
            end, lists:seq(0, Size2 - 1)),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N70187) -> (erlang:get({Target_N70187, '$class'})):contains(Target_N70187, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70246) -> (erlang:get({Target_N70246, '$class'})):putF(Target_N70246, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_UPDATE_WHERE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70325) -> (erlang:get({Target_N70325, '$class'})):contains(Target_N70325, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70384) -> (erlang:get({Target_N70384, '$class'})):put(Target_N70384, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_UPDATE_WHERE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

deleteWhere(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'DELETE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
        try
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N71017) -> (erlang:get({Target_N71017, '$class'})):contains(Target_N71017, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71076) -> (erlang:get({Target_N71076, '$class'})):putF(Target_N71076, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_DELETE_WHERE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71155) -> (erlang:get({Target_N71155, '$class'})):contains(Target_N71155, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71214) -> (erlang:get({Target_N71214, '$class'})):put(Target_N71214, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get({This, 'METHOD_DELETE_WHERE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlColumn':deleteWhere(This, Argument1, Argument2).

deleteWhere(This, KeysAndValues) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'DELETE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        try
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
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N72297) -> (erlang:get({Target_N72297, '$class'})):contains(Target_N72297, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72356) -> (erlang:get({Target_N72356, '$class'})):putF(Target_N72356, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_DELETE_WHERE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N72435) -> (erlang:get({Target_N72435, '$class'})):contains(Target_N72435, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72494) -> (erlang:get({Target_N72494, '$class'})):put(Target_N72494, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get({This, 'METHOD_DELETE_WHERE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

insert(This, Values) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'INSERT_INTO'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'VALUES'})),
        try
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N72644', value}, (erlang:get({This, '$class'})):getValue(This, (erlang:get({Values, '$class'})):get(Values, I))),
                erlang:put({local, ?MODULE, 'N72644', value}, (fun(Target_N72927) -> (erlang:get({Target_N72927, '$class'})):all(Target_N72927, erlang:get({local, ?MODULE, 'N72644', value})) end)('Replace':new(erlang:get({erlang:get({This, sqlStrings}), 'ESCAPE'}), erlang:get({erlang:get({This, sqlStrings}), 'DOUBLE_ESCAPE'})))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N72644', value})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SINGLE_QUOTE_COMMA_SEP'}))
            end, lists:seq(0, ((erlang:get({Values, '$class'})):size(Values) - 1) - 1)),
            erlang:put({local, ?MODULE, 'N72644', value}, (erlang:get({This, '$class'})):getValue(This, (erlang:get({Values, '$class'})):get(Values, ((erlang:get({Values, '$class'})):size(Values) - 1)))),
            erlang:put({local, ?MODULE, 'N72644', value}, (fun(Target_N73269) -> (erlang:get({Target_N73269, '$class'})):all(Target_N73269, erlang:get({local, ?MODULE, 'N72644', value})) end)('Replace':new(erlang:get({erlang:get({This, sqlStrings}), 'ESCAPE'}), erlang:get({erlang:get({This, sqlStrings}), 'DOUBLE_ESCAPE'})))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N72644', value})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'INSERT_END'})),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            case (fun(Target_N73480) -> (erlang:get({Target_N73480, '$class'})):contains(Target_N73480, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73539) -> (erlang:get({Target_N73539, '$class'})):putF(Target_N73539, allbinary_java:string_concat([erlang:get({This, 'SUCCESS_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'INSERT'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73618) -> (erlang:get({Target_N73618, '$class'})):contains(Target_N73618, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73677) -> (erlang:get({Target_N73677, '$class'})):put(Target_N73677, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get(allbinary_java:static_key('AbSqlColumn', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getRow(This, KeysAndValues) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        try
            erlang:put({local, ?MODULE, 'N73820', result}, undefined),
            Set = (erlang:get({KeysAndValues, '$class'})):keySet(KeysAndValues),
            KeyArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            lists:foreach(fun(Index) ->
                Key = array:get(Index, KeyArray),
                Value = allbinary_java:to_string((erlang:get({KeysAndValues, '$class'})):get(KeysAndValues, Key)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, Value)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (Index < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N74705) -> (erlang:get({Target_N74705, '$class'})):contains(Target_N74705, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N74764) -> (erlang:get({Target_N74764, '$class'})):putF(Target_N74764, allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_ROW'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N73820', result}, (fun(Target_N74965) -> (erlang:get({Target_N74965, '$class'})):createHashMap(Target_N74965) end)(erlang:get({This, stdUtil}))),
                ColumnCount = (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData),
                lists:foreach(fun(Index) ->
                    ColumnName = (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index),
                    Field = (erlang:get({Rset, '$class'})):getString(Rset, ColumnName),
                    (fun(Target_N75148) -> (erlang:get({Target_N75148, '$class'})):put(Target_N75148, ColumnName, Field) end)(erlang:get({local, ?MODULE, 'N73820', result}))
                end, lists:seq(1, ColumnCount)),
                case (fun(Target_N75253) -> (erlang:get({Target_N75253, '$class'})):contains(Target_N75253, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N75312) -> (erlang:get({Target_N75312, '$class'})):putF(Target_N75312, allbinary_java:string_concat([erlang:get({This, 'ROW_VALUE_LABEL'}), (fun(Target_N75347) -> (erlang:get({Target_N75347, '$class'})):toString(Target_N75347) end)(erlang:get({local, ?MODULE, 'N73820', result}))]), This, erlang:get({This, 'METHOD_GET_ROW'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N73820', result})}),
                Loop();
            false -> ok end end)(),
            case (fun(Target_N75418) -> (erlang:get({Target_N75418, '$class'})):contains(Target_N75418, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75477) -> (erlang:get({Target_N75477, '$class'})):putF(Target_N75477, erlang:get({This, 'NO_RESULTS_IN_RESULT_SET'}), This, erlang:get({This, 'METHOD_GET_ROW'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N75550) -> (erlang:get({Target_N75550, '$class'})):contains(Target_N75550, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N75609) -> (erlang:get({Target_N75609, '$class'})):put(Target_N75609, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ROW'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRows(This, KeysAndValues) ->
        (erlang:get({This, '$class'})):getRows(This, KeysAndValues, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})).

getRows(This, KeysAndValues, More) when (is_list(More) orelse More =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        try
            Rows = 'BasicArrayListD':new(),
            Set = (erlang:get({KeysAndValues, '$class'})):keySet(KeysAndValues),
            KeyArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            lists:foreach(fun(Index) ->
                Key = array:get(Index, KeyArray),
                Value = allbinary_java:to_string((erlang:get({KeysAndValues, '$class'})):get(KeysAndValues, Key)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, Value)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (Index < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (fun(Target_N76717) -> (erlang:get({Target_N76717, '$class'})):contains(Target_N76717, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N76776) -> (erlang:get({Target_N76776, '$class'})):putF(Target_N76776, (erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ROWS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, More),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                Result = (fun(Target_N77061) -> (erlang:get({Target_N77061, '$class'})):createHashMap(Target_N77061) end)(erlang:get({This, stdUtil})),
                ColumnCount = (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData),
                lists:foreach(fun(Index) ->
                    ColumnName = (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index),
                    Field = (erlang:get({Rset, '$class'})):getString(Rset, ColumnName),
                    (erlang:get({Result, '$class'})):put(Result, ColumnName, Field)
                end, lists:seq(1, ColumnCount)),
                ResultAsString = (erlang:get({Result, '$class'})):toString(Result),
                case (fun(Target_N77434) -> (erlang:get({Target_N77434, '$class'})):contains(Target_N77434, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N77493) -> (erlang:get({Target_N77493, '$class'})):putF(Target_N77493, allbinary_java:string_concat([erlang:get({This, 'GET_ROW'}), ResultAsString]), This, erlang:get({This, 'METHOD_GET_ROWS'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({Rows, '$class'})):add(Rows, Result),
                Loop();
            false -> ok end end)(),
            throw({'$return', Rows})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N77638) -> (erlang:get({Target_N77638, '$class'})):contains(Target_N77638, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N77697) -> (erlang:get({Target_N77697, '$class'})):put(Target_N77697, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ROWS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRows(This, Argument1, Argument2) ->
    'AbSqlColumn':getRows(This, Argument1, Argument2).

getAllRows(This) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        try
            case (fun(Target_N78012) -> (erlang:get({Target_N78012, '$class'})):contains(Target_N78012, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N78071) -> (erlang:get({Target_N78071, '$class'})):putF(Target_N78071, (erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ALL_ROWS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Rows = 'BasicArrayListD':new(),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                Result = (fun(Target_N78371) -> (erlang:get({Target_N78371, '$class'})):createHashMap(Target_N78371) end)(erlang:get({This, stdUtil})),
                ColumnCount = (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData),
                lists:foreach(fun(Index) ->
                    ColumnName = (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index),
                    Field = (erlang:get({Rset, '$class'})):getString(Rset, ColumnName),
                    (erlang:get({Result, '$class'})):put(Result, ColumnName, Field)
                end, lists:seq(1, ColumnCount)),
                case (fun(Target_N78687) -> (erlang:get({Target_N78687, '$class'})):contains(Target_N78687, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N78746) -> (erlang:get({Target_N78746, '$class'})):putF(Target_N78746, allbinary_java:string_concat([erlang:get({This, 'ROW_VALUES_LABEL'}), (erlang:get({Result, '$class'})):toString(Result)]), This, erlang:get({This, 'METHOD_GET_ALL_ROWS'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({Rows, '$class'})):add(Rows, Result),
                Loop();
            false -> ok end end)(),
            throw({'$return', Rows})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N78895) -> (erlang:get({Target_N78895, '$class'})):contains(Target_N78895, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N78954) -> (erlang:get({Target_N78954, '$class'})):put(Target_N78954, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ALL_ROWS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getRowsWhereBetween(This, WhereKeyValuePairs, BetweenColumn, Smallest, Largest) when (is_list(BetweenColumn) orelse BetweenColumn =:= undefined), (is_list(Smallest) orelse Smallest =:= undefined), (is_list(Largest) orelse Largest =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        try
            Rows = 'BasicArrayListD':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
            Set = (erlang:get({WhereKeyValuePairs, '$class'})):keySet(WhereKeyValuePairs),
            erlang:put({local, ?MODULE, 'N79077', key}, undefined),
            erlang:put({local, ?MODULE, 'N79077', value}, undefined),
            KeyArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N79077', key}, array:get(Index, KeyArray)),
                erlang:put({local, ?MODULE, 'N79077', value}, (erlang:get({WhereKeyValuePairs, '$class'})):get(WhereKeyValuePairs, erlang:get({local, ?MODULE, 'N79077', key}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N79077', key})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getValue(This, erlang:get({local, ?MODULE, 'N79077', value}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}))
            end, lists:seq(0, Size - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BetweenColumn),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'MORE_THAN_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Smallest),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BetweenColumn),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'LESS_THAN_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Largest),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N80276) -> (erlang:get({Target_N80276, '$class'})):contains(Target_N80276, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N80335) -> (erlang:get({Target_N80335, '$class'})):putF(Target_N80335, allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            erlang:put({local, ?MODULE, 'N79077', result}, undefined),
            erlang:put({local, ?MODULE, 'N79077', columnNames}, undefined),
            erlang:put({local, ?MODULE, 'N79077', columnCount}, 0),
            erlang:put({local, ?MODULE, 'N79077', columnName}, undefined),
            erlang:put({local, ?MODULE, 'N79077', field}, undefined),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N79077', result}, (fun(Target_N80667) -> (erlang:get({Target_N80667, '$class'})):createHashMap(Target_N80667) end)(erlang:get({This, stdUtil}))),
                erlang:put({local, ?MODULE, 'N79077', columnNames}, 'BasicArrayListD':new()),
                erlang:put({local, ?MODULE, 'N79077', columnCount}, (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData)),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N79077', columnName}, (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index)),
                    erlang:put({local, ?MODULE, 'N79077', field}, (erlang:get({Rset, '$class'})):getString(Rset, erlang:get({local, ?MODULE, 'N79077', columnName}))),
                    (fun(Target_N80849) -> (erlang:get({Target_N80849, '$class'})):put(Target_N80849, erlang:get({local, ?MODULE, 'N79077', columnName}), erlang:get({local, ?MODULE, 'N79077', field})) end)(erlang:get({local, ?MODULE, 'N79077', result}))
                end, lists:seq(1, erlang:get({local, ?MODULE, 'N79077', columnCount}))),
                case (fun(Target_N80954) -> (erlang:get({Target_N80954, '$class'})):contains(Target_N80954, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N81013) -> (erlang:get({Target_N81013, '$class'})):putF(Target_N81013, allbinary_java:string_concat([erlang:get({This, 'ROW_VALUE_LABEL'}), (fun(Target_N81048) -> (erlang:get({Target_N81048, '$class'})):toString(Target_N81048) end)(erlang:get({local, ?MODULE, 'N79077', result}))]), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({Rows, '$class'})):add(Rows, erlang:get({local, ?MODULE, 'N79077', result})),
                Loop();
            false -> ok end end)(),
            throw({'$return', Rows})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N81162) -> (erlang:get({Target_N81162, '$class'})):contains(Target_N81162, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N81221) -> (erlang:get({Target_N81221, '$class'})):put(Target_N81221, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRowsWhereBetween(This, Argument1, Argument2, Argument3, Argument4) ->
    'AbSqlColumn':getRowsWhereBetween(This, Argument1, Argument2, Argument3, Argument4).

getRowsWhereBetween(This, BetweenColumn, Smallest, Largest) when (is_list(BetweenColumn) orelse BetweenColumn =:= undefined), (is_list(Smallest) orelse Smallest =:= undefined), (is_list(Largest) orelse Largest =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT_ALL_FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        try
            Rows = 'BasicArrayListD':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BetweenColumn),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'MORE_THAN_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Smallest),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, BetweenColumn),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'LESS_THAN_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Largest),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case (fun(Target_N82057) -> (erlang:get({Target_N82057, '$class'})):contains(Target_N82057, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N82116) -> (erlang:get({Target_N82116, '$class'})):putF(Target_N82116, allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            ResultSetMetaData = (erlang:get({Rset, '$class'})):getMetaData(Rset),
            erlang:put({local, ?MODULE, 'N81444', columnName}, undefined),
            erlang:put({local, ?MODULE, 'N81444', field}, undefined),
            erlang:put({local, ?MODULE, 'N81444', result}, undefined),
            erlang:put({local, ?MODULE, 'N81444', columnNames}, undefined),
            erlang:put({local, ?MODULE, 'N81444', columnCount}, 0),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N81444', result}, (fun(Target_N82448) -> (erlang:get({Target_N82448, '$class'})):createHashMap(Target_N82448) end)(erlang:get({This, stdUtil}))),
                erlang:put({local, ?MODULE, 'N81444', columnNames}, 'BasicArrayListD':new()),
                erlang:put({local, ?MODULE, 'N81444', columnCount}, (erlang:get({ResultSetMetaData, '$class'})):getColumnCount(ResultSetMetaData)),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N81444', columnName}, (erlang:get({ResultSetMetaData, '$class'})):getColumnName(ResultSetMetaData, Index)),
                    erlang:put({local, ?MODULE, 'N81444', field}, (erlang:get({Rset, '$class'})):getString(Rset, erlang:get({local, ?MODULE, 'N81444', columnName}))),
                    (fun(Target_N82630) -> (erlang:get({Target_N82630, '$class'})):put(Target_N82630, erlang:get({local, ?MODULE, 'N81444', columnName}), erlang:get({local, ?MODULE, 'N81444', field})) end)(erlang:get({local, ?MODULE, 'N81444', result}))
                end, lists:seq(1, erlang:get({local, ?MODULE, 'N81444', columnCount}))),
                case (fun(Target_N82735) -> (erlang:get({Target_N82735, '$class'})):contains(Target_N82735, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N82794) -> (erlang:get({Target_N82794, '$class'})):putF(Target_N82794, allbinary_java:string_concat([erlang:get({This, 'ROW_VALUE_LABEL'}), (fun(Target_N82829) -> (erlang:get({Target_N82829, '$class'})):toString(Target_N82829) end)(erlang:get({local, ?MODULE, 'N81444', result}))]), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({Rows, '$class'})):add(Rows, erlang:get({local, ?MODULE, 'N81444', result})),
                Loop();
            false -> ok end end)(),
            throw({'$return', Rows})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N82943) -> (erlang:get({Target_N82943, '$class'})):contains(Target_N82943, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N83002) -> (erlang:get({Target_N83002, '$class'})):put(Target_N83002, (erlang:get({This, 'FAILED_SQL_STATEMENT'}) + StringBuffer), This, erlang:get({This, 'METHOD_GET_ROWS_WHERE_BETWEEN'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getRowsWhereBetween(This, Argument1, Argument2, Argument3) ->
    'AbSqlColumn':getRowsWhereBetween(This, Argument1, Argument2, Argument3).

