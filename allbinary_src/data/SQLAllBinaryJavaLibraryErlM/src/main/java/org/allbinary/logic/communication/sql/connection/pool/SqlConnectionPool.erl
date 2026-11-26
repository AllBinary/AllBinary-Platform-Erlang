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
% package org.allbinary.logic.communication.sql.connection.pool
% import java.sql.Connection
% import java.sql.DriverManager
% import java.sql.SQLException
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SqlConnectionPool').
-allbinary_package('org.allbinary.logic.communication.sql.connection.pool').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SqlConnectionPool':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stdUtil}, 'StdUtil':getInstance()),
    erlang:put({This, connectionHashMap}, undefined),
    erlang:put({This, 'FIRST_NEW_CONNECTION_CREATED'}, "First New Connection Created: "),
    erlang:put({This, 'FIRST'}, "First "),
    erlang:put({This, 'NEW_CONNECTION_FOR'}, "New Connection For "),
    erlang:put({This, 'CREATED'}, " Created"),
    erlang:put({This, 'NUMBER_OF_SQL_CONNECTIONS_FOR'}, "Number Of Sql Connections for: "),
    erlang:put({This, 'NUMBER_OF_SQL_CONNECTION_VECTORS'}, "Number Of Sql Connection Vectors: "),
    erlang:put({This, 'IS'}, " is "),
    erlang:put({This, 'CONNECTION_ALLREADY_CLOSED'}, "Connection AllReady Closed"),
    erlang:put({This, 'METHOD_GET'}, "get()"),
    erlang:put({This, 'METHOD_ADD'}, "add()"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SqlConnectionPool', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws SQLException
get(This, Url) when (is_list(Url) orelse Url =:= undefined) ->
        try
        case (erlang:get({This, connectionHashMap}) =:= undefined) of
            true ->
            erlang:put({This, connectionHashMap}, (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):createHashMap(Target_N68020) end)(erlang:get({This, stdUtil}))),
            case (fun(Target_N68044) -> (erlang:get({Target_N68044, '$class'})):contains(Target_N68044, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):putF(Target_N68103, allbinary_java:string_concat([erlang:get({This, 'FIRST_NEW_CONNECTION_CREATED'}), Url]), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', 'DriverManager':getConnection(Url)});
            false ->
            erlang:put({local, ?MODULE, 'N66543', connectionVector}, (fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):get(Target_N66592, Url) end)(erlang:get({This, connectionHashMap}))),
            case (erlang:get({local, ?MODULE, 'N66543', connectionVector}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66543', connectionVector}, 'BasicArrayListD':new()),
                case (fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):contains(Target_N67674, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66543', stringBuffer}, 'StringMaker':new()),
                    (fun(Target_N67772) -> (erlang:get({Target_N67772, '$class'})):append(Target_N67772, erlang:get({This, 'FIRST'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                    (fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):append(Target_N67806, erlang:get({This, 'NEW_CONNECTION_FOR'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                    (fun(Target_N67840) -> (erlang:get({Target_N67840, '$class'})):append(Target_N67840, Url) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                    (fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):append(Target_N67871, erlang:get({This, 'CREATED'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                    (fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):putF(Target_N67905, (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):toString(Target_N67925) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', 'DriverManager':getConnection(Url)});
                false ->
                case ((fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):size(Target_N66673) end)(erlang:get({local, ?MODULE, 'N66543', connectionVector})) =:= 0) of
                true ->
                case (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):contains(Target_N67424, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):putF(Target_N67483, (fun(Target_N67503) -> (erlang:get({Target_N67503, '$class'})):toString(Target_N67503) end)((fun(Target_N67510) -> (erlang:get({Target_N67510, '$class'})):append(Target_N67510, erlang:get({This, 'CREATED'})) end)((fun(Target_N67517) -> (erlang:get({Target_N67517, '$class'})):append(Target_N67517, Url) end)((fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):append(Target_N67524, erlang:get({This, 'NEW_CONNECTION_FOR'})) end)('StringMaker':new())))), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', 'DriverManager':getConnection(Url)});
                false ->
                erlang:put({local, ?MODULE, 'N66543', stringBuffer}, 'StringMaker':new()),
                Size = (fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):size(Target_N66749) end)(erlang:get({local, ?MODULE, 'N66543', connectionVector})),
                lists:foreach(fun(I) ->
                    SqlConnection = (fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):get(Target_N66799, I) end)(erlang:get({local, ?MODULE, 'N66543', connectionVector})),
                    case (not (erlang:get({SqlConnection, '$class'})):isClosed(SqlConnection)) of
                        true ->
                        (fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):remove(Target_N66883, SqlConnection) end)(erlang:get({local, ?MODULE, 'N66543', connectionVector})),
                        (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):put(Target_N66914, Url, erlang:get({local, ?MODULE, 'N66543', connectionVector})) end)(erlang:get({This, connectionHashMap})),
                        case (fun(Target_N66956) -> (erlang:get({Target_N66956, '$class'})):contains(Target_N66956, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                            true ->
                            (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):delete(Target_N67015, 0, (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):length(Target_N67036) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer}))) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                            (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):append(Target_N67058, erlang:get({This, 'NUMBER_OF_SQL_CONNECTIONS_FOR'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                            (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):append(Target_N67092, Url) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                            (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):append(Target_N67123, erlang:get({This, 'IS'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                            (fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):appendint(Target_N67157, (fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):size(Target_N67174) end)(erlang:get({local, ?MODULE, 'N66543', connectionVector}))) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
                            (fun(Target_N67196) -> (erlang:get({Target_N67196, '$class'})):putF(Target_N67196, allbinary_java:string_concat([erlang:get({This, 'NUMBER_OF_SQL_CONNECTION_VECTORS'}), (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):size(Target_N67228) end)(erlang:get({This, connectionHashMap}))]), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil})),
                            (fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):putF(Target_N67268, (fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):toString(Target_N67288) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil}));
                            false -> ok
                        end,
                        throw({'$return', SqlConnection});
                        false -> ok
                    end
                end, lists:seq(0, Size - 1))
            end
            end
        end,
        case (fun(Target_N68201) -> (erlang:get({Target_N68201, '$class'})):contains(Target_N68201, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            erlang:put({local, ?MODULE, 'N66543', stringBuffer}, 'StringMaker':new()),
            (fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):append(Target_N68299, erlang:get({This, 'NEW_CONNECTION_FOR'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
            (fun(Target_N68333) -> (erlang:get({Target_N68333, '$class'})):append(Target_N68333, Url) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
            (fun(Target_N68364) -> (erlang:get({Target_N68364, '$class'})):append(Target_N68364, erlang:get({This, 'CREATED'})) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})),
            (fun(Target_N68398) -> (erlang:get({Target_N68398, '$class'})):putF(Target_N68398, (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):toString(Target_N68418) end)(erlang:get({local, ?MODULE, 'N66543', stringBuffer})), This, erlang:get({This, 'METHOD_GET'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        'DriverManager':getConnection(Url)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws SQLException
add(This, Url, SqlConnection) when (is_list(Url) orelse Url =:= undefined) ->
        case (not (erlang:get({SqlConnection, '$class'})):isClosed(SqlConnection)) of
            true ->
            erlang:put({local, ?MODULE, 'N68550', connectionVector}, undefined),
            case (erlang:get({This, connectionHashMap}) =:= undefined) of
                true ->
                erlang:put({This, connectionHashMap}, (fun(Target_N68854) -> (erlang:get({Target_N68854, '$class'})):createHashMap(Target_N68854) end)(erlang:get({This, stdUtil}))),
                erlang:put({local, ?MODULE, 'N68550', connectionVector}, 'BasicArrayListD':new()),
                (fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):add(Target_N68907, SqlConnection) end)(erlang:get({local, ?MODULE, 'N68550', connectionVector}));
                false ->
                erlang:put({local, ?MODULE, 'N68550', connectionVector}, (fun(Target_N68659) -> (erlang:get({Target_N68659, '$class'})):get(Target_N68659, Url) end)(erlang:get({This, connectionHashMap}))),
                case (erlang:get({local, ?MODULE, 'N68550', connectionVector}) =:= undefined) of
                    true ->
                    erlang:put({local, ?MODULE, 'N68550', connectionVector}, 'BasicArrayListD':new());
                    false -> ok
                end,
                (fun(Target_N68759) -> (erlang:get({Target_N68759, '$class'})):add(Target_N68759, SqlConnection) end)(erlang:get({local, ?MODULE, 'N68550', connectionVector})),
                (fun(Target_N68790) -> (erlang:get({Target_N68790, '$class'})):put(Target_N68790, Url, erlang:get({local, ?MODULE, 'N68550', connectionVector})) end)(erlang:get({This, connectionHashMap}))
            end,
            case (fun(Target_N68941) -> (erlang:get({Target_N68941, '$class'})):contains(Target_N68941, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                StringBuffer = 'StringMaker':new(),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NUMBER_OF_SQL_CONNECTIONS_FOR'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Url),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IS'})),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N69155) -> (erlang:get({Target_N69155, '$class'})):size(Target_N69155) end)(erlang:get({local, ?MODULE, 'N68550', connectionVector}))),
                (fun(Target_N69177) -> (erlang:get({Target_N69177, '$class'})):putF(Target_N69177, allbinary_java:string_concat([erlang:get({This, 'NUMBER_OF_SQL_CONNECTION_VECTORS'}), (fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):size(Target_N69212) end)(erlang:get({This, connectionHashMap}))]), This, erlang:get({This, 'METHOD_ADD'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N69252) -> (erlang:get({Target_N69252, '$class'})):putF(Target_N69252, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'METHOD_ADD'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false -> ok
        end,
        case (fun(Target_N69318) -> (erlang:get({Target_N69318, '$class'})):contains(Target_N69318, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGPOOL'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69377) -> (erlang:get({Target_N69377, '$class'})):putF(Target_N69377, erlang:get({This, 'CONNECTION_ALLREADY_CLOSED'}), This, erlang:get({This, 'METHOD_ADD'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

