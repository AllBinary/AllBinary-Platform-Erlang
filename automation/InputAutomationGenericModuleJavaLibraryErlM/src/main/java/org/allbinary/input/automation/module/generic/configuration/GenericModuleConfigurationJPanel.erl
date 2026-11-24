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

-module('GenericModuleConfigurationJPanel').
-allbinary_package('org.allbinary.input.automation.module.generic.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GenericModuleConfigurationInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['GenericModuleConfigurationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, stringUtil}, 'StringUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (get({This, '$class'})):setGenericProfiles(This, 'GenericProfiles':new(get(allbinary_java:static_key('GenericProfiles', 'DEFAULT_FILE')))),
        (get({This, '$class'})):selectFirstElement(This).

initComponents(This) ->
        put({This, newProfileJDialog}, 'JDialog':new()),
        put({This, okNewProfileJButton}, 'JButton':new()),
        put({This, newProfileNameJLabel}, 'JLabel':new()),
        put({This, newProfileNameJTextField}, 'JTextField':new()),
        put({This, buttonGroup2}, 'ButtonGroup':new()),
        put({This, genericJTabbedPane}, 'JTabbedPane':new()),
        put({This, genericProfilesJPanel}, 'JPanel':new()),
        put({This, genericProfilesJScrollPane}, 'JScrollPane':new()),
        put({This, genericProfilesJList}, 'JList':new()),
        put({This, newProfileJButton}, 'JButton':new()),
        put({This, deleteProfileJButton}, 'JButton':new()),
        put({This, jPanel1}, 'JPanel':new()),
        put({This, screenCaptureJRadioButton}, 'JRadioButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, savedCaptureJRadioButton}, 'JRadioButton':new()),
        put({This, captureMotionAnalysisJCheckBox}, 'JCheckBox':new()),
        put({This, captureComparisonJCheckBox}, 'JCheckBox':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, blankGenericProfileActionsJPanel}, 'JPanel':new()),
        (get({get({This, newProfileJDialog}), '$class'})):setMinimumSize(get({This, newProfileJDialog}), 'Dimension':new(250, 150)),
        (get({get({This, newProfileJDialog}), '$class'})):setResizable(get({This, newProfileJDialog}), false),
        (get({get({This, okNewProfileJButton}), '$class'})):setText(get({This, okNewProfileJButton}), "Ok"),
        (get({get({This, okNewProfileJButton}), '$class'})):addActionListener(get({This, okNewProfileJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, newProfileNameJLabel}), '$class'})):setText(get({This, newProfileNameJLabel}), "New Profile Name"),
        NewProfileJDialogLayout = 'GroupLayout':new((get({get({This, newProfileJDialog}), '$class'})):getContentPane(get({This, newProfileJDialog}))),
        (fun(Target_N67746) -> (get({Target_N67746, '$class'})):setLayout(Target_N67746, NewProfileJDialogLayout) end)((get({get({This, newProfileJDialog}), '$class'})):getContentPane(get({This, newProfileJDialog}))),
        (get({NewProfileJDialogLayout, '$class'})):setHorizontalGroup(NewProfileJDialogLayout, (fun(Target_N67805) -> (get({Target_N67805, '$class'})):addGroup(Target_N67805, (fun(Target_N67857) -> (get({Target_N67857, '$class'})):addContainerGap(Target_N67857, 35, 'Short':'MAX_VALUE'()) end)((fun(Target_N67864) -> (get({Target_N67864, '$class'})):addGroup(Target_N67864, (fun(Target_N67889) -> (get({Target_N67889, '$class'})):addGroup(Target_N67889, (fun(Target_N68115) -> (get({Target_N68115, '$class'})):addComponent(Target_N68115, get({This, okNewProfileJButton})) end)((fun(Target_N68122) -> (get({Target_N68122, '$class'})):addGap(Target_N68122, 100, 100, 100) end)((get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N67896) -> (get({Target_N67896, '$class'})):addGroup(Target_N67896, (fun(Target_N68017) -> (get({Target_N68017, '$class'})):addComponent(Target_N68017, get({This, newProfileNameJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 180, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68024) -> (get({Target_N68024, '$class'})):addGap(Target_N68024, 30, 30, 30) end)((get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N67903) -> (get({Target_N67903, '$class'})):addGroup(Target_N67903, (fun(Target_N67955) -> (get({Target_N67955, '$class'})):addComponent(Target_N67955, get({This, newProfileNameJLabel})) end)((fun(Target_N67962) -> (get({Target_N67962, '$class'})):addGap(Target_N67962, 80, 80, 80) end)((get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({NewProfileJDialogLayout, '$class'})):setVerticalGroup(NewProfileJDialogLayout, (fun(Target_N68226) -> (get({Target_N68226, '$class'})):addGroup(Target_N68226, (fun(Target_N68278) -> (get({Target_N68278, '$class'})):addComponent(Target_N68278, get({This, okNewProfileJButton})) end)((fun(Target_N68285) -> (get({Target_N68285, '$class'})):addGap(Target_N68285, 20, 20, 20) end)((fun(Target_N68292) -> (get({Target_N68292, '$class'})):addComponent(Target_N68292, get({This, newProfileNameJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68299) -> (get({Target_N68299, '$class'})):addGap(Target_N68299, 16, 16, 16) end)((fun(Target_N68306) -> (get({Target_N68306, '$class'})):addComponent(Target_N68306, get({This, newProfileNameJLabel})) end)((fun(Target_N68313) -> (get({Target_N68313, '$class'})):addGap(Target_N68313, 10, 10, 10) end)((get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))))))) end)((get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 0)),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(400, 300)),
        (get({This, '$class'})):setPreferredSize(This, 'Dimension':new(700, 700)),
        (get({get({This, genericJTabbedPane}), '$class'})):setToolTipText(get({This, genericJTabbedPane}), get({get({This, stringUtil}), 'EMPTY_STRING'})),
        (get({get({This, genericJTabbedPane}), '$class'})):setMinimumSize(get({This, genericJTabbedPane}), 'Dimension':new(800, 600)),
        (get({get({This, genericProfilesJPanel}), '$class'})):setMinimumSize(get({This, genericProfilesJPanel}), 'Dimension':new(400, 300)),
        (get({get({This, genericProfilesJPanel}), '$class'})):setPreferredSize(get({This, genericProfilesJPanel}), 'Dimension':new(0, 0)),
        (get({get({This, genericProfilesJList}), '$class'})):addListSelectionListener(get({This, genericProfilesJList}), 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
),
        (get({get({This, genericProfilesJScrollPane}), '$class'})):setViewportView(get({This, genericProfilesJScrollPane}), get({This, genericProfilesJList})),
        (get({get({This, newProfileJButton}), '$class'})):setText(get({This, newProfileJButton}), "New"),
        (get({get({This, newProfileJButton}), '$class'})):setToolTipText(get({This, newProfileJButton}), "Creates a new profile"),
        (get({get({This, newProfileJButton}), '$class'})):addActionListener(get({This, newProfileJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, deleteProfileJButton}), '$class'})):setText(get({This, deleteProfileJButton}), "Delete"),
        (get({get({This, deleteProfileJButton}), '$class'})):setToolTipText(get({This, deleteProfileJButton}), "Deletes the selected profile"),
        (get({get({This, deleteProfileJButton}), '$class'})):addActionListener(get({This, deleteProfileJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jPanel1}), '$class'})):setPreferredSize(get({This, jPanel1}), 'Dimension':new(1000, 100)),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):setText(get({This, screenCaptureJRadioButton}), "Screen Captures"),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):setToolTipText(get({This, screenCaptureJRadioButton}), "Records the screen into memory for logical processing"),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):setBorder(get({This, screenCaptureJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):setMargin(get({This, screenCaptureJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):addActionListener(get({This, screenCaptureJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Profile Options"),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Process From:"),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):setText(get({This, savedCaptureJRadioButton}), "Saved Images"),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):setToolTipText(get({This, savedCaptureJRadioButton}), "Loads images from files for logical processing.  Usually for debugging your profile actions"),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):setBorder(get({This, savedCaptureJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):setMargin(get({This, savedCaptureJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):addActionListener(get({This, savedCaptureJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setText(get({This, captureMotionAnalysisJCheckBox}), "Motion Analysis"),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setToolTipText(get({This, captureMotionAnalysisJCheckBox}), "Uses image comparison and contraints to locate moving objects"),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setBorder(get({This, captureMotionAnalysisJCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setMargin(get({This, captureMotionAnalysisJCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):addActionListener(get({This, captureMotionAnalysisJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):setText(get({This, captureComparisonJCheckBox}), "Comparison"),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):setToolTipText(get({This, captureComparisonJCheckBox}), "Compares the last two input images for multi image logic"),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):setBorder(get({This, captureComparisonJCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):setMargin(get({This, captureComparisonJCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):addActionListener(get({This, captureComparisonJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Image Processing:"),
        (get({get({This, jLabel3}), '$class'})):setToolTipText(get({This, jLabel3}), "Turns on/off various extended image processing"),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N70687) -> (get({Target_N70687, '$class'})):addGroup(Target_N70687, (fun(Target_N70739) -> (get({Target_N70739, '$class'})):addContainerGap(Target_N70739, 22, 'Short':'MAX_VALUE'()) end)((fun(Target_N70746) -> (get({Target_N70746, '$class'})):addGroup(Target_N70746, (fun(Target_N70771) -> (get({Target_N70771, '$class'})):addComponent(Target_N70771, get({This, jLabel3})) end)((fun(Target_N70778) -> (get({Target_N70778, '$class'})):addComponent(Target_N70778, get({This, captureComparisonJCheckBox})) end)((fun(Target_N70785) -> (get({Target_N70785, '$class'})):addComponent(Target_N70785, get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N70792) -> (get({Target_N70792, '$class'})):addComponent(Target_N70792, get({This, savedCaptureJRadioButton})) end)((fun(Target_N70799) -> (get({Target_N70799, '$class'})):addComponent(Target_N70799, get({This, jLabel2})) end)((fun(Target_N70806) -> (get({Target_N70806, '$class'})):addComponent(Target_N70806, get({This, jLabel1})) end)((fun(Target_N70813) -> (get({Target_N70813, '$class'})):addComponent(Target_N70813, get({This, screenCaptureJRadioButton})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))))) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N70998) -> (get({Target_N70998, '$class'})):addGroup(Target_N70998, (fun(Target_N71050) -> (get({Target_N71050, '$class'})):addContainerGap(Target_N71050, 106, 'Short':'MAX_VALUE'()) end)((fun(Target_N71057) -> (get({Target_N71057, '$class'})):addComponent(Target_N71057, get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N71064) -> (get({Target_N71064, '$class'})):addPreferredGap(Target_N71064, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71071) -> (get({Target_N71071, '$class'})):addComponent(Target_N71071, get({This, captureComparisonJCheckBox})) end)((fun(Target_N71078) -> (get({Target_N71078, '$class'})):addGap(Target_N71078, 7, 7, 7) end)((fun(Target_N71085) -> (get({Target_N71085, '$class'})):addComponent(Target_N71085, get({This, jLabel3})) end)((fun(Target_N71092) -> (get({Target_N71092, '$class'})):addPreferredGap(Target_N71092, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71099) -> (get({Target_N71099, '$class'})):addComponent(Target_N71099, get({This, savedCaptureJRadioButton})) end)((fun(Target_N71106) -> (get({Target_N71106, '$class'})):addPreferredGap(Target_N71106, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71113) -> (get({Target_N71113, '$class'})):addComponent(Target_N71113, get({This, screenCaptureJRadioButton})) end)((fun(Target_N71120) -> (get({Target_N71120, '$class'})):addGap(Target_N71120, 7, 7, 7) end)((fun(Target_N71127) -> (get({Target_N71127, '$class'})):addComponent(Target_N71127, get({This, jLabel2})) end)((fun(Target_N71134) -> (get({Target_N71134, '$class'})):addPreferredGap(Target_N71134, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71141) -> (get({Target_N71141, '$class'})):addComponent(Target_N71141, get({This, jLabel1})) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))))))))))))))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfilesJPanelLayout = 'GroupLayout':new(get({This, genericProfilesJPanel})),
        (get({get({This, genericProfilesJPanel}), '$class'})):setLayout(get({This, genericProfilesJPanel}), GenericProfilesJPanelLayout),
        (get({GenericProfilesJPanelLayout, '$class'})):setHorizontalGroup(GenericProfilesJPanelLayout, (fun(Target_N71528) -> (get({Target_N71528, '$class'})):addGroup(Target_N71528, (fun(Target_N71580) -> (get({Target_N71580, '$class'})):addContainerGap(Target_N71580) end)((fun(Target_N71587) -> (get({Target_N71587, '$class'})):addGroup(Target_N71587, (fun(Target_N71612) -> (get({Target_N71612, '$class'})):addGroup(Target_N71612, (fun(Target_N71764) -> (get({Target_N71764, '$class'})):addComponent(Target_N71764, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 119, 'Short':'MAX_VALUE'()) end)((fun(Target_N71771) -> (get({Target_N71771, '$class'})):addPreferredGap(Target_N71771, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71778) -> (get({Target_N71778, '$class'})):addComponent(Target_N71778, get({This, genericProfilesJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((fun(Target_N71619) -> (get({Target_N71619, '$class'})):addGroup(Target_N71619, (fun(Target_N71671) -> (get({Target_N71671, '$class'})):addComponent(Target_N71671, get({This, deleteProfileJButton})) end)((fun(Target_N71678) -> (get({Target_N71678, '$class'})):addPreferredGap(Target_N71678, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71685) -> (get({Target_N71685, '$class'})):addComponent(Target_N71685, get({This, newProfileJButton})) end)((get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout)))) end)((get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({GenericProfilesJPanelLayout, '$class'})):setVerticalGroup(GenericProfilesJPanelLayout, (fun(Target_N71967) -> (get({Target_N71967, '$class'})):addGroup(Target_N71967, (fun(Target_N72019) -> (get({Target_N72019, '$class'})):addGroup(Target_N72019, (fun(Target_N72171) -> (get({Target_N72171, '$class'})):addComponent(Target_N72171, get({This, genericProfilesJScrollPane}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N72178) -> (get({Target_N72178, '$class'})):addComponent(Target_N72178, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72026) -> (get({Target_N72026, '$class'})):addPreferredGap(Target_N72026, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72033) -> (get({Target_N72033, '$class'})):addGroup(Target_N72033, (fun(Target_N72058) -> (get({Target_N72058, '$class'})):addComponent(Target_N72058, get({This, deleteProfileJButton})) end)((fun(Target_N72065) -> (get({Target_N72065, '$class'})):addComponent(Target_N72065, get({This, newProfileJButton})) end)((get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, genericJTabbedPane}), '$class'})):addTab(get({This, genericJTabbedPane}), "Profiles", get({This, genericProfilesJPanel})),
        BlankGenericProfileActionsJPanelLayout = 'GroupLayout':new(get({This, blankGenericProfileActionsJPanel})),
        (get({get({This, blankGenericProfileActionsJPanel}), '$class'})):setLayout(get({This, blankGenericProfileActionsJPanel}), BlankGenericProfileActionsJPanelLayout),
        (get({BlankGenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72476) -> (get({Target_N72476, '$class'})):addGap(Target_N72476, 0, 395, 'Short':'MAX_VALUE'()) end)((get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({BlankGenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72577) -> (get({Target_N72577, '$class'})):addGap(Target_N72577, 0, 275, 'Short':'MAX_VALUE'()) end)((get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, genericJTabbedPane}), '$class'})):addTab(get({This, genericJTabbedPane}), "Actions", get({This, blankGenericProfileActionsJPanel})),
        (get({This, '$class'})):add(This, get({This, genericJTabbedPane})).

savedCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (get({get({This, savedCaptureJRadioButton}), '$class'})):isSelected(get({This, savedCaptureJRadioButton})) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Selected", This, "savedCaptureJRadioButtonActionPerformed"),
                (fun(Target_N72826) -> (get({Target_N72826, '$class'})):add(Target_N72826, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72868) -> (get({Target_N72868, '$class'})):remove(Target_N72868, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((get({This, '$class'})):getSelectedGenericProfile(This)),
                (get({get({This, screenCaptureJRadioButton}), '$class'})):setSelected(get({This, screenCaptureJRadioButton}), false),
                (fun(Target_N72940) -> (get({Target_N72940, '$class'})):save(Target_N72940) end)((get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "savedCaptureJRadioButtonActionPerformed", E)
        end.

screenCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (get({get({This, screenCaptureJRadioButton}), '$class'})):isSelected(get({This, screenCaptureJRadioButton})) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Selected", This, "screenCaptureJRadioButtonActionPerformed"),
                (fun(Target_N73199) -> (get({Target_N73199, '$class'})):add(Target_N73199, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N73241) -> (get({Target_N73241, '$class'})):remove(Target_N73241, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((get({This, '$class'})):getSelectedGenericProfile(This)),
                (get({get({This, savedCaptureJRadioButton}), '$class'})):setSelected(get({This, savedCaptureJRadioButton}), false),
                (fun(Target_N73313) -> (get({Target_N73313, '$class'})):save(Target_N73313) end)((get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "screenCaptureJRadioButtonActionPerformed", E)
        end.

captureMotionAnalysisJCheckBoxActionPerformed(This, Evt) ->
        try
            case (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):isSelected(get({This, captureMotionAnalysisJCheckBox})) of
                true ->
                (fun(Target_N73584) -> (get({Target_N73584, '$class'})):add(Target_N73584, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73535) -> (get({Target_N73535, '$class'})):remove(Target_N73535, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73629) -> (get({Target_N73629, '$class'})):save(Target_N73629) end)((get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E)
        end.

captureComparisonJCheckBoxActionPerformed(This, Evt) ->
        try
            case (get({get({This, captureComparisonJCheckBox}), '$class'})):isSelected(get({This, captureComparisonJCheckBox})) of
                true ->
                (fun(Target_N73897) -> (get({Target_N73897, '$class'})):add(Target_N73897, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73848) -> (get({Target_N73848, '$class'})):remove(Target_N73848, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73942) -> (get({Target_N73942, '$class'})):save(Target_N73942) end)((get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E)
        end.

% throws Exception
updateProfileUI(This, ProfileNameString) when (is_list(ProfileNameString) orelse ProfileNameString =:= undefined) ->
        (fun(Target_N74126) -> (get({Target_N74126, '$class'})):removeAll(Target_N74126) end)((get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
        case (ProfileNameString =/= undefined) of
            true ->
            GenericProfileActionsJPanel = 'GenericProfileActionsJPanel':new(),
            (get({This, '$class'})):setSelectedGenericProfile(This, (fun(Target_N74268) -> (get({Target_N74268, '$class'})):get(Target_N74268, ProfileNameString) end)((get({This, '$class'})):getGenericProfiles(This))),
            (fun(Target_N74308) -> (get({Target_N74308, '$class'})):setGenericProfileActions(Target_N74308, 'GenericProfileActions':new(GenericProfileActionsJPanel, ProfileNameString)) end)((get({This, '$class'})):getSelectedGenericProfile(This)),
            (get({GenericProfileActionsJPanel, '$class'})):setGenericProfileActions(GenericProfileActionsJPanel, (fun(Target_N74382) -> (get({Target_N74382, '$class'})):getGenericProfileActions(Target_N74382) end)((get({This, '$class'})):getSelectedGenericProfile(This))),
            (get({GenericProfileActionsJPanel, '$class'})):selectFirstElement(GenericProfileActionsJPanel),
            Layout = (fun(Target_N74442) -> (get({Target_N74442, '$class'})):getLayout(Target_N74442) end)((get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
            (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74506) -> (get({Target_N74506, '$class'})):addComponent(Target_N74506, GenericProfileActionsJPanel, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74513) -> (get({Target_N74513, '$class'})):addGap(Target_N74513, 0, 395, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74674) -> (get({Target_N74674, '$class'})):addComponent(Target_N74674, GenericProfileActionsJPanel, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74681) -> (get({Target_N74681, '$class'})):addGap(Target_N74681, 0, 256, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (get({This, '$class'})):updateProfileOptions(This),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Setting Configuration Profile JPanel", This, "updateProfileUI");
            false ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Null Configuration Profile", This, "updateProfileUI")
        end;
updateProfileUI(This, Argument1) ->
    'JPanel':updateProfileUI(This, Argument1).

% throws Exception
selectFirstElement(This) ->
        (get({get({This, genericProfilesJList}), '$class'})):setModel(get({This, genericProfilesJList}), (fun(Target_N74964) -> (get({Target_N74964, '$class'})):getListModel(Target_N74964) end)((fun(Target_N74971) -> (get({Target_N74971, '$class'})):getDefaultListModelHelper(Target_N74971) end)((get({This, '$class'})):getGenericProfiles(This)))),
        case ((fun(Target_N75001) -> (get({Target_N75001, '$class'})):getSize(Target_N75001) end)((get({get({This, genericProfilesJList}), '$class'})):getModel(get({This, genericProfilesJList}))) > 0) of
            true ->
            (get({get({This, genericProfilesJList}), '$class'})):setSelectedValue(get({This, genericProfilesJList}), (fun(Target_N75061) -> (get({Target_N75061, '$class'})):getElementAt(Target_N75061, 0) end)((get({get({This, genericProfilesJList}), '$class'})):getModel(get({This, genericProfilesJList}))), true),
            (get({This, '$class'})):updateProfileUI(This, (fun(Target_N75120) -> (get({Target_N75120, '$class'})):getElementAt(Target_N75120, 0) end)((get({get({This, genericProfilesJList}), '$class'})):getModel(get({This, genericProfilesJList}))));
            false -> ok
        end.

% throws Exception
updateProfileOptions(This) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "updateProfileOptions"),
        GenericProfile = (get({This, '$class'})):getSelectedGenericProfile(This),
        Vector = (get({GenericProfile, '$class'})):getGenericProfileDataWorkerTypeVector(GenericProfile),
        (get({get({This, screenCaptureJRadioButton}), '$class'})):setSelected(get({This, screenCaptureJRadioButton}), false),
        (get({get({This, savedCaptureJRadioButton}), '$class'})):setSelected(get({This, savedCaptureJRadioButton}), false),
        (get({get({This, captureComparisonJCheckBox}), '$class'})):setSelected(get({This, captureComparisonJCheckBox}), false),
        (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setSelected(get({This, captureMotionAnalysisJCheckBox}), false),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            GenericProfileDataWorkerType = (get({Vector, '$class'})):get(Vector, Index),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([(get({GenericProfile, '$class'})):getName(GenericProfile), " has GenericProfileDataWorkerType: "]), (get({GenericProfileDataWorkerType, '$class'})):toString(GenericProfileDataWorkerType)]), This, "updateProfileOptions"),
            case (GenericProfileDataWorkerType =:= get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Screen Capture Selected", This, "updateProfileOptions"),
                (get({get({This, screenCaptureJRadioButton}), '$class'})):setSelected(get({This, screenCaptureJRadioButton}), true);
                false ->
                case (GenericProfileDataWorkerType =:= get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Saved Capture Selected", This, "updateProfileOptions"),
                (get({get({This, savedCaptureJRadioButton}), '$class'})):setSelected(get({This, savedCaptureJRadioButton}), true);
                false ->
                case (GenericProfileDataWorkerType =:= get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Checking Comparison Box", This, "updateProfileOptions"),
                (get({get({This, captureComparisonJCheckBox}), '$class'})):setSelected(get({This, captureComparisonJCheckBox}), true);
                false ->
                case (GenericProfileDataWorkerType =:= get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Checking Motion Box", This, "updateProfileOptions"),
                (get({get({This, captureMotionAnalysisJCheckBox}), '$class'})):setSelected(get({This, captureMotionAnalysisJCheckBox}), true);
                false -> ok
            end
            end
            end
            end
        end, lists:seq(0, Size - 1)),
        case ((not (get({get({This, screenCaptureJRadioButton}), '$class'})):isSelected(get({This, screenCaptureJRadioButton}))) andalso (not (get({get({This, savedCaptureJRadioButton}), '$class'})):isSelected(get({This, savedCaptureJRadioButton})))) of
            true ->
            (get({get({This, screenCaptureJRadioButton}), '$class'})):setSelected(get({This, screenCaptureJRadioButton}), true),
            (fun(Target_N76245) -> (get({Target_N76245, '$class'})):add(Target_N76245, get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((get({This, '$class'})):getSelectedGenericProfile(This));
            false -> ok
        end,
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'END'}), This, "updateProfileOptions").

getBlankGenericProfileActionsJPanel(This) ->
        get({This, blankGenericProfileActionsJPanel}).

setBlankGenericProfileActionsJPanel(This, BlankGenericProfileActionsJPanel) ->
        put({This, blankGenericProfileActionsJPanel}, BlankGenericProfileActionsJPanel).

getGenericProfiles(This) ->
        get({This, genericProfiles}).

setGenericProfiles(This, GenericProfiles) ->
        put({This, genericProfiles}, GenericProfiles).

getSelectedGenericProfile(This) ->
        get({This, selectedGenericProfile}).

setSelectedGenericProfile(This, SelectedGenericProfile) ->
        put({This, selectedGenericProfile}, SelectedGenericProfile).

genericProfilesJListValueChanged(This, Evt) ->
        try
            ProfileNameString = (get({get({This, genericProfilesJList}), '$class'})):getSelectedValue(get({This, genericProfilesJList})),
            (get({This, '$class'})):updateProfileUI(This, ProfileNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfilesJListValueChanged", E)
        end.

deleteProfileJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (get({get({This, genericProfilesJList}), '$class'})):getSelectedValues(get({This, genericProfilesJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N77107) -> (get({Target_N77107, '$class'})):remove(Target_N77107, NextSelectedValueString) end)((get({This, '$class'})):getGenericProfiles(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "deleteProfileJButtonActionPerformed", E)
        end.

okNewProfileJButtonActionPerformed(This, Evt) ->
        try
            NewProfileName = (get({get({This, newProfileNameJTextField}), '$class'})):getText(get({This, newProfileNameJTextField})),
            (fun(Target_N77445) -> (get({Target_N77445, '$class'})):add(Target_N77445, NewProfileName) end)((get({This, '$class'})):getGenericProfiles(This)),
            (get({get({This, genericProfilesJList}), '$class'})):setModel(get({This, genericProfilesJList}), (fun(Target_N77499) -> (get({Target_N77499, '$class'})):getListModel(Target_N77499) end)((fun(Target_N77506) -> (get({Target_N77506, '$class'})):getDefaultListModelHelper(Target_N77506) end)((get({This, '$class'})):getGenericProfiles(This)))),
            (get({get({This, genericProfilesJList}), '$class'})):setSelectedValue(get({This, genericProfilesJList}), NewProfileName, true),
            (get({get({This, newProfileJDialog}), '$class'})):setVisible(get({This, newProfileJDialog}), false),
            (get({This, '$class'})):updateProfileUI(This, NewProfileName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileJButtonActionPerformed", E)
        end.

newProfileJButtonActionPerformed(This, Evt) ->
        (get({get({This, newProfileJDialog}), '$class'})):setVisible(get({This, newProfileJDialog}), true).

