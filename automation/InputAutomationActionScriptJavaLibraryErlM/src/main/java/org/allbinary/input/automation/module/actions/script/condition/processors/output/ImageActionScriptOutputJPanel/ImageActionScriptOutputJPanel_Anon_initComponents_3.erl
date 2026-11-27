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

-module('ImageActionScriptOutputJPanel_Anon_initComponents_3').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractListModel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractListModel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, strings, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbstractListModel':'$init'(This),
        init_fields(This),
        erlang:put({This, strings}, array:from_list(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"])).

getSize(This) ->
        array:size(erlang:get({This, strings})).

getElementAt(This, I) when is_integer(I) ->
        array:get(I, erlang:get({This, strings}));
getElementAt(This, Argument1) ->
    'AbstractListModel':getElementAt(This, Argument1).

