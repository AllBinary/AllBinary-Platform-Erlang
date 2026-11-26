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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

getInputAutomationTypeJComboBox(This) ->
        erlang:get({This, inputAutomationTypeJComboBox}).

setInputAutomationTypeJComboBox(This, InputAutomationTypeJComboBox) ->
        erlang:put({This, inputAutomationTypeJComboBox}, InputAutomationTypeJComboBox).

initComponents(This) ->
        erlang:put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N65977) -> (erlang:get({Target_N65977, '$class'})):setModel(Target_N65977, 'DefaultComboBoxModel':new(array:from_list(["DirectX", "DirectX 8", "Low Level", "Java Robot"]))) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (fun(Target_N66059) -> (erlang:get({Target_N66059, '$class'})):setText(Target_N66059, "Input Type:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66177) -> (erlang:get({Target_N66177, '$class'})):addGroup(Target_N66177, (fun(Target_N66229) -> (erlang:get({Target_N66229, '$class'})):addComponent(Target_N66229, erlang:get({This, inputAutomationTypeJComboBox}), 0, 98, 'Short':'MAX_VALUE'()) end)((fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):addPreferredGap(Target_N66236, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N66243) -> (erlang:get({Target_N66243, '$class'})):addComponent(Target_N66243, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):addGroup(Target_N66367, (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):addComponent(Target_N66419, erlang:get({This, inputAutomationTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):addComponent(Target_N66426, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

