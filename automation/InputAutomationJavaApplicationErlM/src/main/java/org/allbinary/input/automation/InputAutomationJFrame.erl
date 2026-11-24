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
    put({?MODULE, 'INPUTAUTOMATION_JFRAME'}, undefined),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, inputAutomationModuleConfigurations}, 'InputAutomationModuleConfigurations':new()),
    allbinary_java:init_field(This, inputAutomationModuleFactory, undefined),
    allbinary_java:init_field(This, inputAutomationModuleInterface, undefined),
    allbinary_java:init_field(This, runnableInterface, undefined),
    allbinary_java:init_field(This, thread, undefined),
    allbinary_java:init_field(This, helpSet, undefined),
    put({This, uri}, 'URI':new("http://geocities.com/allbinary/")),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JFrame':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        put({local, url}, (get({get({This, '$class'}), '$class'})):getResource(get({This, '$class'}), "/help/Help.hs")),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["URL: ", get({local, url})]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        put({This, helpSet}, (fun(Target_N67634) -> (get({Target_N67634, '$class'})):getHelpSet(Target_N67634, get({local, url})) end)('JavaHelpUtil':getInstance())),
        put({local, url}, (get({get({This, '$class'}), '$class'})):getResource(get({This, '$class'}), "/resources/allbinaryicon8bit.jpg")),
        ImageIcon = 'ImageIcon':new(get({local, url})),
        (get({This, '$class'})):setIconImage(This, (get({ImageIcon, '$class'})):getImage(ImageIcon)),
        (get({This, '$class'})):init(This).

helpSetAdded(This, HelpSetEvent) ->
        (get({get({This, helpSet}), '$class'})):add(get({This, helpSet}), (get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)).

helpSetRemoved(This, HelpSetEvent) ->
        (get({get({This, helpSet}), '$class'})):remove(get({This, helpSet}), (get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)).

% throws Exception
init(This) ->
        InputAutomationConfigurationFactory = 'InputAutomationConfigurationFactory':getInstance(),
        (get({InputAutomationConfigurationFactory, '$class'})):init(InputAutomationConfigurationFactory, 'InputAutomationClientInformationFactory':getInstance()),
        InputAutomationModuleConfigurationList = (get({get({InputAutomationConfigurationFactory, inputAutomationConfiguration}), '$class'})):getInputAutomationModuleConfigurationList(get({InputAutomationConfigurationFactory, inputAutomationConfiguration})),
        case (InputAutomationModuleConfigurationList =:= undefined) of
            true ->
            ok;
            false ->
            put({This, inputAutomationModuleConfigurations}, 'InputAutomationModuleConfigurations':new(InputAutomationModuleConfigurationList))
        end,
        put({This, inputAutomationModuleFactory}, 'InputAutomationModuleFactoryFactory':new(get({This, inputAutomationModuleConfigurations}), This)),
        (fun(Target_N68321) -> (get({Target_N68321, '$class'})):execute(Target_N68321) end)(('JListSwingWorker':new(get({This, inputAutomationModuleJList}), (get({get({This, inputAutomationModuleFactory}), '$class'})):getListModel(get({This, inputAutomationModuleFactory}))))),
        (get({get({This, gameRobotJTabbedPane}), '$class'})):setEnabledAt(get({This, gameRobotJTabbedPane}), 1, false),
        (get({get({This, gameRobotJTabbedPane}), '$class'})):setSelectedIndex(get({This, gameRobotJTabbedPane}), 0).

