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
% package bundle.input.automation
% import org.osgi.framework.BundleActivator
% import org.osgi.framework.BundleContext
% import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener
% import bundle.input.automation.robot.InputAutomationRobotChangeListener
% import org.allbinary.input.automation.InputAutomationJFrame
% import org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer
% import org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable
% import org.allbinary.input.automation.osgi.InputAutomationServiceFactory
% import org.allbinary.input.automation.robot.osgi.InputAutomationRobotServiceConsumer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIActivatorUtil
% import org.allbinary.string.CommonStrings

-module('InputAutomationBundleActivator').
-allbinary_package('bundle.input.automation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BundleActivator
% implements InputAutomationBundleActivatorListenerInterface
-allbinary_implements(['BundleActivator', 'InputAutomationBundleActivatorListenerInterface']).

static_init() ->
    erlang:put({?MODULE, moduleManagementThread}, undefined),
    erlang:put({?MODULE, bundleContext}, undefined),
    ok.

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
    init_fields(This).


getBundleContext() ->
        erlang:get(allbinary_java:static_key('InputAutomationBundleActivator', bundleContext)).

% throws Exception
start(This, BundleContext) ->
        try
            (fun(Target_N66227) -> (erlang:get({Target_N66227, '$class'})):putF(Target_N66227, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, logUtil})),
            erlang:put(allbinary_java:static_key(?MODULE, bundleContext), BundleContext),
            erlang:put(allbinary_java:static_key('InputAutomationBundleActivator', moduleManagementThread), 'Thread':new('InputAutomationNewBundleRunnable':new(This))),
            (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):start(Target_N66384) end)(erlang:get(allbinary_java:static_key('InputAutomationBundleActivator', moduleManagementThread))),
            'InputAutomationJFrame':create(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):put(Target_N66450, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'START'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end.

% throws Exception
registerAsService(This) ->
        'OSGIActivatorUtil':registerAsService((erlang:get({This, '$class'})):getBundleContext(This), 'InputAutomationServiceFactory':getInstance(), (erlang:get({'InputAutomationConfigurationModuleChangeListener', '$class'})):getName('InputAutomationConfigurationModuleChangeListener')),
        'OSGIActivatorUtil':registerAsService((erlang:get({This, '$class'})):getBundleContext(This), 'InputAutomationServiceFactory':getInstance(), (erlang:get({'InputAutomationRobotChangeListener', '$class'})):getName('InputAutomationRobotChangeListener')).

% throws Exception
useServices(This) ->
        (fun(Target_N66798) -> (erlang:get({Target_N66798, '$class'})):process(Target_N66798) end)('InputAutomationRobotServiceConsumer':new((erlang:get({This, '$class'})):getBundleContext(This))),
        (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):process(Target_N66836) end)('InputAutomationModuleServiceConsumer':new((erlang:get({This, '$class'})):getBundleContext(This))).

% throws Exception
stop(This, Context) ->
        (fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):putF(Target_N66910, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "stop") end)(erlang:get({This, logUtil})),
        case ('InputAutomationJFrame':getInstance() =/= undefined) of
            true ->
            'InputAutomationJFrame':destroy();
            false ->
            (fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):putF(Target_N66994, "Nothing to stop", This, "stop") end)(erlang:get({This, logUtil}))
        end.

