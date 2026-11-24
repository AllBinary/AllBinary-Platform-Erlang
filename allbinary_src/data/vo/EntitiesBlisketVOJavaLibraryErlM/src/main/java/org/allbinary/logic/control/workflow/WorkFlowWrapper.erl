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

-module('WorkFlowWrapper').
-allbinary_package('org.allbinary.logic.control.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WorkFlowInterface
-allbinary_implements(['WorkFlowInterface']).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, anyType, undefined),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
    init_fields(This),
        put({This, anyType}, AnyType).

getWorkFlowObject(This) ->
        get({This, anyType}).

% throws Exception
getName(This) ->
        try
        try
            HelperClass = get({get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "getName", undefined),
            Result = (get({Method, '$class'})):invoke(Method, get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N66264) -> (get({Target_N66264, '$class'})):contains(Target_N66264, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getName()", E);
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getStoreName(This) ->
        try
        try
            HelperClass = get({get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "getStoreName", undefined),
            Result = (get({Method, '$class'})):invoke(Method, get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N66710) -> (get({Target_N66710, '$class'})):contains(Target_N66710, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "getStoreName()", E);
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This) ->
        try
        try
            HelperClass = get({get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, get({get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (get({Method, '$class'})):invoke(Method, get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N67171) -> (get({Target_N67171, '$class'})):contains(Target_N67171, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'PROCESS'}), E);
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

