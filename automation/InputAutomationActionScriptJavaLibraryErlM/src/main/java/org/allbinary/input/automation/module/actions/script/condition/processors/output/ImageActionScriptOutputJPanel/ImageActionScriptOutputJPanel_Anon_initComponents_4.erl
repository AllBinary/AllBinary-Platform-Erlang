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
% package org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.DefaultListModel
% import org.allbinary.input.media.image.InputImageType
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.Insets
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.AbstractListModel
% import javax.swing.BorderFactory
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel

-module('ImageActionScriptOutputJPanel_Anon_initComponents_4').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ActionListener
-allbinary_implements(['ActionListener']).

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
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

actionPerformed(This, Evt) ->
        (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):capturedImageActionJButtonActionPerformed(Target_N66198, Evt) end)(erlang:get({This, jouter})).

