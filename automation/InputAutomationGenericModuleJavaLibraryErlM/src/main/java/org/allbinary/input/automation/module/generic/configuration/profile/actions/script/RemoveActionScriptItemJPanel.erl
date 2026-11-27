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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
% import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel
% import org.allbinary.logic.communication.log.LogUtil
% import java.awt.GridLayout
% import java.awt.Panel
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel.RemoveActionScriptItemJPanel_Anon_initComponents_1

-module('RemoveActionScriptItemJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Panel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Panel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, genericProfileActionJPanel, undefined),
    allbinary_java:init_field(This, profileActionScriptConditionInterface, undefined),
    allbinary_java:init_field(This, removeJButton, undefined),
    ok.


new(GenericProfileActionJPanel, ProfileActionScriptConditionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GenericProfileActionJPanel, ProfileActionScriptConditionInterface),
    This.

'$init'(This, GenericProfileActionJPanel, ProfileActionScriptConditionInterface) ->
    'Panel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, genericProfileActionJPanel}, GenericProfileActionJPanel),
        erlang:put({This, profileActionScriptConditionInterface}, ProfileActionScriptConditionInterface).

initComponents(This) ->
        erlang:put({This, removeJButton}, 'JButton':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new()),
        (fun(Target_N66282) -> (erlang:get({Target_N66282, '$class'})):setText(Target_N66282, "Remove") end)(erlang:get({This, removeJButton})),
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):addActionListener(Target_N66312, 'RemoveActionScriptItemJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, removeJButton})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, removeJButton})).

removeJButtonActionPerformed(This, Evt) ->
        try
        GenericProfileAction = (fun(Target_N66423) -> (erlang:get({Target_N66423, '$class'})):getGenericProfileAction(Target_N66423) end)(erlang:get({This, genericProfileActionJPanel})),
        case (GenericProfileAction =:= undefined) of
            true ->
            (fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):putF(Target_N66489, "GenericProfileAction was null", This, "removeJButtonActionPerformed") end)(erlang:get({This, logUtil})),
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):removeCondition(Target_N66532, erlang:get({This, profileActionScriptConditionInterface})) end)((erlang:get({GenericProfileAction, '$class'})):getGenericProfileActionScript(GenericProfileAction)),
        (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):updateProfileActionUI(Target_N66574) end)(erlang:get({This, genericProfileActionJPanel}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

