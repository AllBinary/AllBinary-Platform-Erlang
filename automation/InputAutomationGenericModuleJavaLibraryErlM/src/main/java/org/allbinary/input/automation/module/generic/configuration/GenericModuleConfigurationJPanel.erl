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
% package org.allbinary.input.automation.module.generic.configuration
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.Insets
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.BorderFactory
% import javax.swing.ButtonGroup
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JRadioButton
% import javax.swing.JScrollPane
% import javax.swing.JTabbedPane
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import javax.swing.event.ListSelectionEvent
% import javax.swing.event.ListSelectionListener
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_3
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_4
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_5
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_6
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_7
% import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel.GenericModuleConfigurationJPanel_Anon_initComponents_8

-module('GenericModuleConfigurationJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GenericModuleConfigurationInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['GenericModuleConfigurationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, stringUtil}, 'StringUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, genericProfiles, undefined),
    allbinary_java:init_field(This, selectedGenericProfile, undefined),
    allbinary_java:init_field(This, blankGenericProfileActionsJPanel, undefined),
    allbinary_java:init_field(This, buttonGroup2, undefined),
    allbinary_java:init_field(This, captureComparisonJCheckBox, undefined),
    allbinary_java:init_field(This, captureMotionAnalysisJCheckBox, undefined),
    allbinary_java:init_field(This, deleteProfileJButton, undefined),
    allbinary_java:init_field(This, genericJTabbedPane, undefined),
    allbinary_java:init_field(This, genericProfilesJList, undefined),
    allbinary_java:init_field(This, genericProfilesJPanel, undefined),
    allbinary_java:init_field(This, genericProfilesJScrollPane, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, newProfileJButton, undefined),
    allbinary_java:init_field(This, newProfileJDialog, undefined),
    allbinary_java:init_field(This, newProfileNameJLabel, undefined),
    allbinary_java:init_field(This, newProfileNameJTextField, undefined),
    allbinary_java:init_field(This, okNewProfileJButton, undefined),
    allbinary_java:init_field(This, savedCaptureJRadioButton, undefined),
    allbinary_java:init_field(This, screenCaptureJRadioButton, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setGenericProfiles(This, 'GenericProfiles':new(erlang:get(allbinary_java:static_key('GenericProfiles', 'DEFAULT_FILE')))),
        (erlang:get({This, '$class'})):selectFirstElement(This).

initComponents(This) ->
        erlang:put({This, newProfileJDialog}, 'JDialog':new()),
        erlang:put({This, okNewProfileJButton}, 'JButton':new()),
        erlang:put({This, newProfileNameJLabel}, 'JLabel':new()),
        erlang:put({This, newProfileNameJTextField}, 'JTextField':new()),
        erlang:put({This, buttonGroup2}, 'ButtonGroup':new()),
        erlang:put({This, genericJTabbedPane}, 'JTabbedPane':new()),
        erlang:put({This, genericProfilesJPanel}, 'JPanel':new()),
        erlang:put({This, genericProfilesJScrollPane}, 'JScrollPane':new()),
        erlang:put({This, genericProfilesJList}, 'JList':new()),
        erlang:put({This, newProfileJButton}, 'JButton':new()),
        erlang:put({This, deleteProfileJButton}, 'JButton':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, screenCaptureJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, savedCaptureJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, captureMotionAnalysisJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, captureComparisonJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, blankGenericProfileActionsJPanel}, 'JPanel':new()),
        (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):setMinimumSize(Target_N67713, 'Dimension':new(250, 150)) end)(erlang:get({This, newProfileJDialog})),
        (fun(Target_N67762) -> (erlang:get({Target_N67762, '$class'})):setResizable(Target_N67762, false) end)(erlang:get({This, newProfileJDialog})),
        (fun(Target_N67792) -> (erlang:get({Target_N67792, '$class'})):setText(Target_N67792, "Ok") end)(erlang:get({This, okNewProfileJButton})),
        (fun(Target_N67822) -> (erlang:get({Target_N67822, '$class'})):addActionListener(Target_N67822, 'GenericModuleConfigurationJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okNewProfileJButton})),
        (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):setText(Target_N67863, "New Profile Name") end)(erlang:get({This, newProfileNameJLabel})),
        NewProfileJDialogLayout = 'GroupLayout':new((fun(Target_N67914) -> (erlang:get({Target_N67914, '$class'})):getContentPane(Target_N67914) end)(erlang:get({This, newProfileJDialog}))),
        (fun(Target_N67954) -> (erlang:get({Target_N67954, '$class'})):setLayout(Target_N67954, NewProfileJDialogLayout) end)((fun(Target_N67961) -> (erlang:get({Target_N67961, '$class'})):getContentPane(Target_N67961) end)(erlang:get({This, newProfileJDialog}))),
        (erlang:get({NewProfileJDialogLayout, '$class'})):setHorizontalGroup(NewProfileJDialogLayout, (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):addGroup(Target_N68013, (fun(Target_N68065) -> (erlang:get({Target_N68065, '$class'})):addContainerGap(Target_N68065, 35, 'Short':'MAX_VALUE'()) end)((fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):addGroup(Target_N68072, (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):addGroup(Target_N68097, (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):addComponent(Target_N68323, erlang:get({This, okNewProfileJButton})) end)((fun(Target_N68330) -> (erlang:get({Target_N68330, '$class'})):addGap(Target_N68330, 100, 100, 100) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N68104) -> (erlang:get({Target_N68104, '$class'})):addGroup(Target_N68104, (fun(Target_N68225) -> (erlang:get({Target_N68225, '$class'})):addComponent(Target_N68225, erlang:get({This, newProfileNameJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 180, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):addGap(Target_N68232, 30, 30, 30) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):addGroup(Target_N68111, (fun(Target_N68163) -> (erlang:get({Target_N68163, '$class'})):addComponent(Target_N68163, erlang:get({This, newProfileNameJLabel})) end)((fun(Target_N68170) -> (erlang:get({Target_N68170, '$class'})):addGap(Target_N68170, 80, 80, 80) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NewProfileJDialogLayout, '$class'})):setVerticalGroup(NewProfileJDialogLayout, (fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):addGroup(Target_N68434, (fun(Target_N68486) -> (erlang:get({Target_N68486, '$class'})):addComponent(Target_N68486, erlang:get({This, okNewProfileJButton})) end)((fun(Target_N68493) -> (erlang:get({Target_N68493, '$class'})):addGap(Target_N68493, 20, 20, 20) end)((fun(Target_N68500) -> (erlang:get({Target_N68500, '$class'})):addComponent(Target_N68500, erlang:get({This, newProfileNameJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):addGap(Target_N68507, 16, 16, 16) end)((fun(Target_N68514) -> (erlang:get({Target_N68514, '$class'})):addComponent(Target_N68514, erlang:get({This, newProfileNameJLabel})) end)((fun(Target_N68521) -> (erlang:get({Target_N68521, '$class'})):addGap(Target_N68521, 10, 10, 10) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))))))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 0)),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(400, 300)),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(700, 700)),
        (fun(Target_N68798) -> (erlang:get({Target_N68798, '$class'})):setToolTipText(Target_N68798, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) end)(erlang:get({This, genericJTabbedPane})),
        (fun(Target_N68843) -> (erlang:get({Target_N68843, '$class'})):setMinimumSize(Target_N68843, 'Dimension':new(800, 600)) end)(erlang:get({This, genericJTabbedPane})),
        (fun(Target_N68892) -> (erlang:get({Target_N68892, '$class'})):setMinimumSize(Target_N68892, 'Dimension':new(400, 300)) end)(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N68941) -> (erlang:get({Target_N68941, '$class'})):setPreferredSize(Target_N68941, 'Dimension':new(0, 0)) end)(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N68990) -> (erlang:get({Target_N68990, '$class'})):addListSelectionListener(Target_N68990, 'GenericModuleConfigurationJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, genericProfilesJList})),
        (fun(Target_N69031) -> (erlang:get({Target_N69031, '$class'})):setViewportView(Target_N69031, erlang:get({This, genericProfilesJList})) end)(erlang:get({This, genericProfilesJScrollPane})),
        (fun(Target_N69068) -> (erlang:get({Target_N69068, '$class'})):setText(Target_N69068, "New") end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N69098) -> (erlang:get({Target_N69098, '$class'})):setToolTipText(Target_N69098, "Creates a new profile") end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N69128) -> (erlang:get({Target_N69128, '$class'})):addActionListener(Target_N69128, 'GenericModuleConfigurationJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N69169) -> (erlang:get({Target_N69169, '$class'})):setText(Target_N69169, "Delete") end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):setToolTipText(Target_N69199, "Deletes the selected profile") end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69229) -> (erlang:get({Target_N69229, '$class'})):addActionListener(Target_N69229, 'GenericModuleConfigurationJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69270) -> (erlang:get({Target_N69270, '$class'})):setPreferredSize(Target_N69270, 'Dimension':new(1000, 100)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N69319) -> (erlang:get({Target_N69319, '$class'})):setText(Target_N69319, "Screen Captures") end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69349) -> (erlang:get({Target_N69349, '$class'})):setToolTipText(Target_N69349, "Records the screen into memory for logical processing") end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69379) -> (erlang:get({Target_N69379, '$class'})):setBorder(Target_N69379, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69440) -> (erlang:get({Target_N69440, '$class'})):setMargin(Target_N69440, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69497) -> (erlang:get({Target_N69497, '$class'})):addActionListener(Target_N69497, 'GenericModuleConfigurationJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69538) -> (erlang:get({Target_N69538, '$class'})):setText(Target_N69538, "Profile Options") end)(erlang:get({This, jLabel1})),
        (fun(Target_N69568) -> (erlang:get({Target_N69568, '$class'})):setText(Target_N69568, "Process From:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N69598) -> (erlang:get({Target_N69598, '$class'})):setText(Target_N69598, "Saved Images") end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69628) -> (erlang:get({Target_N69628, '$class'})):setToolTipText(Target_N69628, "Loads images from files for logical processing.  Usually for debugging your profile actions") end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69658) -> (erlang:get({Target_N69658, '$class'})):setBorder(Target_N69658, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69719) -> (erlang:get({Target_N69719, '$class'})):setMargin(Target_N69719, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69776) -> (erlang:get({Target_N69776, '$class'})):addActionListener(Target_N69776, 'GenericModuleConfigurationJPanel_Anon_initComponents_6':new(This)) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69817) -> (erlang:get({Target_N69817, '$class'})):setText(Target_N69817, "Motion Analysis") end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N69847) -> (erlang:get({Target_N69847, '$class'})):setToolTipText(Target_N69847, "Uses image comparison and contraints to locate moving objects") end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N69877) -> (erlang:get({Target_N69877, '$class'})):setBorder(Target_N69877, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N69938) -> (erlang:get({Target_N69938, '$class'})):setMargin(Target_N69938, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N69995) -> (erlang:get({Target_N69995, '$class'})):addActionListener(Target_N69995, 'GenericModuleConfigurationJPanel_Anon_initComponents_7':new(This)) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N70036) -> (erlang:get({Target_N70036, '$class'})):setText(Target_N70036, "Comparison") end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70066) -> (erlang:get({Target_N70066, '$class'})):setToolTipText(Target_N70066, "Compares the last two input images for multi image logic") end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70096) -> (erlang:get({Target_N70096, '$class'})):setBorder(Target_N70096, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70157) -> (erlang:get({Target_N70157, '$class'})):setMargin(Target_N70157, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70214) -> (erlang:get({Target_N70214, '$class'})):addActionListener(Target_N70214, 'GenericModuleConfigurationJPanel_Anon_initComponents_8':new(This)) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70255) -> (erlang:get({Target_N70255, '$class'})):setText(Target_N70255, "Image Processing:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N70285) -> (erlang:get({Target_N70285, '$class'})):setToolTipText(Target_N70285, "Turns on/off various extended image processing") end)(erlang:get({This, jLabel3})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N70368) -> (erlang:get({Target_N70368, '$class'})):setLayout(Target_N70368, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N70419) -> (erlang:get({Target_N70419, '$class'})):addGroup(Target_N70419, (fun(Target_N70471) -> (erlang:get({Target_N70471, '$class'})):addContainerGap(Target_N70471, 22, 'Short':'MAX_VALUE'()) end)((fun(Target_N70478) -> (erlang:get({Target_N70478, '$class'})):addGroup(Target_N70478, (fun(Target_N70503) -> (erlang:get({Target_N70503, '$class'})):addComponent(Target_N70503, erlang:get({This, jLabel3})) end)((fun(Target_N70510) -> (erlang:get({Target_N70510, '$class'})):addComponent(Target_N70510, erlang:get({This, captureComparisonJCheckBox})) end)((fun(Target_N70517) -> (erlang:get({Target_N70517, '$class'})):addComponent(Target_N70517, erlang:get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N70524) -> (erlang:get({Target_N70524, '$class'})):addComponent(Target_N70524, erlang:get({This, savedCaptureJRadioButton})) end)((fun(Target_N70531) -> (erlang:get({Target_N70531, '$class'})):addComponent(Target_N70531, erlang:get({This, jLabel2})) end)((fun(Target_N70538) -> (erlang:get({Target_N70538, '$class'})):addComponent(Target_N70538, erlang:get({This, jLabel1})) end)((fun(Target_N70545) -> (erlang:get({Target_N70545, '$class'})):addComponent(Target_N70545, erlang:get({This, screenCaptureJRadioButton})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N70730) -> (erlang:get({Target_N70730, '$class'})):addGroup(Target_N70730, (fun(Target_N70782) -> (erlang:get({Target_N70782, '$class'})):addContainerGap(Target_N70782, 106, 'Short':'MAX_VALUE'()) end)((fun(Target_N70789) -> (erlang:get({Target_N70789, '$class'})):addComponent(Target_N70789, erlang:get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N70796) -> (erlang:get({Target_N70796, '$class'})):addPreferredGap(Target_N70796, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70803) -> (erlang:get({Target_N70803, '$class'})):addComponent(Target_N70803, erlang:get({This, captureComparisonJCheckBox})) end)((fun(Target_N70810) -> (erlang:get({Target_N70810, '$class'})):addGap(Target_N70810, 7, 7, 7) end)((fun(Target_N70817) -> (erlang:get({Target_N70817, '$class'})):addComponent(Target_N70817, erlang:get({This, jLabel3})) end)((fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):addPreferredGap(Target_N70824, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70831) -> (erlang:get({Target_N70831, '$class'})):addComponent(Target_N70831, erlang:get({This, savedCaptureJRadioButton})) end)((fun(Target_N70838) -> (erlang:get({Target_N70838, '$class'})):addPreferredGap(Target_N70838, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70845) -> (erlang:get({Target_N70845, '$class'})):addComponent(Target_N70845, erlang:get({This, screenCaptureJRadioButton})) end)((fun(Target_N70852) -> (erlang:get({Target_N70852, '$class'})):addGap(Target_N70852, 7, 7, 7) end)((fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):addComponent(Target_N70859, erlang:get({This, jLabel2})) end)((fun(Target_N70866) -> (erlang:get({Target_N70866, '$class'})):addPreferredGap(Target_N70866, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70873) -> (erlang:get({Target_N70873, '$class'})):addComponent(Target_N70873, erlang:get({This, jLabel1})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))))))))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfilesJPanelLayout = 'GroupLayout':new(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N71209) -> (erlang:get({Target_N71209, '$class'})):setLayout(Target_N71209, GenericProfilesJPanelLayout) end)(erlang:get({This, genericProfilesJPanel})),
        (erlang:get({GenericProfilesJPanelLayout, '$class'})):setHorizontalGroup(GenericProfilesJPanelLayout, (fun(Target_N71260) -> (erlang:get({Target_N71260, '$class'})):addGroup(Target_N71260, (fun(Target_N71312) -> (erlang:get({Target_N71312, '$class'})):addContainerGap(Target_N71312) end)((fun(Target_N71319) -> (erlang:get({Target_N71319, '$class'})):addGroup(Target_N71319, (fun(Target_N71344) -> (erlang:get({Target_N71344, '$class'})):addGroup(Target_N71344, (fun(Target_N71496) -> (erlang:get({Target_N71496, '$class'})):addComponent(Target_N71496, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 119, 'Short':'MAX_VALUE'()) end)((fun(Target_N71503) -> (erlang:get({Target_N71503, '$class'})):addPreferredGap(Target_N71503, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71510) -> (erlang:get({Target_N71510, '$class'})):addComponent(Target_N71510, erlang:get({This, genericProfilesJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((fun(Target_N71351) -> (erlang:get({Target_N71351, '$class'})):addGroup(Target_N71351, (fun(Target_N71403) -> (erlang:get({Target_N71403, '$class'})):addComponent(Target_N71403, erlang:get({This, deleteProfileJButton})) end)((fun(Target_N71410) -> (erlang:get({Target_N71410, '$class'})):addPreferredGap(Target_N71410, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71417) -> (erlang:get({Target_N71417, '$class'})):addComponent(Target_N71417, erlang:get({This, newProfileJButton})) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout)))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({GenericProfilesJPanelLayout, '$class'})):setVerticalGroup(GenericProfilesJPanelLayout, (fun(Target_N71699) -> (erlang:get({Target_N71699, '$class'})):addGroup(Target_N71699, (fun(Target_N71751) -> (erlang:get({Target_N71751, '$class'})):addGroup(Target_N71751, (fun(Target_N71903) -> (erlang:get({Target_N71903, '$class'})):addComponent(Target_N71903, erlang:get({This, genericProfilesJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N71910) -> (erlang:get({Target_N71910, '$class'})):addComponent(Target_N71910, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N71758) -> (erlang:get({Target_N71758, '$class'})):addPreferredGap(Target_N71758, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71765) -> (erlang:get({Target_N71765, '$class'})):addGroup(Target_N71765, (fun(Target_N71790) -> (erlang:get({Target_N71790, '$class'})):addComponent(Target_N71790, erlang:get({This, deleteProfileJButton})) end)((fun(Target_N71797) -> (erlang:get({Target_N71797, '$class'})):addComponent(Target_N71797, erlang:get({This, newProfileJButton})) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N72066) -> (erlang:get({Target_N72066, '$class'})):addTab(Target_N72066, "Profiles", erlang:get({This, genericProfilesJPanel})) end)(erlang:get({This, genericJTabbedPane})),
        BlankGenericProfileActionsJPanelLayout = 'GroupLayout':new(erlang:get({This, blankGenericProfileActionsJPanel})),
        (fun(Target_N72157) -> (erlang:get({Target_N72157, '$class'})):setLayout(Target_N72157, BlankGenericProfileActionsJPanelLayout) end)(erlang:get({This, blankGenericProfileActionsJPanel})),
        (erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72208) -> (erlang:get({Target_N72208, '$class'})):addGap(Target_N72208, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72309) -> (erlang:get({Target_N72309, '$class'})):addGap(Target_N72309, 0, 275, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N72393) -> (erlang:get({Target_N72393, '$class'})):addTab(Target_N72393, "Actions", erlang:get({This, blankGenericProfileActionsJPanel})) end)(erlang:get({This, genericJTabbedPane})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, genericJTabbedPane})).

savedCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (fun(Target_N72494) -> (erlang:get({Target_N72494, '$class'})):isSelected(Target_N72494) end)(erlang:get({This, savedCaptureJRadioButton})) of
                true ->
                (fun(Target_N72521) -> (erlang:get({Target_N72521, '$class'})):putF(Target_N72521, "Selected", This, "savedCaptureJRadioButtonActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N72558) -> (erlang:get({Target_N72558, '$class'})):add(Target_N72558, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72600) -> (erlang:get({Target_N72600, '$class'})):remove(Target_N72600, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72642) -> (erlang:get({Target_N72642, '$class'})):setSelected(Target_N72642, false) end)(erlang:get({This, screenCaptureJRadioButton})),
                (fun(Target_N72672) -> (erlang:get({Target_N72672, '$class'})):save(Target_N72672) end)((erlang:get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72714) -> (erlang:get({Target_N72714, '$class'})):put(Target_N72714, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "savedCaptureJRadioButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

screenCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (fun(Target_N72867) -> (erlang:get({Target_N72867, '$class'})):isSelected(Target_N72867) end)(erlang:get({This, screenCaptureJRadioButton})) of
                true ->
                (fun(Target_N72894) -> (erlang:get({Target_N72894, '$class'})):putF(Target_N72894, "Selected", This, "screenCaptureJRadioButtonActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N72931) -> (erlang:get({Target_N72931, '$class'})):add(Target_N72931, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72973) -> (erlang:get({Target_N72973, '$class'})):remove(Target_N72973, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N73015) -> (erlang:get({Target_N73015, '$class'})):setSelected(Target_N73015, false) end)(erlang:get({This, savedCaptureJRadioButton})),
                (fun(Target_N73045) -> (erlang:get({Target_N73045, '$class'})):save(Target_N73045) end)((erlang:get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73087) -> (erlang:get({Target_N73087, '$class'})):put(Target_N73087, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "screenCaptureJRadioButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

captureMotionAnalysisJCheckBoxActionPerformed(This, Evt) ->
        try
            case (fun(Target_N73240) -> (erlang:get({Target_N73240, '$class'})):isSelected(Target_N73240) end)(erlang:get({This, captureMotionAnalysisJCheckBox})) of
                true ->
                (fun(Target_N73316) -> (erlang:get({Target_N73316, '$class'})):add(Target_N73316, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73267) -> (erlang:get({Target_N73267, '$class'})):remove(Target_N73267, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73361) -> (erlang:get({Target_N73361, '$class'})):save(Target_N73361) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73400) -> (erlang:get({Target_N73400, '$class'})):put(Target_N73400, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

captureComparisonJCheckBoxActionPerformed(This, Evt) ->
        try
            case (fun(Target_N73553) -> (erlang:get({Target_N73553, '$class'})):isSelected(Target_N73553) end)(erlang:get({This, captureComparisonJCheckBox})) of
                true ->
                (fun(Target_N73629) -> (erlang:get({Target_N73629, '$class'})):add(Target_N73629, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73580) -> (erlang:get({Target_N73580, '$class'})):remove(Target_N73580, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73674) -> (erlang:get({Target_N73674, '$class'})):save(Target_N73674) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73713) -> (erlang:get({Target_N73713, '$class'})):put(Target_N73713, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateProfileUI(This, ProfileNameString) when (is_list(ProfileNameString) orelse ProfileNameString =:= undefined) ->
        (fun(Target_N73858) -> (erlang:get({Target_N73858, '$class'})):removeAll(Target_N73858) end)((erlang:get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
        case (ProfileNameString =/= undefined) of
            true ->
            GenericProfileActionsJPanel = 'GenericProfileActionsJPanel':new(),
            (erlang:get({This, '$class'})):setSelectedGenericProfile(This, (fun(Target_N74000) -> (erlang:get({Target_N74000, '$class'})):get(Target_N74000, ProfileNameString) end)((erlang:get({This, '$class'})):getGenericProfiles(This))),
            (fun(Target_N74040) -> (erlang:get({Target_N74040, '$class'})):setGenericProfileActions(Target_N74040, 'GenericProfileActions':new(GenericProfileActionsJPanel, ProfileNameString)) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
            (erlang:get({GenericProfileActionsJPanel, '$class'})):setGenericProfileActions(GenericProfileActionsJPanel, (fun(Target_N74114) -> (erlang:get({Target_N74114, '$class'})):getGenericProfileActions(Target_N74114) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))),
            (erlang:get({GenericProfileActionsJPanel, '$class'})):selectFirstElement(GenericProfileActionsJPanel),
            Layout = (fun(Target_N74174) -> (erlang:get({Target_N74174, '$class'})):getLayout(Target_N74174) end)((erlang:get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
            (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74238) -> (erlang:get({Target_N74238, '$class'})):addComponent(Target_N74238, GenericProfileActionsJPanel, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74245) -> (erlang:get({Target_N74245, '$class'})):addGap(Target_N74245, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74406) -> (erlang:get({Target_N74406, '$class'})):addComponent(Target_N74406, GenericProfileActionsJPanel, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74413) -> (erlang:get({Target_N74413, '$class'})):addGap(Target_N74413, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({This, '$class'})):updateProfileOptions(This),
            (fun(Target_N74576) -> (erlang:get({Target_N74576, '$class'})):putF(Target_N74576, "Setting Configuration Profile JPanel", This, "updateProfileUI") end)(erlang:get({This, logUtil}));
            false ->
            (fun(Target_N73905) -> (erlang:get({Target_N73905, '$class'})):putF(Target_N73905, "Null Configuration Profile", This, "updateProfileUI") end)(erlang:get({This, logUtil}))
        end;
updateProfileUI(This, Argument1) ->
    'JPanel':updateProfileUI(This, Argument1).

% throws Exception
selectFirstElement(This) ->
        (fun(Target_N74676) -> (erlang:get({Target_N74676, '$class'})):setModel(Target_N74676, (fun(Target_N74696) -> (erlang:get({Target_N74696, '$class'})):getListModel(Target_N74696) end)((fun(Target_N74703) -> (erlang:get({Target_N74703, '$class'})):getDefaultListModelHelper(Target_N74703) end)((erlang:get({This, '$class'})):getGenericProfiles(This)))) end)(erlang:get({This, genericProfilesJList})),
        case ((fun(Target_N74733) -> (erlang:get({Target_N74733, '$class'})):getSize(Target_N74733) end)((fun(Target_N74740) -> (erlang:get({Target_N74740, '$class'})):getModel(Target_N74740) end)(erlang:get({This, genericProfilesJList}))) > 0) of
            true ->
            (fun(Target_N74773) -> (erlang:get({Target_N74773, '$class'})):setSelectedValue(Target_N74773, (fun(Target_N74793) -> (erlang:get({Target_N74793, '$class'})):getElementAt(Target_N74793, 0) end)((fun(Target_N74800) -> (erlang:get({Target_N74800, '$class'})):getModel(Target_N74800) end)(erlang:get({This, genericProfilesJList}))), true) end)(erlang:get({This, genericProfilesJList})),
            (erlang:get({This, '$class'})):updateProfileUI(This, (fun(Target_N74852) -> (erlang:get({Target_N74852, '$class'})):getElementAt(Target_N74852, 0) end)((fun(Target_N74859) -> (erlang:get({Target_N74859, '$class'})):getModel(Target_N74859) end)(erlang:get({This, genericProfilesJList}))));
            false -> ok
        end.

% throws Exception
updateProfileOptions(This) ->
        (fun(Target_N74940) -> (erlang:get({Target_N74940, '$class'})):putF(Target_N74940, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
        GenericProfile = (erlang:get({This, '$class'})):getSelectedGenericProfile(This),
        Vector = (erlang:get({GenericProfile, '$class'})):getGenericProfileDataWorkerTypeVector(GenericProfile),
        (fun(Target_N75073) -> (erlang:get({Target_N75073, '$class'})):setSelected(Target_N75073, false) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N75103) -> (erlang:get({Target_N75103, '$class'})):setSelected(Target_N75103, false) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N75133) -> (erlang:get({Target_N75133, '$class'})):setSelected(Target_N75133, false) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N75163) -> (erlang:get({Target_N75163, '$class'})):setSelected(Target_N75163, false) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            GenericProfileDataWorkerType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (fun(Target_N75313) -> (erlang:get({Target_N75313, '$class'})):putF(Target_N75313, allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({GenericProfile, '$class'})):getName(GenericProfile), " has GenericProfileDataWorkerType: "]), (erlang:get({GenericProfileDataWorkerType, '$class'})):toString(GenericProfileDataWorkerType)]), This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
            case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) of
                true ->
                (fun(Target_N75750) -> (erlang:get({Target_N75750, '$class'})):putF(Target_N75750, "Screen Capture Selected", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75787) -> (erlang:get({Target_N75787, '$class'})):setSelected(Target_N75787, true) end)(erlang:get({This, screenCaptureJRadioButton}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) of
                true ->
                (fun(Target_N75675) -> (erlang:get({Target_N75675, '$class'})):putF(Target_N75675, "Saved Capture Selected", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75712) -> (erlang:get({Target_N75712, '$class'})):setSelected(Target_N75712, true) end)(erlang:get({This, savedCaptureJRadioButton}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) of
                true ->
                (fun(Target_N75600) -> (erlang:get({Target_N75600, '$class'})):putF(Target_N75600, "Checking Comparison Box", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75637) -> (erlang:get({Target_N75637, '$class'})):setSelected(Target_N75637, true) end)(erlang:get({This, captureComparisonJCheckBox}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) of
                true ->
                (fun(Target_N75525) -> (erlang:get({Target_N75525, '$class'})):putF(Target_N75525, "Checking Motion Box", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75562) -> (erlang:get({Target_N75562, '$class'})):setSelected(Target_N75562, true) end)(erlang:get({This, captureMotionAnalysisJCheckBox}));
                false -> ok
            end
            end
            end
            end
        end, lists:seq(0, Size - 1)),
        case ((not (fun(Target_N75894) -> (erlang:get({Target_N75894, '$class'})):isSelected(Target_N75894) end)(erlang:get({This, screenCaptureJRadioButton}))) andalso (not (fun(Target_N75918) -> (erlang:get({Target_N75918, '$class'})):isSelected(Target_N75918) end)(erlang:get({This, savedCaptureJRadioButton})))) of
            true ->
            (fun(Target_N75947) -> (erlang:get({Target_N75947, '$class'})):setSelected(Target_N75947, true) end)(erlang:get({This, screenCaptureJRadioButton})),
            (fun(Target_N75977) -> (erlang:get({Target_N75977, '$class'})):add(Target_N75977, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
            false -> ok
        end,
        (fun(Target_N76022) -> (erlang:get({Target_N76022, '$class'})):putF(Target_N76022, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, "updateProfileOptions") end)(erlang:get({This, logUtil})).

getBlankGenericProfileActionsJPanel(This) ->
        erlang:get({This, blankGenericProfileActionsJPanel}).

setBlankGenericProfileActionsJPanel(This, BlankGenericProfileActionsJPanel) ->
        erlang:put({This, blankGenericProfileActionsJPanel}, BlankGenericProfileActionsJPanel).

getGenericProfiles(This) ->
        erlang:get({This, genericProfiles}).

setGenericProfiles(This, GenericProfiles) ->
        erlang:put({This, genericProfiles}, GenericProfiles).

getSelectedGenericProfile(This) ->
        erlang:get({This, selectedGenericProfile}).

setSelectedGenericProfile(This, SelectedGenericProfile) ->
        erlang:put({This, selectedGenericProfile}, SelectedGenericProfile).

genericProfilesJListValueChanged(This, Evt) ->
        try
            ProfileNameString = (fun(Target_N76483) -> (erlang:get({Target_N76483, '$class'})):getSelectedValue(Target_N76483) end)(erlang:get({This, genericProfilesJList})),
            (erlang:get({This, '$class'})):updateProfileUI(This, ProfileNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76572) -> (erlang:get({Target_N76572, '$class'})):put(Target_N76572, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfilesJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

deleteProfileJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (fun(Target_N76729) -> (erlang:get({Target_N76729, '$class'})):getSelectedValues(Target_N76729) end)(erlang:get({This, genericProfilesJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N76839) -> (erlang:get({Target_N76839, '$class'})):remove(Target_N76839, NextSelectedValueString) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (erlang:get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76978) -> (erlang:get({Target_N76978, '$class'})):put(Target_N76978, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteProfileJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

okNewProfileJButtonActionPerformed(This, Evt) ->
        try
            NewProfileName = (fun(Target_N77139) -> (erlang:get({Target_N77139, '$class'})):getText(Target_N77139) end)(erlang:get({This, newProfileNameJTextField})),
            (fun(Target_N77177) -> (erlang:get({Target_N77177, '$class'})):add(Target_N77177, NewProfileName) end)((erlang:get({This, '$class'})):getGenericProfiles(This)),
            (fun(Target_N77211) -> (erlang:get({Target_N77211, '$class'})):setModel(Target_N77211, (fun(Target_N77231) -> (erlang:get({Target_N77231, '$class'})):getListModel(Target_N77231) end)((fun(Target_N77238) -> (erlang:get({Target_N77238, '$class'})):getDefaultListModelHelper(Target_N77238) end)((erlang:get({This, '$class'})):getGenericProfiles(This)))) end)(erlang:get({This, genericProfilesJList})),
            (fun(Target_N77264) -> (erlang:get({Target_N77264, '$class'})):setSelectedValue(Target_N77264, NewProfileName, true) end)(erlang:get({This, genericProfilesJList})),
            (fun(Target_N77302) -> (erlang:get({Target_N77302, '$class'})):setVisible(Target_N77302, false) end)(erlang:get({This, newProfileJDialog})),
            (erlang:get({This, '$class'})):updateProfileUI(This, NewProfileName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77374) -> (erlang:get({Target_N77374, '$class'})):put(Target_N77374, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

newProfileJButtonActionPerformed(This, Evt) ->
        (fun(Target_N77519) -> (erlang:get({Target_N77519, '$class'})):setVisible(Target_N77519, true) end)(erlang:get({This, newProfileJDialog})).

