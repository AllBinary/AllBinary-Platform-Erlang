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
% import java.lang.reflect.Method
% import org.allbinary.business.init.db.DbConnectionInfo
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('InitDb').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, anyType, undefined),
    erlang:put({This, 'METHOD_CALL_GET_HOST_NAME'}, "getHostName"),
    erlang:put({This, 'METHOD_CALL_ADD_USERS'}, "addUsers"),
    erlang:put({This, 'METHOD_CALL_ADD_DATABASES'}, "addDatabases"),
    erlang:put({This, 'METHOD_CALL_ADD_TABLES'}, "addTables"),
    erlang:put({This, 'METHOD_CALL_TEMP_MAIN_PATH'}, "useTemporaryMainPath"),
    erlang:put({This, 'METHOD_CALL_MAIN_PATH'}, "useNormalMainPath"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(DbConnectionInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DbConnectionInfo),
    This.

'$init'(This, DbConnectionInfo) ->
    init_fields(This),
        ok.

setHelper(This, AnyType) ->
        erlang:put({This, anyType}, AnyType).

getHelper(This) ->
        erlang:get({This, anyType}).

getHostName(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_GET_HOST_NAME'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addUsers(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_ADD_USERS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDatabases(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_ADD_DATABASES'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addTables(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_ADD_TABLES'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

useTemporaryMainPath(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_TEMP_MAIN_PATH'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

useNormalMainPath(This) ->
        try
        try
            DynamicClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(DynamicClass, erlang:get({This, 'METHOD_CALL_MAIN_PATH'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

