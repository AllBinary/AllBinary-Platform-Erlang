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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, sqlConnectionPool}, 'SqlConnectionPool':getInstance()),
    allbinary_java:init_field(This, databaseConnectionInfoInterface, undefined),
    allbinary_java:init_field(This, connectAttemptCounter, 0),
    allbinary_java:init_field(This, conn, undefined),
    put({This, stringUtil}, 'StringUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, commonSeps}, 'CommonSeps':getInstance()),
    put({This, stdUtil}, 'StdUtil':getInstance()),
    put({This, sqlTypeStrings}, 'SqlTypeStrings':getInstance()),
    put({This, sqlStrings}, 'SqlStrings':getInstance()),
    put({This, 'INSERT'}, "insert"),
    put({This, 'UPDATE'}, "update"),
    put({This, 'FAILED_SQL_STATEMENT'}, "Failed\nSQL Statement: "),
    put({This, 'SUCCESS_SQL_STATEMENT'}, "Success\nSQL Statement: "),
    put({This, 'METHOD_EXECUTED_SQL_STATEMENT'}, "executedSQLStatement"),
    put({This, 'METHOD_CREATE'}, "create"),
    put({This, 'DATABASE_CREATED_LABEL'}, "Database Created: "),
    put({This, 'DATABASE_CREATION_FAILED_LABEL'}, "Database Creation Failed: "),
    put({This, 'SQL_CONNECTION_FAILED'}, "SQL Connection Failed"),
    put({This, 'SQL_CONNECTION_RETRYING'}, "SQL Connection Retrying"),
    put({This, 'SQL_CONNECTION_RETRY'}, "SQL Connection Retry"),
    put({This, 'METHOD_CREATE_CONNECTION'}, "createConnection()"),
    put({This, 'METHOD_INITIALIZE'}, "initialize"),
    put({This, 'LOAD_JDBC_DRIVER_FAILED_LABEL'}, "Load JDBC Driver Failed: "),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
    init_fields(This),
        put({This, databaseConnectionInfoInterface}, DatabaseConnectionInfoInterface),
        put({This, connectAttemptCounter}, 0),
        put({This, conn}, undefined).

% throws SQLException
executeSQLStatement(This, Statement) when (is_list(Statement) orelse Statement =:= undefined) ->
        try
        try
            (get({This, '$class'})):initialize(This),
            Stmt = (get({get({This, conn}), '$class'})):createStatement(get({This, conn})),
            (get({Stmt, '$class'})):execute(Stmt, Statement),
            Rset = (get({Stmt, '$class'})):getResultSet(Stmt),
            (get({Stmt, '$class'})):close(Stmt),
            TempConnection = get({This, conn}),
            put({This, conn}, undefined),
            (get({get({This, sqlConnectionPool}), '$class'})):add(get({This, sqlConnectionPool}), (fun(Target_N67430) -> (get({Target_N67430, '$class'})):getUrl(Target_N67430) end)((get({This, '$class'})):getDatabaseConnectionInfoInterface(This)), TempConnection),
            throw({'$return', Rset})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67487) -> (get({Target_N67487, '$class'})):contains(Target_N67487, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'FAILED_SQL_STATEMENT'}), Statement]), This, get({This, 'METHOD_EXECUTED_SQL_STATEMENT'}), E);
                false -> ok
            end,
            (get({get({This, conn}), '$class'})):close(get({This, conn})),
            put({This, conn}, undefined),
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This, DatabaseName) when (is_list(DatabaseName) orelse DatabaseName =:= undefined) ->
        try
        try
            (get({This, '$class'})):executeSQLStatement(This, allbinary_java:string_concat([get({get({This, sqlStrings}), 'CREATE_DATABASE'}), DatabaseName])),
            case (fun(Target_N67828) -> (get({Target_N67828, '$class'})):contains(Target_N67828, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([get({This, 'DATABASE_CREATED_LABEL'}), DatabaseName]), This, get({This, 'METHOD_CREATE'}));
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([DatabaseName, get({get({This, sqlStrings}), 'CREATE_RETURN'})])})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68002) -> (get({Target_N68002, '$class'})):contains(Target_N68002, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'DATABASE_CREATION_FAILED_LABEL'}), DatabaseName]), This, get({This, 'METHOD_CREATE'}), E);
                false -> ok
            end,
            throw({'$return', allbinary_java:string_concat([get({This, 'DATABASE_CREATION_FAILED_LABEL'}), DatabaseName])})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createConnection(This) ->
        try
            put({This, conn}, (get({get({This, sqlConnectionPool}), '$class'})):get(get({This, sqlConnectionPool}), (fun(Target_N68286) -> (get({Target_N68286, '$class'})):getUrl(Target_N68286) end)((get({This, '$class'})):getDatabaseConnectionInfoInterface(This))))
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            case (fun(Target_N68328) -> (get({Target_N68328, '$class'})):contains(Target_N68328, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({This, 'SQL_CONNECTION_RETRYING'}), This, get({This, 'METHOD_CREATE_CONNECTION'}), Se);
                false -> ok
            end,
            try
                (fun(Target_N68454) -> (get({Target_N68454, '$class'})):sleep(Target_N68454, 2000) end)('Thread':currentThread()),
                case (get({This, connectAttemptCounter}) < 10) of
                    true ->
                    put({This, connectAttemptCounter}, get({This, connectAttemptCounter}) + 1),
                    (get({This, '$class'})):initialize(This);
                    false -> ok
                end
            catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                case (fun(Target_N68575) -> (get({Target_N68575, '$class'})):contains(Target_N68575, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'SQL_CONNECTION_RETRY'}), allbinary_java:to_string(Se)]), This, get({This, 'METHOD_CREATE_CONNECTION'}), E);
                    false -> ok
                end
            end
        end.

initialize(This) ->
        try
            begin
                try
                    Loader = (fun(Target_N68819) -> (get({Target_N68819, '$class'})):getContextClassLoader(Target_N68819) end)('Thread':currentThread()),
                    JdbcDriverClass = (get({Loader, '$class'})):loadClass(Loader, (fun(Target_N68887) -> (get({Target_N68887, '$class'})):getJdbcDriver(Target_N68887) end)((get({This, '$class'})):getDatabaseConnectionInfoInterface(This))),
                    'Class':newInstance(JdbcDriverClass)
                catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
                    case (fun(Target_N68963) -> (get({Target_N68963, '$class'})):contains(Target_N68963, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), allbinary_java:string_concat([get({This, 'LOAD_JDBC_DRIVER_FAILED_LABEL'}), (fun(Target_N69057) -> (get({Target_N69057, '$class'})):getJdbcDriver(Target_N69057) end)((get({This, '$class'})):getDatabaseConnectionInfoInterface(This))]), This, get({This, 'METHOD_INITIALIZE'}), E);
                        false -> ok
                    end
                end
            end,
            (get({This, '$class'})):createConnection(This)
        catch _:Se when Se =/= '$break', Se =/= '$continue', (not is_tuple(Se) orelse element(1, Se) =/= '$return') ->
            case (fun(Target_N69160) -> (get({Target_N69160, '$class'})):contains(Target_N69160, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({This, 'SQL_CONNECTION_FAILED'}), This, get({This, 'METHOD_INITIALIZE'}), Se);
                false -> ok
            end
        end.

getDatabaseConnectionInfoInterface(This) ->
        get({This, databaseConnectionInfoInterface}).

setDatabaseConnectionInfoInterface(This, DatabaseConnectionInfoInterface) ->
        put({This, databaseConnectionInfoInterface}, DatabaseConnectionInfoInterface).

