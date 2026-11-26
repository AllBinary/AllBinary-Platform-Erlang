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
        (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):setSize(Target_N67551, 'Dimension':new(550, 400)) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N67600) -> (erlang:get({Target_N67600, '$class'})):setSize(Target_N67600, 'Dimension':new(550, 400)) end)(erlang:get({This, jTabbedPane})),
        erlang:put({This, fileJDialog}, 'FileJDialog':new()),
        (fun(Target_N67681) -> (erlang:get({Target_N67681, '$class'})):addFinishedListener(Target_N67681, This) end)(erlang:get({This, fileJDialog})),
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
        (erlang:get({This, '$class'})):addWindowListener(This, 'WindowAdapter':new() % Java anonymous class body: implement it as a module
%             ok % windowClosing
),
        (fun(Target_N69378) -> (erlang:get({Target_N69378, '$class'})):setText(Target_N69378, "New") end)(erlang:get({This, jButton2})),
        (fun(Target_N69408) -> (erlang:get({Target_N69408, '$class'})):addActionListener(Target_N69408, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton2})),
        (fun(Target_N69517) -> (erlang:get({Target_N69517, '$class'})):add(Target_N69517, erlang:get({This, jButton2})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N69554) -> (erlang:get({Target_N69554, '$class'})):setText(Target_N69554, "Save") end)(erlang:get({This, saveJButton})),
        (fun(Target_N69584) -> (erlang:get({Target_N69584, '$class'})):addActionListener(Target_N69584, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, saveJButton})),
        (fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):add(Target_N69693, erlang:get({This, saveJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N69730) -> (erlang:get({Target_N69730, '$class'})):setText(Target_N69730, "Export") end)(erlang:get({This, jButton1})),
        (fun(Target_N69760) -> (erlang:get({Target_N69760, '$class'})):addActionListener(Target_N69760, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton1})),
        (fun(Target_N69869) -> (erlang:get({Target_N69869, '$class'})):add(Target_N69869, erlang:get({This, jButton1})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N69906) -> (erlang:get({Target_N69906, '$class'})):setText(Target_N69906, "Open") end)(erlang:get({This, openJButton})),
        (fun(Target_N69936) -> (erlang:get({Target_N69936, '$class'})):addActionListener(Target_N69936, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, openJButton})),
        (fun(Target_N70045) -> (erlang:get({Target_N70045, '$class'})):add(Target_N70045, erlang:get({This, openJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70082) -> (erlang:get({Target_N70082, '$class'})):setText(Target_N70082, "Copy") end)(erlang:get({This, jButton3})),
        (fun(Target_N70112) -> (erlang:get({Target_N70112, '$class'})):add(Target_N70112, erlang:get({This, jButton3})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70149) -> (erlang:get({Target_N70149, '$class'})):setText(Target_N70149, "Insert Before") end)(erlang:get({This, jButton4})),
        (fun(Target_N70179) -> (erlang:get({Target_N70179, '$class'})):add(Target_N70179, erlang:get({This, jButton4})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70216) -> (erlang:get({Target_N70216, '$class'})):setText(Target_N70216, "Insert After") end)(erlang:get({This, jButton41})),
        (fun(Target_N70246) -> (erlang:get({Target_N70246, '$class'})):add(Target_N70246, erlang:get({This, jButton41})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70283) -> (erlang:get({Target_N70283, '$class'})):setText(Target_N70283, "Delete") end)(erlang:get({This, jButton5})),
        (fun(Target_N70313) -> (erlang:get({Target_N70313, '$class'})):add(Target_N70313, erlang:get({This, jButton5})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):setText(Target_N70350, "AnimateEdit") end)(erlang:get({This, animateJButton})),
        (fun(Target_N70380) -> (erlang:get({Target_N70380, '$class'})):add(Target_N70380, erlang:get({This, animateJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70417) -> (erlang:get({Target_N70417, '$class'})):setText(Target_N70417, "Play") end)(erlang:get({This, playJButton})),
        (fun(Target_N70447) -> (erlang:get({Target_N70447, '$class'})):addMouseListener(Target_N70447, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, playJButton})),
        (fun(Target_N70556) -> (erlang:get({Target_N70556, '$class'})):add(Target_N70556, erlang:get({This, playJButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70593) -> (erlang:get({Target_N70593, '$class'})):setText(Target_N70593, "Stop") end)(erlang:get({This, stopJjButton})),
        (fun(Target_N70623) -> (erlang:get({Target_N70623, '$class'})):addMouseListener(Target_N70623, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, stopJjButton})),
        (fun(Target_N70732) -> (erlang:get({Target_N70732, '$class'})):add(Target_N70732, erlang:get({This, stopJjButton})) end)(erlang:get({This, jToolBar1})),
        (fun(Target_N70769) -> (erlang:get({Target_N70769, '$class'})):add(Target_N70769, erlang:get({This, jToolBar1}), erlang:get(allbinary_java:static_key('BorderLayout', 'NORTH'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N70819) -> (erlang:get({Target_N70819, '$class'})):setLayout(Target_N70819, 'GridLayout':new(1, 0)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N70868) -> (erlang:get({Target_N70868, '$class'})):setLayout(Target_N70868, 'GridLayout':new(1, 0)) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N70917) -> (erlang:get({Target_N70917, '$class'})):setMinimumSize(Target_N70917, 'Dimension':new(550, 400)) end)(erlang:get({This, jTabbedPane})),
        (fun(Target_N70966) -> (erlang:get({Target_N70966, '$class'})):addChangeListener(Target_N70966, 'ChangeListener':new() % Java anonymous class body: implement it as a module
%             ok % stateChanged
) end)(erlang:get({This, jTabbedPane})),
        (fun(Target_N71075) -> (erlang:get({Target_N71075, '$class'})):add(Target_N71075, erlang:get({This, jTabbedPane})) end)(erlang:get({This, mainJPanel})),
        (fun(Target_N71112) -> (erlang:get({Target_N71112, '$class'})):add(Target_N71112, erlang:get({This, mainJPanel})) end)(erlang:get({This, jPanel1})),
        (fun(Target_N71149) -> (erlang:get({Target_N71149, '$class'})):add(Target_N71149, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('BorderLayout', 'CENTER'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71199) -> (erlang:get({Target_N71199, '$class'})):setLayout(Target_N71199, 'GridLayout':new(1, 0)) end)(erlang:get({This, statusJPanel})),
        (fun(Target_N71248) -> (erlang:get({Target_N71248, '$class'})):setText(Target_N71248, "Status Bar") end)(erlang:get(allbinary_java:static_key('MyFrame', statusJLabel))),
        (fun(Target_N71283) -> (erlang:get({Target_N71283, '$class'})):add(Target_N71283, erlang:get(allbinary_java:static_key('MyFrame', statusJLabel))) end)(erlang:get({This, statusJPanel})),
        (fun(Target_N71325) -> (erlang:get({Target_N71325, '$class'})):add(Target_N71325, erlang:get({This, statusJPanel}), erlang:get(allbinary_java:static_key('BorderLayout', 'SOUTH'))) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71375) -> (erlang:get({Target_N71375, '$class'})):setText(Target_N71375, "File") end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71405) -> (erlang:get({Target_N71405, '$class'})):addActionListener(Target_N71405, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71514) -> (erlang:get({Target_N71514, '$class'})):setText(Target_N71514, "New") end)(erlang:get({This, newJMenuItem})),
        (fun(Target_N71544) -> (erlang:get({Target_N71544, '$class'})):addActionListener(Target_N71544, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newJMenuItem})),
        (fun(Target_N71653) -> (erlang:get({Target_N71653, '$class'})):add(Target_N71653, erlang:get({This, newJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71690) -> (erlang:get({Target_N71690, '$class'})):setText(Target_N71690, "Open") end)(erlang:get({This, openJMenuItem})),
        (fun(Target_N71720) -> (erlang:get({Target_N71720, '$class'})):addActionListener(Target_N71720, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, openJMenuItem})),
        (fun(Target_N71829) -> (erlang:get({Target_N71829, '$class'})):add(Target_N71829, erlang:get({This, openJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71866) -> (erlang:get({Target_N71866, '$class'})):setText(Target_N71866, "Save") end)(erlang:get({This, saveJMenuItem})),
        (fun(Target_N71896) -> (erlang:get({Target_N71896, '$class'})):addMouseListener(Target_N71896, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, saveJMenuItem})),
        (fun(Target_N72005) -> (erlang:get({Target_N72005, '$class'})):add(Target_N72005, erlang:get({This, saveJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72042) -> (erlang:get({Target_N72042, '$class'})):setText(Target_N72042, "SaveAs") end)(erlang:get({This, saveAsJMenuItem})),
        (fun(Target_N72072) -> (erlang:get({Target_N72072, '$class'})):add(Target_N72072, erlang:get({This, saveAsJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72109) -> (erlang:get({Target_N72109, '$class'})):setText(Target_N72109, "Export") end)(erlang:get({This, exportJMenuItem1})),
        (fun(Target_N72139) -> (erlang:get({Target_N72139, '$class'})):addActionListener(Target_N72139, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, exportJMenuItem1})),
        (fun(Target_N72248) -> (erlang:get({Target_N72248, '$class'})):add(Target_N72248, erlang:get({This, exportJMenuItem1})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72285) -> (erlang:get({Target_N72285, '$class'})):setText(Target_N72285, "Exit") end)(erlang:get({This, exitJMenuItem})),
        (fun(Target_N72315) -> (erlang:get({Target_N72315, '$class'})):addActionListener(Target_N72315, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, exitJMenuItem})),
        (fun(Target_N72424) -> (erlang:get({Target_N72424, '$class'})):add(Target_N72424, erlang:get({This, exitJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72461) -> (erlang:get({Target_N72461, '$class'})):add(Target_N72461, erlang:get({This, fileJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N72498) -> (erlang:get({Target_N72498, '$class'})):setText(Target_N72498, "View") end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72528) -> (erlang:get({Target_N72528, '$class'})):setText(Target_N72528, "Zoom In") end)(erlang:get({This, zoomInJMenuItem})),
        (fun(Target_N72558) -> (erlang:get({Target_N72558, '$class'})):addMouseListener(Target_N72558, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, zoomInJMenuItem})),
        (fun(Target_N72667) -> (erlang:get({Target_N72667, '$class'})):add(Target_N72667, erlang:get({This, zoomInJMenuItem})) end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72704) -> (erlang:get({Target_N72704, '$class'})):setText(Target_N72704, "Zoom Out") end)(erlang:get({This, zoomOutJMenuItem})),
        (fun(Target_N72734) -> (erlang:get({Target_N72734, '$class'})):addMouseListener(Target_N72734, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, zoomOutJMenuItem})),
        (fun(Target_N72843) -> (erlang:get({Target_N72843, '$class'})):add(Target_N72843, erlang:get({This, zoomOutJMenuItem})) end)(erlang:get({This, viewJMenu})),
        (fun(Target_N72880) -> (erlang:get({Target_N72880, '$class'})):add(Target_N72880, erlang:get({This, viewJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N72917) -> (erlang:get({Target_N72917, '$class'})):setText(Target_N72917, "Objects") end)(erlang:get({This, objectJMenu})),
        (fun(Target_N72947) -> (erlang:get({Target_N72947, '$class'})):setText(Target_N72947, "Explode All") end)(erlang:get({This, explodeAllJMenuItem})),
        (fun(Target_N72977) -> (erlang:get({Target_N72977, '$class'})):addMouseListener(Target_N72977, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, explodeAllJMenuItem})),
        (fun(Target_N73086) -> (erlang:get({Target_N73086, '$class'})):add(Target_N73086, erlang:get({This, explodeAllJMenuItem})) end)(erlang:get({This, objectJMenu})),
        (fun(Target_N73123) -> (erlang:get({Target_N73123, '$class'})):add(Target_N73123, erlang:get({This, objectJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N73160) -> (erlang:get({Target_N73160, '$class'})):setText(Target_N73160, "Frame") end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73190) -> (erlang:get({Target_N73190, '$class'})):addActionListener(Target_N73190, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73299) -> (erlang:get({Target_N73299, '$class'})):setText(Target_N73299, "Previous") end)(erlang:get({This, previousFrameJMenuItem})),
        (fun(Target_N73329) -> (erlang:get({Target_N73329, '$class'})):add(Target_N73329, erlang:get({This, previousFrameJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73366) -> (erlang:get({Target_N73366, '$class'})):setText(Target_N73366, erlang:get({'CommonLabels':getInstance(), 'NEXT'})) end)(erlang:get({This, nextFrameJMenuItem})),
        (fun(Target_N73416) -> (erlang:get({Target_N73416, '$class'})):add(Target_N73416, erlang:get({This, nextFrameJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73453) -> (erlang:get({Target_N73453, '$class'})):setText(Target_N73453, "Remove") end)(erlang:get({This, removeJMenuItem})),
        (fun(Target_N73483) -> (erlang:get({Target_N73483, '$class'})):add(Target_N73483, erlang:get({This, removeJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73520) -> (erlang:get({Target_N73520, '$class'})):setText(Target_N73520, "Copy") end)(erlang:get({This, copyJMenuItem1})),
        (fun(Target_N73550) -> (erlang:get({Target_N73550, '$class'})):add(Target_N73550, erlang:get({This, copyJMenuItem1})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73587) -> (erlang:get({Target_N73587, '$class'})):setText(Target_N73587, "Ins After") end)(erlang:get({This, insertAfterJMenuItem})),
        (fun(Target_N73617) -> (erlang:get({Target_N73617, '$class'})):add(Target_N73617, erlang:get({This, insertAfterJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73654) -> (erlang:get({Target_N73654, '$class'})):setText(Target_N73654, "Ins Before") end)(erlang:get({This, insertBeforeJMenuItem})),
        (fun(Target_N73684) -> (erlang:get({Target_N73684, '$class'})):add(Target_N73684, erlang:get({This, insertBeforeJMenuItem})) end)(erlang:get({This, frameJMenu})),
        (fun(Target_N73721) -> (erlang:get({Target_N73721, '$class'})):add(Target_N73721, erlang:get({This, frameJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N73758) -> (erlang:get({Target_N73758, '$class'})):setText(Target_N73758, "Generate") end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73788) -> (erlang:get({Target_N73788, '$class'})):setText(Target_N73788, "Center") end)(erlang:get({This, centerJMenuItem})),
        (fun(Target_N73818) -> (erlang:get({Target_N73818, '$class'})):addActionListener(Target_N73818, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, centerJMenuItem})),
        (fun(Target_N73927) -> (erlang:get({Target_N73927, '$class'})):add(Target_N73927, erlang:get({This, centerJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N73964) -> (erlang:get({Target_N73964, '$class'})):setText(Target_N73964, "Damage") end)(erlang:get({This, autoDamageJMenuItem})),
        (fun(Target_N73994) -> (erlang:get({Target_N73994, '$class'})):add(Target_N73994, erlang:get({This, autoDamageJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74031) -> (erlang:get({Target_N74031, '$class'})):setText(Target_N74031, "Explode") end)(erlang:get({This, autoExplodeJMenuItem})),
        (fun(Target_N74061) -> (erlang:get({Target_N74061, '$class'})):addMouseListener(Target_N74061, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, autoExplodeJMenuItem})),
        (fun(Target_N74170) -> (erlang:get({Target_N74170, '$class'})):add(Target_N74170, erlang:get({This, autoExplodeJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74207) -> (erlang:get({Target_N74207, '$class'})):setText(Target_N74207, "Grow") end)(erlang:get({This, autoGrowJMenuItem})),
        (fun(Target_N74237) -> (erlang:get({Target_N74237, '$class'})):add(Target_N74237, erlang:get({This, autoGrowJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74274) -> (erlang:get({Target_N74274, '$class'})):setText(Target_N74274, "Mirror") end)(erlang:get({This, jMenuItem1})),
        (fun(Target_N74304) -> (erlang:get({Target_N74304, '$class'})):addActionListener(Target_N74304, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jMenuItem1})),
        (fun(Target_N74413) -> (erlang:get({Target_N74413, '$class'})):add(Target_N74413, erlang:get({This, jMenuItem1})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74450) -> (erlang:get({Target_N74450, '$class'})):setText(Target_N74450, "Rotate") end)(erlang:get({This, autoRotateGenerationJMenuItem})),
        (fun(Target_N74480) -> (erlang:get({Target_N74480, '$class'})):addMouseListener(Target_N74480, 'MouseAdapter':new() % Java anonymous class body: implement it as a module
%             ok % mousePressed
) end)(erlang:get({This, autoRotateGenerationJMenuItem})),
        (fun(Target_N74589) -> (erlang:get({Target_N74589, '$class'})):add(Target_N74589, erlang:get({This, autoRotateGenerationJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74626) -> (erlang:get({Target_N74626, '$class'})):setText(Target_N74626, "Shield") end)(erlang:get({This, autoSheildMenuItem})),
        (fun(Target_N74656) -> (erlang:get({Target_N74656, '$class'})):add(Target_N74656, erlang:get({This, autoSheildMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74693) -> (erlang:get({Target_N74693, '$class'})):setText(Target_N74693, "Shrink") end)(erlang:get({This, autoShrinkJMenuItem})),
        (fun(Target_N74723) -> (erlang:get({Target_N74723, '$class'})):add(Target_N74723, erlang:get({This, autoShrinkJMenuItem})) end)(erlang:get({This, generateJMenu})),
        (fun(Target_N74760) -> (erlang:get({Target_N74760, '$class'})):add(Target_N74760, erlang:get({This, generateJMenu})) end)(erlang:get({This, menuJMenuBar})),
        (fun(Target_N74797) -> (erlang:get({Target_N74797, '$class'})):setText(Target_N74797, "Help") end)(erlang:get({This, jMenu1})),
        (fun(Target_N74827) -> (erlang:get({Target_N74827, '$class'})):add(Target_N74827, erlang:get({This, jMenu1})) end)(erlang:get({This, menuJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, menuJMenuBar})),
        (erlang:get({This, '$class'})):pack(This).

explodeAllJMenuItemMousePressed(This, Evt) ->
        try
            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'EXPLODE')), undefined)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75039) -> (erlang:get({Target_N75039, '$class'})):put(Target_N75039, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "explodeAllJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

autoExplodeJMenuItemMousePressed(This, Evt) ->
        try
            'MyCanvasEventService':fire('MyCanvasEvent':new('MyCanvasEventSource':new(erlang:get(allbinary_java:static_key('MyCanvasEventService', 'AUTOEXPLODE')), undefined)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75292) -> (erlang:get({Target_N75292, '$class'})):put(Target_N75292, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "autoExplodeJMenuItemMousePressed", E) end)(erlang:get({This, logUtil}))
        end.

stopJjButtonMousePressed(This, Evt) ->
        (fun(Target_N75437) -> (erlang:get({Target_N75437, '$class'})):stop(Target_N75437) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

playJButtonMousePressed(This, Evt) ->
        (fun(Target_N75527) -> (erlang:get({Target_N75527, '$class'})):play(Target_N75527) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

autoRotateGenerationJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N75617) -> (erlang:get({Target_N75617, '$class'})):setVisible(Target_N75617, true) end)(erlang:get({This, rotateJDialog})).

zoomOutJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N75714) -> (erlang:get({Target_N75714, '$class'})):changeZoom(Target_N75714, (-1)) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

zoomInJMenuItemMousePressed(This, Evt) ->
        (fun(Target_N75816) -> (erlang:get({Target_N75816, '$class'})):changeZoom(Target_N75816, 1) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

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
            (fun(Target_N76859) -> (erlang:get({Target_N76859, '$class'})):put(Target_N76859, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "centerJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

saveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):save(This).

jButton1ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):export(This).

jMenuItem1ActionPerformed(This, Evt) ->
        try
            (fun(Target_N77134) -> (erlang:get({Target_N77134, '$class'})):autoMirror(Target_N77134) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77173) -> (erlang:get({Target_N77173, '$class'})):put(Target_N77173, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "centerJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

onFiles(This, Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
            (fun(Target_N77312) -> (erlang:get({Target_N77312, '$class'})):putF(Target_N77312, allbinary_java:string_concat(["Reading: ", Files]), This, "onFiles") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                Document = (fun(Target_N77378) -> (erlang:get({Target_N77378, '$class'})):createDocument(Target_N77378, array:get(Index, Files)) end)('DomHelper':getInstance()),
                WorkAreaJPanel = 'WorkAreaJPanel':new('WorkAreaDom':new(Document), (erlang:get({This, '$class'})):getSize(This)),
                (erlang:get({WorkAreaJPanel, '$class'})):setLayout(WorkAreaJPanel, 'GridLayout':new(1, 1)),
                (erlang:get({This, '$class'})):add(This, WorkAreaJPanel)
            end, lists:seq(0, array:size(Files) - 1)),
            (fun(Target_N77678) -> (erlang:get({Target_N77678, '$class'})):setVisible(Target_N77678, false) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77720) -> (erlang:get({Target_N77720, '$class'})):put(Target_N77720, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onFiles", E) end)(erlang:get({This, logUtil}))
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
                (fun(Target_N78074) -> (erlang:get({Target_N78074, '$class'})):put(Target_N78074, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "newJMenuItemActionPerformed", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

openGraphics(This) ->
        try
            (fun(Target_N78192) -> (erlang:get({Target_N78192, '$class'})):putF(Target_N78192, "Starting", This, "openImageJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N78229) -> (erlang:get({Target_N78229, '$class'})):setVisible(Target_N78229, true) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N78314) -> (erlang:get({Target_N78314, '$class'})):put(Target_N78314, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "open", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

export(This) ->
        try
            WorkAreaJPanel = (fun(Target_N78443) -> (erlang:get({Target_N78443, '$class'})):getSelectedComponent(Target_N78443) end)(erlang:get({This, jTabbedPane})),
            File = 'JavaFile':new(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key(?MODULE, 'SAVE_PATH')), "/"]), (erlang:get({WorkAreaJPanel, '$class'})):getName(WorkAreaJPanel)]), erlang:get({This, 'JAVAEXTENSION'})])),
            Document = (erlang:get({WorkAreaJPanel, '$class'})):toDocument(WorkAreaJPanel),
            (fun(Target_N78632) -> (erlang:get({Target_N78632, '$class'})):putF(Target_N78632, allbinary_java:string_concat(["Export: ", (fun(Target_N78660) -> (erlang:get({Target_N78660, '$class'})):toString(Target_N78660, Document) end)('DomHelper':getInstance())]), This, "exportJMenuItem1ActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N78709) -> (erlang:get({Target_N78709, '$class'})):export(Target_N78709, File, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('MyFrame', 'TEMPLATE_EXPORT_PATH')), "/"]), erlang:get({This, 'JAVA_TEMPLATE'})]), Document) end)(erlang:get({This, xslHelper}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N78847) -> (erlang:get({Target_N78847, '$class'})):put(Target_N78847, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "export", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

save(This) ->
        try
            WorkAreaJPanel = (fun(Target_N78976) -> (erlang:get({Target_N78976, '$class'})):getSelectedComponent(Target_N78976) end)(erlang:get({This, jTabbedPane})),
            (fun(Target_N79023) -> (erlang:get({Target_N79023, '$class'})):save(Target_N79023, 'JavaFile':new(allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key(?MODULE, 'SAVE_PATH')), "/"]), (erlang:get({WorkAreaJPanel, '$class'})):getName(WorkAreaJPanel)]), erlang:get({This, 'SAVEEXTENSION'})])), (erlang:get({WorkAreaJPanel, '$class'})):toDocument(WorkAreaJPanel)) end)('DomHelper':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'MENUEVENT'))) of
                true ->
                (fun(Target_N79197) -> (erlang:get({Target_N79197, '$class'})):put(Target_N79197, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'}), E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

% throws Exception
onHashMap(This, HashMap) ->
        AngleIncrementInteger = (erlang:get({HashMap, '$class'})):get(HashMap, allbinary_java:to_string(0)),
        TotalRotationInteger = (erlang:get({HashMap, '$class'})):get(HashMap, allbinary_java:to_string(1)),
        (fun(Target_N79484) -> (erlang:get({Target_N79484, '$class'})):autoRotate(Target_N79484, (erlang:get({AngleIncrementInteger, '$class'})):intValue(AngleIncrementInteger), (erlang:get({TotalRotationInteger, '$class'})):intValue(TotalRotationInteger)) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

getSelectedWorkArea(This) ->
        (fun(Target_N79601) -> (erlang:get({Target_N79601, '$class'})):getSelectedComponent(Target_N79601) end)(erlang:get({This, jTabbedPane})).

updateSelectedWorkArea(This) ->
        NumberOfTabs = (fun(Target_N79671) -> (erlang:get({Target_N79671, '$class'})):getTabCount(Target_N79671) end)(erlang:get({This, jTabbedPane})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N79652', workAreaJPanel}, (fun(Target_N79724) -> (erlang:get({Target_N79724, '$class'})):getComponentAt(Target_N79724, Index) end)(erlang:get({This, jTabbedPane}))),
            (fun(Target_N79782) -> (erlang:get({Target_N79782, '$class'})):deselect(Target_N79782) end)(erlang:get({local, ?MODULE, 'N79652', workAreaJPanel}))
        end, lists:seq(0, NumberOfTabs - 1)),
        erlang:put({local, ?MODULE, 'N79652', workAreaJPanel}, (fun(Target_N79879) -> (erlang:get({Target_N79879, '$class'})):getSelectedComponent(Target_N79879) end)(erlang:get({This, jTabbedPane}))),
        case (erlang:get({local, ?MODULE, 'N79652', workAreaJPanel}) =/= undefined) of
            true ->
            (fun(Target_N79950) -> (erlang:get({Target_N79950, '$class'})):select(Target_N79950) end)(erlang:get({local, ?MODULE, 'N79652', workAreaJPanel}));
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
            (fun(Target_N80085) -> (erlang:get({Target_N80085, '$class'})):addTab(Target_N80085, (erlang:get({NewCanvasInterface, '$class'})):getName(NewCanvasInterface), NewCanvasInterface) end)(erlang:get({This, jTabbedPane})),
            (fun(Target_N80147) -> (erlang:get({Target_N80147, '$class'})):setSelectedComponent(Target_N80147, NewCanvasInterface) end)(erlang:get({This, jTabbedPane})),
            AnimationThread = 'Thread':new(NewCanvasInterface),
            (erlang:get({AnimationThread, '$class'})):start(AnimationThread),
            (erlang:get({This, '$class'})):updateSelectedWorkArea(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case 'LOGGING':contains(erlang:get(allbinary_java:static_key('LOGGING', 'GRAPHICSCREATION'))) of
                true ->
                (fun(Target_N80349) -> (erlang:get({Target_N80349, '$class'})):put(Target_N80349, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "addNewCanvas", E) end)(erlang:get({This, guiLog}));
                false -> ok
            end
        end.

keyPressed(This, KeyEvent) ->
        (fun(Target_N80490) -> (erlang:get({Target_N80490, '$class'})):keyPressed(Target_N80490, KeyEvent) end)((erlang:get({This, '$class'})):getSelectedWorkArea(This)).

keyReleased(This, KeyEvent) ->
        ok.

keyTyped(This, KeyEvent) ->
        ok.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            'AngleFactory':getInstance(),
            (fun(Target_N80683) -> (erlang:get({Target_N80683, '$class'})):init(Target_N80683) end)('SmallIntegerSingletonFactory':getInstance()),
            (fun(Target_N80711) -> (erlang:get({Target_N80711, '$class'})):show(Target_N80711) end)('MyFrame':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({'CommonStrings':getInstance(), 'EXCEPTION'}), undefined, "main", E)
        end;
main(Argument1) ->
    'JFrame':main(Argument1).

