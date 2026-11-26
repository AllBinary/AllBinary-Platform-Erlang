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
% import java.sql.Connection
% import java.sql.ResultSet
% import java.sql.SQLException
% import java.sql.Statement
% import org.allbinary.business.init.db.DatabaseConnectionInfoInterface
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbSqlBasic').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, sqlConnectionPool}, 'SqlConnectionPool':getInstance()),
    allbinary_java:init_field(This, databaseConnectionInfoInterface, undefined),
    allbinary_java:init_field(This, connectAttemptCounter, 0),
    allbinary_java:init_field(This, conn, undefined),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, stdUtil}, 'StdUtil':getInstance()),
    erlang:put({This, sqlTypeStrings}, 'SqlTypeStrings':getInstance()),
    erlang:put({This, sqlStrings}, 'SqlStrings':getInstance()),
    erlang:put({This, 'INSERT'}, "insert"),
    erlang:put({This, 'UPDATE'}, "update"),
    erlang:put({This, 'FAILED_SQL_STATEMENT'}, "Failed\nSQL Statement: "),
    erlang:put({This, 'SUCCESS_SQL_STATEMENT'}, "Success\nSQL Statement: "),
    erlang:put({This, 'METHOD_EXECUTED_SQL_STATEMENT'}, "executedSQLStatement"),
    erlang:put({This, 'METHOD_CREATE'}, "create"),
    erlang:put({This, 'DATABASE_CREATED_LABEL'}, "Database Created: "),
    erlang:put({This, 'DATABASE_CREATION_FAILED_LABEL'}, "Database Creation Failed: "),
    erlang:put({This, 'SQL_CONNECTION_FAILED'}, "SQL Connection Failed"),
    erlang:put({This, 'SQL_CONNECTION_RETRYING'}, "SQL Connection Retrying"),
    erlang:put({This, 'SQL_CONNECTION_RETRY'}, "SQL Connection Retry"),
    erlang:put({This, 'METHOD_CREATE_CONNECTION'}, "createConnection()"),
    erlang:put({This, 'METHOD_INITIALIZE'}, "initialize"),
    erlang:put({This, 'LOAD_JDBC_DRIVER_FAILED_LABEL'}, "Load JDBC Driver Failed: "),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
    init_fields(This),
        erlang:put({This, databaseConnectionInfoInterface}, DatabaseConnectionInfoInterface),
        erlang:put({This, connectAttemptCounter}, 0),
        erlang:put({This, conn}, undefined).

