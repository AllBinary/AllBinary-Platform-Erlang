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
% package org.allbinary.business.user.modules
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping
% import org.allbinary.business.user.modules.configuration.UserConfigurationInterface
% import org.allbinary.business.user.modules.configuration.UserConfigurationInterfaceFactory
% import org.allbinary.business.user.password.Password
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.business.user.role.UserRoleB
% import org.allbinary.business.user.role.UserRoleData
% import org.allbinary.business.user.username.UserName
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionData
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('User').
-allbinary_package('org.allbinary.business.user.modules').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UserInterface
-allbinary_implements(['UserInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, prefixName, undefined),
    allbinary_java:init_field(This, firstName, undefined),
    allbinary_java:init_field(This, lastName, undefined),
    allbinary_java:init_field(This, middleName, undefined),
    allbinary_java:init_field(This, suffixName, undefined),
    allbinary_java:init_field(This, company, undefined),
    allbinary_java:init_field(This, positionAtCompany, undefined),
    allbinary_java:init_field(This, mainEmail, undefined),
    allbinary_java:init_field(This, secondaryEmail, undefined),
    allbinary_java:init_field(This, homePhone, undefined),
    allbinary_java:init_field(This, cellPhone, undefined),
    allbinary_java:init_field(This, workPhone, undefined),
    allbinary_java:init_field(This, otherContact, undefined),
    allbinary_java:init_field(This, electronicDevice, undefined),
    allbinary_java:init_field(This, fax, undefined),
    allbinary_java:init_field(This, role, undefined),
    allbinary_java:init_field(This, encryption, undefined),
    allbinary_java:init_field(This, secret, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, enable, undefined),
    allbinary_java:init_field(This, permissions, undefined),
    allbinary_java:init_field(This, userConfigurationInterface, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, userConfigurationInterface}, 'UserConfigurationInterfaceFactory':getInstance()),
        erlang:put({This, password}, 'Password':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))).

new(Request) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Request),
    This.

'$init'(This, Request) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Request, 'HashMap')), '$ctor_N67623'}, {false, undefined}]) of
        {true, AllBinaryCtor_N67460} -> apply(?MODULE, AllBinaryCtor_N67460, [This, Request]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):toHashMap(Target_N67483) end)('RequestParams':new(Request))),
        erlang:put({This, userConfigurationInterface}, 'UserConfigurationInterfaceFactory':getInstance((erlang:get({This, '$class'})):getRole(This)))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N67623'(This, UserHashMap) ->
    init_fields(This),
        (erlang:get({This, '$class'})):getFormData(This, UserHashMap),
        erlang:put({This, userConfigurationInterface}, 'UserConfigurationInterfaceFactory':getInstance((erlang:get({This, '$class'})):getRole(This))).


