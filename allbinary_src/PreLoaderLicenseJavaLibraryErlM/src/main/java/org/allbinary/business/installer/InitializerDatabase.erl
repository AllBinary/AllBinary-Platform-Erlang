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
% package org.allbinary.business.installer
% import java.util.HashMap
% import java.util.Map
% import java.util.Set
% import org.allbinary.business.init.db.DatabaseConnectionInfoInterface
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('InitializerDatabase').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAXDB'}, 30),
    erlang:put({?MODULE, 'MAX'}, 16),
    erlang:put({?MODULE, 'MIN'}, 4),
    erlang:put({?MODULE, 'MINPASSWORD'}, 0),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, adminDbUserName, undefined),
    allbinary_java:init_field(This, adminDbPassword, undefined),
    allbinary_java:init_field(This, adminJdbcDriver, undefined),
    allbinary_java:init_field(This, adminSchema, undefined),
    allbinary_java:init_field(This, adminServer, undefined),
    allbinary_java:init_field(This, adminPort, undefined),
    allbinary_java:init_field(This, initDb, undefined),
    ok.


new(AbeClientInformation, Map) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AbeClientInformation, Map),
    This.

'$init'(This, AbeClientInformation, Map) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Map, 'HashMap')), '$ctor_N67316'}, {false, undefined}]) of
        {true, AllBinaryCtor_N66434} -> apply(?MODULE, AllBinaryCtor_N66434, [This, AbeClientInformation, Map]);
        false ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        HashMap = (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):createHashMap(Target_N66506) end)('StdUtil':getInstance()),
        Keys = (erlang:get({Map, '$class'})):keySet(Map),
        KeyArray = (erlang:get({Keys, '$class'})):toArray(Keys),
        Size = array:size(KeyArray),
        lists:foreach(fun(Index) ->
            Key = array:get(Index, KeyArray),
            Values = (erlang:get({Map, '$class'})):get(Map, Key),
            (erlang:get({HashMap, '$class'})):put(HashMap, allbinary_java:to_string(Key), allbinary_java:to_string(array:get(0, Values))),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "key: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Key),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Value: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, array:get(0, Values)),
            (fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):putF(Target_N67105, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()") end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):getFormData(This, AbeClientInformation, HashMap)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67316'(This, AbeClientInformation, InitHashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, AbeClientInformation, InitHashMap).


getFormData(This, AbeClientInformation, HashMap) ->
        try
            InitializerData = 'InitializerData':getInstance(),
            (erlang:get({This, '$class'})):setAdminDbUserName(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'DBUSER'}))),
            (erlang:get({This, '$class'})):setAdminDbPassword(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'DBPASSWORD'}))),
            (erlang:get({This, '$class'})):setAdminJdbcDriver(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'ADMINJDBCDRIVER'}))),
            (erlang:get({This, '$class'})):setAdminSchema(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'ADMINSCHEMA'}))),
            (erlang:get({This, '$class'})):setAdminServer(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'ADMINSERVER'}))),
            (erlang:get({This, '$class'})):setAdminPort(This, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'ADMINPORT'}))),
            DbConnectionInfo = 'DbConnectionInfo':new(),
            AdminDbName = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            (erlang:get({DbConnectionInfo, '$class'})):setJdbcDriver(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminJdbcDriver(This)),
            (erlang:get({DbConnectionInfo, '$class'})):setName(DbConnectionInfo, AdminDbName),
            (erlang:get({DbConnectionInfo, '$class'})):setUserName(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminDbUserName(This)),
            (erlang:get({DbConnectionInfo, '$class'})):setPassword(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminDbPassword(This)),
            (erlang:get({DbConnectionInfo, '$class'})):setSchema(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminSchema(This)),
            (erlang:get({DbConnectionInfo, '$class'})):setServer(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminServer(This)),
            (erlang:get({DbConnectionInfo, '$class'})):setPort(DbConnectionInfo, (erlang:get({This, '$class'})):getAdminPort(This)),
            erlang:put({This, initDb}, 'DynamicInitDb':new(AbeClientInformation, DbConnectionInfo))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68257) -> (erlang:get({Target_N68257, '$class'})):put(Target_N68257, "Unable to get form data", This, "getFormData()", E) end)(erlang:get({This, logUtil}))
        end.

