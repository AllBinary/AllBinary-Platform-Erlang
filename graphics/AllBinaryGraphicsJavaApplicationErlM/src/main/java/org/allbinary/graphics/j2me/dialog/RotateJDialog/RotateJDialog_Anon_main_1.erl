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
% package org.allbinary.graphics.j2me.dialog.RotateJDialog
% import org.allbinary.thread.ARunnable
% import java.util.HashMap
% import org.allbinary.gui.dialog.HashMapJDialogListenerInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.EventQueue
% import java.awt.Frame
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.WindowAdapter
% import java.awt.event.WindowEvent
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import javax.swing.WindowConstants
% import org.allbinary.graphics.j2me.dialog.RotateJDialog
% import org.allbinary.graphics.j2me.dialog.RotateJDialog.RotateJDialog_Anon_main_1.RotateJDialog_Anon_main_1_Anon_run_1

-module('RotateJDialog_Anon_main_1').
-allbinary_package('org.allbinary.graphics.j2me.dialog.RotateJDialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ARunnable':'$init'(This),
        init_fields(This).

run(This) ->
        Dialog = 'RotateJDialog':new('JFrame':new(), true),
        (erlang:get({Dialog, '$class'})):addWindowListener(Dialog, 'RotateJDialog_Anon_main_1_Anon_run_1':new()),
        (erlang:get({Dialog, '$class'})):setVisible(Dialog, true).

