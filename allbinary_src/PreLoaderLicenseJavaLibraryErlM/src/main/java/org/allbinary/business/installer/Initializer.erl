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
% import org.allbinary.business.init.db.HistoryDbInitInfo
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.init.db.LogDbInitInfo
% import org.allbinary.business.init.db.StaticPagesDbInitInfo
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('Initializer').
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
    allbinary_java:init_field(This, userJdbcDriver, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, userUserName, undefined),
    allbinary_java:init_field(This, userPassword, undefined),
    allbinary_java:init_field(This, userSchema, undefined),
    allbinary_java:init_field(This, userServer, undefined),
    allbinary_java:init_field(This, userPort, undefined),
    allbinary_java:init_field(This, historyJdbcDriver, undefined),
    allbinary_java:init_field(This, historyName, undefined),
    allbinary_java:init_field(This, historyUserName, undefined),
    allbinary_java:init_field(This, historyPassword, undefined),
    allbinary_java:init_field(This, historySchema, undefined),
    allbinary_java:init_field(This, historyServer, undefined),
    allbinary_java:init_field(This, historyPort, undefined),
    allbinary_java:init_field(This, logJdbcDriver, undefined),
    allbinary_java:init_field(This, logName, undefined),
    allbinary_java:init_field(This, logUserName, undefined),
    allbinary_java:init_field(This, logPassword, undefined),
    allbinary_java:init_field(This, logSchema, undefined),
    allbinary_java:init_field(This, logServer, undefined),
    allbinary_java:init_field(This, logPort, undefined),
    allbinary_java:init_field(This, inventoryJdbcDriver, undefined),
    allbinary_java:init_field(This, inventoryName, undefined),
    allbinary_java:init_field(This, inventoryUserName, undefined),
    allbinary_java:init_field(This, inventoryPassword, undefined),
    allbinary_java:init_field(This, inventorySchema, undefined),
    allbinary_java:init_field(This, inventoryServer, undefined),
    allbinary_java:init_field(This, inventoryPort, undefined),
    allbinary_java:init_field(This, staticPagesJdbcDriver, undefined),
    allbinary_java:init_field(This, staticPagesName, undefined),
    allbinary_java:init_field(This, staticPagesUserName, undefined),
    allbinary_java:init_field(This, staticPagesPassword, undefined),
    allbinary_java:init_field(This, staticPagesSchema, undefined),
    allbinary_java:init_field(This, staticPagesServer, undefined),
    allbinary_java:init_field(This, staticPagesPort, undefined),
    ok.


new(Map) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Map),
    This.