% throws Exception
getFormData(This, UserHashMap) ->
        erlang:put({This, userName}, (fun(Target_N67789) -> (erlang:get({Target_N67789, '$class'})):get(Target_N67789) end)('UserName':new(UserHashMap))),
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67763', passwordString}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD'))))),
        StringValidationUtil = 'StringValidationUtil':getInstance(),
        case ((erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({This, userName})) andalso (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({local, ?MODULE, 'N67763', passwordString}))) of
            true ->
            erlang:put({This, userName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEUSERNAME'))))),
            erlang:put({local, ?MODULE, 'N67763', passwordString}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('WeblisketSessionData', 'REMOVABLEPASSWORD')))));
            false -> ok
        end,
        Encryption = (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'}))),
        Secret = (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'SECRET')))),
        erlang:put({This, password}, 'Password':new(erlang:get({local, ?MODULE, 'N67763', passwordString}))),
        erlang:put({This, prefixName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'PREFIXNAME'))))),
        erlang:put({This, firstName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'FIRSTNAME'))))),
        erlang:put({This, lastName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'LASTNAME'))))),
        erlang:put({This, middleName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'MIDDLENAME'))))),
        erlang:put({This, suffixName}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'SUFFIXNAME'))))),
        erlang:put({This, company}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'COMPANY'))))),
        erlang:put({This, positionAtCompany}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'POSITIONATCOMPANY'))))),
        erlang:put({This, mainEmail}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'MAINEMAIL'))))),
        erlang:put({This, secondaryEmail}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'SECONDARYEMAIL'))))),
        erlang:put({This, homePhone}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'HOMEPHONE'))))),
        erlang:put({This, cellPhone}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'CELLPHONE'))))),
        erlang:put({This, workPhone}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'WORKPHONE'))))),
        erlang:put({This, otherContact}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'OTHERCONTACT'))))),
        erlang:put({This, electronicDevice}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'ELECTRONICDEVICE'))))),
        erlang:put({This, fax}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'FAX'))))),
        erlang:put({This, role}, 'UserRoleB':getRole((erlang:get({UserHashMap, '$class'})):get(UserHashMap, (fun(Target_N69839) -> (erlang:get({Target_N69839, '$class'})):toString(Target_N69839) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME')))))),
        erlang:put({This, permissions}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get(allbinary_java:static_key('UserData', 'PERMISSIONS'))))),
        case ((not (erlang:get({StringValidationUtil, '$class'})):isEmpty(StringValidationUtil, erlang:get({This, permissions}))) andalso ((fun(Target_N70010) -> (erlang:get({Target_N70010, '$class'})):compareTo(Target_N70010, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)(erlang:get({This, permissions})) =:= 0)) of
            true ->
            erlang:put({This, permissions}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}))));
            false ->
            case (erlang:get({This, permissions}) =:= undefined) of
            true ->
            erlang:put({This, permissions}, "No Permissions");
            false -> ok
        end
        end,
        erlang:put({This, enable}, (erlang:get({StringUtil, '$class'})):getNonNull(StringUtil, (erlang:get({UserHashMap, '$class'})):get(UserHashMap, erlang:get({'EntryData':getInstance(), 'ENABLE'})))).

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N70364', valid}, true),
            case (not (fun(Target_N70430) -> (erlang:get({Target_N70430, '$class'})):booleanValue(Target_N70430) end)((fun(Target_N70437) -> (erlang:get({Target_N70437, '$class'})):isValid(Target_N70437, erlang:get({This, userName})) end)('UserName':getInstance()))) of
                true ->
                erlang:put({local, ?MODULE, 'N70364', valid}, false);
                false -> ok
            end,
            case (not (fun(Target_N70525) -> (erlang:get({Target_N70525, '$class'})):booleanValue(Target_N70525) end)((fun(Target_N70532) -> (erlang:get({Target_N70532, '$class'})):isValid(Target_N70532) end)(erlang:get({This, password})))) of
                true ->
                erlang:put({local, ?MODULE, 'N70364', valid}, false);
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, firstName}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) of
                true ->
                erlang:put({local, ?MODULE, 'N70364', valid}, false);
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, lastName}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) of
                true ->
                erlang:put({local, ?MODULE, 'N70364', valid}, false);
                false -> ok
            end,
            case ((not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, mainEmail}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) orelse (allbinary_java:index_of(erlang:get({This, mainEmail}), "@") =:= (-1))) of
                true ->
                erlang:put({local, ?MODULE, 'N70364', valid}, false);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N70364', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71013) -> (erlang:get({Target_N71013, '$class'})):contains(Target_N71013, erlang:get({'LogConfigTypeFactory':getInstance(), 'VALIDATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N71122) -> (erlang:get({Target_N71122, '$class'})):put(Target_N71122, "Failed to validate form", This, erlang:get({CommonStrings, 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'UserName':getValidationInfo(erlang:get({This, userName}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71428) -> (erlang:get({Target_N71428, '$class'})):getValidationInfo(Target_N71428) end)(erlang:get({This, password}))),
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, firstName}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid First Name.<br />");
                false -> ok
            end,
            case (not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, lastName}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid Last Name.<br />");
                false -> ok
            end,
            case ((not (erlang:get({StringValidationUtil, '$class'})):isValidRequired(StringValidationUtil, erlang:get({This, mainEmail}), 1, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN')))) orelse (allbinary_java:index_of(erlang:get({This, mainEmail}), "@") =:= (-1))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Please enter a valid email address.<br />");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N71809) -> (erlang:get({Target_N71809, '$class'})):contains(Target_N71809, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71868) -> (erlang:get({Target_N71868, '$class'})):put(Target_N71868, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userName}, Value).

setPrefixName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, prefixName}, Value).

setFirstName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, firstName}, Value).