initComponents(This) ->
        put({This, noModuleSelectedJDialog}, 'JDialog':new()),
        put({This, noModuleSelectedJLabel}, 'JLabel':new()),
        put({This, gameRobotJTabbedPane}, 'JTabbedPane':new()),
        put({This, inputAutomationModuleJPanel}, 'JPanel':new()),
        put({This, jScrollPane1}, 'JScrollPane':new()),
        put({This, inputAutomationModuleJList}, 'JList':new()),
        put({This, automationModuleConfigurationJPanel}, 'JPanel':new()),
        put({This, mainJMenuBar}, 'JMenuBar':new()),
        put({This, processingJMenu}, 'JMenu':new()),
        put({This, startJMenuItem}, 'JMenuItem':new()),
        put({This, stopJMenuItem}, 'JMenuItem':new()),
        put({This, optionsJMenu}, 'JMenu':new()),
        put({This, stopOnFocusJCheckBoxMenuItem}, 'JCheckBoxMenuItem':new()),
        put({This, toolsJMenu}, 'JMenu':new()),
        put({This, helpJMenuItem}, 'JMenuItem':new()),
        put({This, updatesJMenuItem}, 'JMenuItem':new()),
        put({This, subscriptionJMenuItem}, 'JMenuItem':new()),
        put({This, modulesJMenuItem}, 'JMenuItem':new()),
        put({This, aboutJMenuItem}, 'JMenuItem':new()),
        (get({get({This, noModuleSelectedJDialog}), '$class'})):setMinimumSize(get({This, noModuleSelectedJDialog}), 'Dimension':new(200, 100)),
        (get({get({This, noModuleSelectedJLabel}), '$class'})):setText(get({This, noModuleSelectedJLabel}), "Please Select A Module"),
        NoModuleSelectedJDialogLayout = 'GroupLayout':new((get({get({This, noModuleSelectedJDialog}), '$class'})):getContentPane(get({This, noModuleSelectedJDialog}))),
        (fun(Target_N69230) -> (get({Target_N69230, '$class'})):setLayout(Target_N69230, NoModuleSelectedJDialogLayout) end)((get({get({This, noModuleSelectedJDialog}), '$class'})):getContentPane(get({This, noModuleSelectedJDialog}))),
        (get({NoModuleSelectedJDialogLayout, '$class'})):setHorizontalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69289) -> (get({Target_N69289, '$class'})):addGroup(Target_N69289, (fun(Target_N69341) -> (get({Target_N69341, '$class'})):addContainerGap(Target_N69341, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69348) -> (get({Target_N69348, '$class'})):addComponent(Target_N69348, get({This, noModuleSelectedJLabel})) end)((fun(Target_N69355) -> (get({Target_N69355, '$class'})):addContainerGap(Target_N69355) end)((get({NoModuleSelectedJDialogLayout, '$class'})):createSequentialGroup(NoModuleSelectedJDialogLayout))))) end)((get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({NoModuleSelectedJDialogLayout, '$class'})):setVerticalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69452) -> (get({Target_N69452, '$class'})):addComponent(Target_N69452, get({This, noModuleSelectedJLabel}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 48, 'Short':'MAX_VALUE'()) end)((get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setDefaultCloseOperation(This, get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(325, 215)),
        (get({This, '$class'})):setResizable(This, false),
        (get({This, '$class'})):addWindowFocusListener(This, 'WindowFocusListener':new() % Java anonymous class body: implement it as a module
%             ok % windowGainedFocus
%             ok % windowLostFocus
),
        (get({This, '$class'})):addFocusListener(This, 'FocusAdapter':new() % Java anonymous class body: implement it as a module
%             ok % focusGained
%             ok % focusLost
),
        (get({get({This, gameRobotJTabbedPane}), '$class'})):setMinimumSize(get({This, gameRobotJTabbedPane}), 'Dimension':new(320, 200)),
        (get({get({This, inputAutomationModuleJList}), '$class'})):setMinimumSize(get({This, inputAutomationModuleJList}), 'Dimension':new(200, 0)),
        (get({get({This, inputAutomationModuleJList}), '$class'})):addListSelectionListener(get({This, inputAutomationModuleJList}), 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
),
        (get({get({This, jScrollPane1}), '$class'})):setViewportView(get({This, jScrollPane1}), get({This, inputAutomationModuleJList})),
        InputAutomationModuleJPanelLayout = 'GroupLayout':new(get({This, inputAutomationModuleJPanel})),
        (get({get({This, inputAutomationModuleJPanel}), '$class'})):setLayout(get({This, inputAutomationModuleJPanel}), InputAutomationModuleJPanelLayout),
        (get({InputAutomationModuleJPanelLayout, '$class'})):setHorizontalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70351) -> (get({Target_N70351, '$class'})):addGroup(Target_N70351, (fun(Target_N70403) -> (get({Target_N70403, '$class'})):addContainerGap(Target_N70403, 367, 'Short':'MAX_VALUE'()) end)((fun(Target_N70410) -> (get({Target_N70410, '$class'})):addComponent(Target_N70410, get({This, jScrollPane1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 199, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({InputAutomationModuleJPanelLayout, '$class'})):setVerticalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70530) -> (get({Target_N70530, '$class'})):addGroup(Target_N70530, (fun(Target_N70582) -> (get({Target_N70582, '$class'})):addContainerGap(Target_N70582, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70589) -> (get({Target_N70589, '$class'})):addComponent(Target_N70589, get({This, jScrollPane1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 330, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, gameRobotJTabbedPane}), '$class'})):addTab(get({This, gameRobotJTabbedPane}), "Modules", get({This, inputAutomationModuleJPanel})),
        AutomationModuleConfigurationJPanelLayout = 'GroupLayout':new(get({This, automationModuleConfigurationJPanel})),
        (get({get({This, automationModuleConfigurationJPanel}), '$class'})):setLayout(get({This, automationModuleConfigurationJPanel}), AutomationModuleConfigurationJPanelLayout),
        (get({AutomationModuleConfigurationJPanelLayout, '$class'})):setHorizontalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70846) -> (get({Target_N70846, '$class'})):addGap(Target_N70846, 0, 566, 'Short':'MAX_VALUE'()) end)((get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({AutomationModuleConfigurationJPanelLayout, '$class'})):setVerticalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70947) -> (get({Target_N70947, '$class'})):addGap(Target_N70947, 0, 334, 'Short':'MAX_VALUE'()) end)((get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, gameRobotJTabbedPane}), '$class'})):addTab(get({This, gameRobotJTabbedPane}), "Configuration", get({This, automationModuleConfigurationJPanel})),
        (get({get({This, processingJMenu}), '$class'})):setText(get({This, processingJMenu}), "Processing"),
        (get({get({This, processingJMenu}), '$class'})):setToolTipText(get({This, processingJMenu}), "Set module processing state"),
        (get({get({This, startJMenuItem}), '$class'})):setText(get({This, startJMenuItem}), get({get({This, commonStrings}), 'START'})),
        (get({get({This, startJMenuItem}), '$class'})):addActionListener(get({This, startJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, startJMenuItem})),
        (get({get({This, stopJMenuItem}), '$class'})):setText(get({This, stopJMenuItem}), "Stop"),
        (get({get({This, stopJMenuItem}), '$class'})):addActionListener(get({This, stopJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, stopJMenuItem})),
        (get({get({This, mainJMenuBar}), '$class'})):add(get({This, mainJMenuBar}), get({This, processingJMenu})),
        (get({get({This, optionsJMenu}), '$class'})):setText(get({This, optionsJMenu}), "Options"),
        (get({get({This, optionsJMenu}), '$class'})):addActionListener(get({This, optionsJMenu}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, stopOnFocusJCheckBoxMenuItem}), '$class'})):setSelected(get({This, stopOnFocusJCheckBoxMenuItem}), true),
        (get({get({This, stopOnFocusJCheckBoxMenuItem}), '$class'})):setEnabled(get({This, stopOnFocusJCheckBoxMenuItem}), false),
        (get({get({This, stopOnFocusJCheckBoxMenuItem}), '$class'})):setLabel(get({This, stopOnFocusJCheckBoxMenuItem}), "Stop Module On Focus"),
        (get({get({This, stopOnFocusJCheckBoxMenuItem}), '$class'})):addActionListener(get({This, stopOnFocusJCheckBoxMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, optionsJMenu}), '$class'})):add(get({This, optionsJMenu}), get({This, stopOnFocusJCheckBoxMenuItem})),
        (get({get({This, mainJMenuBar}), '$class'})):add(get({This, mainJMenuBar}), get({This, optionsJMenu})),
        (get({get({This, toolsJMenu}), '$class'})):setText(get({This, toolsJMenu}), "Help"),
        (get({get({This, helpJMenuItem}), '$class'})):setText(get({This, helpJMenuItem}), "Help"),
        (get({get({This, helpJMenuItem}), '$class'})):addActionListener(get({This, helpJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, toolsJMenu}), '$class'})):add(get({This, toolsJMenu}), get({This, helpJMenuItem})),
        (get({get({This, updatesJMenuItem}), '$class'})):setText(get({This, updatesJMenuItem}), "Updates"),
        (get({get({This, updatesJMenuItem}), '$class'})):addActionListener(get({This, updatesJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, toolsJMenu}), '$class'})):add(get({This, toolsJMenu}), get({This, updatesJMenuItem})),
        (get({get({This, subscriptionJMenuItem}), '$class'})):setText(get({This, subscriptionJMenuItem}), "Subscription"),
        (get({get({This, subscriptionJMenuItem}), '$class'})):addActionListener(get({This, subscriptionJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, toolsJMenu}), '$class'})):add(get({This, toolsJMenu}), get({This, subscriptionJMenuItem})),
        (get({get({This, modulesJMenuItem}), '$class'})):setText(get({This, modulesJMenuItem}), "Module Manager"),
        (get({get({This, modulesJMenuItem}), '$class'})):addActionListener(get({This, modulesJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, toolsJMenu}), '$class'})):add(get({This, toolsJMenu}), get({This, modulesJMenuItem})),
        (get({get({This, aboutJMenuItem}), '$class'})):setText(get({This, aboutJMenuItem}), "About"),
        (get({get({This, aboutJMenuItem}), '$class'})):addActionListener(get({This, aboutJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, toolsJMenu}), '$class'})):add(get({This, toolsJMenu}), get({This, aboutJMenuItem})),
        (get({get({This, mainJMenuBar}), '$class'})):add(get({This, mainJMenuBar}), get({This, toolsJMenu})),
        (get({This, '$class'})):setJMenuBar(This, get({This, mainJMenuBar})),
        Layout = 'GroupLayout':new((get({This, '$class'})):getContentPane(This)),
        (fun(Target_N72968) -> (get({Target_N72968, '$class'})):setLayout(Target_N72968, Layout) end)((get({This, '$class'})):getContentPane(This)),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73016) -> (get({Target_N73016, '$class'})):addComponent(Target_N73016, get({This, gameRobotJTabbedPane}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 571, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73161) -> (get({Target_N73161, '$class'})):addComponent(Target_N73161, get({This, gameRobotJTabbedPane}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 359, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):pack(This).

subscriptionJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73338) -> (get({Target_N73338, '$class'})):browse(Target_N73338, get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "subscriptionJMenuItemActionPerformed", E)
        end.

updatesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73549) -> (get({Target_N73549, '$class'})):browse(Target_N73549, get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "updatesJMenuItemActionPerformed", E)
        end.

