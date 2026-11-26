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
% package bundle.input.automation.module.generic
% import org.allbinary.input.automation.module.generic.InputAutomationGenericModuleServiceFactory
% import org.allbinary.input.automation.module.osgi.InputAutomationModuleBundleActivator

-module('InputAutomationGenericModuleBundleActivator').
-allbinary_package('bundle.input.automation.module.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputAutomationModuleBundleActivator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputAutomationModuleBundleActivator', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InputAutomationModuleBundleActivator':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
init(This) ->
        InputAutomationGenericModuleServiceFactory = 'InputAutomationGenericModuleServiceFactory':getInstance(),
        (erlang:get({This, '$class'})):setInputAutomationModuleInterface(This, (erlang:get({InputAutomationGenericModuleServiceFactory, '$class'})):getInputAutomationModuleInterfaceArray(InputAutomationGenericModuleServiceFactory)),
        (erlang:get({This, '$class'})):setServiceFactory(This, InputAutomationGenericModuleServiceFactory).

