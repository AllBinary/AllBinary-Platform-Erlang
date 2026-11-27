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
% package org.allbinary.input.automation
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
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_1
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_2
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_3
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_4
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_5
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_6
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_7
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_8
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_9
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_10
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_11
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_initComponents_12
% import org.allbinary.input.automation.InputAutomationJFrame.InputAutomationJFrame_Anon_create_1

-module('InputAutomationJFrame').
-allbinary_package('org.allbinary.input.automation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements InputAutomationConfigurationModuleChangeListener
% implements InputAutomationRobotChangeListener
% implements HelpSetListener
-allbinary_super(['JFrame']).
-allbinary_implements(['InputAutomationConfigurationModuleChangeListener', 'InputAutomationRobotChangeListener', 'HelpSetListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JFrame', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'INPUTAUTOMATION_JFRAME'}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, inputAutomationModuleConfigurations}, 'InputAutomationModuleConfigurations':new()),
    allbinary_java:init_field(This, inputAutomationModuleFactory, undefined),
    allbinary_java:init_field(This, inputAutomationModuleInterface, undefined),
    allbinary_java:init_field(This, runnableInterface, undefined),
    allbinary_java:init_field(This, thread, undefined),
    allbinary_java:init_field(This, helpSet, undefined),
    erlang:put({This, uri}, 'URI':new("http://geocities.com/allbinary/")),
    allbinary_java:init_field(This, aboutJMenuItem, undefined),
    allbinary_java:init_field(This, automationModuleConfigurationJPanel, undefined),
    allbinary_java:init_field(This, gameRobotJTabbedPane, undefined),
    allbinary_java:init_field(This, helpJMenuItem, undefined),
    allbinary_java:init_field(This, inputAutomationModuleJList, undefined),
    allbinary_java:init_field(This, inputAutomationModuleJPanel, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
    allbinary_java:init_field(This, mainJMenuBar, undefined),
    allbinary_java:init_field(This, modulesJMenuItem, undefined),
    allbinary_java:init_field(This, noModuleSelectedJDialog, undefined),
    allbinary_java:init_field(This, noModuleSelectedJLabel, undefined),
    allbinary_java:init_field(This, optionsJMenu, undefined),
    allbinary_java:init_field(This, processingJMenu, undefined),
    allbinary_java:init_field(This, startJMenuItem, undefined),
    allbinary_java:init_field(This, stopJMenuItem, undefined),
    allbinary_java:init_field(This, stopOnFocusJCheckBoxMenuItem, undefined),
    allbinary_java:init_field(This, subscriptionJMenuItem, undefined),
    allbinary_java:init_field(This, toolsJMenu, undefined),
    allbinary_java:init_field(This, updatesJMenuItem, undefined),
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
        erlang:put({local, ?MODULE, 'N67757', url}, (fun(Target_N67791) -> (erlang:get({Target_N67791, '$class'})):getResource(Target_N67791, "/help/Help.hs") end)(erlang:get({This, '$class'}))),
        (fun(Target_N67840) -> (erlang:get({Target_N67840, '$class'})):putF(Target_N67840, allbinary_java:string_concat(["URL: ", erlang:get({local, ?MODULE, 'N67757', url})]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, helpSet}, (fun(Target_N67920) -> (erlang:get({Target_N67920, '$class'})):getHelpSet(Target_N67920, erlang:get({local, ?MODULE, 'N67757', url})) end)('JavaHelpUtil':getInstance())),
        erlang:put({local, ?MODULE, 'N67757', url}, (fun(Target_N67972) -> (erlang:get({Target_N67972, '$class'})):getResource(Target_N67972, "/resources/allbinaryicon8bit.jpg") end)(erlang:get({This, '$class'}))),
        ImageIcon = 'ImageIcon':new(erlang:get({local, ?MODULE, 'N67757', url})),
        (erlang:get({This, '$class'})):setIconImage(This, (erlang:get({ImageIcon, '$class'})):getImage(ImageIcon)),
        (erlang:get({This, '$class'})):init(This).

helpSetAdded(This, HelpSetEvent) ->
        (fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):add(Target_N68142, (erlang:get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)) end)(erlang:get({This, helpSet})).

helpSetRemoved(This, HelpSetEvent) ->
        (fun(Target_N68236) -> (erlang:get({Target_N68236, '$class'})):remove(Target_N68236, (erlang:get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)) end)(erlang:get({This, helpSet})).

% throws Exception
init(This) ->
        InputAutomationConfigurationFactory = 'InputAutomationConfigurationFactory':getInstance(),
        (erlang:get({InputAutomationConfigurationFactory, '$class'})):init(InputAutomationConfigurationFactory, 'InputAutomationClientInformationFactory':getInstance()),
        InputAutomationModuleConfigurationList = (fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):getInputAutomationModuleConfigurationList(Target_N68434) end)(erlang:get({InputAutomationConfigurationFactory, inputAutomationConfiguration})),
        case (InputAutomationModuleConfigurationList =:= undefined) of
            true ->
            ok;
            false ->
            erlang:put({This, inputAutomationModuleConfigurations}, 'InputAutomationModuleConfigurations':new(InputAutomationModuleConfigurationList))
        end,
        erlang:put({This, inputAutomationModuleFactory}, 'InputAutomationModuleFactoryFactory':new(erlang:get({This, inputAutomationModuleConfigurations}), This)),
        (fun(Target_N68607) -> (erlang:get({Target_N68607, '$class'})):execute(Target_N68607) end)(('JListSwingWorker':new(erlang:get({This, inputAutomationModuleJList}), (fun(Target_N68641) -> (erlang:get({Target_N68641, '$class'})):getListModel(Target_N68641) end)(erlang:get({This, inputAutomationModuleFactory}))))),
        (fun(Target_N68668) -> (erlang:get({Target_N68668, '$class'})):setEnabledAt(Target_N68668, 1, false) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N68702) -> (erlang:get({Target_N68702, '$class'})):setSelectedIndex(Target_N68702, 0) end)(erlang:get({This, gameRobotJTabbedPane})).

