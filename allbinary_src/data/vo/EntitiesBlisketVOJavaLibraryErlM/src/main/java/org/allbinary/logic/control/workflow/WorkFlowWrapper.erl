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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

getWorkFlowObject(This) ->
        erlang:get({This, anyType}).

% throws Exception
getName(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "getName", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):contains(Target_N66264, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66323) -> (erlang:get({Target_N66323, '$class'})):put(Target_N66323, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getName()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getStoreName(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, "getStoreName", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N66710) -> (erlang:get({Target_N66710, '$class'})):contains(Target_N66710, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):put(Target_N66769, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getStoreName()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
process(This) ->
        try
        try
            HelperClass = erlang:get({erlang:get({This, anyType}), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, erlang:get({This, anyType}), undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Reflection Exception",
            case (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):contains(Target_N67171, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):put(Target_N67230, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error({'Exception', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

