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
% package org.allbinary.input.automation.module.osgi
% import bundle.input.automation.module.InputAutomationModuleService
% import org.allbinary.input.automation.InputAutomationJFrame
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIServiceInterface
% import org.allbinary.osgi.OSGIServiceVisitorInterface
% import org.allbinary.string.CommonStrings

-module('InputAutomationModuleOSGIServiceVisitor').
-allbinary_package('org.allbinary.input.automation.module.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements OSGIServiceVisitorInterface
-allbinary_implements(['OSGIServiceVisitorInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

visit(This, AnyType) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AnyType, 'OSGIServiceInterface')), visit__LOSGIServiceInterface_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65962} -> apply(?MODULE, AllBinaryOverload_N65962, [This, AnyType]);
        false -> visit__LAny_2(This, AnyType)
    end
% unreachable Java overload visit(OSGIServiceInterface osgiServiceInterface) has the same guards as an earlier clause
.

visit__LAny_2(This, AnyType) ->
        (erlang:get({This, '$class'})):visit(This, AnyType).

visit__LOSGIServiceInterface_2(This, OsgiServiceInterface) ->
        try
        try
            InputAutomationModuleService = OsgiServiceInterface,
            InputAutomationModuleInterfaceArray = (erlang:get({InputAutomationModuleService, '$class'})):getInputAutomationModuleInterfaceArray(InputAutomationModuleService),
            lists:foreach(fun(Index) ->
                (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):onAdd(Target_N66193, 'InputAutomationConfigurationUtil':getChangeEvent(array:get(Index, InputAutomationModuleInterfaceArray))) end)('InputAutomationJFrame':getInstance())
            end, lists:seq(0, array:size(InputAutomationModuleInterfaceArray) - 1)),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):put(Target_N66369, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "visit", E) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


