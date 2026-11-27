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
% package org.allbinary.graphics.j2me.MyFrame
% import java.awt
% import java.io.File
% import java.util.HashMap
% import javax.swing
% import org.allbinary.data.tree.dom.XslHelper
% import org.allbinary.dom.DomHelper
% import org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog
% import org.allbinary.graphics.j2me.dialog.RotateJDialog
% import org.allbinary.graphics.j2me.workarea.WorkAreaDom
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource
% import org.allbinary.gui.dialog.FileJDialog
% import org.allbinary.gui.dialog.FileJDialogListenerInterface
% import org.allbinary.gui.dialog.HashMapJDialogListenerInterface
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.communication.log.GuiLog
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.math.AngleFactory
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import java.awt.BorderLayout
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.KeyEvent
% import java.awt.event.KeyListener
% import java.awt.event.MouseAdapter
% import java.awt.event.MouseEvent
% import java.awt.event.WindowAdapter
% import java.awt.event.WindowEvent
% import javax.swing.JButton
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JMenu
% import javax.swing.JMenuBar
% import javax.swing.JMenuItem
% import javax.swing.JPanel
% import javax.swing.JTabbedPane
% import javax.swing.JToolBar
% import javax.swing.event.ChangeEvent
% import javax.swing.event.ChangeListener
% import org.allbinary.graphics.j2me.MyFrame

-module('MyFrame_Anon_initComponents_13').
-allbinary_package('org.allbinary.graphics.j2me.MyFrame').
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
        (fun(Target_N66936) -> (erlang:get({Target_N66936, '$class'})):exportJMenuItem1ActionPerformed(Target_N66936, Evt) end)(erlang:get({This, jouter})).

