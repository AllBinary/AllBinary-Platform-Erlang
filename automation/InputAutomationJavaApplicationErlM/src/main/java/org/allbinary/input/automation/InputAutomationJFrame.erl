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
        erlang:put({local, ?MODULE, 'N67471', url}, (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):getResource(Target_N67505, "/help/Help.hs") end)(erlang:get({This, '$class'}))),
        (fun(Target_N67554) -> (erlang:get({Target_N67554, '$class'})):putF(Target_N67554, allbinary_java:string_concat(["URL: ", erlang:get({local, ?MODULE, 'N67471', url})]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, helpSet}, (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):getHelpSet(Target_N67634, erlang:get({local, ?MODULE, 'N67471', url})) end)('JavaHelpUtil':getInstance())),
        erlang:put({local, ?MODULE, 'N67471', url}, (fun(Target_N67686) -> (erlang:get({Target_N67686, '$class'})):getResource(Target_N67686, "/resources/allbinaryicon8bit.jpg") end)(erlang:get({This, '$class'}))),
        ImageIcon = 'ImageIcon':new(erlang:get({local, ?MODULE, 'N67471', url})),
        (erlang:get({This, '$class'})):setIconImage(This, (erlang:get({ImageIcon, '$class'})):getImage(ImageIcon)),
        (erlang:get({This, '$class'})):init(This).

helpSetAdded(This, HelpSetEvent) ->
        (fun(Target_N67856) -> (erlang:get({Target_N67856, '$class'})):add(Target_N67856, (erlang:get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)) end)(erlang:get({This, helpSet})).

helpSetRemoved(This, HelpSetEvent) ->
        (fun(Target_N67950) -> (erlang:get({Target_N67950, '$class'})):remove(Target_N67950, (erlang:get({HelpSetEvent, '$class'})):getHelpSet(HelpSetEvent)) end)(erlang:get({This, helpSet})).

