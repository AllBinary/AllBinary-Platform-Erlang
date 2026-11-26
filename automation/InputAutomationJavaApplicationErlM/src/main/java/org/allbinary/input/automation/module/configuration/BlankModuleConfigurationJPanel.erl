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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

initComponents(This) ->
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N65744) -> (erlang:get({Target_N65744, '$class'})):setText(Target_N65744, "No Configuration Available") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N65862) -> (erlang:get({Target_N65862, '$class'})):addGroup(Target_N65862, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N65938) -> (erlang:get({Target_N65938, '$class'})):addGap(Target_N65938, 225, 225, 225) end)((fun(Target_N65945) -> (erlang:get({Target_N65945, '$class'})):addComponent(Target_N65945, erlang:get({This, jLabel1})) end)((fun(Target_N65952) -> (erlang:get({Target_N65952, '$class'})):addContainerGap(Target_N65952, 231, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66052) -> (erlang:get({Target_N66052, '$class'})):addGroup(Target_N66052, (fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):addContainerGap(Target_N66104, 362, 'Short':'MAX_VALUE'()) end)((fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):addComponent(Target_N66111, erlang:get({This, jLabel1})) end)((fun(Target_N66118) -> (erlang:get({Target_N66118, '$class'})):addContainerGap(Target_N66118) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

