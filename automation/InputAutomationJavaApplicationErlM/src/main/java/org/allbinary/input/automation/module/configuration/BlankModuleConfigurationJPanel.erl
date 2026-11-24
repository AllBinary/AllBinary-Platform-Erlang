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
% package org.allbinary.input.automation.module.configuration
% import javax.swing.GroupLayout
% import javax.swing.JLabel
% import javax.swing.JPanel

-module('BlankModuleConfigurationJPanel').
-allbinary_package('org.allbinary.input.automation.module.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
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

initComponents(This) ->
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "No Configuration Available"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N65862) -> (get({Target_N65862, '$class'})):addGroup(Target_N65862, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N65938) -> (get({Target_N65938, '$class'})):addGap(Target_N65938, 225, 225, 225) end)((fun(Target_N65945) -> (get({Target_N65945, '$class'})):addComponent(Target_N65945, get({This, jLabel1})) end)((fun(Target_N65952) -> (get({Target_N65952, '$class'})):addContainerGap(Target_N65952, 231, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66052) -> (get({Target_N66052, '$class'})):addGroup(Target_N66052, (fun(Target_N66104) -> (get({Target_N66104, '$class'})):addContainerGap(Target_N66104, 362, 'Short':'MAX_VALUE'()) end)((fun(Target_N66111) -> (get({Target_N66111, '$class'})):addComponent(Target_N66111, get({This, jLabel1})) end)((fun(Target_N66118) -> (get({Target_N66118, '$class'})):addContainerGap(Target_N66118) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