% throws SQLException
executeSQLStatement(This, Statement) when (is_list(Statement) orelse Statement =:= undefined) ->
        try
        try
            (erlang:get({This, '$class'})):initialize(This),
            Stmt = (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):createStatement(Target_N67209) end)(erlang:get({This, conn})),
            (erlang:get({Stmt, '$class'})):execute(Stmt, Statement),
            Rset = (erlang:get({Stmt, '$class'})):getResultSet(Stmt),
            (erlang:get({Stmt, '$class'})):close(Stmt),
            TempConnection = erlang:get({This, conn}),
            erlang:put({This, conn}, undefined),
            (fun(Target_N67410) -> (erlang:get({Target_N67410, '$class'})):add(Target_N67410, (fun(Target_N67430) -> (erlang:get({Target_N67430, '$class'})):getUrl(Target_N67430) end)((erlang:get({This, '$class'})):getDatabaseConnectionInfoInterface(This)), TempConnection) end)(erlang:get({This, sqlConnectionPool})),
            throw({'$return', Rset})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):contains(Target_N67487, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):put(Target_N67546, allbinary_java:string_concat([erlang:get({This, 'FAILED_SQL_STATEMENT'}), Statement]), This, erlang:get({This, 'METHOD_EXECUTED_SQL_STATEMENT'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N67618) -> (erlang:get({Target_N67618, '$class'})):close(Target_N67618) end)(erlang:get({This, conn})),
            erlang:put({This, conn}, undefined),
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This, DatabaseName) when (is_list(DatabaseName) orelse DatabaseName =:= undefined) ->
        try
        try
            (erlang:get({This, '$class'})):executeSQLStatement(This, allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'CREATE_DATABASE'}), DatabaseName])),
            case (fun(Target_N67828) -> (erlang:get({Target_N67828, '$class'})):contains(Target_N67828, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67887) -> (erlang:get({Target_N67887, '$class'})):putF(Target_N67887, allbinary_java:string_concat([erlang:get({This, 'DATABASE_CREATED_LABEL'}), DatabaseName]), This, erlang:get({This, 'METHOD_CREATE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([DatabaseName, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_RETURN'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):contains(Target_N68002, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):put(Target_N68061, allbinary_java:string_concat([erlang:get({This, 'DATABASE_CREATION_FAILED_LABEL'}), DatabaseName]), This, erlang:get({This, 'METHOD_CREATE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([erlang:get({This, 'DATABASE_CREATION_FAILED_LABEL'}), DatabaseName])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createConnection(This) ->
        try
            erlang:put({This, conn}, (fun(Target_N68266) -> (erlang:get({Target_N68266, '$class'})):get(Target_N68266, (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):getUrl(Target_N68286) end)((erlang:get({This, '$class'})):getDatabaseConnectionInfoInterface(This))) end)(erlang:get({This, sqlConnectionPool})))
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            case (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):contains(Target_N68328, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):put(Target_N68387, erlang:get({This, 'SQL_CONNECTION_RETRYING'}), This, erlang:get({This, 'METHOD_CREATE_CONNECTION'}), Se) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            try
                (fun(Target_N68454) -> (erlang:get({Target_N68454, '$class'})):sleep(Target_N68454, 2000) end)('Thread':currentThread()),
                case (erlang:get({This, connectAttemptCounter}) < 10) of
                    true ->
                    erlang:put({This, connectAttemptCounter}, erlang:get({This, connectAttemptCounter}) + 1),
                    (erlang:get({This, '$class'})):initialize(This);
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N68575) -> (erlang:get({Target_N68575, '$class'})):contains(Target_N68575, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68634) -> (erlang:get({Target_N68634, '$class'})):put(Target_N68634, allbinary_java:string_concat([erlang:get({This, 'SQL_CONNECTION_RETRY'}), allbinary_java:to_string(Se)]), This, erlang:get({This, 'METHOD_CREATE_CONNECTION'}), E) end)(erlang:get({This, logUtil}));
                    false -> ok
                end
            end
        end.

initialize(This) ->
        try
            begin
                try
                    Loader = (fun(Target_N68819) -> (erlang:get({Target_N68819, '$class'})):getContextClassLoader(Target_N68819) end)('Thread':currentThread()),
                    JdbcDriverClass = (erlang:get({Loader, '$class'})):loadClass(Loader, (fun(Target_N68887) -> (erlang:get({Target_N68887, '$class'})):getJdbcDriver(Target_N68887) end)((erlang:get({This, '$class'})):getDatabaseConnectionInfoInterface(This))),
                    'Class':newInstance(JdbcDriverClass)
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    case (fun(Target_N68963) -> (erlang:get({Target_N68963, '$class'})):contains(Target_N68963, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N69022) -> (erlang:get({Target_N69022, '$class'})):put(Target_N69022, allbinary_java:string_concat([erlang:get({This, 'LOAD_JDBC_DRIVER_FAILED_LABEL'}), (fun(Target_N69057) -> (erlang:get({Target_N69057, '$class'})):getJdbcDriver(Target_N69057) end)((erlang:get({This, '$class'})):getDatabaseConnectionInfoInterface(This))]), This, erlang:get({This, 'METHOD_INITIALIZE'}), E) end)(erlang:get({This, logUtil}));
                        false -> ok
                    end
                end
            end,
            (erlang:get({This, '$class'})):createConnection(This)
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            case (fun(Target_N69160) -> (erlang:get({Target_N69160, '$class'})):contains(Target_N69160, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):put(Target_N69219, erlang:get({This, 'SQL_CONNECTION_FAILED'}), This, erlang:get({This, 'METHOD_INITIALIZE'}), Se) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getDatabaseConnectionInfoInterface(This) ->
        erlang:get({This, databaseConnectionInfoInterface}).

setDatabaseConnectionInfoInterface(This, DatabaseConnectionInfoInterface) ->
        erlang:put({This, databaseConnectionInfoInterface}, DatabaseConnectionInfoInterface).

