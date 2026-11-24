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
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlBean').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbSqlRow']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlRow', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'METHOD_GET_FIELD'}, "getField"),
    put({This, 'METHOD_IS_SUBSET_OF_ENTRY'}, "isSubsetOfEntry"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlRow':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

getField(This, Key, Value, RequestedField) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined), (is_list(RequestedField) orelse RequestedField =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SELECT'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, RequestedField),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'FROM'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'WHERE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, Key),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'EQUAL_QUOTE'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, Value),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CLOSE_QUOTE'})),
        SqlStatement = (get({StringBuffer, '$class'})):toString(StringBuffer),
        try
            put({local, field}, get({get({This, stringUtil}), 'EMPTY_STRING'})),
            Rset = (get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            (fun Loop() -> case (get({Rset, '$class'})):next(Rset) of true ->
                put({local, field}, (get({Rset, '$class'})):getString(Rset, RequestedField)),
                case (fun(Target_N66668) -> (get({Target_N66668, '$class'})):contains(Target_N66668, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, SqlStatement),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'FIELD_VALUE'})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({local, field})),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({This, 'METHOD_GET_FIELD'}));
                    false -> ok
                end,
                throw({'$return', get({local, field})}),
                Loop();
            false -> ok end end)(),
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67025) -> (get({Target_N67025, '$class'})):contains(Target_N67025, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, get({This, 'METHOD_GET_FIELD'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getField(This, Argument1, Argument2, Argument3) ->
    'AbSqlRow':getField(This, Argument1, Argument2, Argument3).

getField(This, KeysAndValues, RequestedField) when (is_list(RequestedField) orelse RequestedField =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SELECT'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, RequestedField),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'FROM'})),
        (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'WHERE'})),
        try
            put({local, field}, get({get({This, stringUtil}), 'EMPTY_STRING'})),
            Set = (get({KeysAndValues, '$class'})):keySet(KeysAndValues),
            KeyArray = (get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            put({local, key}, undefined),
            put({local, value}, undefined),
            lists:foreach(fun(I) ->
                put({local, key}, array:get(I, KeyArray)),
                put({local, value}, allbinary_java:to_string((get({KeysAndValues, '$class'})):get(KeysAndValues, get({local, key})))),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({local, key})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({local, value})),
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (I < (Size - 1)) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'AND'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            put({local, sqlStatement}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
            Rset = (get({This, '$class'})):executeSQLStatement(This, get({local, sqlStatement})),
            (fun Loop() -> case (get({Rset, '$class'})):next(Rset) of true ->
                put({local, field}, (get({Rset, '$class'})):getString(Rset, RequestedField)),
                case (fun(Target_N68385) -> (get({Target_N68385, '$class'})):contains(Target_N68385, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({StringBuffer, '$class'})):delete(StringBuffer, 0, (get({StringBuffer, '$class'})):length(StringBuffer)),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({local, sqlStatement})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'FIELD_VALUE'})),
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({local, field})),
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({StringBuffer, '$class'})):toString(StringBuffer), This, get({This, 'METHOD_GET_FIELD'}));
                    false -> ok
                end,
                throw({'$return', get({local, field})}),
                Loop();
            false -> ok end end)(),
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            put({local, sqlStatement}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N68792) -> (get({Target_N68792, '$class'})):contains(Target_N68792, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), get({local, sqlStatement})]), This, get({This, 'METHOD_GET_FIELD'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), get({local, sqlStatement})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getField(This, Argument1, Argument2) ->
    'AbSqlRow':getField(This, Argument1, Argument2).

isSubsetOfEntry(This, Key, Value, ColumnsAndValues) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'SELECT'})),
        try
            KeyArray = (fun(Target_N69165) -> (get({Target_N69165, '$class'})):toArray(Target_N69165) end)((get({ColumnsAndValues, '$class'})):keySet(ColumnsAndValues)),
            Size = array:size(KeyArray),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, commonSeps}), 'SPACE'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, Key),
            lists:foreach(fun(I) ->
                (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, commonSeps}), 'SPACE'})),
                (get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69399) -> (get({Target_N69399, '$class'})):toString(Target_N69399) end)(array:get(I, KeyArray)))
            end, lists:seq(0, Size - 1)),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'FROM'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({This, '$class'})):getTableName(This)),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'WHERE'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, Key),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'EQUAL_QUOTE'})),
            (get({StringBuffer, '$class'})):append(StringBuffer, Value),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            put({local, sqlStatement}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
            Rset = (get({This, '$class'})):executeSQLStatement(This, get({local, sqlStatement})),
            put({local, columnName}, undefined),
            put({local, field}, undefined),
            (fun Loop() -> case (get({Rset, '$class'})):next(Rset) of true ->
                KeyArray2 = (fun(Target_N69936) -> (get({Target_N69936, '$class'})):toArray(Target_N69936) end)((get({ColumnsAndValues, '$class'})):keySet(ColumnsAndValues)),
                Size2 = array:size(KeyArray2),
                lists:foreach(fun(I) ->
                    put({local, columnName}, (fun(Target_N70043) -> (get({Target_N70043, '$class'})):toString(Target_N70043) end)(array:get(I, KeyArray2))),
                    put({local, field}, (fun(Target_N70088) -> (get({Target_N70088, '$class'})):toString(Target_N70088) end)((get({Rset, '$class'})):getObject(Rset, get({local, columnName})))),
                    case ((get({get({local, field}), '$class'})):compareTo(get({local, field}), (get({ColumnsAndValues, '$class'})):get(ColumnsAndValues, get({local, columnName}))) =/= 0) of
                        true ->
                        throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'NOTASUBSET'))});
                        false -> ok
                    end
                end, lists:seq(0, Size2 - 1)),
                Loop();
            false -> ok end end)(),
            case ((get({Rset, '$class'})):getRow(Rset) =/= 1) of
                true ->
                throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'NOTASUBSET'))});
                false ->
                throw({'$return', get(allbinary_java:static_key('GLOBALS2', 'ISASUBSET'))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            put({local, sqlStatement}, (get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N70456) -> (get({Target_N70456, '$class'})):contains(Target_N70456, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), get({local, sqlStatement})]), This, get({This, 'METHOD_IS_SUBSET_OF_ENTRY'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), get({local, sqlStatement})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isSubsetOfEntry(This, Argument1, Argument2, Argument3) ->
    'AbSqlRow':isSubsetOfEntry(This, Argument1, Argument2, Argument3).

