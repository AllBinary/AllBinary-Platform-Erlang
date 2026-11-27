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
% package org.allbinary.graphics.j2me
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
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_1
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_2
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_3
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_4
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_5
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_6
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_7
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_8
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_9
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_10
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_11
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_12
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_13
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_14
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_15
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_16
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_17
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_18
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_19
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_20
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_21
% import org.allbinary.graphics.j2me.MyFrame.MyFrame_Anon_initComponents_22

-module('MyFrame').
-allbinary_package('org.allbinary.graphics.j2me').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FileJDialogListenerInterface
% implements HashMapJDialogListenerInterface
% implements KeyListener
-allbinary_super(['JFrame']).
-allbinary_implements(['FileJDialogListenerInterface', 'HashMapJDialogListenerInterface', 'KeyListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JFrame', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MAXWORKAREAS'}, 10),
    erlang:put({?MODULE, numberOfWorkAreas}, 0),
    erlang:put({?MODULE, 'PATH'}, "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"),
    erlang:put({?MODULE, 'SAVE_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('MyFrame', 'PATH')), "/save"])),
    erlang:put({?MODULE, 'TEMPLATE_EXPORT_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('MyFrame', 'PATH')), "/templates/export"])),
    erlang:put({?MODULE, statusJLabel}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, guiLog}, 'GuiLog':getInstance()),
    erlang:put({This, xslHelper}, 'XslHelper':getInstance()),
    erlang:put({This, 'JAVA_TEMPLATE'}, "svgExport.xsl"),
    erlang:put({This, 'SAVEEXTENSION'}, ".gxml"),
    erlang:put({This, 'JAVAEXTENSION'}, ".javax"),
    allbinary_java:init_field(This, fileJDialog, undefined),
    allbinary_java:init_field(This, rotateJDialog, undefined),
    allbinary_java:init_field(This, animateJButton, undefined),
    allbinary_java:init_field(This, autoDamageJMenuItem, undefined),
    allbinary_java:init_field(This, autoExplodeJMenuItem, undefined),
    allbinary_java:init_field(This, autoGrowJMenuItem, undefined),
    allbinary_java:init_field(This, autoRotateGenerationJMenuItem, undefined),
    allbinary_java:init_field(This, autoSheildMenuItem, undefined),
    allbinary_java:init_field(This, autoShrinkJMenuItem, undefined),
    allbinary_java:init_field(This, centerJMenuItem, undefined),
    allbinary_java:init_field(This, copyJMenuItem1, undefined),
    allbinary_java:init_field(This, exitJMenuItem, undefined),
    allbinary_java:init_field(This, explodeAllJMenuItem, undefined),
    allbinary_java:init_field(This, exportJMenuItem1, undefined),
    allbinary_java:init_field(This, fileJMenu, undefined),
    allbinary_java:init_field(This, frameJMenu, undefined),
    allbinary_java:init_field(This, generateJMenu, undefined),
    allbinary_java:init_field(This, insertAfterJMenuItem, undefined),
    allbinary_java:init_field(This, insertBeforeJMenuItem, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, jButton2, undefined),
    allbinary_java:init_field(This, jButton3, undefined),
    allbinary_java:init_field(This, jButton4, undefined),
    allbinary_java:init_field(This, jButton41, undefined),
    allbinary_java:init_field(This, jButton5, undefined),
    allbinary_java:init_field(This, jMenu1, undefined),
    allbinary_java:init_field(This, jMenuItem1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jTabbedPane, undefined),
    allbinary_java:init_field(This, jToolBar1, undefined),
    allbinary_java:init_field(This, mainJPanel, undefined),
    allbinary_java:init_field(This, menuJMenuBar, undefined),
    allbinary_java:init_field(This, newJMenuItem, undefined),
    allbinary_java:init_field(This, nextFrameJMenuItem, undefined),
    allbinary_java:init_field(This, objectJMenu, undefined),
    allbinary_java:init_field(This, openJButton, undefined),
    allbinary_java:init_field(This, openJMenuItem, undefined),
    allbinary_java:init_field(This, playJButton, undefined),
    allbinary_java:init_field(This, previousFrameJMenuItem, undefined),
    allbinary_java:init_field(This, removeJMenuItem, undefined),
    allbinary_java:init_field(This, saveAsJMenuItem, undefined),
    allbinary_java:init_field(This, saveJButton, undefined),
    allbinary_java:init_field(This, saveJMenuItem, undefined),
    allbinary_java:init_field(This, statusJPanel, undefined),
    allbinary_java:init_field(This, stopJjButton, undefined),
    allbinary_java:init_field(This, viewJMenu, undefined),
    allbinary_java:init_field(This, zoomInJMenuItem, undefined),
    allbinary_java:init_field(This, zoomOutJMenuItem, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JFrame':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setSize(This, 'Dimension':new(550, 400)),
        (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):setSize(Target_N68035, 'Dimension':new(550, 400)) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):setSize(Target_N68084, 'Dimension':new(550, 400)) end)(erlang:get({This, jTabbedPane})),
        erlang:put({This, fileJDialog}, 'FileJDialog':new()),
        (fun(Target_N68165) -> (erlang:get({Target_N68165, '$class'})):addFinishedListener(Target_N68165, This) end)(erlang:get({This, fileJDialog})),
        erlang:put({This, rotateJDialog}, 'RotateJDialog':new(This, false)).

initComponents(This) ->
        erlang:put({This, jToolBar1}, 'JToolBar':new()),
        erlang:put({This, jButton2}, 'JButton':new()),
        erlang:put({This, saveJButton}, 'JButton':new()),
        erlang:put({This, jButton1}, 'JButton':new()),
        erlang:put({This, openJButton}, 'JButton':new()),
        erlang:put({This, jButton3}, 'JButton':new()),
        erlang:put({This, jButton4}, 'JButton':new()),
        erlang:put({This, jButton41}, 'JButton':new()),
        erlang:put({This, jButton5}, 'JButton':new()),
        erlang:put({This, animateJButton}, 'JButton':new()),
        erlang:put({This, playJButton}, 'JButton':new()),
        erlang:put({This, stopJjButton}, 'JButton':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, mainJPanel}, 'JPanel':new()),
        erlang:put({This, jTabbedPane}, 'JTabbedPane':new()),
        erlang:put({This, statusJPanel}, 'JPanel':new()),
        erlang:put(allbinary_java:static_key('MyFrame', statusJLabel), 'JLabel':new()),
        erlang:put({This, menuJMenuBar}, 'JMenuBar':new()),
        erlang:put({This, fileJMenu}, 'JMenu':new()),
        erlang:put({This, newJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, openJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, saveJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, saveAsJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, exportJMenuItem1}, 'JMenuItem':new()),
        erlang:put({This, exitJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, viewJMenu}, 'JMenu':new()),
        erlang:put({This, zoomInJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, zoomOutJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, objectJMenu}, 'JMenu':new()),
        erlang:put({This, explodeAllJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, frameJMenu}, 'JMenu':new()),
        erlang:put({This, previousFrameJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, nextFrameJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, removeJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, copyJMenuItem1}, 'JMenuItem':new()),
        erlang:put({This, insertAfterJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, insertBeforeJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, generateJMenu}, 'JMenu':new()),
        erlang:put({This, centerJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, autoDamageJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, autoExplodeJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, autoGrowJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, jMenuItem1}, 'JMenuItem':new()),
        erlang:put({This, autoRotateGenerationJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, autoSheildMenuItem}, 'JMenuItem':new()),
        erlang:put({This, autoShrinkJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, jMenu1}, 'JMenu':new()),
        (erlang:get({This, '$class'})):addWindowListener(This, 'MyFrame_Anon_initComponents_1':new(This)),
        (fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):setText(Target_N69794, "New") end)(erlang:get({This, jButton2})),
        (fun(Target_N69824) -> (erlang:get({Target_N69824, '$class'})):addActionListener(Target_N69824, 'MyFrame_Anon_initComponents_2':new(This)) end)(erlang:get({This, jButton2})),
        (fun(Target_N69865) -> (erlang:get({Target_N69865, '$class'})):add(Target_N69865, erlang:get({This, jButton2})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N69902) -> (erlang:get({Target_N69902, '$class'})):setText(Target_N69902, "Save") end)(erlang:get({This, saveJButton})),
        (fun(Target_N69932) -> (erlang:get({Target_N69932, '$class'})):addActionListener(Target_N69932, 'MyFrame_Anon_initComponents_3':new(This)) end)(erlang:get({This, saveJButton})),
        (fun(Target_N69973) -> (erlang:get({Target_N69973, '$class'})):add(Target_N69973, erlang:get({This, saveJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70010) -> (erlang:get({Target_N70010, '$class'})):setText(Target_N70010, "Export") end)(erlang:get({This, jButton1})),
        (fun(Target_N70040) -> (erlang:get({Target_N70040, '$class'})):addActionListener(Target_N70040, 'MyFrame_Anon_initComponents_4':new(This)) end)(erlang:get({This, jButton1})),
        (fun(Target_N70081) -> (erlang:get({Target_N70081, '$class'})):add(Target_N70081, erlang:get({This, jButton1})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70118) -> (erlang:get({Target_N70118, '$class'})):setText(Target_N70118, "Open") end)(erlang:get({This, openJButton})),
        (fun(Target_N70148) -> (erlang:get({Target_N70148, '$class'})):addActionListener(Target_N70148, 'MyFrame_Anon_initComponents_5':new(This)) end)(erlang:get({This, openJButton})),
        (fun(Target_N70189) -> (erlang:get({Target_N70189, '$class'})):add(Target_N70189, erlang:get({This, openJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70226) -> (erlang:get({Target_N70226, '$class'})):setText(Target_N70226, "Copy") end)(erlang:get({This, jButton3})),
        (fun(Target_N70256) -> (erlang:get({Target_N70256, '$class'})):add(Target_N70256, erlang:get({This, jButton3})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70293) -> (erlang:get({Target_N70293, '$class'})):setText(Target_N70293, "Insert Before") end)(erlang:get({This, jButton4})),
        (fun(Target_N70323) -> (erlang:get({Target_N70323, '$class'})):add(Target_N70323, erlang:get({This, jButton4})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70360) -> (erlang:get({Target_N70360, '$class'})):setText(Target_N70360, "Insert After") end)(erlang:get({This, jButton41})),
        (fun(Target_N70390) -> (erlang:get({Target_N70390, '$class'})):add(Target_N70390, erlang:get({This, jButton41})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70427) -> (erlang:get({Target_N70427, '$class'})):setText(Target_N70427, "Delete") end)(erlang:get({This, jButton5})),
        (fun(Target_N70457) -> (erlang:get({Target_N70457, '$class'})):add(Target_N70457, erlang:get({This, jButton5})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70494) -> (erlang:get({Target_N70494, '$class'})):setText(Target_N70494, "AnimateEdit") end)(erlang:get({This, animateJButton})),
        (fun(Target_N70524) -> (erlang:get({Target_N70524, '$class'})):add(Target_N70524, erlang:get({This, animateJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70561) -> (erlang:get({Target_N70561, '$class'})):setText(Target_N70561, "Play") end)(erlang:get({This, playJButton})),
        (fun(Target_N70591) -> (erlang:get({Target_N70591, '$class'})):addMouseListener(Target_N70591, 'MyFrame_Anon_initComponents_6':new(This)) end)(erlang:get({This, playJButton})),
        (fun(Target_N70632) -> (erlang:get({Target_N70632, '$class'})):add(Target_N70632, erlang:get({This, playJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):setText(Target_N70669, "Stop") end)(erlang:get({This, stopJjButton})),
        (fun(Target_N70699) -> (erlang:get({Target_N70699, '$class'})):addMouseListener(Target_N70699, 'MyFrame_Anon_initComponents_7':new(This)) end)(erlang:get({This, stopJjButton})),
        (fun(Target_N70740) -> (erlang:get({Target_N70740, '$class'})):add(Target_N70740, erlang:get({This, stopJjButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70777) -> (erlang:get({Target_N70777, '$class'})):add(Target_N70777, erlang:get({This, jToolBar1}), erlang:get(allbinary_java:static_key('BorderLayout', 'NORTH'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N70827) -> (erlang:get({Target_N70827, '$class'})):setLayout(Target_N70827, 'GridLayout':new(1, 0)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N70876) -> (erlang:get({Target_N70876, '$class'})):setLayout(Target_N70876, 'GridLayout':new(1, 0)) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N70925) -> (erlang:get({Target_N70925, '$class'})):setMinimumSize(Target_N70925, 'Dimension':new(550, 400)) end)(erlang:get({This, jTabbedPane})),
        (fun(Target_N70974) -> (erlang:get({Target_N70974, '$class'})):addChangeListener(Target_N70974, 'MyFrame_Anon_initComponents_8':new(This)) end)(erlang:get({This, jTabbedPane})),
        (fun(Target_N71015) -> (erlang:get({Target_N71015, '$class'})):add(Target_N71015, erlang:get({This, jTabbedPane})) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N71052) -> (erlang:get({Target_N71052, '$class'})):add(Target_N71052, erlang:get({This, mainJPanel})) end)(erlang:get({This, jPanel1})),
        (fun(Target_N71089) -> (erlang:get({Target_N71089, '$class'})):add(Target_N71089, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('BorderLayout', 'CENTER'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71139) -> (erlang:get({Target_N71139, '$class'})):setLayout(Target_N71139, 'GridLayout':new(1, 0)) end)(erlang:get({This, statusJPanel})),
        (fun(Target_N71188) -> (erlang:get({Target_N71188, '$class'})):setText(Target_N71188, "Status Bar") end)(erlang:get(allbinary_java:static_key('MyFrame', statusJLabel))),
        (fun(Target_N71223) -> (erlang:get({Target_N71223, '$class'})):add(Target_N71223, erlang:get(allbinary_java:static_key('MyFrame', statusJLabel))) end)(erlang:get({This, statusJPanel})),
        (fun(Target_N71265) -> (erlang:get({Target_N71265, '$class'})):add(Target_N71265, erlang:get({This, statusJPanel}), erlang:get(allbinary_java:static_key('BorderLayout', 'SOUTH'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71315) -> (erlang:get({Target_N71315, '$class'})):setText(Target_N71315, "File") end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71345) -> (erlang:get({Target_N71345, '$class'})):addActionListener(Target_N71345, 'MyFrame_Anon_initComponents_9':new(This)) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71386) -> (erlang:get({Target_N71386, '$class'})):setText(Target_N71386, "New") end)(erlang:get({This, newJMenuItem})),
        (fun(Target_N71416) -> (erlang:get({Target_N71416, '$class'})):addActionListener(Target_N71416, 'MyFrame_Anon_initComponents_10':new(This)) end)(erlang:get({This, newJMenuItem})),
        (fun(Target_N71457) -> (erlang:get({Target_N71457, '$class'})):add(Target_N71457, erlang:get({This, newJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71494) -> (erlang:get({Target_N71494, '$class'})):setText(Target_N71494, "Open") end)(erlang:get({This, openJMenuItem})),
        (fun(Target_N71524) -> (erlang:get({Target_N71524, '$class'})):addActionListener(Target_N71524, 'MyFrame_Anon_initComponents_11':new(This)) end)(erlang:get({This, openJMenuItem})),
        (fun(Target_N71565) -> (erlang:get({Target_N71565, '$class'})):add(Target_N71565, erlang:get({This, openJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71602) -> (erlang:get({Target_N71602, '$class'})):setText(Target_N71602, "Save") end)(erlang:get({This, saveJMenuItem})),
        (fun(Target_N71632) -> (erlang:get({Target_N71632, '$class'})):addMouseListener(Target_N71632, 'MyFrame_Anon_initComponents_12':new(This)) end)(erlang:get({This, saveJMenuItem})),
        (fun(Target_N71673) -> (erlang:get({Target_N71673, '$class'})):add(Target_N71673, erlang:get({This, saveJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71710) -> (erlang:get({Target_N71710, '$class'})):setText(Target_N71710, "SaveAs") end)(erlang:get({This, saveAsJMenuItem})),
        (fun(Target_N71740) -> (erlang:get({Target_N71740, '$class'})):add(Target_N71740, erlang:get({This, saveAsJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71777) -> (erlang:get({Target_N71777, '$class'})):setText(Target_N71777, "Export") end)(erlang:get({This, exportJMenuItem1})),
        (fun(Target_N71807) -> (erlang:get({Target_N71807, '$class'})):addActionListener(Target_N71807, 'MyFrame_Anon_initComponents_13':new(This)) end)(erlang:get({This, exportJMenuItem1})),
        (fun(Target_N71848) -> (erlang:get({Target_N71848, '$class'})):add(Target_N71848, erlang:get({This, exportJMenuItem1})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71885) -> (erlang:get({Target_N71885, '$class'})):setText(Target_N71885, "Exit") end)(erlang:get({This, exitJMenuItem})),
        (fun(Target_N71915) -> (erlang:get({Target_N71915, '$class'})):addActionListener(Target_N71915, 'MyFrame_Anon_initComponents_14':new(This)) end)(erlang:get({This, exitJMenuItem})),
        (fun(Target_N71956) -> (erlang:get({Target_N71956, '$class'})):add(Target_N71956, erlang:get({This, exitJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71993) -> (erlang:get({Target_N71993, '$class'})):add(Target_N71993, erlang:get({This, fileJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N72030) -> (erlang:get({Target_N72030, '$class'})):setText(Target_N72030, "View") end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72060) -> (erlang:get({Target_N72060, '$class'})):setText(Target_N72060, "Zoom In") end)(erlang:get({This, zoomInJMenuItem})),
        (fun(Target_N72090) -> (erlang:get({Target_N72090, '$class'})):addMouseListener(Target_N72090, 'MyFrame_Anon_initComponents_15':new(This)) end)(erlang:get({This, zoomInJMenuItem})),
        (fun(Target_N72131) -> (erlang:get({Target_N72131, '$class'})):add(Target_N72131, erlang:get({This, zoomInJMenuItem})) end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72168) -> (erlang:get({Target_N72168, '$class'})):setText(Target_N72168, "Zoom Out") end)(erlang:get({This, zoomOutJMenuItem})),
        (fun(Target_N72198) -> (erlang:get({Target_N72198, '$class'})):addMouseListener(Target_N72198, 'MyFrame_Anon_initComponents_16':new(This)) end)(erlang:get({This, zoomOutJMenuItem})),
        (fun(Target_N72239) -> (erlang:get({Target_N72239, '$class'})):add(Target_N72239, erlang:get({This, zoomOutJMenuItem})) end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72276) -> (erlang:get({Target_N72276, '$class'})):add(Target_N72276, erlang:get({This, viewJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N72313) -> (erlang:get({Target_N72313, '$class'})):setText(Target_N72313, "Objects") end)(erlang:get({This, objectJMenu})),
        (fun(Target_N72343) -> (erlang:get({Target_N72343, '$class'})):setText(Target_N72343, "Explode All") end)(erlang:get({This, explodeAllJMenuItem})),
        (fun(Target_N72373) -> (erlang:get({Target_N72373, '$class'})):addMouseListener(Target_N72373, 'MyFrame_Anon_initComponents_17':new(This)) end)(erlang:get({This, explodeAllJMenuItem})),
        (fun(Target_N72414) -> (erlang:get({Target_N72414, '$class'})):add(Target_N72414, erlang:get({This, explodeAllJMenuItem})) end)(erlang:get({This, objectJMenu})),
        (fun(Target_N72451) -> (erlang:get({Target_N72451, '$class'})):add(Target_N72451, erlang:get({This, objectJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N72488) -> (erlang:get({Target_N72488, '$class'})):setText(Target_N72488, "Frame") end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72518) -> (erlang:get({Target_N72518, '$class'})):addActionListener(Target_N72518, 'MyFrame_Anon_initComponents_18':new(This)) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72559) -> (erlang:get({Target_N72559, '$class'})):setText(Target_N72559, "Previous") end)(erlang:get({This, previousFrameJMenuItem})),
        (fun(Target_N72589) -> (erlang:get({Target_N72589, '$class'})):add(Target_N72589, erlang:get({This, previousFrameJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72626) -> (erlang:get({Target_N72626, '$class'})):setText(Target_N72626, erlang:get({'CommonLabels':getInstance(), 'NEXT'})) end)(erlang:get({This, nextFrameJMenuItem})),
        (fun(Target_N72676) -> (erlang:get({Target_N72676, '$class'})):add(Target_N72676, erlang:get({This, nextFrameJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72713) -> (erlang:get({Target_N72713, '$class'})):setText(Target_N72713, "Remove") end)(erlang:get({This, removeJMenuItem})),
        (fun(Target_N72743) -> (erlang:get({Target_N72743, '$class'})):add(Target_N72743, erlang:get({This, removeJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72780) -> (erlang:get({Target_N72780, '$class'})):setText(Target_N72780, "Copy") end)(erlang:get({This, copyJMenuItem1})),
        (fun(Target_N72810) -> (erlang:get({Target_N72810, '$class'})):add(Target_N72810, erlang:get({This, copyJMenuItem1})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72847) -> (erlang:get({Target_N72847, '$class'})):setText(Target_N72847, "Ins After") end)(erlang:get({This, insertAfterJMenuItem})),
        (fun(Target_N72877) -> (erlang:get({Target_N72877, '$class'})):add(Target_N72877, erlang:get({This, insertAfterJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72914) -> (erlang:get({Target_N72914, '$class'})):setText(Target_N72914, "Ins Before") end)(erlang:get({This, insertBeforeJMenuItem})),
        (fun(Target_N72944) -> (erlang:get({Target_N72944, '$class'})):add(Target_N72944, erlang:get({This, insertBeforeJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N72981) -> (erlang:get({Target_N72981, '$class'})):add(Target_N72981, erlang:get({This, frameJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N73018) -> (erlang:get({Target_N73018, '$class'})):setText(Target_N73018, "Generate") end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73048) -> (erlang:get({Target_N73048, '$class'})):setText(Target_N73048, "Center") end)(erlang:get({This, centerJMenuItem})),
        (fun(Target_N73078) -> (erlang:get({Target_N73078, '$class'})):addActionListener(Target_N73078, 'MyFrame_Anon_initComponents_19':new(This)) end)(erlang:get({This, centerJMenuItem})),
        (fun(Target_N73119) -> (erlang:get({Target_N73119, '$class'})):add(Target_N73119, erlang:get({This, centerJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73156) -> (erlang:get({Target_N73156, '$class'})):setText(Target_N73156, "Damage") end)(erlang:get({This, autoDamageJMenuItem})),
        (fun(Target_N73186) -> (erlang:get({Target_N73186, '$class'})):add(Target_N73186, erlang:get({This, autoDamageJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73223) -> (erlang:get({Target_N73223, '$class'})):setText(Target_N73223, "Explode") end)(erlang:get({This, autoExplodeJMenuItem})),
        (fun(Target_N73253) -> (erlang:get({Target_N73253, '$class'})):addMouseListener(Target_N73253, 'MyFrame_Anon_initComponents_20':new(This)) end)(erlang:get({This, autoExplodeJMenuItem})),
        (fun(Target_N73294) -> (erlang:get({Target_N73294, '$class'})):add(Target_N73294, erlang:get({This, autoExplodeJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73331) -> (erlang:get({Target_N73331, '$class'})):setText(Target_N73331, "Grow") end)(erlang:get({This, autoGrowJMenuItem})),
        (fun(Target_N73361) -> (erlang:get({Target_N73361, '$class'})):add(Target_N73361, erlang:get({This, autoGrowJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73398) -> (erlang:get({Target_N73398, '$class'})):setText(Target_N73398, "Mirror") end)(erlang:get({This, jMenuItem1})),
        (fun(Target_N73428) -> (erlang:get({Target_N73428, '$class'})):addActionListener(Target_N73428, 'MyFrame_Anon_initComponents_21':new(This)) end)(erlang:get({This, jMenuItem1})),
        (fun(Target_N73469) -> (erlang:get({Target_N73469, '$class'})):add(Target_N73469, erlang:get({This, jMenuItem1})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73506) -> (erlang:get({Target_N73506, '$class'})):setText(Target_N73506, "Rotate") end)(erlang:get({This, autoRotateGenerationJMenuItem})),
        (fun(Target_N73536) -> (erlang:get({Target_N73536, '$class'})):addMouseListener(Target_N73536, 'MyFrame_Anon_initComponents_22':new(This)) end)(erlang:get({This, autoRotateGenerationJMenuItem})),
        (fun(Target_N73577) -> (erlang:get({Target_N73577, '$class'})):add(Target_N73577, erlang:get({This, autoRotateGenerationJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73614) -> (erlang:get({Target_N73614, '$class'})):setText(Target_N73614, "Shield") end)(erlang:get({This, autoSheildMenuItem})),
        (fun(Target_N73644) -> (erlang:get({Target_N73644, '$class'})):add(Target_N73644, erlang:get({This, autoSheildMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73681) -> (erlang:get({Target_N73681, '$class'})):setText(Target_N73681, "Shrink") end)(erlang:get({This, autoShrinkJMenuItem})),
        (fun(Target_N73711) -> (erlang:get({Target_N73711, '$class'})):add(Target_N73711, erlang:get({This, autoShrinkJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73748) -> (erlang:get({Target_N73748, '$class'})):add(Target_N73748, erlang:get({This, generateJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N73785) -> (erlang:get({Target_N73785, '$class'})):setText(Target_N73785, "Help") end)(erlang:get({This, jMenu1})),
        (fun(Target_N73815) -> (erlang:get({Target_N73815, '$class'})):add(Target_N73815, erlang:get({This, jMenu1})) end)(erlang:get({This, menuJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, menuJMenuBar})),
        (erlang:get({This, '$class'})):pack(This).

explodeAllJMenuItemMousePressed(This, Evt) ->
        try
            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'EXPLODE')), undefined)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74027) -> (erlang:get({Target_N74027, '$class'})):put(Target_N74027, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "explodeAllJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

autoExplodeJMenuItemMousePressed(This, Evt) ->
        try
            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'AUTOEXPLODE')), undefined)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74280) -> (erlang:get({Target_N74280, '$class'})):put(Target_N74280, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "autoExplodeJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

stopJjButtonMousePressed(This, Evt) ->
        (fun(Target_N74425) -> (erlang:get({Target_N74425, '$class'})):stop(Target_N74425) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

playJButtonMousePressed(This, Evt) ->
        (fun(Target_N74515) -> (erlang:get({Target_N74515, '$class'})):play(Target_N74515) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

autoRotateGenerationJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N74605) -> (erlang:get({Target_N74605, '$class'})):setVisible(Target_N74605, true) end)(erlang:get({This, rotateJDialog})).

zoomOutJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N74702) -> (erlang:get({Target_N74702, '$class'})):changeZoom(Target_N74702, (-1)) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

zoomInJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N74804) -> (erlang:get({Target_N74804, '$class'})):changeZoom(Target_N74804, 1) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

openJMenuItemActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):openGraphics(This).

exportJMenuItem1ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):export(This).

saveJMenuItemMousePressed(This, Evt) ->
        (erlang:get({This, '$class'})):save(This).

jTabbedPaneStateChanged(This, Evt) ->
        (erlang:get({This, '$class'})):updateSelectedWorkArea(This).

frameJMenuActionPerformed(This, Evt) ->
        ok.

exitJMenuItemActionPerformed(This, Evt) ->
        erlang:halt(0).

newJMenuItemActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):newGraphics(This).

fileJMenuActionPerformed(This, Evt) ->
        ok.

exitForm(This, Evt) ->
        erlang:halt(0).

openJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):openGraphics(This).

jButton2ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):newGraphics(This).

centerJMenuItemActionPerformed(This, Evt) ->
        try
            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'CENTER')), undefined)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75847) -> (erlang:get({Target_N75847, '$class'})):put(Target_N75847, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "centerJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

saveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):save(This).

jButton1ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):export(This).

jMenuItem1ActionPerformed(This, Evt) ->
        try
            (fun(Target_N76122) -> (erlang:get({Target_N76122, '$class'})):autoMirror(Target_N76122) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76161) -> (erlang:get({Target_N76161, '$class'})):put(Target_N76161, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "centerJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

onFiles(This, Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
            (fun(Target_N76300) -> (erlang:get({Target_N76300, '$class'})):putF(Target_N76300, allbinary_java:string_concat(["Reading: ", Files]), This, "onFiles") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                Document = (fun(Target_N76366) -> (erlang:get({Target_N76366, '$class'})):createDocument(Target_N76366, array:get(Index, Files)) end)('DomHelper':getInstance()),
                WorkAreaJPanel = 'WorkAreaJPanel':new('WorkAreaDom':new(Document), (erlang:get({This, '$class'})):getSize(This)),
                (erlang:get({WorkAreaJPanel, '$class'})):setLayout(WorkAreaJPanel, 'GridLayout':new(1, 1)),
                (erlang:get({This, '$class'})):add(This, WorkAreaJPanel)
            end, lists:seq(0, array:size(Files) - 1)),
            (fun(Target_N76666) -> (erlang:get({Target_N76666, '$class'})):setVisible(Target_N76666, false) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76708) -> (erlang:get({Target_N76708, '$class'})):put(Target_N76708, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onFiles", E) end)(erlang:get({This, logUtil}))
        end;
onFiles(This, Argument1) ->
    'JFrame':onFiles(This, Argument1).

newGraphics(This) ->
        try
            NewName = allbinary_java:string_concat(["graphic", erlang:get(allbinary_java:static_key('MyFrame', numberOfWorkAreas))]),
            Dim = (erlang:get({This, '$class'})):getSize(This),
            NewDialog = 'NewWorkAreaJDialog':new(This, false, Dim, NewName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N77062) -> (erlang:get({Target_N77062, '$class'})):put(Target_N77062, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "newJMenuItemActionPerformed", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

openGraphics(This) ->
        try
            (fun(Target_N77180) -> (erlang:get({Target_N77180, '$class'})):putF(Target_N77180, "Starting", This, "openImageJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N77217) -> (erlang:get({Target_N77217, '$class'})):setVisible(Target_N77217, true) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N77302) -> (erlang:get({Target_N77302, '$class'})):put(Target_N77302, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "open", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

export(This) ->
        try
            WorkAreaJPanel = (fun(Target_N77431) -> (erlang:get({Target_N77431, '$class'})):getSelectedComponent(Target_N77431) end)(erlang:get({This, jTabbedPane})),
            File = 'JavaFile':new(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key(?MODULE, 'SAVE_PATH')), "/"]), (erlang:get({WorkAreaJPanel, '$class'})):getName(WorkAreaJPanel)]), erlang:get({This, 'JAVAEXTENSION'})])),
            Document = (erlang:get({WorkAreaJPanel, '$class'})):toDocument(WorkAreaJPanel),
            (fun(Target_N77620) -> (erlang:get({Target_N77620, '$class'})):putF(Target_N77620, allbinary_java:string_concat(["Export: ", (fun(Target_N77648) -> (erlang:get({Target_N77648, '$class'})):toString(Target_N77648, Document) end)('DomHelper':getInstance())]), This, "exportJMenuItem1ActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N77697) -> (erlang:get({Target_N77697, '$class'})):export(Target_N77697, File, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('MyFrame', 'TEMPLATE_EXPORT_PATH')), "/"]), erlang:get({This, 'JAVA_TEMPLATE'})]), Document) end)(erlang:get({This, xslHelper}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N77835) -> (erlang:get({Target_N77835, '$class'})):put(Target_N77835, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "export", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

save(This) ->
        try
            WorkAreaJPanel = (fun(Target_N77964) -> (erlang:get({Target_N77964, '$class'})):getSelectedComponent(Target_N77964) end)(erlang:get({This, jTabbedPane})),
            (fun(Target_N78011) -> (erlang:get({Target_N78011, '$class'})):save(Target_N78011, 'JavaFile':new(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key(?MODULE, 'SAVE_PATH')), "/"]), (erlang:get({WorkAreaJPanel, '$class'})):getName(WorkAreaJPanel)]), erlang:get({This, 'SAVEEXTENSION'})])), (erlang:get({WorkAreaJPanel, '$class'})):toDocument(WorkAreaJPanel)) end)('DomHelper':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N78185) -> (erlang:get({Target_N78185, '$class'})):put(Target_N78185, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

% throws Exception
onHashMap(This, HashMap) ->
        AngleIncrementInteger = (erlang:get({HashMap, '$class'})):get(HashMap, allbinary_java:to_string(0)),
        TotalRotationInteger = (erlang:get({HashMap, '$class'})):get(HashMap, allbinary_java:to_string(1)),
        (fun(Target_N78472) -> (erlang:get({Target_N78472, '$class'})):autoRotate(Target_N78472, (erlang:get({AngleIncrementInteger, '$class'})):intValue(AngleIncrementInteger), (erlang:get({TotalRotationInteger, '$class'})):intValue(TotalRotationInteger)) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

getSelectedWorkArea(This) ->
        (fun(Target_N78589) -> (erlang:get({Target_N78589, '$class'})):getSelectedComponent(Target_N78589) end)(erlang:get({This, jTabbedPane})).

updateSelectedWorkArea(This) ->
        NumberOfTabs = (fun(Target_N78659) -> (erlang:get({Target_N78659, '$class'})):getTabCount(Target_N78659) end)(erlang:get({This, jTabbedPane})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N78640', workAreaJPanel}, (fun(Target_N78712) -> (erlang:get({Target_N78712, '$class'})):getComponentAt(Target_N78712, Index) end)(erlang:get({This, jTabbedPane}))),
            (fun(Target_N78770) -> (erlang:get({Target_N78770, '$class'})):deselect(Target_N78770) end)(erlang:get({local, ?MODULE, 'N78640', workAreaJPanel}))
        end, lists:seq(0, NumberOfTabs - 1)),
        erlang:put({local, ?MODULE, 'N78640', workAreaJPanel}, (fun(Target_N78867) -> (erlang:get({Target_N78867, '$class'})):getSelectedComponent(Target_N78867) end)(erlang:get({This, jTabbedPane}))),
        case (erlang:get({local, ?MODULE, 'N78640', workAreaJPanel}) =/= undefined) of
            true ->
            (fun(Target_N78938) -> (erlang:get({Target_N78938, '$class'})):select(Target_N78938) end)(erlang:get({local, ?MODULE, 'N78640', workAreaJPanel}));
            false -> ok
        end.

% throws Exception
add(This, NewCanvasInterface) ->
        try
            erlang:put(allbinary_java:static_key(?MODULE, numberOfWorkAreas), erlang:get(allbinary_java:static_key(?MODULE, numberOfWorkAreas)) + 1),
            case (erlang:get(allbinary_java:static_key(?MODULE, numberOfWorkAreas)) =:= erlang:get(allbinary_java:static_key('MyFrame', 'MAXWORKAREAS'))) of
                true ->
                erlang:error({'Exception'});
                false -> ok
            end,
            (fun(Target_N79073) -> (erlang:get({Target_N79073, '$class'})):addTab(Target_N79073, (erlang:get({NewCanvasInterface, '$class'})):getName(NewCanvasInterface), NewCanvasInterface) end)(erlang:get({This, jTabbedPane})),
            (fun(Target_N79135) -> (erlang:get({Target_N79135, '$class'})):setSelectedComponent(Target_N79135, NewCanvasInterface) end)(erlang:get({This, jTabbedPane})),
            AnimationThread = 'Thread':new(NewCanvasInterface),
            (erlang:get({AnimationThread, '$class'})):start(AnimationThread),
            (erlang:get({This, '$class'})):updateSelectedWorkArea(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (fun(Target_N79337) -> (erlang:get({Target_N79337, '$class'})):put(Target_N79337, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addNewCanvas", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

keyPressed(This, KeyEvent) ->
        (fun(Target_N79478) -> (erlang:get({Target_N79478, '$class'})):keyPressed(Target_N79478, KeyEvent) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            'AngleFactory':getInstance(),
            (fun(Target_N79671) -> (erlang:get({Target_N79671, '$class'})):init(Target_N79671) end)('SmallIntegerSingletonFactory':getInstance()),
            (fun(Target_N79699) -> (erlang:get({Target_N79699, '$class'})):show(Target_N79699) end)('MyFrame':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({'CommonStrings':getInstance(), 'EXCEPTION'}), undefined, "main", E)
        end;
main(Argument1) ->
    'JFrame':main(Argument1).

