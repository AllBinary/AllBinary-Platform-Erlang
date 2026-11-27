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
% package org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel
% import java.awt.event.MouseEvent
% import javax.swing.JPopupMenu
% import javax.swing.JComponent
% import javax.swing.tree.DefaultMutableTreeNode
% import javax.swing.tree.DefaultTreeModel
% import javax.swing.tree.TreePath
% import org.allbinary.input.automation.actions.script.JTreeInterface
% import org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.MouseAdapter
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTree
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel

-module('GenericProfileActionScriptJPanel_Anon_initComponents_1').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MouseAdapter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MouseAdapter', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
        'MouseAdapter':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

mouseClicked(This, Evt) ->
        (fun(Target_N66132) -> (erlang:get({Target_N66132, '$class'})):actionScriptJTreeMouseClicked(Target_N66132, Evt) end)(erlang:get({This, jouter})).

mouseReleased(This, Evt) ->
        (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):actionScriptJTreeMouseReleased(Target_N66204, Evt) end)(erlang:get({This, jouter})).