'$init'(This, Map) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Map, 'HashMap')), '$ctor_N68124'}, {false, undefined}]) of
        {true, AllBinaryCtor_N67309} -> apply(?MODULE, AllBinaryCtor_N67309, [This, Map]);
        false ->
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        HashMap = (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):createHashMap(Target_N67374) end)('StdUtil':getInstance()),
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
            (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):putF(Target_N67952, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, "getFormData()") end)(erlang:get({This, logUtil}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):getFormData(This, HashMap)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N68124'(This, InitHashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, InitHashMap).


getFormData(This, HashMap) ->
        try
            InitializerData = 'InitializerData':getInstance(),
            erlang:put({This, userJdbcDriver}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERJDBCDRIVER'}))),
            erlang:put({This, userName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERNAME'}))),
            erlang:put({This, userUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERUSERNAME'}))),
            erlang:put({This, userPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERPASSWORD'}))),
            erlang:put({This, userSchema}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERSCHEMA'}))),
            erlang:put({This, userServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERSERVER'}))),
            erlang:put({This, userPort}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'CUSTOMERPORT'}))),
            erlang:put({This, historyJdbcDriver}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYJDBCDRIVER'}))),
            erlang:put({This, historyName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYNAME'}))),
            erlang:put({This, historyUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYUSERNAME'}))),
            erlang:put({This, historyPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYPASSWORD'}))),
            erlang:put({This, historySchema}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYSCHEMA'}))),
            erlang:put({This, historyServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYSERVER'}))),
            erlang:put({This, historyPort}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'HISTORYPORT'}))),
            erlang:put({This, logJdbcDriver}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGJDBCDRIVER'}))),
            erlang:put({This, logName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGNAME'}))),
            erlang:put({This, logUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGUSERNAME'}))),
            erlang:put({This, logPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGPASSWORD'}))),
            erlang:put({This, logSchema}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGSCHEMA'}))),
            erlang:put({This, logServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGSERVER'}))),
            erlang:put({This, logPort}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'LOGPORT'}))),
            erlang:put({This, inventoryJdbcDriver}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYJDBCDRIVER'}))),
            erlang:put({This, inventoryName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYNAME'}))),
            erlang:put({This, inventoryUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYUSERNAME'}))),
            erlang:put({This, inventoryPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYPASSWORD'}))),
            erlang:put({This, inventorySchema}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYSCHEMA'}))),
            erlang:put({This, inventoryServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYSERVER'}))),
            erlang:put({This, inventoryPort}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'INVENTORYPORT'}))),
            erlang:put({This, staticPagesJdbcDriver}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESJDBCDRIVER'}))),
            erlang:put({This, staticPagesName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESNAME'}))),
            erlang:put({This, staticPagesUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESUSERNAME'}))),
            erlang:put({This, staticPagesPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESPASSWORD'}))),
            erlang:put({This, staticPagesSchema}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESSCHEMA'}))),
            erlang:put({This, staticPagesServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESSERVER'}))),
            erlang:put({This, staticPagesPort}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({InitializerData, 'STATICPAGESPORT'})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70611) -> (erlang:get({Target_N70611, '$class'})):put(Target_N70611, "Unable to get form data", This, "getFormData()", E) end)(erlang:get({This, logUtil}))
        end.

isJdbcDriverValid(This, JdbcDriverClassPathString) when (is_list(JdbcDriverClassPathString) orelse JdbcDriverClassPathString =:= undefined) ->
        try
        try
            (fun(Target_N70731) -> (erlang:get({Target_N70731, '$class'})):newInstance(Target_N70731) end)('Class':forName(JdbcDriverClassPathString)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70790) -> (erlang:get({Target_N70790, '$class'})):contains(Target_N70790, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N70899) -> (erlang:get({Target_N70899, '$class'})):put(Target_N70899, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        erlang:put({local, ?MODULE, 'N71036', isValid}, true),
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, userJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, userName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, userUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, userPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, historyJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, historyName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, historyUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, historyPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, logJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, logName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, logUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, logPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, inventoryJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, inventoryPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, staticPagesJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, staticPagesName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, staticPagesUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, staticPagesPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            erlang:put({local, ?MODULE, 'N71036', isValid}, false);
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N71036', isValid}).

getJdbcDriverValidationInfo(This, JdbcDriver) when (is_list(JdbcDriver) orelse JdbcDriver =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The JDBC driver ("),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, JdbcDriver),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ") you have provided is not valid.<br/>"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getJdbcDriverSolutionInfo(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "1. A JDBC driver you specified is not in your classpath.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "2. The JDBC driver you specified does not exit.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution: Get a JDBC driver. <br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "3. The JDBC driver you specified is not valid.<br/>"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Solution: Use a valid JDBC driver.<p/>"),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

getInvalidInfo(This) ->
        erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, true),
        StringBuffer = 'StringMaker':new(),
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, userJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, erlang:get({This, userJdbcDriver})));
            false -> ok
        end,
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, userName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["User db name should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAXDB'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, userUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["User db username should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, userPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["User DB password should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, historyJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, erlang:get({This, historyJdbcDriver})));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, historyName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["History db should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAXDB'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, historyUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["History db username should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, historyPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["History db password should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, logJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, erlang:get({This, logJdbcDriver})));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, logName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Log db should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAXDB'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, logUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Log db username should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, logPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Log db password should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, inventoryJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, erlang:get({This, inventoryJdbcDriver})));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventory db should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAXDB'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, inventoryUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventory db username should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, inventoryPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventory DB password should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({This, '$class'})):isJdbcDriverValid(This, erlang:get({This, staticPagesJdbcDriver}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73465', isJdbcDriversValid}, false),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverValidationInfo(This, erlang:get({This, staticPagesJdbcDriver})));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, staticPagesName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAXDB')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Static Pages db should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAXDB'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, staticPagesUserName}), erlang:get(allbinary_java:static_key('Initializer', 'MIN')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Static Pages db username should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MIN'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not (erlang:get({StringValidationUtil, '$class'})):isValidNotRequired(StringValidationUtil, erlang:get({This, staticPagesPassword}), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD')), erlang:get(allbinary_java:static_key('Initializer', 'MAX')))) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Static Pages DB password should be < ", erlang:get(allbinary_java:static_key('Initializer', 'MAX'))]), " and > "]), erlang:get(allbinary_java:static_key('Initializer', 'MINPASSWORD'))]), " characters in length.<br />"]));
            false -> ok
        end,
        case (not erlang:get({local, ?MODULE, 'N73465', isJdbcDriversValid})) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getJdbcDriverSolutionInfo(This));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

% throws Exception
set(This) ->
        (fun(Target_N76719) -> (erlang:get({Target_N76719, '$class'})):putF(Target_N76719, "Creating DB connection files", This, "set()") end)(erlang:get({This, logUtil})),
        UserDbInitInfo = 'UserDbInitInfo':new(false),
        (erlang:get({UserDbInitInfo, '$class'})):setJdbcDriver(UserDbInitInfo, erlang:get({This, userJdbcDriver})),
        (erlang:get({UserDbInitInfo, '$class'})):setName(UserDbInitInfo, erlang:get({This, userName})),
        (erlang:get({UserDbInitInfo, '$class'})):setUserName(UserDbInitInfo, erlang:get({This, userUserName})),
        (erlang:get({UserDbInitInfo, '$class'})):setPassword(UserDbInitInfo, erlang:get({This, userPassword})),
        (erlang:get({UserDbInitInfo, '$class'})):setSchema(UserDbInitInfo, erlang:get({This, userSchema})),
        (erlang:get({UserDbInitInfo, '$class'})):setServer(UserDbInitInfo, erlang:get({This, userServer})),
        (erlang:get({UserDbInitInfo, '$class'})):setPort(UserDbInitInfo, erlang:get({This, userPort})),
        (erlang:get({UserDbInitInfo, '$class'})):setHasRead(UserDbInitInfo, true),
        (erlang:get({UserDbInitInfo, '$class'})):write(UserDbInitInfo),
        HistoryDbInitInfo = 'HistoryDbInitInfo':new(false),
        (erlang:get({HistoryDbInitInfo, '$class'})):setJdbcDriver(HistoryDbInitInfo, erlang:get({This, historyJdbcDriver})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setName(HistoryDbInitInfo, erlang:get({This, historyName})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setUserName(HistoryDbInitInfo, erlang:get({This, historyUserName})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setPassword(HistoryDbInitInfo, erlang:get({This, historyPassword})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setSchema(HistoryDbInitInfo, erlang:get({This, historySchema})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setServer(HistoryDbInitInfo, erlang:get({This, historyServer})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setPort(HistoryDbInitInfo, erlang:get({This, historyPort})),
        (erlang:get({HistoryDbInitInfo, '$class'})):setHasRead(HistoryDbInitInfo, true),
        (erlang:get({HistoryDbInitInfo, '$class'})):write(HistoryDbInitInfo),
        LogDbInitInfo = 'LogDbInitInfo':new(false),
        (erlang:get({LogDbInitInfo, '$class'})):setJdbcDriver(LogDbInitInfo, erlang:get({This, logJdbcDriver})),
        (erlang:get({LogDbInitInfo, '$class'})):setName(LogDbInitInfo, erlang:get({This, logName})),
        (erlang:get({LogDbInitInfo, '$class'})):setUserName(LogDbInitInfo, erlang:get({This, logUserName})),
        (erlang:get({LogDbInitInfo, '$class'})):setPassword(LogDbInitInfo, erlang:get({This, logPassword})),
        (erlang:get({LogDbInitInfo, '$class'})):setSchema(LogDbInitInfo, erlang:get({This, logSchema})),
        (erlang:get({LogDbInitInfo, '$class'})):setServer(LogDbInitInfo, erlang:get({This, logServer})),
        (erlang:get({LogDbInitInfo, '$class'})):setPort(LogDbInitInfo, erlang:get({This, logPort})),
        (erlang:get({LogDbInitInfo, '$class'})):setHasRead(LogDbInitInfo, true),
        (erlang:get({LogDbInitInfo, '$class'})):write(LogDbInitInfo),
        StaticPagesDbInitInfo = 'StaticPagesDbInitInfo':new(false),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setJdbcDriver(StaticPagesDbInitInfo, erlang:get({This, staticPagesJdbcDriver})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setName(StaticPagesDbInitInfo, erlang:get({This, staticPagesName})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setUserName(StaticPagesDbInitInfo, erlang:get({This, staticPagesUserName})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setPassword(StaticPagesDbInitInfo, erlang:get({This, staticPagesPassword})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setSchema(StaticPagesDbInitInfo, erlang:get({This, staticPagesSchema})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setServer(StaticPagesDbInitInfo, erlang:get({This, staticPagesServer})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setPort(StaticPagesDbInitInfo, erlang:get({This, staticPagesPort})),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):setHasRead(StaticPagesDbInitInfo, true),
        (erlang:get({StaticPagesDbInitInfo, '$class'})):write(StaticPagesDbInitInfo),
        InventoryDbInitInfo = 'InventoryDbInitInfo':new(false),
        (erlang:get({InventoryDbInitInfo, '$class'})):setJdbcDriver(InventoryDbInitInfo, erlang:get({This, inventoryJdbcDriver})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setName(InventoryDbInitInfo, erlang:get({This, inventoryName})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setUserName(InventoryDbInitInfo, erlang:get({This, inventoryUserName})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setPassword(InventoryDbInitInfo, erlang:get({This, inventoryPassword})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setSchema(InventoryDbInitInfo, erlang:get({This, inventorySchema})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setServer(InventoryDbInitInfo, erlang:get({This, inventoryServer})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setPort(InventoryDbInitInfo, erlang:get({This, inventoryPort})),
        (erlang:get({InventoryDbInitInfo, '$class'})):setHasRead(InventoryDbInitInfo, true),
        (erlang:get({InventoryDbInitInfo, '$class'})):write(InventoryDbInitInfo),
        (fun(Target_N78411) -> (erlang:get({Target_N78411, '$class'})):putF(Target_N78411, "Created DB connection files", This, "set()") end)(erlang:get({This, logUtil})).

