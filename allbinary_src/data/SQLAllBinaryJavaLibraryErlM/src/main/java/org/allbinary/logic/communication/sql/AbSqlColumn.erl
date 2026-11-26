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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlColumn').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbSqlTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlTable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'LARGEST_INT_VALUE_IN_COLUMN'}, "\nLargest Int Value in column: "),
    erlang:put({This, 'METHOD_GET_LARGETS_INTEGER_IN_COLUMN'}, "getLargestIntegerInColumn"),
    erlang:put({This, 'METHOD_GET_COLUMN'}, "getColumn"),
    erlang:put({This, 'METHOD_GET_COLUMN_WHERE'}, "getColumnWhere"),
    erlang:put({This, 'INVALID_RESULT'}, "-1"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlTable':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

getLargestIntegerInColumnWhere(This, ColumnName, Key, Value) when (is_list(ColumnName) orelse ColumnName =:= undefined), (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
        SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        try
            erlang:put({local, ?MODULE, 'N66164', largest}, 0),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                IntValue = (erlang:get({Rset, '$class'})):getInt(Rset, ColumnName),
                case (IntValue > erlang:get({local, ?MODULE, 'N66164', largest})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66164', largest}, IntValue);
                    false -> ok
                end,
                Loop();
            false -> ok end end)(),
            LargestAsString = (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):toString(Target_N66838) end)(erlang:get({local, ?MODULE, 'N66164', largest})),
            case (fun(Target_N66888) -> (erlang:get({Target_N66888, '$class'})):contains(Target_N66888, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SqlStatement),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'LARGEST_INT_VALUE_IN_COLUMN'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LargestAsString),
                (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):putF(Target_N67128, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_GET_LARGETS_INTEGER_IN_COLUMN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', LargestAsString})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):contains(Target_N67211, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):put(Target_N67270, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_LARGETS_INTEGER_IN_COLUMN'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', erlang:get({This, 'INVALID_RESULT'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getLargestIntegerInColumnWhere(This, Argument1, Argument2, Argument3) ->
    'AbSqlTable':getLargestIntegerInColumnWhere(This, Argument1, Argument2, Argument3).

getColumn(This, ColumnName) when (is_list(ColumnName) orelse ColumnName =:= undefined) ->
        try
        Column = 'BasicArrayListD':new(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        try
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                Field = (fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):toString(Target_N67852) end)((erlang:get({Rset, '$class'})):getObject(Rset, ColumnName)),
                (erlang:get({Column, '$class'})):add(Column, Field),
                Loop();
            false -> ok end end)(),
            case (fun(Target_N67956) -> (erlang:get({Target_N67956, '$class'})):contains(Target_N67956, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SqlStatement),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'COLUMN_VALUE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Column, '$class'})):toString(Column)),
                (fun(Target_N68212) -> (erlang:get({Target_N68212, '$class'})):putF(Target_N68212, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_GET_COLUMN'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Column})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68295) -> (erlang:get({Target_N68295, '$class'})):contains(Target_N68295, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):put(Target_N68354, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_COLUMN'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Column})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getColumn(This, Argument1) ->
    'AbSqlTable':getColumn(This, Argument1).

getColumnWhere(This, ColumnName, Key, Value) when (is_list(ColumnName) orelse ColumnName =:= undefined), (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ColumnName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
        SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        Column = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N68506', rset}, undefined),
        erlang:put({local, ?MODULE, 'N68506', field}, undefined),
        try
            erlang:put({local, ?MODULE, 'N68506', rset}, (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement)),
            (fun Loop() -> case (fun(Target_N69177) -> (erlang:get({Target_N69177, '$class'})):next(Target_N69177) end)(erlang:get({local, ?MODULE, 'N68506', rset})) of true ->
                erlang:put({local, ?MODULE, 'N68506', field}, (fun(Target_N69107) -> (erlang:get({Target_N69107, '$class'})):toString(Target_N69107) end)((fun(Target_N69114) -> (erlang:get({Target_N69114, '$class'})):getObject(Target_N69114, ColumnName) end)(erlang:get({local, ?MODULE, 'N68506', rset})))),
                (erlang:get({Column, '$class'})):add(Column, erlang:get({local, ?MODULE, 'N68506', field})),
                Loop();
            false -> ok end end)(),
            case (fun(Target_N69197) -> (erlang:get({Target_N69197, '$class'})):contains(Target_N69197, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SqlStatement),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'COLUMN_VALUE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Column, '$class'})):toString(Column)),
                (fun(Target_N69453) -> (erlang:get({Target_N69453, '$class'})):putF(Target_N69453, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_GET_COLUMN_WHERE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Column})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69536) -> (erlang:get({Target_N69536, '$class'})):contains(Target_N69536, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69595) -> (erlang:get({Target_N69595, '$class'})):put(Target_N69595, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_COLUMN_WHERE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Column})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getColumnWhere(This, Argument1, Argument2, Argument3) ->
    'AbSqlTable':getColumnWhere(This, Argument1, Argument2, Argument3).

