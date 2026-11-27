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
% package org.allbinary.input.automation.actions.script.condition
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface
% import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel.AlwaysActionScriptConditionJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel.AlwaysActionScriptConditionJPanel_Anon_initComponents_2

-module('AlwaysActionScriptConditionJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, alwaysActionScriptConditionInterface, undefined),
    allbinary_java:init_field(This, alwaysActionJButton, undefined),
    allbinary_java:init_field(This, alwaysActionJDialog, undefined),
    allbinary_java:init_field(This, alwaysJComboBox, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(AlwaysActionScriptConditionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AlwaysActionScriptConditionInterface),
    This.

'$init'(This, AlwaysActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):putF(Target_N66134, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, alwaysActionScriptConditionInterface}, AlwaysActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        case (fun(Target_N66305) -> (erlang:get({Target_N66305, '$class'})):isIsOn(Target_N66305) end)(erlang:get({This, alwaysActionScriptConditionInterface})) of
            true ->
            (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):setSelectedIndex(Target_N66369, 0) end)(erlang:get({This, alwaysJComboBox}));
            false ->
            (fun(Target_N66332) -> (erlang:get({Target_N66332, '$class'})):setSelectedIndex(Target_N66332, 1) end)(erlang:get({This, alwaysJComboBox}))
        end,
        (fun(Target_N66402) -> (erlang:get({Target_N66402, '$class'})):log(Target_N66402) end)(erlang:get({This, alwaysActionScriptConditionInterface})).

update(This) ->
        case ((fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):getSelectedIndex(Target_N66454) end)(erlang:get({This, alwaysJComboBox})) =:= 0) of
            true ->
            (fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):setIsOn(Target_N66523, true) end)(erlang:get({This, alwaysActionScriptConditionInterface}));
            false ->
            (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):setIsOn(Target_N66486, false) end)(erlang:get({This, alwaysActionScriptConditionInterface}))
        end,
        (fun(Target_N66556) -> (erlang:get({Target_N66556, '$class'})):log(Target_N66556) end)(erlang:get({This, alwaysActionScriptConditionInterface})).

getAlwaysActionJDialog(This) ->
        erlang:get({This, alwaysActionJDialog}).

setAlwaysActionJDialog(This, AlwaysActionJDialog) ->
        erlang:put({This, alwaysActionJDialog}, AlwaysActionJDialog).

