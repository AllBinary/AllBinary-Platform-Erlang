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
% package org.allbinary.business.user.password
% import java.util.HashMap
% import java.util.Random
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.UserData
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.SuperCrypt
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('Password').
-allbinary_package('org.allbinary.business.user.password').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, password, undefined),
    ok.


new(Password) when (is_list(Password) orelse Password =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Password),
    This.

'$init'(This, Password) when (is_list(Password) orelse Password =:= undefined) ->
    init_fields(This),
        erlang:put({This, password}, Password).

set(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, password}, Value).

get(This) ->
        erlang:get({This, password}).

isValid(This) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        try
            erlang:put({local, ?MODULE, 'N66280', valid}, true),
            case (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):contains(Target_N66392, erlang:get({'LogConfigTypeFactory':getInstance(), 'VALIDATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):putF(Target_N66451, allbinary_java:string_concat(["Password: ", erlang:get({This, password})]), This, erlang:get({CommonStrings, 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (not (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):isValidRequired(Target_N66523, erlang:get({This, password}), 6, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN'))) end)('StringValidationUtil':getInstance())) of
                true ->
                case (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):contains(Target_N66590, erlang:get({'LogConfigTypeFactory':getInstance(), 'VALIDATION'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N66649) -> (erlang:get({Target_N66649, '$class'})):putF(Target_N66649, "Password is invalid", This, erlang:get({CommonStrings, 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66280', valid}, false);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66280', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66761) -> (erlang:get({Target_N66761, '$class'})):contains(Target_N66761, erlang:get({'LogConfigTypeFactory':getInstance(), 'VALIDATIONERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66820) -> (erlang:get({Target_N66820, '$class'})):put(Target_N66820, "Failed to validate form", "Password", erlang:get({CommonStrings, 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getValidationInfo(This) ->
        try
        case (not (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):isValidRequired(Target_N66957, erlang:get({This, password}), 6, erlang:get(allbinary_java:static_key('UserData', 'MAXLEN'))) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', "Please enter a Password with more than 6 characters.<br />"});
            false -> ok
        end,
        StringUtil = 'StringUtil':getInstance(),
        erlang:get({StringUtil, 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toVector(This, Secret) when (is_list(Secret) orelse Secret =:= undefined) ->
        erlang:put({This, password}, (fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):getNonNull(Target_N67150, erlang:get({This, password})) end)('StringUtil':getInstance())),
        Random = (fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):nextInt(Target_N67201, erlang:get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
        Vector = 'BasicArrayListD':new(),
        (erlang:get({Vector, '$class'})):add(Vector, (erlang:get({Random, '$class'})):toString(Random)),
        (erlang:get({Vector, '$class'})):add(Vector, Secret),
        (erlang:get({Vector, '$class'})):add(Vector, (fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):encrypt(Target_N67396, erlang:get({This, password})) end)('SuperCrypt':new(Random))),
        Vector.

toHashMap(This, Secret) when (is_list(Secret) orelse Secret =:= undefined) ->
        erlang:put({This, password}, (fun(Target_N67524) -> (erlang:get({Target_N67524, '$class'})):getNonNull(Target_N67524, erlang:get({This, password})) end)('StringUtil':getInstance())),
        Values = (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):createHashMap(Target_N67575) end)('StdUtil':getInstance()),
        Random = (fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):nextInt(Target_N67626, erlang:get(allbinary_java:static_key('SuperCrypt', 'KEYMAX'))) end)('JavaRandom':new()),
        (erlang:get({Values, '$class'})):put(Values, erlang:get({'EntryData':getInstance(), 'ENCRYPTION'}), (erlang:get({Random, '$class'})):toString(Random)),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'SECRET')), Secret),
        (erlang:get({Values, '$class'})):put(Values, erlang:get(allbinary_java:static_key('UserData', 'PASSWORD')), (fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):encrypt(Target_N67838, erlang:get({This, password})) end)('SuperCrypt':new(Random))),
        Values.

