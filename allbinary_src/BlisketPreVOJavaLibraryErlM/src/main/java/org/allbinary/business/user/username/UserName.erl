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
% package org.allbinary.business.user.username
% import java.util.HashMap
% import org.allbinary.business.user.UserData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('UserName').
-allbinary_package('org.allbinary.business.user.username').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'UserName':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, userName, undefined),
    ok.


getInstance() ->
        get(allbinary_java:static_key('UserName', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        put({This, userName}, (get({HashMap, '$class'})):get(HashMap, get(allbinary_java:static_key('UserData', 'USERNAME')))).

isValid(This) ->
        try
        try
            throw({'$return', (get({This, '$class'})):isValid(This, get({This, userName}))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66258) -> (get({Target_N66258, '$class'})):contains(Target_N66258, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, "isUserNameValid()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This) ->
        get({This, userName}).

isValid(This, AUserName) when (is_list(AUserName) orelse AUserName =:= undefined) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            BooleanFactory = 'BooleanFactory':getInstance(),
            put({local, valid}, get({BooleanFactory, 'TRUE'})),
            case (fun(Target_N66637) -> (get({Target_N66637, '$class'})):contains(Target_N66637, get({'LogConfigTypeFactory':getInstance(), 'VALIDATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["UserName: ", AUserName]), This, get({CommonStrings, 'IS_VALID'}));
                false -> ok
            end,
            case (not (fun(Target_N66765) -> (get({Target_N66765, '$class'})):isValidRequired(Target_N66765, AUserName, 5, get(allbinary_java:static_key('UserData', 'MAXLEN'))) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N66829) -> (get({Target_N66829, '$class'})):contains(Target_N66829, get({'LogConfigTypeFactory':getInstance(), 'VALIDATION'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "UserName is invalid", This, get({CommonStrings, 'IS_VALID'}));
                    false -> ok
                end,
                put({local, valid}, get({BooleanFactory, 'FALSE'}));
                false -> ok
            end,
            throw({'$return', get({local, valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67000) -> (get({Target_N67000, '$class'})):contains(Target_N67000, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({CommonStrings, 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getValidationInfo(AUserName) when (is_list(AUserName) orelse AUserName =:= undefined) ->
        try
        case (not (fun(Target_N67215) -> (get({Target_N67215, '$class'})):isValidRequired(Target_N67215, AUserName, 5, get(allbinary_java:static_key('UserData', 'MAXLEN'))) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', "Please enter a User Name with more than 5 characters.<br/>"});
            false -> ok
        end,
        get({'StringUtil':getInstance(), 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