% throws Exception
init(This) ->
        InputAutomationConfigurationFactory = 'InputAutomationConfigurationFactory':getInstance(),
        (erlang:get({InputAutomationConfigurationFactory, '$class'})):init(InputAutomationConfigurationFactory, 'InputAutomationClientInformationFactory':getInstance()),
        InputAutomationModuleConfigurationList = (fun(Target_N68148) -> (erlang:get({Target_N68148, '$class'})):getInputAutomationModuleConfigurationList(Target_N68148) end)(erlang:get({InputAutomationConfigurationFactory, inputAutomationConfiguration})),
        case (InputAutomationModuleConfigurationList =:= undefined) of
            true ->
            ok;
            false ->
            erlang:put({This, inputAutomationModuleConfigurations}, 'InputAutomationModuleConfigurations':new(InputAutomationModuleConfigurationList))
        end,
        erlang:put({This, inputAutomationModuleFactory}, 'InputAutomationModuleFactoryFactory':new(erlang:get({This, inputAutomationModuleConfigurations}), This)),
        (fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):execute(Target_N68321) end)(('JListSwingWorker':new(erlang:get({This, inputAutomationModuleJList}), (fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):getListModel(Target_N68355) end)(erlang:get({This, inputAutomationModuleFactory}))))),
        (fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):setEnabledAt(Target_N68382, 1, false) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N68416) -> (erlang:get({Target_N68416, '$class'})):setSelectedIndex(Target_N68416, 0) end)(erlang:get({This, gameRobotJTabbedPane})).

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
        (fun(Target_N69090) -> (erlang:get({Target_N69090, '$class'})):setMinimumSize(Target_N69090, 'Dimension':new(200, 100)) end)(erlang:get({This, noModuleSelectedJDialog})),
        (fun(Target_N69139) -> (erlang:get({Target_N69139, '$class'})):setText(Target_N69139, "Please Select A Module") end)(erlang:get({This, noModuleSelectedJLabel})),
        NoModuleSelectedJDialogLayout = 'GroupLayout':new((fun(Target_N69190) -> (erlang:get({Target_N69190, '$class'})):getContentPane(Target_N69190) end)(erlang:get({This, noModuleSelectedJDialog}))),
        (fun(Target_N69230) -> (erlang:get({Target_N69230, '$class'})):setLayout(Target_N69230, NoModuleSelectedJDialogLayout) end)((fun(Target_N69237) -> (erlang:get({Target_N69237, '$class'})):getContentPane(Target_N69237) end)(erlang:get({This, noModuleSelectedJDialog}))),
        (erlang:get({NoModuleSelectedJDialogLayout, '$class'})):setHorizontalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69289) -> (erlang:get({Target_N69289, '$class'})):addGroup(Target_N69289, (fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):addContainerGap(Target_N69341, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69348) -> (erlang:get({Target_N69348, '$class'})):addComponent(Target_N69348, erlang:get({This, noModuleSelectedJLabel})) end)((fun(Target_N69355) -> (erlang:get({Target_N69355, '$class'})):addContainerGap(Target_N69355) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createSequentialGroup(NoModuleSelectedJDialogLayout))))) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NoModuleSelectedJDialogLayout, '$class'})):setVerticalGroup(NoModuleSelectedJDialogLayout, (fun(Target_N69452) -> (erlang:get({Target_N69452, '$class'})):addComponent(Target_N69452, erlang:get({This, noModuleSelectedJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 48, 'Short':'MAX_VALUE'()) end)((erlang:get({NoModuleSelectedJDialogLayout, '$class'})):createParallelGroup(NoModuleSelectedJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(325, 215)),
        (erlang:get({This, '$class'})):setResizable(This, false),
        (erlang:get({This, '$class'})):addWindowFocusListener(This, 'WindowFocusListener':new() % Java anonymous class body: implement it as a module
%             ok % windowGainedFocus
%             ok % windowLostFocus
),
        (erlang:get({This, '$class'})):addFocusListener(This, 'FocusAdapter':new() % Java anonymous class body: implement it as a module
%             ok % focusGained
%             ok % focusLost
),
        (fun(Target_N70003) -> (erlang:get({Target_N70003, '$class'})):setMinimumSize(Target_N70003, 'Dimension':new(320, 200)) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N70052) -> (erlang:get({Target_N70052, '$class'})):setMinimumSize(Target_N70052, 'Dimension':new(200, 0)) end)(erlang:get({This, inputAutomationModuleJList})),
        (fun(Target_N70101) -> (erlang:get({Target_N70101, '$class'})):addListSelectionListener(Target_N70101, 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
) end)(erlang:get({This, inputAutomationModuleJList})),
        (fun(Target_N70210) -> (erlang:get({Target_N70210, '$class'})):setViewportView(Target_N70210, erlang:get({This, inputAutomationModuleJList})) end)(erlang:get({This, jScrollPane1})),
        InputAutomationModuleJPanelLayout = 'GroupLayout':new(erlang:get({This, inputAutomationModuleJPanel})),
        (fun(Target_N70300) -> (erlang:get({Target_N70300, '$class'})):setLayout(Target_N70300, InputAutomationModuleJPanelLayout) end)(erlang:get({This, inputAutomationModuleJPanel})),
        (erlang:get({InputAutomationModuleJPanelLayout, '$class'})):setHorizontalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70351) -> (erlang:get({Target_N70351, '$class'})):addGroup(Target_N70351, (fun(Target_N70403) -> (erlang:get({Target_N70403, '$class'})):addContainerGap(Target_N70403, 367, 'Short':'MAX_VALUE'()) end)((fun(Target_N70410) -> (erlang:get({Target_N70410, '$class'})):addComponent(Target_N70410, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 199, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({InputAutomationModuleJPanelLayout, '$class'})):setVerticalGroup(InputAutomationModuleJPanelLayout, (fun(Target_N70530) -> (erlang:get({Target_N70530, '$class'})):addGroup(Target_N70530, (fun(Target_N70582) -> (erlang:get({Target_N70582, '$class'})):addContainerGap(Target_N70582, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70589) -> (erlang:get({Target_N70589, '$class'})):addComponent(Target_N70589, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 330, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createSequentialGroup(InputAutomationModuleJPanelLayout)))) end)((erlang:get({InputAutomationModuleJPanelLayout, '$class'})):createParallelGroup(InputAutomationModuleJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N70704) -> (erlang:get({Target_N70704, '$class'})):addTab(Target_N70704, "Modules", erlang:get({This, inputAutomationModuleJPanel})) end)(erlang:get({This, gameRobotJTabbedPane})),
        AutomationModuleConfigurationJPanelLayout = 'GroupLayout':new(erlang:get({This, automationModuleConfigurationJPanel})),
        (fun(Target_N70795) -> (erlang:get({Target_N70795, '$class'})):setLayout(Target_N70795, AutomationModuleConfigurationJPanelLayout) end)(erlang:get({This, automationModuleConfigurationJPanel})),
        (erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):setHorizontalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70846) -> (erlang:get({Target_N70846, '$class'})):addGap(Target_N70846, 0, 566, 'Short':'MAX_VALUE'()) end)((erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):setVerticalGroup(AutomationModuleConfigurationJPanelLayout, (fun(Target_N70947) -> (erlang:get({Target_N70947, '$class'})):addGap(Target_N70947, 0, 334, 'Short':'MAX_VALUE'()) end)((erlang:get({AutomationModuleConfigurationJPanelLayout, '$class'})):createParallelGroup(AutomationModuleConfigurationJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N71031) -> (erlang:get({Target_N71031, '$class'})):addTab(Target_N71031, "Configuration", erlang:get({This, automationModuleConfigurationJPanel})) end)(erlang:get({This, gameRobotJTabbedPane})),
        (fun(Target_N71069) -> (erlang:get({Target_N71069, '$class'})):setText(Target_N71069, "Processing") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71099) -> (erlang:get({Target_N71099, '$class'})):setToolTipText(Target_N71099, "Set module processing state") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71129) -> (erlang:get({Target_N71129, '$class'})):setText(Target_N71129, erlang:get({erlang:get({This, commonStrings}), 'START'})) end)(erlang:get({This, startJMenuItem})),
        (fun(Target_N71174) -> (erlang:get({Target_N71174, '$class'})):addActionListener(Target_N71174, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, startJMenuItem})),
        (fun(Target_N71283) -> (erlang:get({Target_N71283, '$class'})):add(Target_N71283, erlang:get({This, startJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71320) -> (erlang:get({Target_N71320, '$class'})):setText(Target_N71320, "Stop") end)(erlang:get({This, stopJMenuItem})),
        (fun(Target_N71350) -> (erlang:get({Target_N71350, '$class'})):addActionListener(Target_N71350, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, stopJMenuItem})),
        (fun(Target_N71459) -> (erlang:get({Target_N71459, '$class'})):add(Target_N71459, erlang:get({This, stopJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71496) -> (erlang:get({Target_N71496, '$class'})):add(Target_N71496, erlang:get({This, processingJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N71533) -> (erlang:get({Target_N71533, '$class'})):setText(Target_N71533, "Options") end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71563) -> (erlang:get({Target_N71563, '$class'})):addActionListener(Target_N71563, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71672) -> (erlang:get({Target_N71672, '$class'})):setSelected(Target_N71672, true) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71702) -> (erlang:get({Target_N71702, '$class'})):setEnabled(Target_N71702, false) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71732) -> (erlang:get({Target_N71732, '$class'})):setLabel(Target_N71732, "Stop Module On Focus") end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71762) -> (erlang:get({Target_N71762, '$class'})):addActionListener(Target_N71762, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})),
        (fun(Target_N71871) -> (erlang:get({Target_N71871, '$class'})):add(Target_N71871, erlang:get({This, stopOnFocusJCheckBoxMenuItem})) end)(erlang:get({This, optionsJMenu})),
        (fun(Target_N71908) -> (erlang:get({Target_N71908, '$class'})):add(Target_N71908, erlang:get({This, optionsJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N71945) -> (erlang:get({Target_N71945, '$class'})):setText(Target_N71945, "Help") end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N71975) -> (erlang:get({Target_N71975, '$class'})):setText(Target_N71975, "Help") end)(erlang:get({This, helpJMenuItem})),
        (fun(Target_N72005) -> (erlang:get({Target_N72005, '$class'})):addActionListener(Target_N72005, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, helpJMenuItem})),
        (fun(Target_N72114) -> (erlang:get({Target_N72114, '$class'})):add(Target_N72114, erlang:get({This, helpJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72151) -> (erlang:get({Target_N72151, '$class'})):setText(Target_N72151, "Updates") end)(erlang:get({This, updatesJMenuItem})),
        (fun(Target_N72181) -> (erlang:get({Target_N72181, '$class'})):addActionListener(Target_N72181, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, updatesJMenuItem})),
        (fun(Target_N72290) -> (erlang:get({Target_N72290, '$class'})):add(Target_N72290, erlang:get({This, updatesJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72327) -> (erlang:get({Target_N72327, '$class'})):setText(Target_N72327, "Subscription") end)(erlang:get({This, subscriptionJMenuItem})),
        (fun(Target_N72357) -> (erlang:get({Target_N72357, '$class'})):addActionListener(Target_N72357, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, subscriptionJMenuItem})),
        (fun(Target_N72466) -> (erlang:get({Target_N72466, '$class'})):add(Target_N72466, erlang:get({This, subscriptionJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72503) -> (erlang:get({Target_N72503, '$class'})):setText(Target_N72503, "Module Manager") end)(erlang:get({This, modulesJMenuItem})),
        (fun(Target_N72533) -> (erlang:get({Target_N72533, '$class'})):addActionListener(Target_N72533, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, modulesJMenuItem})),
        (fun(Target_N72642) -> (erlang:get({Target_N72642, '$class'})):add(Target_N72642, erlang:get({This, modulesJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72679) -> (erlang:get({Target_N72679, '$class'})):setText(Target_N72679, "About") end)(erlang:get({This, aboutJMenuItem})),
        (fun(Target_N72709) -> (erlang:get({Target_N72709, '$class'})):addActionListener(Target_N72709, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, aboutJMenuItem})),
        (fun(Target_N72818) -> (erlang:get({Target_N72818, '$class'})):add(Target_N72818, erlang:get({This, aboutJMenuItem})) end)(erlang:get({This, toolsJMenu})),
        (fun(Target_N72855) -> (erlang:get({Target_N72855, '$class'})):add(Target_N72855, erlang:get({This, toolsJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, mainJMenuBar})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N72968) -> (erlang:get({Target_N72968, '$class'})):setLayout(Target_N72968, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73016) -> (erlang:get({Target_N73016, '$class'})):addComponent(Target_N73016, erlang:get({This, gameRobotJTabbedPane}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 571, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73161) -> (erlang:get({Target_N73161, '$class'})):addComponent(Target_N73161, erlang:get({This, gameRobotJTabbedPane}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 359, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

subscriptionJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73338) -> (erlang:get({Target_N73338, '$class'})):browse(Target_N73338, erlang:get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73396) -> (erlang:get({Target_N73396, '$class'})):put(Target_N73396, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "subscriptionJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

updatesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73549) -> (erlang:get({Target_N73549, '$class'})):browse(Target_N73549, erlang:get({This, uri})) end)('Desktop':getDesktop())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73607) -> (erlang:get({Target_N73607, '$class'})):put(Target_N73607, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "updatesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

aboutJMenuItemActionPerformed(This, Evt) ->
        TextJDialog = 'BasicTextJDialog':new("Copyright (c) 2002-2007 AllBinary"),
        (erlang:get({TextJDialog, '$class'})):setVisible(TextJDialog, true),
        (erlang:get({TextJDialog, '$class'})):setLocationRelativeTo(TextJDialog, This).

modulesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73926) -> (erlang:get({Target_N73926, '$class'})):start(Target_N73926) end)('DesktopBundle':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73966) -> (erlang:get({Target_N73966, '$class'})):put(Target_N73966, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "modulesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

helpJMenuItemActionPerformed(This, Evt) ->
        (fun(Target_N74111) -> (erlang:get({Target_N74111, '$class'})):show(Target_N74111, erlang:get({This, helpSet})) end)('JavaHelpUtil':getInstance()).

stopOnFocusJCheckBoxMenuItemActionPerformed(This, Evt) ->
        ok.

optionsJMenuActionPerformed(This, Evt) ->
        ok.

formWindowLostFocus(This, Evt) ->
        (fun(Target_N74338) -> (erlang:get({Target_N74338, '$class'})):putF(Target_N74338, "Nothing", This, "focusLost") end)(erlang:get({This, logUtil})).

formWindowGainedFocus(This, Evt) ->
        case (fun(Target_N74442) -> (erlang:get({Target_N74442, '$class'})):isSelected(Target_N74442) end)(erlang:get({This, stopOnFocusJCheckBoxMenuItem})) of
            true ->
            (fun(Target_N74469) -> (erlang:get({Target_N74469, '$class'})):putF(Target_N74469, "Stopping", This, "focusGained") end)(erlang:get({This, logUtil})),
            case (erlang:get({This, runnableInterface}) =/= undefined) of
                true ->
                (fun(Target_N74533) -> (erlang:get({Target_N74533, '$class'})):setRunning(Target_N74533, false) end)(erlang:get({This, runnableInterface}));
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
            GameAutomationRobotModuleNameString = (fun(Target_N74773) -> (erlang:get({Target_N74773, '$class'})):getSelectedValue(Target_N74773) end)(erlang:get({This, inputAutomationModuleJList})),
            case (GameAutomationRobotModuleNameString =/= undefined) of
                true ->
                erlang:put({This, inputAutomationModuleInterface}, (fun(Target_N74937) -> (erlang:get({Target_N74937, '$class'})):getInstance(Target_N74937, GameAutomationRobotModuleNameString) end)(erlang:get({This, inputAutomationModuleFactory}))),
                (fun(Target_N74972) -> (erlang:get({Target_N74972, '$class'})):removeAll(Target_N74972) end)((erlang:get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                Layout = (fun(Target_N75006) -> (erlang:get({Target_N75006, '$class'})):getLayout(Target_N75006) end)((erlang:get({This, '$class'})):getAutomationModuleConfigurationJPanel(This)),
                (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N75070) -> (erlang:get({Target_N75070, '$class'})):addComponent(Target_N75070, (fun(Target_N75157) -> (erlang:get({Target_N75157, '$class'})):getConfigurationJPanel(Target_N75157) end)(erlang:get({This, inputAutomationModuleInterface})), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75077) -> (erlang:get({Target_N75077, '$class'})):addGap(Target_N75077, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N75249) -> (erlang:get({Target_N75249, '$class'})):addComponent(Target_N75249, (fun(Target_N75336) -> (erlang:get({Target_N75336, '$class'})):getConfigurationJPanel(Target_N75336) end)(erlang:get({This, inputAutomationModuleInterface})), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N75256) -> (erlang:get({Target_N75256, '$class'})):addGap(Target_N75256, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
                (fun(Target_N75411) -> (erlang:get({Target_N75411, '$class'})):setEnabledAt(Target_N75411, 1, true) end)(erlang:get({This, gameRobotJTabbedPane})),
                (fun(Target_N75445) -> (erlang:get({Target_N75445, '$class'})):putF(Target_N75445, allbinary_java:string_concat([allbinary_java:string_concat(["Setting Module: ", GameAutomationRobotModuleNameString]), " and Configuration JPanel"]), This, "gameAutomationRobotModuleJListValueChanged") end)(erlang:get({This, logUtil}));
                false ->
                (fun(Target_N74844) -> (erlang:get({Target_N74844, '$class'})):putF(Target_N74844, "Module name was null", This, "gameAutomationRobotModuleJListValueChanged") end)(erlang:get({This, logUtil})),
                (fun(Target_N74881) -> (erlang:get({Target_N74881, '$class'})):setEnabledAt(Target_N74881, 1, false) end)(erlang:get({This, gameRobotJTabbedPane}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75523) -> (erlang:get({Target_N75523, '$class'})):put(Target_N75523, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "gameAutomationRobotModuleJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

stopJMenuItemActionPerformed(This, Evt) ->
        case (erlang:get({This, runnableInterface}) =/= undefined) of
            true ->
            (fun(Target_N75761) -> (erlang:get({Target_N75761, '$class'})):setRunning(Target_N75761, false) end)(erlang:get({This, runnableInterface}));
            false ->
            (fun(Target_N75695) -> (erlang:get({Target_N75695, '$class'})):setVisible(Target_N75695, true) end)(erlang:get({This, noModuleSelectedJDialog})),
            (fun(Target_N75725) -> (erlang:get({Target_N75725, '$class'})):setLocationRelativeTo(Target_N75725, This) end)(erlang:get({This, noModuleSelectedJDialog}))
        end.

startJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75869) -> (erlang:get({Target_N75869, '$class'})):putF(Target_N75869, "Starting", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            case (erlang:get({This, inputAutomationModuleInterface}) =/= undefined) of
                true ->
                erlang:put({This, runnableInterface}, (fun(Target_N76051) -> (erlang:get({Target_N76051, '$class'})):getInstance(Target_N76051) end)(erlang:get({This, inputAutomationModuleInterface}))),
                case (erlang:get({This, runnableInterface}) =/= undefined) of
                    true ->
                    erlang:put({This, thread}, 'Thread':new(erlang:get({This, runnableInterface}))),
                    (fun(Target_N76251) -> (erlang:get({Target_N76251, '$class'})):setPriority(Target_N76251, ('Thread':'MIN_PRIORITY'() + 1)) end)(erlang:get({This, thread})),
                    (fun(Target_N76302) -> (erlang:get({Target_N76302, '$class'})):start(Target_N76302) end)(erlang:get({This, thread}));
                    false ->
                    (fun(Target_N76102) -> (erlang:get({Target_N76102, '$class'})):putF(Target_N76102, "Runnnable was null", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
                    (fun(Target_N76139) -> (erlang:get({Target_N76139, '$class'})):setVisible(Target_N76139, true) end)(erlang:get({This, noModuleSelectedJDialog})),
                    (fun(Target_N76169) -> (erlang:get({Target_N76169, '$class'})):setLocationRelativeTo(Target_N76169, This) end)(erlang:get({This, noModuleSelectedJDialog}))
                end;
                false ->
                (fun(Target_N75933) -> (erlang:get({Target_N75933, '$class'})):putF(Target_N75933, "InputAutomationModuleInterface was null", This, "startJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N75970) -> (erlang:get({Target_N75970, '$class'})):setVisible(Target_N75970, true) end)(erlang:get({This, noModuleSelectedJDialog})),
                (fun(Target_N76000) -> (erlang:get({Target_N76000, '$class'})):setLocationRelativeTo(Target_N76000, This) end)(erlang:get({This, noModuleSelectedJDialog}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76347) -> (erlang:get({Target_N76347, '$class'})):put(Target_N76347, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "startJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

getInstance() ->
        erlang:get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME')).

destroy() ->
        (fun(Target_N76584) -> (erlang:get({Target_N76584, '$class'})):setVisible(Target_N76584, false) end)(erlang:get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'))).

create(InputAutomationBundleActivatorListenerInterface) ->
        'LogConfigTypeFactory':getInstance(),
        AppUrlGlobals = 'AppUrlGlobals':new(),
        (erlang:get({AppUrlGlobals, '$class'})):setWebappPath(AppUrlGlobals, "G:/mnt/bc/mydev/work_automation/automation/run/"),
        'URLGLOBALS':init(AppUrlGlobals),
        'WebappClassLoaderInfo':setLoader((fun(Target_N76789) -> (erlang:get({Target_N76789, '$class'})):getClassLoader(Target_N76789) end)(erlang:get({AppUrlGlobals, '$class'}))),
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
).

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
        try
            (fun(Target_N77593) -> (erlang:get({Target_N77593, '$class'})):putF(Target_N77593, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onAdd") end)(erlang:get({This, logUtil})),
            (fun(Target_N77645) -> (erlang:get({Target_N77645, '$class'})):add(Target_N77645, (fun(Target_N77670) -> (erlang:get({Target_N77670, '$class'})):getInputRobotInterface(Target_N77670) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77712) -> (erlang:get({Target_N77712, '$class'})):put(Target_N77712, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E) end)(erlang:get({This, logUtil}))
        end
% unreachable Java overload onAdd(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onAdd__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (fun(Target_N77593) -> (erlang:get({Target_N77593, '$class'})):putF(Target_N77593, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onAdd") end)(erlang:get({This, logUtil})),
            (fun(Target_N77645) -> (erlang:get({Target_N77645, '$class'})):add(Target_N77645, (fun(Target_N77670) -> (erlang:get({Target_N77670, '$class'})):getInputRobotInterface(Target_N77670) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77712) -> (erlang:get({Target_N77712, '$class'})):put(Target_N77712, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E) end)(erlang:get({This, logUtil}))
        end.

onAdd__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (fun(Target_N78115) -> (erlang:get({Target_N78115, '$class'})):putF(Target_N78115, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onAdd") end)(erlang:get({This, logUtil})),
            (fun(Target_N78167) -> (erlang:get({Target_N78167, '$class'})):add(Target_N78167, (erlang:get({InputAutomationConfigurationChangeEvent, '$class'})):getInputAutomationModuleConfiguration(InputAutomationConfigurationChangeEvent)) end)(erlang:get({This, inputAutomationModuleConfigurations})),
            (erlang:get({This, '$class'})):init(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78240) -> (erlang:get({Target_N78240, '$class'})):put(Target_N78240, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onAdd", E) end)(erlang:get({This, logUtil}))
        end.

onRemove(This, InputAutomationRobotChangeEvent) ->
        try
            (fun(Target_N77854) -> (erlang:get({Target_N77854, '$class'})):putF(Target_N77854, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onRemove") end)(erlang:get({This, logUtil})),
            (fun(Target_N77906) -> (erlang:get({Target_N77906, '$class'})):add(Target_N77906, (fun(Target_N77931) -> (erlang:get({Target_N77931, '$class'})):getInputRobotInterface(Target_N77931) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77973) -> (erlang:get({Target_N77973, '$class'})):put(Target_N77973, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E) end)(erlang:get({This, logUtil}))
        end
% unreachable Java overload onRemove(InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent) has the same guards as an earlier clause
.

onRemove__LInputAutomationRobotChangeEvent_2(This, InputAutomationRobotChangeEvent) ->
        try
            (fun(Target_N77854) -> (erlang:get({Target_N77854, '$class'})):putF(Target_N77854, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onRemove") end)(erlang:get({This, logUtil})),
            (fun(Target_N77906) -> (erlang:get({Target_N77906, '$class'})):add(Target_N77906, (fun(Target_N77931) -> (erlang:get({Target_N77931, '$class'})):getInputRobotInterface(Target_N77931) end)((erlang:get({InputAutomationRobotChangeEvent, '$class'})):getInputAutomationRobotInterfaceWrapper(InputAutomationRobotChangeEvent))) end)('InputRobotFactory':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77973) -> (erlang:get({Target_N77973, '$class'})):put(Target_N77973, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E) end)(erlang:get({This, logUtil}))
        end.

onRemove__LInputAutomationConfigurationModuleChangeEvent_2(This, InputAutomationConfigurationChangeEvent) ->
        try
            (fun(Target_N78382) -> (erlang:get({Target_N78382, '$class'})):putF(Target_N78382, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "onRemove") end)(erlang:get({This, logUtil})),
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
            (fun(Target_N78890) -> (erlang:get({Target_N78890, '$class'})):put(Target_N78890, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onRemove", E) end)(erlang:get({This, logUtil}))
        end.