aboutJMenuItemActionPerformed(This, Evt) ->
        TextJDialog = 'BasicTextJDialog':new("Copyright (c) 2002-2007 AllBinary"),
        (get({TextJDialog, '$class'})):setVisible(TextJDialog, true),
        (get({TextJDialog, '$class'})):setLocationRelativeTo(TextJDialog, This).

modulesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73926) -> (get({Target_N73926, '$class'})):start(Target_N73926) end)('DesktopBundle':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "modulesJMenuItemActionPerformed", E)
        end.

helpJMenuItemActionPerformed(This, Evt) ->
        (fun(Target_N74111) -> (get({Target_N74111, '$class'})):show(Target_N74111, get({This, helpSet})) end)('JavaHelpUtil':getInstance()).

stopOnFocusJCheckBoxMenuItemActionPerformed(This, Evt) ->
        ok.

optionsJMenuActionPerformed(This, Evt) ->
        ok.

formWindowLostFocus(This, Evt) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Nothing", This, "focusLost").

formWindowGainedFocus(This, Evt) ->
        case (get({get({This, stopOnFocusJCheckBoxMenuItem}), '$class'})):isSelected(get({This, stopOnFocusJCheckBoxMenuItem})) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Stopping", This, "focusGained"),
            case (get({This, runnableInterface}) =/= undefined) of
                true ->
                (get({get({This, runnableInterface}), '$class'})):setRunning(get({This, runnableInterface}), false);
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
            GameAutomationRobotModuleNameString = (get({get({This, inputAutomationModuleJList}), '$class'})):getSelectedValue(get({This, inputAutomationModuleJList})),
            case (GameAutomationRobotModuleNameString =/= undefined) of
                true ->
                put({This, inputAutomationModuleInterface}, (get({get({This, inputAutomationModuleFactory}), '$class'})):getInstance(get({This, inputAutomationModuleFactory}), GameAutomationRobotModuleNameString)),
                (fun(Target_N74972) -> (get({Target_N74972, '$class'})):removeAll(Target_N74972) end)((get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                Layout = (fun(Target_N75006) -> (get({Target_N75006, '$class'})):getLayout(Target_N75006) end)((get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N75070) -> (get({Target_N75070, '$class'})):addComponent(Target_N75070, (get({get({This, inputAutomationModuleInterface}), '$class'})):getConfigurationJPanel(get({This, inputAutomationModuleInterface})), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75077) -> (get({Target_N75077, '$class'})):addGap(Target_N75077, 0, 395, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N75249) -> (get({Target_N75249, '$class'})):addComponent(Target_N75249, (get({get({This, inputAutomationModuleInterface}), '$class'})):getConfigurationJPanel(get({This, inputAutomationModuleInterface})), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75256) -> (get({Target_N75256, '$class'})):addGap(Target_N75256, 0, 256, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (get({get({This, gameRobotJTabbedPane}), '$class'})):setEnabledAt(get({This, gameRobotJTabbedPane}), 1, true),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat(["Setting Module: ", GameAutomationRobotModuleNameString]), " and Configuration JPanel"]), This, "gameAutomationRobotModuleJListValueChanged");
                false ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Module name was null", This, "gameAutomationRobotModuleJListValueChanged"),
                (get({get({This, gameRobotJTabbedPane}), '$class'})):setEnabledAt(get({This, gameRobotJTabbedPane}), 1, false)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "gameAutomationRobotModuleJListValueChanged", E)
        end.

