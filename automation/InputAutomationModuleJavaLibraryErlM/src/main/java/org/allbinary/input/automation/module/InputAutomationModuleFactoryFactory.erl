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
% package org.allbinary.input.automation.module
% import java.util.Collection
% import java.util.HashMap
% import java.util.Iterator
% import javax.help.HelpSet
% import javax.help.event.HelpSetEvent
% import javax.help.event.HelpSetListener
% import javax.swing.ListModel
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.help.JavaHelpSetNotifier
% import org.allbinary.string.CommonStrings

-module('InputAutomationModuleFactoryFactory').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, defaultListModelHelper, undefined),
    allbinary_java:init_field(This, helpSetListenerInterface, undefined),
    ok.


new(InputAutomationModuleConfigurations, HelpSetListenerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationModuleConfigurations, HelpSetListenerInterface),
    This.

'$init'(This, InputAutomationModuleConfigurations, HelpSetListenerInterface) ->
    init_fields(This),
        erlang:put({This, helpSetListenerInterface}, HelpSetListenerInterface),
        erlang:put({This, defaultListModelHelper}, 'DefaultListModelHelper':new()),
        erlang:put({This, hashMap}, (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):createHashMap(Target_N66164) end)('StdUtil':getInstance())),
        Collection = (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):values(Target_N66208) end)((erlang:get({InputAutomationModuleConfigurations, '$class'})):getHashMap(InputAutomationModuleConfigurations)),
        Iterator = (erlang:get({Collection, '$class'})):iterator(Collection),
        erlang:put({local, ?MODULE, 'N66078', inputAutomationModuleConfiguration}, undefined),
        (fun Loop() -> case (erlang:get({Iterator, '$class'})):hasNext(Iterator) of true ->
            erlang:put({local, ?MODULE, 'N66078', inputAutomationModuleConfiguration}, (erlang:get({Iterator, '$class'})):next(Iterator)),
            (erlang:get({This, '$class'})):add(This, erlang:get({local, ?MODULE, 'N66078', inputAutomationModuleConfiguration})),
            Loop();
        false -> ok end end)(),
        (fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):initDefaultModelList(Target_N66426) end)(erlang:get({This, defaultListModelHelper})),
        (fun(Target_N66449) -> (erlang:get({Target_N66449, '$class'})):putF(Target_N66449, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Loaded ", (fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):size(Target_N66489) end)(erlang:get({This, hashMap}))]), "/"]), (fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):getSize(Target_N66514) end)((fun(Target_N66521) -> (erlang:get({Target_N66521, '$class'})):getListModel(Target_N66521) end)(erlang:get({This, defaultListModelHelper})))]), " Input Automation Modules"]), This, "Contructor") end)(erlang:get({This, logUtil})).

add(This, InputAutomationModuleConfiguration) ->
        InputAutomationModuleInterface = (erlang:get({InputAutomationModuleConfiguration, '$class'})):getInputAutomationModuleInterface(InputAutomationModuleConfiguration),
        (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):put(Target_N66694, (erlang:get({InputAutomationModuleConfiguration, '$class'})):getName(InputAutomationModuleConfiguration), InputAutomationModuleInterface) end)(erlang:get({This, hashMap})),
        (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):add(Target_N66744, (erlang:get({InputAutomationModuleConfiguration, '$class'})):getName(InputAutomationModuleConfiguration)) end)(erlang:get({This, defaultListModelHelper})),
        HelpSet = (erlang:get({InputAutomationModuleInterface, '$class'})):getHelpSet(InputAutomationModuleInterface),
        case (not 'JavaHelpSetNotifier':isNotified(HelpSet)) of
            true ->
            HelpSetEvent = 'HelpSetEvent':new(This, HelpSet, erlang:get(allbinary_java:static_key('HelpSetEvent', 'HELPSET_ADDED'))),
            (fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):helpSetAdded(Target_N66952, HelpSetEvent) end)(erlang:get({This, helpSetListenerInterface}));
            false -> ok
        end.

getListModel(This) ->
        (fun(Target_N67044) -> (erlang:get({Target_N67044, '$class'})):getListModel(Target_N67044) end)(erlang:get({This, defaultListModelHelper})).

getInstance(This, ModuleName) when (is_list(ModuleName) orelse ModuleName =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):putF(Target_N67156, allbinary_java:string_concat(["Getting Module: ", ModuleName]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        InputAutomationModuleFactoryInterface = (fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):get(Target_N67236, ModuleName) end)(erlang:get({This, hashMap})),
        case (InputAutomationModuleFactoryInterface =:= undefined) of
            true ->
            (fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):putF(Target_N67318, allbinary_java:string_concat([allbinary_java:string_concat(["Module: ", ModuleName]), " was null"]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        InputAutomationModuleFactoryInterface.