setLastName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, lastName}, Value).

setMiddleName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, middleName}, Value).

setSuffixName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, suffixName}, Value).

setCompany(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, company}, Value).

setPositionAtCompany(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, positionAtCompany}, Value).

setMainEmail(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, mainEmail}, Value).

setSecondaryEmail(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, secondaryEmail}, Value).

setHomePhone(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, homePhone}, Value).

setCellPhone(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, cellPhone}, Value).

setWorkPhone(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, workPhone}, Value).

setOtherContact(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, otherContact}, Value).

setElectronicContact(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, electronicDevice}, Value).

setFax(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, fax}, Value).

setRole(This, Role) ->
        erlang:put({This, role}, Role).

setPermissions(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, permissions}, Value).

setEncryption(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, encryption}, Value).

setSecret(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, secret}, Value).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N73436) -> (erlang:get({Target_N73436, '$class'})):set(Target_N73436, Value) end)(erlang:get({This, password})).

enable(This) ->
        (erlang:get({This, '$class'})):setEnable(This, "Yes").

disable(This) ->
        (erlang:get({This, '$class'})):setEnable(This, "No").

setEnable(This, Enable) when (is_list(Enable) orelse Enable =:= undefined) ->
        erlang:put({This, enable}, Enable).

getUserName(This) ->
        erlang:get({This, userName}).

getPrefixName(This) ->
        erlang:get({This, prefixName}).

getFirstName(This) ->
        erlang:get({This, firstName}).

getLastName(This) ->
        erlang:get({This, lastName}).

getMiddleName(This) ->
        erlang:get({This, middleName}).

getSuffixName(This) ->
        erlang:get({This, suffixName}).

getCompany(This) ->
        erlang:get({This, company}).

getPositionAtCompany(This) ->
        erlang:get({This, positionAtCompany}).

getMainEmail(This) ->
        erlang:get({This, mainEmail}).

getSecondaryEmail(This) ->
        erlang:get({This, secondaryEmail}).

getHomePhone(This) ->
        erlang:get({This, homePhone}).

getCellPhone(This) ->
        erlang:get({This, cellPhone}).

getWorkPhone(This) ->
        erlang:get({This, workPhone}).

getOtherContact(This) ->
        erlang:get({This, otherContact}).

getElectronicContact(This) ->
        erlang:get({This, electronicDevice}).

getFax(This) ->
        erlang:get({This, fax}).

getRole(This) ->
        erlang:get({This, role}).

getPermissions(This) ->
        erlang:get({This, permissions}).

getEncryption(This) ->
        erlang:get({This, encryption}).

getSecret(This) ->
        erlang:get({This, secret}).

getPassword(This) ->
        (fun(Target_N74582) -> (erlang:get({Target_N74582, '$class'})):get(Target_N74582) end)(erlang:get({This, password})).

% throws Exception
toVector(This) ->
        Values = 'BasicArrayListD':new(),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, userName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, prefixName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, firstName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, lastName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, middleName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, suffixName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, company})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, positionAtCompany})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, mainEmail})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, secondaryEmail})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, homePhone})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, cellPhone})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, workPhone})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, otherContact})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, electronicDevice})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, fax})),
        (erlang:get({Values, '$class'})):add(Values, (fun(Target_N75235) -> (erlang:get({Target_N75235, '$class'})):toString(Target_N75235) end)((erlang:get({This, '$class'})):getRole(This))),
        UserConfigurationDomDocumentMapping = 'UserConfigurationDomDocumentMapping':new((erlang:get({This, '$class'})):getUserConfigurationInterface(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({UserConfigurationDomDocumentMapping, '$class'})):toDomDocumentString(UserConfigurationDomDocumentMapping)),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, permissions})),
        (erlang:get({Values, '$class'})):addAllList(Values, (fun(Target_N75403) -> (erlang:get({Target_N75403, '$class'})):toVector(Target_N75403, erlang:get({This, secret})) end)(erlang:get({This, password}))),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, enable})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N75540) -> (erlang:get({Target_N75540, '$class'})):toString(Target_N75540) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, Time),
        Values.

