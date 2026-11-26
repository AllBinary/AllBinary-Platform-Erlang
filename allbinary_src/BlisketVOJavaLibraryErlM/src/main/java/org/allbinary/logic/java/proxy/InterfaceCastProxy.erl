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
% package org.allbinary.logic.java.proxy
% import java.lang.reflect.Method
% import java.lang.reflect.Proxy
% import java.lang.reflect.InvocationHandler

-module('InterfaceCastProxy').
-allbinary_package('org.allbinary.logic.java.proxy').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InvocationHandler
-allbinary_implements(['InvocationHandler']).

init_fields(This) ->
    allbinary_java:init_field(This, anyType, undefined),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
    init_fields(This),
        erlang:put({This, anyType}, AnyType).

newInstance(AnyType) ->
        'Proxy':newProxyInstance((fun(Target_N65806) -> (erlang:get({Target_N65806, '$class'})):getClassLoader(Target_N65806) end)(erlang:get({AnyType, '$class'})), (fun(Target_N65830) -> (erlang:get({Target_N65830, '$class'})):getInterfaces(Target_N65830) end)(erlang:get({AnyType, '$class'})), 'InterfaceCastProxy':new(AnyType)).

% throws Throwable
invoke(This, ProxyObject, ProxyMethod, ProxyArgs) when (is_tuple(ProxyArgs) orelse ProxyArgs =:= undefined) ->
        MethodName = (erlang:get({ProxyMethod, '$class'})):getName(ProxyMethod),
        RealMethod = (fun(Target_N65992) -> (erlang:get({Target_N65992, '$class'})):getMethod(Target_N65992, MethodName, (erlang:get({ProxyMethod, '$class'})):getParameterTypes(ProxyMethod)) end)(erlang:get({erlang:get({This, anyType}), '$class'})),
        case (not (erlang:get({RealMethod, '$class'})):isAccessible(RealMethod)) of
            true ->
            (erlang:get({RealMethod, '$class'})):setAccessible(RealMethod, true);
            false -> ok
        end,
        (erlang:get({ProxyMethod, '$class'})):invoke(ProxyMethod, erlang:get({This, anyType}), ProxyArgs).

