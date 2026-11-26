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
% package org.allbinary.logic.control.workflow
% import java.lang.reflect.Method
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreWorkFlowWrapper').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WorkFlowWrapper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WorkFlowWrapper', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
        'WorkFlowWrapper':'$init'(This, AnyType),
        init_fields(This).

% throws Exception
getStoreName(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getWorkFlowObject(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, "getStoreName", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getWorkFlowObject(This), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):contains(Target_N66127, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                CommonStrings = 'CommonStrings':getInstance(),
                (fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):put(Target_N66236, erlang:get({CommonStrings, 'EXCEPTION'}), This, "getStoreName()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

