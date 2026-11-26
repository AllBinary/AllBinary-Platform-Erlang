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
% package org.allbinary.input.automation.module.generic
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceFactory
% import org.allbinary.logic.communication.log.LogUtil

-module('InputAutomationGenericModuleServiceFactory').
-allbinary_package('org.allbinary.input.automation.module.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputAutomationModuleServiceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputAutomationModuleServiceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, inputAutomationGenericModuleServiceFactory}, 'InputAutomationGenericModuleServiceFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InputAutomationModuleServiceFactory':'$init'(This),
    init_fields(This),
        try
            erlang:put({local, ?MODULE, 'N65810', inputAutomationModuleInterfaceArray}, array:new(1, {default, undefined})),
            erlang:put({local, ?MODULE, 'N65810', inputAutomationModuleInterfaceArray}, array:set(0, 'GenericModuleFactory':new(), erlang:get({local, ?MODULE, 'N65810', inputAutomationModuleInterfaceArray}))),
            (erlang:get({This, '$class'})):setInputAutomationModuleInterfaceArray(This, erlang:get({local, ?MODULE, 'N65810', inputAutomationModuleInterfaceArray}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N65959) -> (erlang:get({Target_N65959, '$class'})):put(Target_N65959, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('InputAutomationGenericModuleServiceFactory', inputAutomationGenericModuleServiceFactory)).

