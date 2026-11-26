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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'METHOD_GET_FIELD'}, "getField"),
    erlang:put({This, 'METHOD_IS_SUBSET_OF_ENTRY'}, "isSubsetOfEntry"),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
        'AbSqlRow':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This).

getField(This, Key, Value, RequestedField) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined), (is_list(RequestedField) orelse RequestedField =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, RequestedField),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
        SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        try
            erlang:put({local, ?MODULE, 'N66065', field}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, SqlStatement),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N66065', field}, (erlang:get({Rset, '$class'})):getString(Rset, RequestedField)),
                case (fun(Target_N66668) -> (erlang:get({Target_N66668, '$class'})):contains(Target_N66668, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, SqlStatement),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FIELD_VALUE'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N66065', field})),
                    (fun(Target_N66916) -> (erlang:get({Target_N66916, '$class'})):putF(Target_N66916, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_GET_FIELD'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N66065', field})}),
                Loop();
            false -> ok end end)(),
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):contains(Target_N67025, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):put(Target_N67084, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement]), This, erlang:get({This, 'METHOD_GET_FIELD'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), SqlStatement])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getField(This, Argument1, Argument2, Argument3) ->
    'AbSqlRow':getField(This, Argument1, Argument2, Argument3).

getField(This, KeysAndValues, RequestedField) when (is_list(RequestedField) orelse RequestedField =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, RequestedField),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
        try
            erlang:put({local, ?MODULE, 'N67300', field}, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})),
            Set = (erlang:get({KeysAndValues, '$class'})):keySet(KeysAndValues),
            KeyArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(KeyArray),
            erlang:put({local, ?MODULE, 'N67300', key}, undefined),
            erlang:put({local, ?MODULE, 'N67300', value}, undefined),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N67300', key}, array:get(I, KeyArray)),
                erlang:put({local, ?MODULE, 'N67300', value}, allbinary_java:to_string((erlang:get({KeysAndValues, '$class'})):get(KeysAndValues, erlang:get({local, ?MODULE, 'N67300', key})))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67300', key})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67300', value})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
                case (I < (Size - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'AND'}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            erlang:put({local, ?MODULE, 'N67300', sqlStatement}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, erlang:get({local, ?MODULE, 'N67300', sqlStatement})),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                erlang:put({local, ?MODULE, 'N67300', field}, (erlang:get({Rset, '$class'})):getString(Rset, RequestedField)),
                case (fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):contains(Target_N68385, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SQL_STATEMENT_LABEL'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67300', sqlStatement})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FIELD_VALUE'})),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N67300', field})),
                    (fun(Target_N68633) -> (erlang:get({Target_N68633, '$class'})):putF(Target_N68633, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_GET_FIELD'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N67300', field})}),
                Loop();
            false -> ok end end)(),
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N67300', sqlStatement}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N68792) -> (erlang:get({Target_N68792, '$class'})):contains(Target_N68792, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68851) -> (erlang:get({Target_N68851, '$class'})):put(Target_N68851, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), erlang:get({local, ?MODULE, 'N67300', sqlStatement})]), This, erlang:get({This, 'METHOD_GET_FIELD'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), erlang:get({local, ?MODULE, 'N67300', sqlStatement})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getField(This, Argument1, Argument2) ->
    'AbSqlRow':getField(This, Argument1, Argument2).

isSubsetOfEntry(This, Key, Value, ColumnsAndValues) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'SELECT'})),
        try
            KeyArray = (fun(Target_N69165) -> (erlang:get({Target_N69165, '$class'})):toArray(Target_N69165) end)((erlang:get({ColumnsAndValues, '$class'})):keySet(ColumnsAndValues)),
            Size = array:size(KeyArray),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
            lists:foreach(fun(I) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69399) -> (erlang:get({Target_N69399, '$class'})):toString(Target_N69399) end)(array:get(I, KeyArray)))
            end, lists:seq(0, Size - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'FROM'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getTableName(This)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'WHERE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'EQUAL_QUOTE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Value),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CLOSE_QUOTE'})),
            erlang:put({local, ?MODULE, 'N69043', sqlStatement}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            Rset = (erlang:get({This, '$class'})):executeSQLStatement(This, erlang:get({local, ?MODULE, 'N69043', sqlStatement})),
            erlang:put({local, ?MODULE, 'N69043', columnName}, undefined),
            erlang:put({local, ?MODULE, 'N69043', field}, undefined),
            (fun Loop() -> case (erlang:get({Rset, '$class'})):next(Rset) of true ->
                KeyArray2 = (fun(Target_N69936) -> (erlang:get({Target_N69936, '$class'})):toArray(Target_N69936) end)((erlang:get({ColumnsAndValues, '$class'})):keySet(ColumnsAndValues)),
                Size2 = array:size(KeyArray2),
                lists:foreach(fun(I) ->
                    erlang:put({local, ?MODULE, 'N69043', columnName}, (fun(Target_N70043) -> (erlang:get({Target_N70043, '$class'})):toString(Target_N70043) end)(array:get(I, KeyArray2))),
                    erlang:put({local, ?MODULE, 'N69043', field}, (fun(Target_N70088) -> (erlang:get({Target_N70088, '$class'})):toString(Target_N70088) end)((erlang:get({Rset, '$class'})):getObject(Rset, erlang:get({local, ?MODULE, 'N69043', columnName})))),
                    case ((fun(Target_N70132) -> (erlang:get({Target_N70132, '$class'})):compareTo(Target_N70132, (erlang:get({ColumnsAndValues, '$class'})):get(ColumnsAndValues, erlang:get({local, ?MODULE, 'N69043', columnName}))) end)(erlang:get({local, ?MODULE, 'N69043', field})) =/= 0) of
                        true ->
                        throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'NOTASUBSET'))});
                        false -> ok
                    end
                end, lists:seq(0, Size2 - 1)),
                Loop();
            false -> ok end end)(),
            case ((erlang:get({Rset, '$class'})):getRow(Rset) =/= 1) of
                true ->
                throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'NOTASUBSET'))});
                false ->
                throw({'$return', erlang:get(allbinary_java:static_key('GLOBALS2', 'ISASUBSET'))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N69043', sqlStatement}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
            case (fun(Target_N70456) -> (erlang:get({Target_N70456, '$class'})):contains(Target_N70456, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70515) -> (erlang:get({Target_N70515, '$class'})):put(Target_N70515, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), erlang:get({local, ?MODULE, 'N69043', sqlStatement})]), This, erlang:get({This, 'METHOD_IS_SUBSET_OF_ENTRY'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), erlang:get({local, ?MODULE, 'N69043', sqlStatement})])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
isSubsetOfEntry(This, Argument1, Argument2, Argument3) ->
    'AbSqlRow':isSubsetOfEntry(This, Argument1, Argument2, Argument3).