initComponents(This) ->
        erlang:put({This, alwaysActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, alwaysJComboBox}, 'JComboBox':new()),
        erlang:put({This, alwaysActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N66946) -> (erlang:get({Target_N66946, '$class'})):setMinimumSize(Target_N66946, 'Dimension':new(250, 150)) end)(erlang:get({This, alwaysActionJDialog})),
        (fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):setText(Target_N66995, "Always Condition Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):setText(Target_N67025, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N67055) -> (erlang:get({Target_N67055, '$class'})):addActionListener(Target_N67055, 'AlwaysActionScriptConditionJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):setText(Target_N67096, "On:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N67126) -> (erlang:get({Target_N67126, '$class'})):setModel(Target_N67126, 'DefaultComboBoxModel':new(array:from_list(["true", "false"]))) end)(erlang:get({This, alwaysJComboBox})),
        AlwaysActionJDialogLayout = 'GroupLayout':new((fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):getContentPane(Target_N67221) end)(erlang:get({This, alwaysActionJDialog}))),
        (fun(Target_N67261) -> (erlang:get({Target_N67261, '$class'})):setLayout(Target_N67261, AlwaysActionJDialogLayout) end)((fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):getContentPane(Target_N67268) end)(erlang:get({This, alwaysActionJDialog}))),
        (erlang:get({AlwaysActionJDialogLayout, '$class'})):setHorizontalGroup(AlwaysActionJDialogLayout, (fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):addGroup(Target_N67320, (fun(Target_N67372) -> (erlang:get({Target_N67372, '$class'})):addContainerGap(Target_N67372, 45, 'Short':'MAX_VALUE'()) end)((fun(Target_N67379) -> (erlang:get({Target_N67379, '$class'})):addGroup(Target_N67379, (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):addGroup(Target_N67404, (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):addComponent(Target_N67787, erlang:get({This, okJButton})) end)((fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):addGap(Target_N67794, 79, 79, 79) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((fun(Target_N67411) -> (erlang:get({Target_N67411, '$class'})):addGroup(Target_N67411, (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):addGroup(Target_N67463, (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):addComponent(Target_N67511, erlang:get({This, titleJLabel})) end)((fun(Target_N67518) -> (erlang:get({Target_N67518, '$class'})):addGroup(Target_N67518, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N67598) -> (erlang:get({Target_N67598, '$class'})):addComponent(Target_N67598, erlang:get({This, alwaysJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67605) -> (erlang:get({Target_N67605, '$class'})):addPreferredGap(Target_N67605, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67612) -> (erlang:get({Target_N67612, '$class'})):addComponent(Target_N67612, erlang:get({This, jLabel2})) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((fun(Target_N67470) -> (erlang:get({Target_N67470, '$class'})):addGap(Target_N67470, 47, 47, 47) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout)))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({AlwaysActionJDialogLayout, '$class'})):setVerticalGroup(AlwaysActionJDialogLayout, (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):addGroup(Target_N67898, (fun(Target_N67950) -> (erlang:get({Target_N67950, '$class'})):addContainerGap(Target_N67950) end)((fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):addComponent(Target_N67957, erlang:get({This, okJButton})) end)((fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):addGap(Target_N67964, 15, 15, 15) end)((fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):addGroup(Target_N67971, (fun(Target_N68046) -> (erlang:get({Target_N68046, '$class'})):addComponent(Target_N68046, erlang:get({This, jLabel2})) end)((fun(Target_N68053) -> (erlang:get({Target_N68053, '$class'})):addComponent(Target_N68053, erlang:get({This, alwaysJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67978) -> (erlang:get({Target_N67978, '$class'})):addGap(Target_N67978, 20, 20, 20) end)((fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):addComponent(Target_N67985, erlang:get({This, titleJLabel})) end)((fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):addContainerGap(Target_N67992) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createSequentialGroup(AlwaysActionJDialogLayout))))))))) end)((erlang:get({AlwaysActionJDialogLayout, '$class'})):createParallelGroup(AlwaysActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N68252) -> (erlang:get({Target_N68252, '$class'})):setText(Target_N68252, "Edit") end)(erlang:get({This, alwaysActionJButton})),
        (fun(Target_N68282) -> (erlang:get({Target_N68282, '$class'})):addActionListener(Target_N68282, 'AlwaysActionScriptConditionJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, alwaysActionJButton})),
        (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):setText(Target_N68323, "Always:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68441) -> (erlang:get({Target_N68441, '$class'})):addGroup(Target_N68441, (fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):addComponent(Target_N68493, erlang:get({This, alwaysActionJButton})) end)((fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):addPreferredGap(Target_N68500, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 33, 'Short':'MAX_VALUE'()) end)((fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):addComponent(Target_N68507, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):addGroup(Target_N68627, (fun(Target_N68679) -> (erlang:get({Target_N68679, '$class'})):addComponent(Target_N68679, erlang:get({This, alwaysActionJButton})) end)((fun(Target_N68686) -> (erlang:get({Target_N68686, '$class'})):addComponent(Target_N68686, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N68816) -> (erlang:get({Target_N68816, '$class'})):setVisible(Target_N68816, false) end)((erlang:get({This, '$class'})):getAlwaysActionJDialog(This)).

alwaysActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N68909) -> (erlang:get({Target_N68909, '$class'})):setVisible(Target_N68909, true) end)((erlang:get({This, '$class'})):getAlwaysActionJDialog(This)).

