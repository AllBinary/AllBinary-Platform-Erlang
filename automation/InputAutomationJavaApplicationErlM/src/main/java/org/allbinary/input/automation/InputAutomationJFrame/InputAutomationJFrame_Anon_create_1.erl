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

-module('InputAutomationJFrame_Anon_create_1').
-allbinary_package('org.allbinary.input.automation.InputAutomationJFrame').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, inputAutomationBundleActivatorListenerInterface, undefined),
    ok.


new(InputAutomationBundleActivatorListenerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationBundleActivatorListenerInterface),
    This.

'$init'(This, InputAutomationBundleActivatorListenerInterface) ->
        'ARunnable':'$init'(This),
        init_fields(This),
        erlang:put({This, inputAutomationBundleActivatorListenerInterface}, InputAutomationBundleActivatorListenerInterface).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        try
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, "Running", This, erlang:get({CommonStrings, 'RUN'})),
            erlang:put(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME'), 'InputAutomationJFrame':new()),
            (fun(Target_N67392) -> (erlang:get({Target_N67392, '$class'})):addListener(Target_N67392, 'InputAutomationJFrame':getInstance()) end)('InputRobotFactory':getInstance()),
            case (erlang:get({This, inputAutomationBundleActivatorListenerInterface}) =/= undefined) of
                true ->
                (fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):registerAsService(Target_N67463) end)(erlang:get({This, inputAutomationBundleActivatorListenerInterface})),
                (fun(Target_N67483) -> (erlang:get({Target_N67483, '$class'})):useServices(Target_N67483) end)(erlang:get({This, inputAutomationBundleActivatorListenerInterface}));
                false -> ok
            end,
            (fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):setVisible(Target_N67506, true) end)(erlang:get(allbinary_java:static_key('InputAutomationJFrame', 'INPUTAUTOMATION_JFRAME')))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