isJdbcDriverValid(This, JdbcDriverClassPathString) when (is_list(JdbcDriverClassPathString) orelse JdbcDriverClassPathString =:= undefined) ->
        try
        try
            (fun(Target_N68408) -> (erlang:get({Target_N68408, '$class'})):newInstance(Target_N68408) end)('Class':forName(JdbcDriverClassPathString)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68467) -> (erlang:get({Target_N68467, '$class'})):contains(Target_N68467, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N68576) -> (erlang:get({Target_N68576, '$class'})):put(Target_N68576, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        erlang:put({local, ?MODULE, 'N68713', isValid}, true),
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, adminJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N68713', isValid}, false);
            false -> ok
        end,
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, adminDbUserName}), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MIN')), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N68713', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, adminDbPassword}), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N68713', isValid}, false);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N68713', isValid}).

getJdbcDriverValidationInfo(This, JdbcDriver) when (is_list(JdbcDriver) orelse JdbcDriver =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The JDBC driver ("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, JdbcDriver),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ") you have provided is not valid.<br/>"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getInvalidInfo(This) ->
        IsValid = true,
        erlang:put({local, ?MODULE, 'N69275', isJdbcDriversValid}, true),
        StringBuffer = 'StringMaker':new(),
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, adminJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N69275', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, (erlang:get({This, '$class'})):getAdminJdbcDriver(This)));
            false -> ok
        end,
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, adminDbUserName}), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MIN')), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Admin username should be < ", erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, adminDbPassword}), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Admin password should be < ", erlang:get(allbinary_java:static_key('InitializerDatabase', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('InitializerDatabase', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not erlang:get({local, ?MODULE, 'N69275', isJdbcDriversValid})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N69900) -> (erlang:get({Target_N69900, '$class'})):getJdbcDriverSolutionInfo(Target_N69900) end)('InitializerData':getInstance()));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createUsers(This) ->
        try
        try
            (fun(Target_N69991) -> (erlang:get({Target_N69991, '$class'})):addUsers(Target_N69991) end)(erlang:get({This, initDb})),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70038) -> (erlang:get({Target_N70038, '$class'})):put(Target_N70038, "Unable to Create Users", This, "createUsers()", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createDatabases(This) ->
        try
        try
            (fun(Target_N70147) -> (erlang:get({Target_N70147, '$class'})):addDatabases(Target_N70147) end)(erlang:get({This, initDb})),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70190) -> (erlang:get({Target_N70190, '$class'})):put(Target_N70190, "Unable to Create Databases", This, "createDatabases()", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createTables(This) ->
        try
        try
            (fun(Target_N70299) -> (erlang:get({Target_N70299, '$class'})):addTables(Target_N70299) end)(erlang:get({This, initDb})),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70342) -> (erlang:get({Target_N70342, '$class'})):put(Target_N70342, "Unable to Create Tables", This, "createTables()", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAdminDbUserName(This) ->
        erlang:get({This, adminDbUserName}).

setAdminDbUserName(This, AdminDbUserName) when (is_list(AdminDbUserName) orelse AdminDbUserName =:= undefined) ->
        erlang:put({This, adminDbUserName}, AdminDbUserName).

getAdminDbPassword(This) ->
        erlang:get({This, adminDbPassword}).

setAdminDbPassword(This, AdminDbPassword) when (is_list(AdminDbPassword) orelse AdminDbPassword =:= undefined) ->
        erlang:put({This, adminDbPassword}, AdminDbPassword).

getAdminJdbcDriver(This) ->
        erlang:get({This, adminJdbcDriver}).

setAdminJdbcDriver(This, AdminJdbcDriver) when (is_list(AdminJdbcDriver) orelse AdminJdbcDriver =:= undefined) ->
        erlang:put({This, adminJdbcDriver}, AdminJdbcDriver).

getAdminSchema(This) ->
        erlang:get({This, adminSchema}).

setAdminSchema(This, AdminSchema) when (is_list(AdminSchema) orelse AdminSchema =:= undefined) ->
        erlang:put({This, adminSchema}, AdminSchema).

getAdminServer(This) ->
        erlang:get({This, adminServer}).

setAdminServer(This, AdminServer) when (is_list(AdminServer) orelse AdminServer =:= undefined) ->
        erlang:put({This, adminServer}, AdminServer).

getAdminPort(This) ->
        erlang:get({This, adminPort}).

setAdminPort(This, AdminPort) when (is_list(AdminPort) orelse AdminPort =:= undefined) ->
        erlang:put({This, adminPort}, AdminPort).