initComponents(This) ->
        erlang:put({This, noModuleSelectedJDialog}, 'JDialog':new()),
        erlang:put({This, noModuleSelectedJLabel}, 'JLabel':new()),
        erlang:put({This, gameRobotJTabbedPane}, 'JTabbedPane':new()),
        erlang:put({This, inputAutomationModuleJPanel}, 'JPanel':new()),
        erlang:put({This, jScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, inputAutomationModuleJList}, 'JList':new()),
        erlang:put({This, automationModuleConfigurationJPanel}, 'JPanel':new()),
        erlang:put({This, mainJMenuBar}, 'JMenuBar':new()),
        erlang:put({This, processingJMenu}, 'JMenu':new()),
        erlang:put({This, startJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, stopJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, optionsJMenu}, 'JMenu':new()),
        erlang:put({This, stopOnFocusJCheckBoxMenuItem}, 'JCheckBoxMenuItem':new()),
        erlang:put({This, toolsJMenu}, 'JMenu':new()),
        erlang:put({This, helpJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, updatesJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, subscriptionJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, modulesJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, aboutJMenuItem}, 'JMenuItem':new()),
        (fun(Target_N69376) -> (erlang:get({Target_N69376, '$class'})):setMinimumSize(Target_N69376, 'Dimension':new(200, 100)) end)(erlang:get({This, noModuleSelectedJDialog})),
        (fun(Target_N69425) -> (erlang:get({Target_N69425, '$class'})):setText(Target_N69425, "Please Select A Module") end)(erlang:get({This, noModuleSelectedJLabel})),
        NoModuleSelectedJDialogLayout = 'GroupLayout':new((fun(Target_N69476) -> (erlang:get({Target_N69476, '$class'})):getContentPane(Target_N69476) end)(erlang:get({This, noModuleSelectedJDialog}))),
        (fun(Target_N69516) -> (erlang:get({Target_N69516, '$class'})):setLayout(Target_N69516, NoModuleSelectedJDialogLayout) end)((fun(Target_N69523) -> (erlang:get({Target_N69523, '$class'})):getContentPane(Target_N69523) end)(erlang:get({This, noModuleSelectedJDialog}))),
        (erlang:get({NoModuleSelectedJDialogLayout, '$class'})):setHorizontalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69575) -> (erlang:get({Target_N69575, '$class'})):addGroup(Target_N69575, (fun(Target_N69627) -> (erlang:get({Target_N69627, '$class'})):addContainerGap(Target_N69627, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69634) -> (erlang:get({Target_N69634, '$class'})):addComponent(Target_N69634, erlang:get({This, noModuleSelectedJLabel})) end)((fun(Target_N69641) -> (erlang:get({Target_N69641, '$class'})):addContainerGap(Target_N69641) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createSequentialGroup(NoModuleSelectedJDialogLayout))))) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NoModuleSelectedJDialogLayout, '$class'})):setVerticalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69738) -> (erlang:get({Target_N69738, '$class'})):addComponent(Target_N69738, erlang:get({This, noModuleSelectedJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 48, 'Short':'MAX_VALUE'()) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(325, 215)),
        (erlang:get({This, '$class'})):setResizable(This, false),
        (erlang:get({This, '$class'})):addWindowFocusListener(This, 'InputAutomationJFrame_Anon_initComponents_1':new(This)),
        (erlang:get({This, '$class'})):addFocusListener(This, 'InputAutomationJFrame_Anon_initComponents_2':new(This)),
        (fun(Target_N70017) -> (erlang:get({Target_N70017, '$class'})):setMinimumSize(Target_N70017, 'Dimension':new(320, 200)) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N70066) -> (erlang:get({Target_N70066, '$class'})):setMinimumSize(Target_N70066, 'Dimension':new(200, 0)) end)(erlang:get({This, inputAutomationModuleJList})),
        (fun(Target_N70115) -> (erlang:get({Target_N70115, '$class'})):addListSelectionListener(Target_N70115, 'InputAutomationJFrame_Anon_initComponents_3':new(This)) end)(erlang:get({This, inputAutomationModuleJList})),
        (fun(Target_N70156) -> (erlang:get({Target_N70156, '$class'})):setViewportView(Target_N70156, erlang:get({This, inputAutomationModuleJList})) end)(erlang:get({This, jScrollPane1})),
        InputAutomationModuleJPanelLayout = 'GroupLayout':new(erlang:get({This, inputAutomationModuleJPanel})),
        (fun(Target_N70246) -> (erlang:get({Target_N70246, '$class'})):setLayout(Target_N70246, InputAutomationModuleJPanelLayout) end)(erlang:get({This, inputAutomationModuleJPanel})),
        (erlang:get({InputAutomationModuleJPanelLayout, '$class'})):setHorizontalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70297) -> (erlang:get({Target_N70297, '$class'})):addGroup(Target_N70297, (fun(Target_N70349) -> (erlang:get({Target_N70349, '$class'})):addContainerGap(Target_N70349, 367, 'Short':'MAX_VALUE'()) end)((fun(Target_N70356) -> (erlang:get({Target_N70356, '$class'})):addComponent(Target_N70356, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 199, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({InputAutomationModuleJPanelLayout, '$class'})):setVerticalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70476) -> (erlang:get({Target_N70476, '$class'})):addGroup(Target_N70476, (fun(Target_N70528) -> (erlang:get({Target_N70528, '$class'})):addContainerGap(Target_N70528, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70535) -> (erlang:get({Target_N70535, '$class'})):addComponent(Target_N70535, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 330, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N70650) -> (erlang:get({Target_N70650, '$class'})):addTab(Target_N70650, "Modules", erlang:get({This, inputAutomationModuleJPanel})) end)(erlang:get({This, gameRobotJTabbedPane})),
        AutomationModuleConfigurationJPanelLayout = 'GroupLayout':new(erlang:get({This, automationModuleConfigurationJPanel})),
        (fun(Target_N70741) -> (erlang:get({Target_N70741, '$class'})):setLayout(Target_N70741, AutomationModuleConfigurationJPanelLayout) end)(erlang:get({This, automationModuleConfigurationJPanel})),
        (erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):setHorizontalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70792) -> (erlang:get({Target_N70792, '$class'})):addGap(Target_N70792, 0, 566, 'Short':'MAX_VALUE'()) end)((erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):setVerticalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70893) -> (erlang:get({Target_N70893, '$class'})):addGap(Target_N70893, 0, 334, 'Short':'MAX_VALUE'()) end)((erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N70977) -> (erlang:get({Target_N70977, '$class'})):addTab(Target_N70977, "Configuration", erlang:get({This, automationModuleConfigurationJPanel})) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N71015) -> (erlang:get({Target_N71015, '$class'})):setText(Target_N71015, "Processing") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71045) -> (erlang:get({Target_N71045, '$class'})):setToolTipText(Target_N71045, "Set module processing state") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71075) -> (erlang:get({Target_N71075, '$class'})):setText(Target_N71075, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, startJMenuItem})),
        (fun(Target_N71120) -> (erlang:get({Target_N71120, '$class'})):addActionListener(Target_N71120, 'InputAutomationJFrame_Anon_initComponents_4':new(This)) end)(erlang:get({This, startJMenuItem})),
        (fun(Target_N71161) -> (erlang:get({Target_N71161, '$class'})):add(Target_N71161, erlang:get({This, startJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71198) -> (erlang:get({Target_N71198, '$class'})):setText(Target_N71198, "Stop") end)(erlang:get({This, stopJMenuItem})),
        (fun(Target_N71228) -> (erlang:get({Target_N71228, '$class'})):addActionListener(Target_N71228, 'InputAutomationJFrame_Anon_initComponents_5':new(This)) end)(erlang:get({This, stopJMenuItem})),
        (fun(Target_N71269) -> (erlang:get({Target_N71269, '$class'})):add(Target_N71269, erlang:get({This, stopJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71306) -> (erlang:get({Target_N71306, '$class'})):add(Target_N71306, erlang:get({This, processingJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N71343) -> (erlang:get({Target_N71343, '$class'})):setText(Target_N71343, "Options") end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71373) -> (erlang:get({Target_N71373, '$class'})):addActionListener(Target_N71373, 'InputAutomationJFrame_Anon_initComponents_6':new(This)) end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71414) -> (erlang:get({Target_N71414, '$class'})):setSelected(Target_N71414, true) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71444) -> (erlang:get({Target_N71444, '$class'})):setEnabled(Target_N71444, false) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71474) -> (erlang:get({Target_N71474, '$class'})):setLabel(Target_N71474, "Stop Module On Focus") end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71504) -> (erlang:get({Target_N71504, '$class'})):addActionListener(Target_N71504, 'InputAutomationJFrame_Anon_initComponents_7':new(This)) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71545) -> (erlang:get({Target_N71545, '$class'})):add(Target_N71545, erlang:get({This, stopOnFocusJCheckBoxMenuItem})) end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71582) -> (erlang:get({Target_N71582, '$class'})):add(Target_N71582, erlang:get({This, optionsJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N71619) -> (erlang:get({Target_N71619, '$class'})):setText(Target_N71619, "Help") end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N71649) -> (erlang:get({Target_N71649, '$class'})):setText(Target_N71649, "Help") end)(erlang:get({This, helpJMenuItem})),
        (fun(Target_N71679) -> (erlang:get({Target_N71679, '$class'})):addActionListener(Target_N71679, 'InputAutomationJFrame_Anon_initComponents_8':new(This)) end)(erlang:get({This, helpJMenuItem})),
        (fun(Target_N71720) -> (erlang:get({Target_N71720, '$class'})):add(Target_N71720, erlang:get({This, helpJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N71757) -> (erlang:get({Target_N71757, '$class'})):setText(Target_N71757, "Updates") end)(erlang:get({This, updatesJMenuItem})),
        (fun(Target_N71787) -> (erlang:get({Target_N71787, '$class'})):addActionListener(Target_N71787, 'InputAutomationJFrame_Anon_initComponents_9':new(This)) end)(erlang:get({This, updatesJMenuItem})),
        (fun(Target_N71828) -> (erlang:get({Target_N71828, '$class'})):add(Target_N71828, erlang:get({This, updatesJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N71865) -> (erlang:get({Target_N71865, '$class'})):setText(Target_N71865, "Subscription") end)(erlang:get({This, subscriptionJMenuItem})),
        (fun(Target_N71895) -> (erlang:get({Target_N71895, '$class'})):addActionListener(Target_N71895, 'InputAutomationJFrame_Anon_initComponents_10':new(This)) end)(erlang:get({This, subscriptionJMenuItem})),
        (fun(Target_N71936) -> (erlang:get({Target_N71936, '$class'})):add(Target_N71936, erlang:get({This, subscriptionJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N71973) -> (erlang:get({Target_N71973, '$class'})):setText(Target_N71973, "Module Manager") end)(erlang:get({This, modulesJMenuItem})),
        (fun(Target_N72003) -> (erlang:get({Target_N72003, '$class'})):addActionListener(Target_N72003, 'InputAutomationJFrame_Anon_initComponents_11':new(This)) end)(erlang:get({This, modulesJMenuItem})),
        (fun(Target_N72044) -> (erlang:get({Target_N72044, '$class'})):add(Target_N72044, erlang:get({This, modulesJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72081) -> (erlang:get({Target_N72081, '$class'})):setText(Target_N72081, "About") end)(erlang:get({This, aboutJMenuItem})),
        (fun(Target_N72111) -> (erlang:get({Target_N72111, '$class'})):addActionListener(Target_N72111, 'InputAutomationJFrame_Anon_initComponents_12':new(This)) end)(erlang:get({This, aboutJMenuItem})),
        (fun(Target_N72152) -> (erlang:get({Target_N72152, '$class'})):add(Target_N72152, erlang:get({This, aboutJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72189) -> (erlang:get({Target_N72189, '$class'})):add(Target_N72189, erlang:get({This, toolsJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, mainJMenuBar})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N72302) -> (erlang:get({Target_N72302, '$class'})):setLayout(Target_N72302, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N72350) -> (erlang:get({Target_N72350, '$class'})):addComponent(Target_N72350, erlang:get({This, gameRobotJTabbedPane}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 571, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N72495) -> (erlang:get({Target_N72495, '$class'})):addComponent(Target_N72495, erlang:get({This, gameRobotJTabbedPane}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 359, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

subscriptionJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N72672) -> (erlang:get({Target_N72672, '$class'})):browse(Target_N72672, erlang:get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72730) -> (erlang:get({Target_N72730, '$class'})):put(Target_N72730, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "subscriptionJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

updatesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N72883) -> (erlang:get({Target_N72883, '$class'})):browse(Target_N72883, erlang:get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72941) -> (erlang:get({Target_N72941, '$class'})):put(Target_N72941, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updatesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

aboutJMenuItemActionPerformed(This, Evt) ->
        TextJDialog = 'BasicTextJDialog':new("Copyright (c) 2002-2007 AllBinary"),
        (erlang:get({TextJDialog, '$class'})):setVisible(TextJDialog, true),
        (erlang:get({TextJDialog, '$class'})):setLocationRelativeTo(TextJDialog, This).

modulesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73260) -> (erlang:get({Target_N73260, '$class'})):start(Target_N73260) end)('DesktopBundle':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73300) -> (erlang:get({Target_N73300, '$class'})):put(Target_N73300, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "modulesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

helpJMenuItemActionPerformed(This, Evt) ->
        (fun(Target_N73445) -> (erlang:get({Target_N73445, '$class'})):show(Target_N73445, erlang:get({This, helpSet})) end)('JavaHelpUtil':getInstance()).

stopOnFocusJCheckBoxMenuItemActionPerformed(This, Evt) ->
        ok.

optionsJMenuActionPerformed(This, Evt) ->
        ok.

formWindowLostFocus(This, Evt) ->
        (fun(Target_N73672) -> (erlang:get({Target_N73672, '$class'})):putF(Target_N73672, "Nothing", This, "focusLost") end)(erlang:get({This, logUtil})).

formWindowGainedFocus(This, Evt) ->
        case (fun(Target_N73776) -> (erlang:get({Target_N73776, '$class'})):isSelected(Target_N73776) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})) of
            true ->
            (fun(Target_N73803) -> (erlang:get({Target_N73803, '$class'})):putF(Target_N73803, "Stopping", This, "focusGained") end)(erlang:get({This, logUtil})),
            case (erlang:get({This, runnableInterface}) =/= undefined) of
                true ->
                (fun(Target_N73867) -> (erlang:get({Target_N73867, '$class'})):setRunning(Target_N73867, false) end)(erlang:get({This, runnableInterface}));
                false -> ok
            end;
            false -> ok
        end.

formFocusLost(This, Evt) ->
        ok.

formFocusGained(This, Evt) ->
        ok.

inputAutomationModuleJListValueChanged(This, Evt) ->
        try
            GameAutomationRobotModuleNameString = (fun(Target_N74107) -> (erlang:get({Target_N74107, '$class'})):getSelectedValue(Target_N74107) end)(erlang:get({This, inputAutomationModuleJList})),
            case (GameAutomationRobotModuleNameString =/= undefined) of
                true ->
                erlang:put({This, inputAutomationModuleInterface}, (fun(Target_N74271) -> (erlang:get({Target_N74271, '$class'})):getInstance(Target_N74271, GameAutomationRobotModuleNameString) end)(erlang:get({This, inputAutomationModuleFactory}))),
                (fun(Target_N74306) -> (erlang:get({Target_N74306, '$class'})):removeAll(Target_N74306) end)((erlang:get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                Layout = (fun(Target_N74340) -> (erlang:get({Target_N74340, '$class'})):getLayout(Target_N74340) end)((erlang:get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74404) -> (erlang:get({Target_N74404, '$class'})):addComponent(Target_N74404, (fun(Target_N74491) -> (erlang:get({Target_N74491, '$class'})):getConfigurationJPanel(Target_N74491) end)(erlang:get({This, inputAutomationModuleInterface})), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74411) -> (erlang:get({Target_N74411, '$class'})):addGap(Target_N74411, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74583) -> (erlang:get({Target_N74583, '$class'})):addComponent(Target_N74583, (fun(Target_N74670) -> (erlang:get({Target_N74670, '$class'})):getConfigurationJPanel(Target_N74670) end)(erlang:get({This, inputAutomationModuleInterface})), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74590) -> (erlang:get({Target_N74590, '$class'})):addGap(Target_N74590, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (fun(Target_N74745) -> (erlang:get({Target_N74745, '$class'})):setEnabledAt(Target_N74745, 1, true) end)(erlang:get({This, gameRobotJTabbedPane})),
                (fun(Target_N74779) -> (erlang:get({Target_N74779, '$class'})):putF(Target_N74779, allbinary_java:string_concat([allbinary_java:string_concat(["Setting Module: ", GameAutomationRobotModuleNameString]), " and Configuration JPanel"]), This, "gameAutomationRobotModuleJListValueChanged") end)(erlang:get({This, logUtil}));
                false ->
                (fun(Target_N74178) -> (erlang:get({Target_N74178, '$class'})):putF(Target_N74178, "Module name was null", This, "gameAutomationRobotModuleJListValueChanged") end)(erlang:get({This, logUtil})),
                (fun(Target_N74215) -> (erlang:get({Target_N74215, '$class'})):setEnabledAt(Target_N74215, 1, false) end)(erlang:get({This, gameRobotJTabbedPane}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74857) -> (erlang:get({Target_N74857, '$class'})):put(Target_N74857, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "gameAutomationRobotModuleJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

stopJMenuItemActionPerformed(This, Evt) ->
        case (erlang:get({This, runnableInterface}) =/= undefined) of
            true ->
            (fun(Target_N75095) -> (erlang:get({Target_N75095, '$class'})):setRunning(Target_N75095, false) end)(erlang:get({This, runnableInterface}));
            false ->
            (fun(Target_N75029) -> (erlang:get({Target_N75029, '$class'})):setVisible(Target_N75029, true) end)(erlang:get({This, noModuleSelectedJDialog})),
            (fun(Target_N75059) -> (erlang:get({Target_N75059, '$class'})):setLocationRelativeTo(Target_N75059, This) end)(erlang:get({This, noModuleSelectedJDialog}))
        end.

startJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75203) -> (erlang:get({Target_N75203, '$class'})):putF(Target_N75203, "Starting", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            case (erlang:get({This, inputAutomationModuleInterface}) =/= undefined) of
                true ->
                erlang:put({This, runnableInterface}, (fun(Target_N75385) -> (erlang:get({Target_N75385, '$class'})):getInstance(Target_N75385) end)(erlang:get({This, inputAutomationModuleInterface}))),
                case (erlang:get({This, runnableInterface}) =/= undefined) of
                    true ->
                    erlang:put({This, thread}, 'Thread':new(erlang:get({This, runnableInterface}))),
                    (fun(Target_N75585) -> (erlang:get({Target_N75585, '$class'})):setPriority(Target_N75585, ('Thread':'MIN_PRIORITY'() + 1)) end)(erlang:get({This, thread})),
                    (fun(Target_N75636) -> (erlang:get({Target_N75636, '$class'})):start(Target_N75636) end)(erlang:get({This, thread}));
                    false ->
                    (fun(Target_N75436) -> (erlang:get({Target_N75436, '$class'})):putF(Target_N75436, "Runnnable was null", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
                    (fun(Target_N75473) -> (erlang:get({Target_N75473, '$class'})):setVisible(Target_N75473, true) end)(erlang:get({This, noModuleSelectedJDialog})),
                    (fun(Target_N75503) -> (erlang:get({Target_N75503, '$class'})):setLocationRelativeTo(Target_N75503, This) end)(erlang:get({This, noModuleSelectedJDialog}))
                end;
                false ->
                (fun(Target_N75267) -> (erlang:get({Target_N75267, '$class'})):putF(Target_N75267, "InputAutomationModuleInterface was null", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N75304) -> (erlang:get({Target_N75304, '$class'})):setVisible(Target_N75304, true) end)(erlang:get({This, noModuleSelectedJDialog})),
                (fun(Target_N75334) -> (erlang:get({Target_N75334, '$class'})):setLocationRelativeTo(Target_N75334, This) end)(erlang:get({This, noModuleSelectedJDialog}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75681) -> (erlang:get({Target_N75681, '$class'})):put(Target_N75681, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "startJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME')).

destroy() ->
        (fun(Target_N75918) -> (erlang:get({Target_N75918, '$class'})):setVisible(Target_N75918, false) end)(erlang:get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'))).

create(InputAutomationBundleActivatorListenerInterface) ->
        'LogConfigTypeFactory':getInstance(),
        AppUrlGlobals = 'AppUrlGlobals':new(),
        (erlang:get({AppUrlGlobals, '$class'})):setWebappPath(AppUrlGlobals, "G:/mnt/bc/mydev/work_automation/automation/run/"),
        'URLGLOBALS':init(AppUrlGlobals),
        'WebappClassLoaderInfo':setLoader((fun(Target_N76123) -> (erlang:get({Target_N76123, '$class'})):getClassLoader(Target_N76123) end)(erlang:get({AppUrlGlobals, '$class'}))),
        'EventQueue':invokeLater('InputAutomationJFrame_Anon_create_1':new(InputAutomationBundleActivatorListenerInterface)).

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'InputAutomationJFrame':create(undefined);
main(Argument1) ->
    'JFrame':main(Argument1).

getAutomationModuleConfigurationJPanel(This) ->
        erlang:get({This, automationModuleConfigurationJPanel}).

setAutomationModuleConfigurationJPanel(This, AutomationModuleConfigurationJPanel) ->
        erlang:put({This, automationModuleConfigurationJPanel}, AutomationModuleConfigurationJPanel).

onAdd(This, InputAutomationRobotChangeEvent) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(InputAutomationRobotChangeEvent, 'InputAutomationConfigurationModuleChangeEvent')), onAdd__LInputAutomationConfigurationModuleChangeEvent_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N76462} -> apply(?MODULE, AllBinaryOverload_N76462, [This, InputAutomationRobotChangeEvent]);
        false -> onAdd__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent)
    end
% unreachable Java overload onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onAdd__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (fun(Target_N76481) -> (erlang:get({Target_N76481, '$class'})):putF(Target_N76481, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onAdd") end)(erlang:get({This, logUtil})),
            (fun(Target_N76533) -> (erlang:get({Target_N76533, '$class'})):add(Target_N76533, (fun(Target_N76558) -> (erlang:get({Target_N76558, '$class'})):getInputRobotInterface(Target_N76558) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76600) -> (erlang:get({Target_N76600, '$class'})):put(Target_N76600, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E) end)(erlang:get({This, logUtil}))
        end.

onAdd__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (fun(Target_N77003) -> (erlang:get({Target_N77003, '$class'})):putF(Target_N77003, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onAdd") end)(erlang:get({This, logUtil})),
            (fun(Target_N77055) -> (erlang:get({Target_N77055, '$class'})):add(Target_N77055, (erlang:get({InputAutomationConfigurationChangeEvent, '$class'})):getInputAutomationModuleConfiguration(InputAutomationConfigurationChangeEvent)) end)(erlang:get({This, inputAutomationModuleConfigurations})),
            (erlang:get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77128) -> (erlang:get({Target_N77128, '$class'})):put(Target_N77128, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E) end)(erlang:get({This, logUtil}))
        end.

onRemove(This, InputAutomationRobotChangeEvent) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(InputAutomationRobotChangeEvent, 'InputAutomationConfigurationModuleChangeEvent')), onRemove__LInputAutomationConfigurationModuleChangeEvent_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N76723} -> apply(?MODULE, AllBinaryOverload_N76723, [This, InputAutomationRobotChangeEvent]);
        false -> onRemove__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent)
    end
% unreachable Java overload onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onRemove__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (fun(Target_N76742) -> (erlang:get({Target_N76742, '$class'})):putF(Target_N76742, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onRemove") end)(erlang:get({This, logUtil})),
            (fun(Target_N76794) -> (erlang:get({Target_N76794, '$class'})):add(Target_N76794, (fun(Target_N76819) -> (erlang:get({Target_N76819, '$class'})):getInputRobotInterface(Target_N76819) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76861) -> (erlang:get({Target_N76861, '$class'})):put(Target_N76861, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E) end)(erlang:get({This, logUtil}))
        end.

onRemove__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (fun(Target_N77270) -> (erlang:get({Target_N77270, '$class'})):putF(Target_N77270, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onRemove") end)(erlang:get({This, logUtil})),
            InputAutomationConfiguration = erlang:get({'InputAutomationConfigurationFactory':getInstance(), inputAutomationConfiguration}),
            InputAutomationModuleConfigurationList = (erlang:get({InputAutomationConfiguration, '$class'})):getInputAutomationModuleConfigurationList(InputAutomationConfiguration),
            case (InputAutomationModuleConfigurationList =:= undefined) of
                true ->
                LogUtil = 'LogUtil':getInstance(),
                CommonStrings = 'CommonStrings':getInstance(),
                (erlang:get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat(["inputAutomationModuleConfigurationList: ", InputAutomationModuleConfigurationList]), This, erlang:get({CommonStrings, 'INIT'})),
                erlang:error({'Exception'});
                false -> ok
            end,
            InputAutomationModuleConfigurations = 'InputAutomationModuleConfigurations':new((erlang:get({InputAutomationConfiguration, '$class'})):getInputAutomationModuleConfigurationList(InputAutomationConfiguration)),
            (erlang:get({InputAutomationModuleConfigurations, '$class'})):remove(InputAutomationModuleConfigurations, (erlang:get({InputAutomationConfigurationChangeEvent, '$class'})):getInputAutomationModuleConfiguration(InputAutomationConfigurationChangeEvent)),
            (erlang:get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77778) -> (erlang:get({Target_N77778, '$class'})):put(Target_N77778, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E) end)(erlang:get({This, logUtil}))
        end.



