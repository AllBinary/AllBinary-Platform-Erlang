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
% import java.awt.Dimension
% import java.awt.GridLayout
% import javax.swing.GroupLayout
% import javax.swing.JPanel
% import javax.swing.LayoutStyle

-module('ActionScriptItemJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions.script').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, childActionScriptConditionJPanel, undefined),
    allbinary_java:init_field(This, newActionScriptConditionJPanel, undefined),
    allbinary_java:init_field(This, newActionScriptInputJPanel, undefined),
    allbinary_java:init_field(This, removeJPanel, undefined),
    allbinary_java:init_field(This, scriptItemJPanel, undefined),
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

getNewActionScriptInputJPanel(This) ->
        get({This, newActionScriptInputJPanel}).

setNewActionScriptInputJPanel(This, NewActionScriptInputJPanel) ->
        put({This, newActionScriptInputJPanel}, NewActionScriptInputJPanel).

getRemoveJPanel(This) ->
        get({This, removeJPanel}).

setRemoveJPanel(This, RemoveJPanel) ->
        put({This, removeJPanel}, RemoveJPanel).

getScriptItemJPanel(This) ->
        get({This, scriptItemJPanel}).

setScriptItemJPanel(This, ScriptItemJPanel) ->
        put({This, scriptItemJPanel}, ScriptItemJPanel).

getNewActionScriptConditionJPanel(This) ->
        get({This, newActionScriptConditionJPanel}).

setNewActionScriptConditionJPanel(This, NewActionScriptConditionJPanel) ->
        put({This, newActionScriptConditionJPanel}, NewActionScriptConditionJPanel).

getChildActionScriptConditionJPanel(This) ->
        get({This, childActionScriptConditionJPanel}).

setChildActionScriptConditionJPanel(This, ChildActionScriptConditionJPanel) ->
        put({This, childActionScriptConditionJPanel}, ChildActionScriptConditionJPanel).

initComponents(This) ->
        put({This, newActionScriptInputJPanel}, 'JPanel':new()),
        put({This, childActionScriptConditionJPanel}, 'JPanel':new()),
        put({This, newActionScriptConditionJPanel}, 'JPanel':new()),
        put({This, scriptItemJPanel}, 'JPanel':new()),
        put({This, removeJPanel}, 'JPanel':new()),
        (get({get({This, newActionScriptInputJPanel}), '$class'})):setLayout(get({This, newActionScriptInputJPanel}), 'GridLayout':new(1, 0)),
        ChildActionScriptConditionJPanelLayout = 'GroupLayout':new(get({This, childActionScriptConditionJPanel})),
        (get({get({This, childActionScriptConditionJPanel}), '$class'})):setLayout(get({This, childActionScriptConditionJPanel}), ChildActionScriptConditionJPanelLayout),
        (get({ChildActionScriptConditionJPanelLayout, '$class'})):setHorizontalGroup(ChildActionScriptConditionJPanelLayout, (fun(Target_N66683) -> (get({Target_N66683, '$class'})):addGap(Target_N66683, 0, 229, 'Short':'MAX_VALUE'()) end)((get({ChildActionScriptConditionJPanelLayout, '$class'})):createParallelGroup(ChildActionScriptConditionJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({ChildActionScriptConditionJPanelLayout, '$class'})):setVerticalGroup(ChildActionScriptConditionJPanelLayout, (fun(Target_N66784) -> (get({Target_N66784, '$class'})):addGap(Target_N66784, 0, 8, 'Short':'MAX_VALUE'()) end)((get({ChildActionScriptConditionJPanelLayout, '$class'})):createParallelGroup(ChildActionScriptConditionJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, newActionScriptConditionJPanel}), '$class'})):setLayout(get({This, newActionScriptConditionJPanel}), 'GridLayout':new(1, 0)),
        (get({get({This, scriptItemJPanel}), '$class'})):setLayout(get({This, scriptItemJPanel}), 'GridLayout':new(1, 1)),
        (get({get({This, removeJPanel}), '$class'})):setLayout(get({This, removeJPanel}), 'GridLayout':new(1, 1)),
        (get({get({This, removeJPanel}), '$class'})):setMinimumSize(get({This, removeJPanel}), 'Dimension':new(30, 20)),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67152) -> (get({Target_N67152, '$class'})):addComponent(Target_N67152, get({This, childActionScriptConditionJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67159) -> (get({Target_N67159, '$class'})):addComponent(Target_N67159, get({This, newActionScriptConditionJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N67166) -> (get({Target_N67166, '$class'})):addComponent(Target_N67166, get({This, newActionScriptInputJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N67173) -> (get({Target_N67173, '$class'})):addGroup(Target_N67173, (fun(Target_N67225) -> (get({Target_N67225, '$class'})):addComponent(Target_N67225, get({This, removeJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 56, 'Short':'MAX_VALUE'()) end)((fun(Target_N67232) -> (get({Target_N67232, '$class'})):addPreferredGap(Target_N67232, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67239) -> (get({Target_N67239, '$class'})):addComponent(Target_N67239, get({This, scriptItemJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 167, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67567) -> (get({Target_N67567, '$class'})):addGroup(Target_N67567, (fun(Target_N67619) -> (get({Target_N67619, '$class'})):addComponent(Target_N67619, get({This, newActionScriptInputJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 30, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67626) -> (get({Target_N67626, '$class'})):addPreferredGap(Target_N67626, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67633) -> (get({Target_N67633, '$class'})):addComponent(Target_N67633, get({This, newActionScriptConditionJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 28, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67640) -> (get({Target_N67640, '$class'})):addPreferredGap(Target_N67640, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67647) -> (get({Target_N67647, '$class'})):addComponent(Target_N67647, get({This, childActionScriptConditionJPanel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67654) -> (get({Target_N67654, '$class'})):addPreferredGap(Target_N67654, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67661) -> (get({Target_N67661, '$class'})):addGroup(Target_N67661, (fun(Target_N67686) -> (get({Target_N67686, '$class'})):addComponent(Target_N67686, get({This, removeJPanel}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((fun(Target_N67693) -> (get({Target_N67693, '$class'})):addComponent(Target_N67693, get({This, scriptItemJPanel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

