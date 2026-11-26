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
% package org.allbinary.input.automation.robot.osgi
% import org.osgi.framework.BundleActivator
% import org.osgi.framework.BundleContext
% import org.osgi.framework.ServiceFactory
% import org.osgi.framework.ServiceReference
% import bundle.input.automation.robot.InputAutomationRobotChangeListener
% import bundle.input.automation.robot.InputAutomationRobotServiceInterface
% import org.allbinary.input.automation.robot.InputRobotInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIActivatorUtil
% import org.allbinary.string.CommonStrings

-module('InputAutomationRobotBundleActivator').
-allbinary_package('org.allbinary.input.automation.robot.osgi').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BundleActivator
-allbinary_implements(['BundleActivator']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, inputRobotInterface, undefined),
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
registerAsService(This, BundleContext) ->
        'OSGIActivatorUtil':registerAsService(BundleContext, (erlang:get({This, '$class'})):getServiceFactory(This), (erlang:get({'InputAutomationRobotServiceInterface', '$class'})):getName('InputAutomationRobotServiceInterface')).

% throws Exception
getInputAutomationRobotChangeListener(This, Context) ->
        try
        ServiceReference = (erlang:get({Context, '$class'})):getServiceReference(Context, (erlang:get({'InputAutomationRobotChangeListener', '$class'})):getName('InputAutomationRobotChangeListener')),
        case (ServiceReference =/= undefined) of
            true ->
            InputAutomationRobotChangeListener = (erlang:get({Context, '$class'})):getService(Context, ServiceReference),
            case (InputAutomationRobotChangeListener =:= undefined) of
                true ->
                erlang:error({'Exception', "No Service For ServiceReference"});
                false -> ok
            end,
            throw({'$return', InputAutomationRobotChangeListener});
            false ->
            (fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):putF(Target_N66365, allbinary_java:string_concat(["No ServiceReference: ", (erlang:get({'InputAutomationRobotChangeListener', '$class'})):getName('InputAutomationRobotChangeListener')]), This, "getInputAutomationRobotChangeListener") end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addRobots(This, Context) ->
        try
            (fun(Target_N66634) -> (erlang:get({Target_N66634, '$class'})):putF(Target_N66634, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "addRobots") end)(erlang:get({This, logUtil})),
            InputAutomationRobotChangeListener = (erlang:get({This, '$class'})):getInputAutomationRobotChangeListener(This, Context),
            case (InputAutomationRobotChangeListener =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    InputAutomationRobotChangeEvent = 'InputAutomationRobotUtil':getChangeEvent(array:get(Index, (erlang:get({This, '$class'})):getInputRobotInterface(This))),
                    (erlang:get({InputAutomationRobotChangeListener, '$class'})):onAdd(InputAutomationRobotChangeListener, InputAutomationRobotChangeEvent)
                end, lists:seq(0, array:size((erlang:get({This, '$class'})):getInputRobotInterface(This)) - 1));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66959) -> (erlang:get({Target_N66959, '$class'})):putF(Target_N66959, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addModules") end)(erlang:get({This, logUtil}))
        end.

removeRobots(This, Context) ->
        try
            (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):putF(Target_N67086, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "removeRobots") end)(erlang:get({This, logUtil})),
            InputAutomationRobotChangeListener = (erlang:get({This, '$class'})):getInputAutomationRobotChangeListener(This, Context),
            case (InputAutomationRobotChangeListener =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    InputAutomationRobotChangeEvent = 'InputAutomationRobotUtil':getChangeEvent(array:get(Index, (erlang:get({This, '$class'})):getInputRobotInterface(This))),
                    (erlang:get({InputAutomationRobotChangeListener, '$class'})):onRemove(InputAutomationRobotChangeListener, InputAutomationRobotChangeEvent)
                end, lists:seq(0, array:size((erlang:get({This, '$class'})):getInputRobotInterface(This)) - 1));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):putF(Target_N67411, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "removeRobots") end)(erlang:get({This, logUtil}))
        end.

% throws Exception
start(This, Context) ->
        (fun(Target_N67530) -> (erlang:get({Target_N67530, '$class'})):putF(Target_N67530, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):addRobots(This, Context),
        (erlang:get({This, '$class'})):registerAsService(This, Context).

% throws Exception
stop(This, Context) ->
        (fun(Target_N67709) -> (erlang:get({Target_N67709, '$class'})):putF(Target_N67709, "Stop", This, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):removeRobots(This, Context).

getServiceFactory(This) ->
        erlang:get({This, serviceFactory}).

setServiceFactory(This, ServiceObject) ->
        erlang:put({This, serviceFactory}, ServiceObject).

getInputRobotInterface(This) ->
        erlang:get({This, inputRobotInterface}).

setInputRobotInterface(This, InputRobotInterface) when (is_tuple(InputRobotInterface) orelse InputRobotInterface =:= undefined) ->
        erlang:put({This, inputRobotInterface}, InputRobotInterface).

