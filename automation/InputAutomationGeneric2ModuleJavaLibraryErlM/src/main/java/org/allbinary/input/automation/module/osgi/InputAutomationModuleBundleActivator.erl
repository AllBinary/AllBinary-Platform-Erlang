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
% import org.osgi.framework.BundleActivator
% import org.osgi.framework.BundleContext
% import org.osgi.framework.ServiceFactory
% import org.osgi.framework.ServiceReference
% import bundle.input.automation.module.InputAutomationModuleServiceInterface
% import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationUtil
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIActivatorUtil
% import org.allbinary.string.CommonStrings

-module('InputAutomationModuleBundleActivator').
-allbinary_package('org.allbinary.input.automation.module.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BundleActivator
-allbinary_implements(['BundleActivator']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, inputAutomationModuleInterface, undefined),
    allbinary_java:init_field(This, serviceFactory, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        erlang:error({'RuntimeException'}).

% throws Exception
getInputAutomationConfigurationModuleChangeListener(This, Context) ->
        try
        ServiceReference = (erlang:get({Context, '$class'})):getServiceReference(Context, (erlang:get({'InputAutomationConfigurationModuleChangeListener', '$class'})):getName('InputAutomationConfigurationModuleChangeListener')),
        case (ServiceReference =/= undefined) of
            true ->
            InputAutomationConfigurationModuleChangeListener = (erlang:get({Context, '$class'})):getService(Context, ServiceReference),
            case (InputAutomationConfigurationModuleChangeListener =:= undefined) of
                true ->
                erlang:error({'Exception', "No Service For ServiceReference"});
                false -> ok
            end,
            throw({'$return', InputAutomationConfigurationModuleChangeListener});
            false ->
            (fun(Target_N66325) -> (erlang:get({Target_N66325, '$class'})):putF(Target_N66325, allbinary_java:string_concat(["No ServiceReference: ", (erlang:get({'InputAutomationConfigurationModuleChangeListener', '$class'})):getName('InputAutomationConfigurationModuleChangeListener')]), This, "addModules") end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addModules(This, Context) ->
        try
            (fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):putF(Target_N66594, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "addModules") end)(erlang:get({This, logUtil})),
            InputAutomationConfigurationModuleChangeListener = (erlang:get({This, '$class'})):getInputAutomationConfigurationModuleChangeListener(This, Context),
            case (InputAutomationConfigurationModuleChangeListener =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    InputAutomationConfigurationModuleChangeEvent = 'InputAutomationConfigurationUtil':getChangeEvent(array:get(Index, (erlang:get({This, '$class'})):getInputAutomationModuleInterface(This))),
                    (erlang:get({InputAutomationConfigurationModuleChangeListener, '$class'})):onAdd(InputAutomationConfigurationModuleChangeListener, InputAutomationConfigurationModuleChangeEvent)
                end, lists:seq(0, array:size((erlang:get({This, '$class'})):getInputAutomationModuleInterface(This)) - 1));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):putF(Target_N66919, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addModules") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
registerAsService(This, BundleContext) ->
        'OSGIActivatorUtil':registerAsService(BundleContext, (erlang:get({This, '$class'})):getServiceFactory(This), (erlang:get({'InputAutomationModuleServiceInterface', '$class'})):getName('InputAutomationModuleServiceInterface')).

removeModules(This, Context) ->
        try
            (fun(Target_N67161) -> (erlang:get({Target_N67161, '$class'})):putF(Target_N67161, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "removeModules") end)(erlang:get({This, logUtil})),
            InputAutomationConfigurationModuleChangeListener = (erlang:get({This, '$class'})):getInputAutomationConfigurationModuleChangeListener(This, Context),
            case (InputAutomationConfigurationModuleChangeListener =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    InputAutomationConfigurationModuleChangeEvent = 'InputAutomationConfigurationUtil':getChangeEvent(array:get(Index, (erlang:get({This, '$class'})):getInputAutomationModuleInterface(This))),
                    (erlang:get({InputAutomationConfigurationModuleChangeListener, '$class'})):onRemove(InputAutomationConfigurationModuleChangeListener, InputAutomationConfigurationModuleChangeEvent)
                end, lists:seq(0, array:size((erlang:get({This, '$class'})):getInputAutomationModuleInterface(This)) - 1));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):putF(Target_N67486, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removeModules") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
start(This, Context) ->
        (fun(Target_N67605) -> (erlang:get({Target_N67605, '$class'})):putF(Target_N67605, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):addModules(This, Context),
        (erlang:get({This, '$class'})):registerAsService(This, Context).

% throws Exception
stop(This, Context) ->
        (fun(Target_N67780) -> (erlang:get({Target_N67780, '$class'})):putF(Target_N67780, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "stop") end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removeModules(This, Context).

getInputAutomationModuleInterface(This) ->
        erlang:get({This, inputAutomationModuleInterface}).

setInputAutomationModuleInterface(This, InputAutomationModuleInterface) when (is_tuple(InputAutomationModuleInterface) orelse InputAutomationModuleInterface =:= undefined) ->
        erlang:put({This, inputAutomationModuleInterface}, InputAutomationModuleInterface).

getServiceFactory(This) ->
        erlang:get({This, serviceFactory}).

setServiceFactory(This, ServiceObject) ->
        erlang:put({This, serviceFactory}, ServiceObject).

