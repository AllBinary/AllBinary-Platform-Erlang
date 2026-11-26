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
% package org.allbinary.input.automation.configuration
% import java.io.File
% import java.io.FileInputStream
% import java.util.List
% import javax.xml.bind.JAXBContext
% import javax.xml.bind.JAXBElement
% import javax.xml.bind.Unmarshaller
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonStrings

-module('InputAutomationConfigurationFactory').
-allbinary_package('org.allbinary.input.automation.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'InputAutomationConfigurationFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, inputAutomationConfiguration}, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('InputAutomationConfigurationFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
init(This, AbeClientInformation) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        INPUT_AUTOMATION_CONFIGURATION = "InputAutomationConfiguration",
        File = 'InputAutomationConfiguration':getFile(),
        case (erlang:get({File, '$class'})):isFile(File) of
            true ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, "LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, erlang:get({CommonStrings, 'INIT'})),
            JaxbContext = 'JAXBContext':newInstance('InputAutomationConfiguration'),
            Unmarshaller = (erlang:get({JaxbContext, '$class'})):createUnmarshaller(JaxbContext),
            Root = (erlang:get({Unmarshaller, '$class'})):unmarshal(Unmarshaller, 'StreamSource':new('FileInputStream':new(File)), 'InputAutomationConfiguration'),
            erlang:put({This, inputAutomationConfiguration}, (erlang:get({Root, '$class'})):getValue(Root)),
            InputAutomationModuleConfigurationList = (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):getInputAutomationModuleConfigurationList(Target_N66758) end)(erlang:get({This, inputAutomationConfiguration})),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["isInstalled: ", (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):isInstalled(Target_N66840) end)(erlang:get({This, inputAutomationConfiguration}))]), " inputAutomationModuleConfigurationList: "]), InputAutomationModuleConfigurationList]), INPUT_AUTOMATION_CONFIGURATION, erlang:get({CommonStrings, 'INIT'})),
            case (InputAutomationModuleConfigurationList =/= undefined) of
                true ->
                Size = (erlang:get({InputAutomationModuleConfigurationList, '$class'})):size(InputAutomationModuleConfigurationList),
                erlang:put({local, ?MODULE, 'N66098', inputAutomationModuleConfiguration}, undefined),
                lists:foreach(fun(Index) ->
                    erlang:put({local, ?MODULE, 'N66098', inputAutomationModuleConfiguration}, (erlang:get({InputAutomationModuleConfigurationList, '$class'})):get(InputAutomationModuleConfigurationList, Index)),
                    (fun(Target_N67053) -> (erlang:get({Target_N67053, '$class'})):init(Target_N67053, AbeClientInformation) end)(erlang:get({local, ?MODULE, 'N66098', inputAutomationModuleConfiguration}))
                end, lists:seq(0, Size - 1));
                false -> ok
            end,
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, "LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, erlang:get({CommonStrings, 'INIT'}));
            false ->
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, "New Configuration", INPUT_AUTOMATION_CONFIGURATION, erlang:get({CommonStrings, 'INIT'})),
            erlang:put({This, inputAutomationConfiguration}, 'InputAutomationConfiguration':new())
        end.

