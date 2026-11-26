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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

getNewActionScriptInputJPanel(This) ->
        erlang:get({This, newActionScriptInputJPanel}).

setNewActionScriptInputJPanel(This, NewActionScriptInputJPanel) ->
        erlang:put({This, newActionScriptInputJPanel}, NewActionScriptInputJPanel).

getRemoveJPanel(This) ->
        erlang:get({This, removeJPanel}).

setRemoveJPanel(This, RemoveJPanel) ->
        erlang:put({This, removeJPanel}, RemoveJPanel).

getScriptItemJPanel(This) ->
        erlang:get({This, scriptItemJPanel}).

setScriptItemJPanel(This, ScriptItemJPanel) ->
        erlang:put({This, scriptItemJPanel}, ScriptItemJPanel).

getNewActionScriptConditionJPanel(This) ->
        erlang:get({This, newActionScriptConditionJPanel}).

setNewActionScriptConditionJPanel(This, NewActionScriptConditionJPanel) ->
        erlang:put({This, newActionScriptConditionJPanel}, NewActionScriptConditionJPanel).

getChildActionScriptConditionJPanel(This) ->
        erlang:get({This, childActionScriptConditionJPanel}).

setChildActionScriptConditionJPanel(This, ChildActionScriptConditionJPanel) ->
        erlang:put({This, childActionScriptConditionJPanel}, ChildActionScriptConditionJPanel).

initComponents(This) ->
        erlang:put({This, newActionScriptInputJPanel}, 'JPanel':new()),
        erlang:put({This, childActionScriptConditionJPanel}, 'JPanel':new()),
        erlang:put({This, newActionScriptConditionJPanel}, 'JPanel':new()),
        erlang:put({This, scriptItemJPanel}, 'JPanel':new()),
        erlang:put({This, removeJPanel}, 'JPanel':new()),
        (fun(Target_N66530) -> (erlang:get({Target_N66530, '$class'})):setLayout(Target_N66530, 'GridLayout':new(1, 0)) end)(erlang:get({This, newActionScriptInputJPanel})),
        ChildActionScriptConditionJPanelLayout = 'GroupLayout':new(erlang:get({This, childActionScriptConditionJPanel})),
        (fun(Target_N66632) -> (erlang:get({Target_N66632, '$class'})):setLayout(Target_N66632, ChildActionScriptConditionJPanelLayout) end)(erlang:get({This, childActionScriptConditionJPanel})),
        (erlang:get({ChildActionScriptConditionJPanelLayout, '$class'})):setHorizontalGroup(ChildActionScriptConditionJPanelLayout, (fun(Target_N66683) -> (erlang:get({Target_N66683, '$class'})):addGap(Target_N66683, 0, 229, 'Short':'MAX_VALUE'()) end)((erlang:get({ChildActionScriptConditionJPanelLayout, '$class'})):createParallelGroup(ChildActionScriptConditionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({ChildActionScriptConditionJPanelLayout, '$class'})):setVerticalGroup(ChildActionScriptConditionJPanelLayout, (fun(Target_N66784) -> (erlang:get({Target_N66784, '$class'})):addGap(Target_N66784, 0, 8, 'Short':'MAX_VALUE'()) end)((erlang:get({ChildActionScriptConditionJPanelLayout, '$class'})):createParallelGroup(ChildActionScriptConditionJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N66868) -> (erlang:get({Target_N66868, '$class'})):setLayout(Target_N66868, 'GridLayout':new(1, 0)) end)(erlang:get({This, newActionScriptConditionJPanel})),
        (fun(Target_N66917) -> (erlang:get({Target_N66917, '$class'})):setLayout(Target_N66917, 'GridLayout':new(1, 1)) end)(erlang:get({This, scriptItemJPanel})),
        (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):setLayout(Target_N66966, 'GridLayout':new(1, 1)) end)(erlang:get({This, removeJPanel})),
        (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):setMinimumSize(Target_N67015, 'Dimension':new(30, 20)) end)(erlang:get({This, removeJPanel})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):addComponent(Target_N67152, erlang:get({This, childActionScriptConditionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):addComponent(Target_N67159, erlang:get({This, newActionScriptConditionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):addComponent(Target_N67166, erlang:get({This, newActionScriptInputJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):addGroup(Target_N67173, (fun(Target_N67225) -> (erlang:get({Target_N67225, '$class'})):addComponent(Target_N67225, erlang:get({This, removeJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 56, 'Short':'MAX_VALUE'()) end)((fun(Target_N67232) -> (erlang:get({Target_N67232, '$class'})):addPreferredGap(Target_N67232, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):addComponent(Target_N67239, erlang:get({This, scriptItemJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 167, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):addGroup(Target_N67567, (fun(Target_N67619) -> (erlang:get({Target_N67619, '$class'})):addComponent(Target_N67619, erlang:get({This, newActionScriptInputJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 30, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67626) -> (erlang:get({Target_N67626, '$class'})):addPreferredGap(Target_N67626, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67633) -> (erlang:get({Target_N67633, '$class'})):addComponent(Target_N67633, erlang:get({This, newActionScriptConditionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 28, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67640) -> (erlang:get({Target_N67640, '$class'})):addPreferredGap(Target_N67640, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67647) -> (erlang:get({Target_N67647, '$class'})):addComponent(Target_N67647, erlang:get({This, childActionScriptConditionJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67654) -> (erlang:get({Target_N67654, '$class'})):addPreferredGap(Target_N67654, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67661) -> (erlang:get({Target_N67661, '$class'})):addGroup(Target_N67661, (fun(Target_N67686) -> (erlang:get({Target_N67686, '$class'})):addComponent(Target_N67686, erlang:get({This, removeJPanel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((fun(Target_N67693) -> (erlang:get({Target_N67693, '$class'})):addComponent(Target_N67693, erlang:get({This, scriptItemJPanel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