stopJMenuItemActionPerformed(This, Evt) ->
        case (get({This, runnableInterface}) =/= undefined) of
            true ->
            (get({get({This, runnableInterface}), '$class'})):setRunning(get({This, runnableInterface}), false);
            false ->
            (get({get({This, noModuleSelectedJDialog}), '$class'})):setVisible(get({This, noModuleSelectedJDialog}), true),
            (get({get({This, noModuleSelectedJDialog}), '$class'})):setLocationRelativeTo(get({This, noModuleSelectedJDialog}), This)
        end.

startJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "startJMenuItemActionPerformed"),
            case (get({This, inputAutomationModuleInterface}) =/= undefined) of
                true ->
                put({This, runnableInterface}, (get({get({This, inputAutomationModuleInterface}), '$class'})):getInstance(get({This, inputAutomationModuleInterface}))),
                case (get({This, runnableInterface}) =/= undefined) of
                    true ->
                    put({This, thread}, 'Thread':new(get({This, runnableInterface}))),
                    (get({get({This, thread}), '$class'})):setPriority(get({This, thread}), ('Thread':'MIN_PRIORITY'() + 1)),
                    (get({get({This, thread}), '$class'})):start(get({This, thread}));
                    false ->
                    (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Runnnable was null", This, "startJMenuItemActionPerformed"),
                    (get({get({This, noModuleSelectedJDialog}), '$class'})):setVisible(get({This, noModuleSelectedJDialog}), true),
                    (get({get({This, noModuleSelectedJDialog}), '$class'})):setLocationRelativeTo(get({This, noModuleSelectedJDialog}), This)
                end;
                false ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "InputAutomationModuleInterface was null", This, "startJMenuItemActionPerformed"),
                (get({get({This, noModuleSelectedJDialog}), '$class'})):setVisible(get({This, noModuleSelectedJDialog}), true),
                (get({get({This, noModuleSelectedJDialog}), '$class'})):setLocationRelativeTo(get({This, noModuleSelectedJDialog}), This)
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "startJMenuItemActionPerformed", E)
        end.

