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
% package org.allbinary.data.tables.user.quoterequest
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.business.quoterequest.QuoteRequestData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.quoterequest.QuoteRequest
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('QuoteRequestEntity').
-allbinary_package('org.allbinary.data.tables.user.quoterequest').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements QuoteRequestEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['QuoteRequestEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "quoterequest"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):contains(Target_N66264, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):putF(Target_N66323, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66394) -> (erlang:get({Target_N66394, '$class'})):contains(Target_N66394, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66453) -> (erlang:get({Target_N66453, '$class'})):put(Target_N66453, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
get(This, UserName, Id) when (is_list(UserName) orelse UserName =:= undefined), is_integer(Id) ->
        try
        Row = (fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):createHashMap(Target_N66595) end)('StdUtil':getInstance()),
        (erlang:get({Row, '$class'})):put(Row, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName),
        (erlang:get({Row, '$class'})):put(Row, erlang:get({'QuoteRequestData':getInstance(), 'ID'}), allbinary_java:to_string(Id)),
        QuoteRequestHashMap = 'AbSqlBean':getRow(This, Row),
        case (QuoteRequestHashMap =/= undefined) of
            true ->
            throw({'$return', 'QuoteRequest':new(QuoteRequestHashMap)});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

getIds(This, UserName) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':getColumnWhere(This, erlang:get({'QuoteRequestData':getInstance(), 'ID'}), erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName);
getIds(This, Argument1) ->
    'AbSqlBean':getIds(This, Argument1).

deleteWhere(This, Key, Value) when (is_list(Key) orelse Key =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, Key, Value),
            case (fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):contains(Target_N67108, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):putF(Target_N67167, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, "deleteWhere") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):contains(Target_N67234, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):put(Target_N67293, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "deleteWhere", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
deleteWhere(This, Argument1, Argument2) ->
    'AbSqlBean':deleteWhere(This, Argument1, Argument2).

createTableStatement(This) ->
        QuoteRequestData = 'QuoteRequestData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67529) -> (erlang:get({Target_N67529, '$class'})):append(Target_N67529, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):append(Target_N67536, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})))),
        (fun(Target_N67620) -> (erlang:get({Target_N67620, '$class'})):append(Target_N67620, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'ID'}))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UserData', 'USERNAME'))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'PROJECT_INFO'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'CUSTOMER_COMMENTS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'BUDGET'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'TIMEFRAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'COMMENTS'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({QuoteRequestData, 'ID'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'END'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        Result = allbinary_java:to_string('AbSqlBean':dropTable(This)),
        Result.

update(This, UserName, UpdatedValues) when (is_list(UserName) orelse UserName =:= undefined) ->
        'AbSqlBean':updateWhere(This, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), UserName, UpdatedValues);
update(This, Argument1, Argument2) ->
    'AbSqlBean':update(This, Argument1, Argument2).

