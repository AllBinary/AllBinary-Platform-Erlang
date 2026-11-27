% 
% To change this license header, choose License Headers in Project Properties. 
% To change this template file, choose Tools | Templates 
% and open the template in the editor.  
% Generated Code Do Not Modify
% package org.allbinary.logic.communication.sql
% import java.net.InetAddress
% import org.allbinary.business.init.db.DatabaseConnectionInfoInterface
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('AbDatabaseManagement').
-allbinary_package('org.allbinary.logic.communication.sql').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbSqlBean']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, sqlCommandLog}, 'StringMaker':new()),
    erlang:put({This, 'GRANT_ALL'}, "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON "),
    erlang:put({This, 'DOT_STAR'}, ".*"),
    erlang:put({This, 'TO'}, " TO "),
    erlang:put({This, 'AT_LOCALHOST'}, "@localhost"),
    erlang:put({This, 'IDENTIFIED_BY'}, " IDENTIFIED BY '"),
    erlang:put({This, 'WITH_GRANT_OPTION'}, "' WITH GRANT OPTION"),
    erlang:put({This, 'FAILED'}, "Failed"),
    erlang:put({This, 'GET_HOST_NAME'}, "getHostName()"),
    erlang:put({This, 'METHOD_ADD_USER'}, "addUser()"),
    erlang:put({This, 'METHOD_ADD_USERS'}, "addUsers()"),
    erlang:put({This, 'METHOD_ADD_DB'}, "addDb()"),
    erlang:put({This, 'METHOD_ADD_DATABASES'}, "addDatabases()"),
    erlang:put({This, 'METHOD_ADD_TABLES'}, "addTables()"),
    erlang:put({This, 'UNABLE_TO_CREATE_USER'}, "Unable to Create User: "),
    erlang:put({This, 'UNABLE_TO_CREATE_DATABASE'}, "Unable to Create Database: "),
    erlang:put({This, 'UNABLE_TO_CREATE_TABLES'}, "Unable to Create Tables"),
    erlang:put({This, 'ADD_TABLES_RESULTS_LABEL'}, "Add Table Results: "),
    ok.


new(DatabaseConnectionInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DatabaseConnectionInfoInterface),
    This.

'$init'(This, DatabaseConnectionInfoInterface) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(DatabaseConnectionInfoInterface, 'DbConnectionInfo')), '$ctor_N66641'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66571} -> apply(?MODULE, AllBinaryCtor_N66571, [This, DatabaseConnectionInfoInterface]);
        false ->
        'AbSqlBean':'$init'(This, DatabaseConnectionInfoInterface),
        init_fields(This)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66641'(This, ConnectionInfo) ->
        'AbSqlBean':'$init'(This, ConnectionInfo),
        init_fields(This).


getHostName(This) ->
        try
        try
            Addr = 'InetAddress':getLocalHost(),
            throw({'$return', (erlang:get({Addr, '$class'})):getHostName(Addr)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):put(Target_N66793, erlang:get({This, 'FAILED'}), This, erlang:get({This, 'GET_HOST_NAME'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addDbUser(This, HostName, Db, UserName, Password) when (is_list(HostName) orelse HostName =:= undefined), (is_list(Db) orelse Db =:= undefined), (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'GRANT_ALL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Db),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'DOT_STAR'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'TO'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, UserName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, HostName),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IDENTIFIED_BY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Password),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'WITH_GRANT_OPTION'})),
        SqlStatement = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
        (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):append(Target_N67291, SqlStatement) end)(erlang:get({This, sqlCommandLog})),
        (fun(Target_N67325) -> (erlang:get({Target_N67325, '$class'})):append(Target_N67325, erlang:get({erlang:get({This, commonSeps}), 'NEW_LINE'})) end)(erlang:get({This, sqlCommandLog})),
        'AbSqlBean':executeSQLStatement(This, SqlStatement),
        true;
addDbUser(This, Argument1, Argument2, Argument3, Argument4) ->
    'AbSqlBean':addDbUser(This, Argument1, Argument2, Argument3, Argument4).

addDbUser(This, Db, UserName, Password) when (is_list(Db) orelse Db =:= undefined), (is_list(UserName) orelse UserName =:= undefined), (is_list(Password) orelse Password =:= undefined) ->
        try
        try
            (erlang:get({This, '$class'})):addDbUser(This, erlang:get({This, 'AT_LOCALHOST'}), Db, UserName, Password),
            HostName = (erlang:get({This, '$class'})):getHostName(This),
            case (HostName =/= undefined) of
                true ->
                (erlang:get({This, '$class'})):addDbUser(This, HostName, Db, UserName, Password);
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67708) -> (erlang:get({Target_N67708, '$class'})):put(Target_N67708, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_USER'}), UserName]), This, erlang:get({This, 'METHOD_ADD_USER'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
addDbUser(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':addDbUser(This, Argument1, Argument2, Argument3).

addDb(This, Db) when (is_list(Db) orelse Db =:= undefined) ->
        try
        try
            SqlStatement = allbinary_java:string_concat([erlang:get({erlang:get({This, sqlStrings}), 'CREATE_DATABASE'}), Db]),
            (fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):append(Target_N67957, SqlStatement) end)(erlang:get({This, sqlCommandLog})),
            (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):append(Target_N67991, erlang:get({erlang:get({This, commonSeps}), 'NEW_LINE'})) end)(erlang:get({This, sqlCommandLog})),
            'AbSqlBean':executeSQLStatement(This, SqlStatement),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68094) -> (erlang:get({Target_N68094, '$class'})):put(Target_N68094, allbinary_java:string_concat([erlang:get({This, 'UNABLE_TO_CREATE_DATABASE'}), Db]), This, erlang:get({This, 'METHOD_ADD_DB'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
addDb(This, Argument1) ->
    'AbSqlBean':addDb(This, Argument1).