getInstance() ->
        get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME')).

destroy() ->
        (fun(Target_N76584) -> (get({Target_N76584, '$class'})):setVisible(Target_N76584, false) end)(get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'))).

create(InputAutomationBundleActivatorListenerInterface) ->
        'LogConfigTypeFactory':getInstance(),
        AppUrlGlobals = 'AppUrlGlobals':new(),
        (get({AppUrlGlobals, '$class'})):setWebappPath(AppUrlGlobals, "G:/mnt/bc/mydev/work_automation/automation/run/"),
        'URLGLOBALS':init(AppUrlGlobals),
        'WebappClassLoaderInfo':setLoader((get({get({AppUrlGlobals, '$class'}), '$class'})):getClassLoader(get({AppUrlGlobals, '$class'}))),
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
).

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'InputAutomationJFrame':create(undefined);
main(Argument1) ->
    'JFrame':main(Argument1).

getAutomationModuleConfigurationJPanel(This) ->
        get({This, automationModuleConfigurationJPanel}).

setAutomationModuleConfigurationJPanel(This, AutomationModuleConfigurationJPanel) ->
        put({This, automationModuleConfigurationJPanel}, AutomationModuleConfigurationJPanel).

onAdd(This, InputAutomationRobotChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onAdd"),
            (fun(Target_N77645) -> (get({Target_N77645, '$class'})):add(Target_N77645, (fun(Target_N77670) -> (get({Target_N77670, '$class'})):getInputRobotInterface(Target_N77670) end)((get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E)
        end
% unreachable Java overload onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onAdd__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onAdd"),
            (fun(Target_N77645) -> (get({Target_N77645, '$class'})):add(Target_N77645, (fun(Target_N77670) -> (get({Target_N77670, '$class'})):getInputRobotInterface(Target_N77670) end)((get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E)
        end.

onAdd__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onAdd"),
            (get({get({This, inputAutomationModuleConfigurations}), '$class'})):add(get({This, inputAutomationModuleConfigurations}), (get({InputAutomationConfigurationChangeEvent, '$class'})):getInputAutomationModuleConfiguration(InputAutomationConfigurationChangeEvent)),
            (get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E)
        end.

onRemove(This, InputAutomationRobotChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onRemove"),
            (fun(Target_N77906) -> (get({Target_N77906, '$class'})):add(Target_N77906, (fun(Target_N77931) -> (get({Target_N77931, '$class'})):getInputRobotInterface(Target_N77931) end)((get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E)
        end
% unreachable Java overload onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onRemove__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onRemove"),
            (fun(Target_N77906) -> (get({Target_N77906, '$class'})):add(Target_N77906, (fun(Target_N77931) -> (get({Target_N77931, '$class'})):getInputRobotInterface(Target_N77931) end)((get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E)
        end.

onRemove__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "onRemove"),
            InputAutomationConfiguration = get({'InputAutomationConfigurationFactory':getInstance(), inputAutomationConfiguration}),
            InputAutomationModuleConfigurationList = (get({InputAutomationConfiguration, '$class'})):getInputAutomationModuleConfigurationList(InputAutomationConfiguration),
            case (InputAutomationModuleConfigurationList =:= undefined) of
                true ->
                LogUtil = 'LogUtil':getInstance(),
                CommonStrings = 'CommonStrings':getInstance(),
                (get({LogUtil, '$class'})):putF(LogUtil, allbinary_java:string_concat(["inputAutomationModuleConfigurationList: ", InputAutomationModuleConfigurationList]), This, get({CommonStrings, 'INIT'})),
                erlang:error({'Exception'});
                false -> ok
            end,
            InputAutomationModuleConfigurations = 'InputAutomationModuleConfigurations':new((get({InputAutomationConfiguration, '$class'})):getInputAutomationModuleConfigurationList(InputAutomationConfiguration)),
            (get({InputAutomationModuleConfigurations, '$class'})):remove(InputAutomationModuleConfigurations, (get({InputAutomationConfigurationChangeEvent, '$class'})):getInputAutomationModuleConfiguration(InputAutomationConfigurationChangeEvent)),
            (get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E)
        end.



