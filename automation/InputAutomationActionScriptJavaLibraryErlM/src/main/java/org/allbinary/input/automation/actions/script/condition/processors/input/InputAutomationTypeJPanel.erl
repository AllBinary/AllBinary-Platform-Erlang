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
% package org.allbinary.input.automation.actions.script.condition.processors.input
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.LayoutStyle

-module('InputAutomationTypeJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, inputAutomationTypeJComboBox, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This).

getInputAutomationTypeJComboBox(This) ->
        get({This, inputAutomationTypeJComboBox}).

setInputAutomationTypeJComboBox(This, InputAutomationTypeJComboBox) ->
        put({This, inputAutomationTypeJComboBox}, InputAutomationTypeJComboBox).

initComponents(This) ->
        put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, inputAutomationTypeJComboBox}), '$class'})):setModel(get({This, inputAutomationTypeJComboBox}), 'DefaultComboBoxModel':new(array:from_list(["DirectX", "DirectX 8", "Low Level", "Java Robot"]))),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Input Type:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66177) -> (get({Target_N66177, '$class'})):addGroup(Target_N66177, (fun(Target_N66229) -> (get({Target_N66229, '$class'})):addComponent(Target_N66229, get({This, inputAutomationTypeJComboBox}), 0, 98, 'Short':'MAX_VALUE'()) end)((fun(Target_N66236) -> (get({Target_N66236, '$class'})):addPreferredGap(Target_N66236, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N66243) -> (get({Target_N66243, '$class'})):addComponent(Target_N66243, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66367) -> (get({Target_N66367, '$class'})):addGroup(Target_N66367, (fun(Target_N66419) -> (get({Target_N66419, '$class'})):addComponent(Target_N66419, get({This, inputAutomationTypeJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66426) -> (get({Target_N66426, '$class'})):addComponent(Target_N66426, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