% throws Exception
toHashMap(This) ->
        Values = (fun(Target_N75723) -> (erlang:get({Target_N75723, '$class'})):createHashMap(Target_N75723) end)('StdUtil':getInstance()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'USERNAME')), erlang:get({This, userName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'PREFIXNAME')), erlang:get({This, prefixName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'FIRSTNAME')), erlang:get({This, firstName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'LASTNAME')), erlang:get({This, lastName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'MIDDLENAME')), erlang:get({This, middleName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'SUFFIXNAME')), erlang:get({This, suffixName})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'COMPANY')), erlang:get({This, company})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'POSITIONATCOMPANY')), erlang:get({This, positionAtCompany})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'MAINEMAIL')), erlang:get({This, mainEmail})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'SECONDARYEMAIL')), erlang:get({This, secondaryEmail})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'HOMEPHONE')), erlang:get({This, homePhone})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'CELLPHONE')), erlang:get({This, cellPhone})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'WORKPHONE')), erlang:get({This, workPhone})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'OTHERCONTACT')), erlang:get({This, otherContact})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'ELECTRONICDEVICE')), erlang:get({This, electronicDevice})),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'FAX')), erlang:get({This, fax})),
        case ((erlang:get({This, '$class'})):getRole(This) =/= undefined) of
            true ->
            (erlang:get({Values, '$class'})):put(Values, (fun(Target_N76562) -> (erlang:get({Target_N76562, '$class'})):toString(Target_N76562) end)(erlang:get(allbinary_java:static_key('UserRoleData', 'NAME'))), (fun(Target_N76586) -> (erlang:get({Target_N76586, '$class'})):toString(Target_N76586) end)((erlang:get({This, '$class'})):getRole(This)));
            false -> ok
        end,
        UserConfigurationDomDocumentMapping = 'UserConfigurationDomDocumentMapping':new((erlang:get({This, '$class'})):getUserConfigurationInterface(This)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'CONFIGURATION')), (erlang:get({UserConfigurationDomDocumentMapping, '$class'})):toDomDocumentString(UserConfigurationDomDocumentMapping)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'PERMISSIONS')), erlang:get({This, permissions})),
        (erlang:get({Values, '$class'})):putAll(Values, (fun(Target_N76789) -> (erlang:get({Target_N76789, '$class'})):toHashMap(Target_N76789, erlang:get({This, secret})) end)(erlang:get({This, password}))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enable})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N76950) -> (erlang:get({Target_N76950, '$class'})):toString(Target_N76950) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        Values.

toPasswordHashMap(This) ->
        (fun(Target_N77118) -> (erlang:get({Target_N77118, '$class'})):toHashMap(Target_N77118, erlang:get({This, secret})) end)(erlang:get({This, password})).

validateSession(This, WeblisketSession) ->
        (erlang:get({WeblisketSession, '$class'})):setAuthenticated(WeblisketSession),
        (erlang:get({WeblisketSession, '$class'})):setRole(WeblisketSession, (erlang:get({This, '$class'})):getRole(This)),
        (erlang:get({WeblisketSession, '$class'})):setUserName(WeblisketSession, (erlang:get({This, '$class'})):getUserName(This)).

updateSession(This, WeblisketSession) ->
        ok.

isSessionValid(This) ->
        true.

% throws Exception
getKey(This) ->
        erlang:get({This, userName}).

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

getUserConfigurationInterface(This) ->
        erlang:get({This, userConfigurationInterface}).

setUserConfigurationInterface(This, UserConfigurationInterface) ->
        erlang:put({This, userConfigurationInterface}, UserConfigurationInterface).

