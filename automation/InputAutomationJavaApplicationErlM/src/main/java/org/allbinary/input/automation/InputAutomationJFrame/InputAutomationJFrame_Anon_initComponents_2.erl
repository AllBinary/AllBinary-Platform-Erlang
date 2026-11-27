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
% package org.allbinary.input.automation.InputAutomationJFrame
% import org.allbinary.thread.ARunnable
% import java.net.URI
% import java.net.URL
% import java.awt.Desktop
% import java.util.List
% import javax.swing.ImageIcon
% import javax.swing.JDialog
% import javax.help.HelpSet
% import javax.help.event.HelpSetEvent
% import javax.help.event.HelpSetListener
% import bundle.input.automation.InputAutomationBundleActivatorListenerInterface
% import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener
% import bundle.input.automation.robot.InputAutomationRobotChangeListener
% import org.allbinary.globals.AppUrlGlobals
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.gui.dialog.BasicTextJDialog
% import org.allbinary.gui.swing.workers.JListSwingWorker
% import org.allbinary.input.automation.configuration.InputAutomationConfiguration
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory
% import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory
% import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration
% import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations
% import org.allbinary.input.automation.osgi.DesktopBundle
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.java.help.JavaHelpUtil
% import org.allbinary.logic.system.loader.WebappClassLoaderInfo
% import org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.RunnableInterface
% import java.awt.Dimension
% import java.awt.EventQueue
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.FocusAdapter
% import java.awt.event.FocusEvent
% import java.awt.event.WindowEvent
% import java.awt.event.WindowFocusListener
% import javax.swing.GroupLayout
% import javax.swing.JCheckBoxMenuItem
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JMenu
% import javax.swing.JMenuBar
% import javax.swing.JMenuItem
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.JTabbedPane
% import javax.swing.WindowConstants
% import javax.swing.event.ListSelectionEvent
% import javax.swing.event.ListSelectionListener
% import org.allbinary.input.automation.InputAutomationJFrame

-module('InputAutomationJFrame_Anon_initComponents_2').
-allbinary_package('org.allbinary.input.automation.InputAutomationJFrame').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['FocusAdapter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('FocusAdapter', Function, Arguments).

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
        'FocusAdapter':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

focusGained(This, Evt) ->
        (fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):formFocusGained(Target_N67200, Evt) end)(erlang:get({This, jouter})).

focusLost(This, Evt) ->
        (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):formFocusLost(Target_N67272, Evt) end)(erlang:get({This, jouter})).

