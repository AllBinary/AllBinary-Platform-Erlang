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
        (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):setMinimumSize(Target_N67437, 'Dimension':new(250, 150)) end)(erlang:get({This, newProfileJDialog})),
        (fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):setResizable(Target_N67486, false) end)(erlang:get({This, newProfileJDialog})),
        (fun(Target_N67516) -> (erlang:get({Target_N67516, '$class'})):setText(Target_N67516, "Ok") end)(erlang:get({This, okNewProfileJButton})),
        (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):addActionListener(Target_N67546, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okNewProfileJButton})),
        (fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):setText(Target_N67655, "New Profile Name") end)(erlang:get({This, newProfileNameJLabel})),
        NewProfileJDialogLayout = 'GroupLayout':new((fun(Target_N67706) -> (erlang:get({Target_N67706, '$class'})):getContentPane(Target_N67706) end)(erlang:get({This, newProfileJDialog}))),
        (fun(Target_N67746) -> (erlang:get({Target_N67746, '$class'})):setLayout(Target_N67746, NewProfileJDialogLayout) end)((fun(Target_N67753) -> (erlang:get({Target_N67753, '$class'})):getContentPane(Target_N67753) end)(erlang:get({This, newProfileJDialog}))),
        (erlang:get({NewProfileJDialogLayout, '$class'})):setHorizontalGroup(NewProfileJDialogLayout, (fun(Target_N67805) -> (erlang:get({Target_N67805, '$class'})):addGroup(Target_N67805, (fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):addContainerGap(Target_N67857, 35, 'Short':'MAX_VALUE'()) end)((fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):addGroup(Target_N67864, (fun(Target_N67889) -> (erlang:get({Target_N67889, '$class'})):addGroup(Target_N67889, (fun(Target_N68115) -> (erlang:get({Target_N68115, '$class'})):addComponent(Target_N68115, erlang:get({This, okNewProfileJButton})) end)((fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):addGap(Target_N68122, 100, 100, 100) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N67896) -> (erlang:get({Target_N67896, '$class'})):addGroup(Target_N67896, (fun(Target_N68017) -> (erlang:get({Target_N68017, '$class'})):addComponent(Target_N68017, erlang:get({This, newProfileNameJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 180, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):addGap(Target_N68024, 30, 30, 30) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):addGroup(Target_N67903, (fun(Target_N67955) -> (erlang:get({Target_N67955, '$class'})):addComponent(Target_N67955, erlang:get({This, newProfileNameJLabel})) end)((fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):addGap(Target_N67962, 80, 80, 80) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({NewProfileJDialogLayout, '$class'})):setVerticalGroup(NewProfileJDialogLayout, (fun(Target_N68226) -> (erlang:get({Target_N68226, '$class'})):addGroup(Target_N68226, (fun(Target_N68278) -> (erlang:get({Target_N68278, '$class'})):addComponent(Target_N68278, erlang:get({This, okNewProfileJButton})) end)((fun(Target_N68285) -> (erlang:get({Target_N68285, '$class'})):addGap(Target_N68285, 20, 20, 20) end)((fun(Target_N68292) -> (erlang:get({Target_N68292, '$class'})):addComponent(Target_N68292, erlang:get({This, newProfileNameJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68299) -> (erlang:get({Target_N68299, '$class'})):addGap(Target_N68299, 16, 16, 16) end)((fun(Target_N68306) -> (erlang:get({Target_N68306, '$class'})):addComponent(Target_N68306, erlang:get({This, newProfileNameJLabel})) end)((fun(Target_N68313) -> (erlang:get({Target_N68313, '$class'})):addGap(Target_N68313, 10, 10, 10) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createSequentialGroup(NewProfileJDialogLayout)))))))) end)((erlang:get({NewProfileJDialogLayout, '$class'})):createParallelGroup(NewProfileJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setLayout(This, 'GridLayout':new(1, 0)),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(400, 300)),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(700, 700)),
        (fun(Target_N68590) -> (erlang:get({Target_N68590, '$class'})):setToolTipText(Target_N68590, erlang:get({erlang:get({This, stringUtil}), 'EMPTY_STRING'})) end)(erlang:get({This, genericJTabbedPane})),
        (fun(Target_N68635) -> (erlang:get({Target_N68635, '$class'})):setMinimumSize(Target_N68635, 'Dimension':new(800, 600)) end)(erlang:get({This, genericJTabbedPane})),
        (fun(Target_N68684) -> (erlang:get({Target_N68684, '$class'})):setMinimumSize(Target_N68684, 'Dimension':new(400, 300)) end)(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N68733) -> (erlang:get({Target_N68733, '$class'})):setPreferredSize(Target_N68733, 'Dimension':new(0, 0)) end)(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N68782) -> (erlang:get({Target_N68782, '$class'})):addListSelectionListener(Target_N68782, 'ListSelectionListener':new() % Java anonymous class body: implement it as a module
%             ok % valueChanged
) end)(erlang:get({This, genericProfilesJList})),
        (fun(Target_N68891) -> (erlang:get({Target_N68891, '$class'})):setViewportView(Target_N68891, erlang:get({This, genericProfilesJList})) end)(erlang:get({This, genericProfilesJScrollPane})),
        (fun(Target_N68928) -> (erlang:get({Target_N68928, '$class'})):setText(Target_N68928, "New") end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):setToolTipText(Target_N68958, "Creates a new profile") end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N68988) -> (erlang:get({Target_N68988, '$class'})):addActionListener(Target_N68988, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, newProfileJButton})),
        (fun(Target_N69097) -> (erlang:get({Target_N69097, '$class'})):setText(Target_N69097, "Delete") end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69127) -> (erlang:get({Target_N69127, '$class'})):setToolTipText(Target_N69127, "Deletes the selected profile") end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):addActionListener(Target_N69157, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, deleteProfileJButton})),
        (fun(Target_N69266) -> (erlang:get({Target_N69266, '$class'})):setPreferredSize(Target_N69266, 'Dimension':new(1000, 100)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N69315) -> (erlang:get({Target_N69315, '$class'})):setText(Target_N69315, "Screen Captures") end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69345) -> (erlang:get({Target_N69345, '$class'})):setToolTipText(Target_N69345, "Records the screen into memory for logical processing") end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69375) -> (erlang:get({Target_N69375, '$class'})):setBorder(Target_N69375, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69436) -> (erlang:get({Target_N69436, '$class'})):setMargin(Target_N69436, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69493) -> (erlang:get({Target_N69493, '$class'})):addActionListener(Target_N69493, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N69602) -> (erlang:get({Target_N69602, '$class'})):setText(Target_N69602, "Profile Options") end)(erlang:get({This, jLabel1})),
        (fun(Target_N69632) -> (erlang:get({Target_N69632, '$class'})):setText(Target_N69632, "Process From:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N69662) -> (erlang:get({Target_N69662, '$class'})):setText(Target_N69662, "Saved Images") end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69692) -> (erlang:get({Target_N69692, '$class'})):setToolTipText(Target_N69692, "Loads images from files for logical processing.  Usually for debugging your profile actions") end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69722) -> (erlang:get({Target_N69722, '$class'})):setBorder(Target_N69722, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69783) -> (erlang:get({Target_N69783, '$class'})):setMargin(Target_N69783, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69840) -> (erlang:get({Target_N69840, '$class'})):addActionListener(Target_N69840, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N69949) -> (erlang:get({Target_N69949, '$class'})):setText(Target_N69949, "Motion Analysis") end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N69979) -> (erlang:get({Target_N69979, '$class'})):setToolTipText(Target_N69979, "Uses image comparison and contraints to locate moving objects") end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N70009) -> (erlang:get({Target_N70009, '$class'})):setBorder(Target_N70009, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N70070) -> (erlang:get({Target_N70070, '$class'})):setMargin(Target_N70070, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N70127) -> (erlang:get({Target_N70127, '$class'})):addActionListener(Target_N70127, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        (fun(Target_N70236) -> (erlang:get({Target_N70236, '$class'})):setText(Target_N70236, "Comparison") end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70266) -> (erlang:get({Target_N70266, '$class'})):setToolTipText(Target_N70266, "Compares the last two input images for multi image logic") end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70296) -> (erlang:get({Target_N70296, '$class'})):setBorder(Target_N70296, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70357) -> (erlang:get({Target_N70357, '$class'})):setMargin(Target_N70357, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70414) -> (erlang:get({Target_N70414, '$class'})):addActionListener(Target_N70414, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N70523) -> (erlang:get({Target_N70523, '$class'})):setText(Target_N70523, "Image Processing:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N70553) -> (erlang:get({Target_N70553, '$class'})):setToolTipText(Target_N70553, "Turns on/off various extended image processing") end)(erlang:get({This, jLabel3})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N70636) -> (erlang:get({Target_N70636, '$class'})):setLayout(Target_N70636, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N70687) -> (erlang:get({Target_N70687, '$class'})):addGroup(Target_N70687, (fun(Target_N70739) -> (erlang:get({Target_N70739, '$class'})):addContainerGap(Target_N70739, 22, 'Short':'MAX_VALUE'()) end)((fun(Target_N70746) -> (erlang:get({Target_N70746, '$class'})):addGroup(Target_N70746, (fun(Target_N70771) -> (erlang:get({Target_N70771, '$class'})):addComponent(Target_N70771, erlang:get({This, jLabel3})) end)((fun(Target_N70778) -> (erlang:get({Target_N70778, '$class'})):addComponent(Target_N70778, erlang:get({This, captureComparisonJCheckBox})) end)((fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):addComponent(Target_N70785, erlang:get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N70792) -> (erlang:get({Target_N70792, '$class'})):addComponent(Target_N70792, erlang:get({This, savedCaptureJRadioButton})) end)((fun(Target_N70799) -> (erlang:get({Target_N70799, '$class'})):addComponent(Target_N70799, erlang:get({This, jLabel2})) end)((fun(Target_N70806) -> (erlang:get({Target_N70806, '$class'})):addComponent(Target_N70806, erlang:get({This, jLabel1})) end)((fun(Target_N70813) -> (erlang:get({Target_N70813, '$class'})):addComponent(Target_N70813, erlang:get({This, screenCaptureJRadioButton})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N70998) -> (erlang:get({Target_N70998, '$class'})):addGroup(Target_N70998, (fun(Target_N71050) -> (erlang:get({Target_N71050, '$class'})):addContainerGap(Target_N71050, 106, 'Short':'MAX_VALUE'()) end)((fun(Target_N71057) -> (erlang:get({Target_N71057, '$class'})):addComponent(Target_N71057, erlang:get({This, captureMotionAnalysisJCheckBox})) end)((fun(Target_N71064) -> (erlang:get({Target_N71064, '$class'})):addPreferredGap(Target_N71064, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71071) -> (erlang:get({Target_N71071, '$class'})):addComponent(Target_N71071, erlang:get({This, captureComparisonJCheckBox})) end)((fun(Target_N71078) -> (erlang:get({Target_N71078, '$class'})):addGap(Target_N71078, 7, 7, 7) end)((fun(Target_N71085) -> (erlang:get({Target_N71085, '$class'})):addComponent(Target_N71085, erlang:get({This, jLabel3})) end)((fun(Target_N71092) -> (erlang:get({Target_N71092, '$class'})):addPreferredGap(Target_N71092, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71099) -> (erlang:get({Target_N71099, '$class'})):addComponent(Target_N71099, erlang:get({This, savedCaptureJRadioButton})) end)((fun(Target_N71106) -> (erlang:get({Target_N71106, '$class'})):addPreferredGap(Target_N71106, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71113) -> (erlang:get({Target_N71113, '$class'})):addComponent(Target_N71113, erlang:get({This, screenCaptureJRadioButton})) end)((fun(Target_N71120) -> (erlang:get({Target_N71120, '$class'})):addGap(Target_N71120, 7, 7, 7) end)((fun(Target_N71127) -> (erlang:get({Target_N71127, '$class'})):addComponent(Target_N71127, erlang:get({This, jLabel2})) end)((fun(Target_N71134) -> (erlang:get({Target_N71134, '$class'})):addPreferredGap(Target_N71134, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71141) -> (erlang:get({Target_N71141, '$class'})):addComponent(Target_N71141, erlang:get({This, jLabel1})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))))))))))))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        GenericProfilesJPanelLayout = 'GroupLayout':new(erlang:get({This, genericProfilesJPanel})),
        (fun(Target_N71477) -> (erlang:get({Target_N71477, '$class'})):setLayout(Target_N71477, GenericProfilesJPanelLayout) end)(erlang:get({This, genericProfilesJPanel})),
        (erlang:get({GenericProfilesJPanelLayout, '$class'})):setHorizontalGroup(GenericProfilesJPanelLayout, (fun(Target_N71528) -> (erlang:get({Target_N71528, '$class'})):addGroup(Target_N71528, (fun(Target_N71580) -> (erlang:get({Target_N71580, '$class'})):addContainerGap(Target_N71580) end)((fun(Target_N71587) -> (erlang:get({Target_N71587, '$class'})):addGroup(Target_N71587, (fun(Target_N71612) -> (erlang:get({Target_N71612, '$class'})):addGroup(Target_N71612, (fun(Target_N71764) -> (erlang:get({Target_N71764, '$class'})):addComponent(Target_N71764, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 119, 'Short':'MAX_VALUE'()) end)((fun(Target_N71771) -> (erlang:get({Target_N71771, '$class'})):addPreferredGap(Target_N71771, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71778) -> (erlang:get({Target_N71778, '$class'})):addComponent(Target_N71778, erlang:get({This, genericProfilesJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((fun(Target_N71619) -> (erlang:get({Target_N71619, '$class'})):addGroup(Target_N71619, (fun(Target_N71671) -> (erlang:get({Target_N71671, '$class'})):addComponent(Target_N71671, erlang:get({This, deleteProfileJButton})) end)((fun(Target_N71678) -> (erlang:get({Target_N71678, '$class'})):addPreferredGap(Target_N71678, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71685) -> (erlang:get({Target_N71685, '$class'})):addComponent(Target_N71685, erlang:get({This, newProfileJButton})) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout)))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({GenericProfilesJPanelLayout, '$class'})):setVerticalGroup(GenericProfilesJPanelLayout, (fun(Target_N71967) -> (erlang:get({Target_N71967, '$class'})):addGroup(Target_N71967, (fun(Target_N72019) -> (erlang:get({Target_N72019, '$class'})):addGroup(Target_N72019, (fun(Target_N72171) -> (erlang:get({Target_N72171, '$class'})):addComponent(Target_N72171, erlang:get({This, genericProfilesJScrollPane}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((fun(Target_N72178) -> (erlang:get({Target_N72178, '$class'})):addComponent(Target_N72178, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 246, 'Short':'MAX_VALUE'()) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72026) -> (erlang:get({Target_N72026, '$class'})):addPreferredGap(Target_N72026, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72033) -> (erlang:get({Target_N72033, '$class'})):addGroup(Target_N72033, (fun(Target_N72058) -> (erlang:get({Target_N72058, '$class'})):addComponent(Target_N72058, erlang:get({This, deleteProfileJButton})) end)((fun(Target_N72065) -> (erlang:get({Target_N72065, '$class'})):addComponent(Target_N72065, erlang:get({This, newProfileJButton})) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createSequentialGroup(GenericProfilesJPanelLayout))))) end)((erlang:get({GenericProfilesJPanelLayout, '$class'})):createParallelGroup(GenericProfilesJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N72334) -> (erlang:get({Target_N72334, '$class'})):addTab(Target_N72334, "Profiles", erlang:get({This, genericProfilesJPanel})) end)(erlang:get({This, genericJTabbedPane})),
        BlankGenericProfileActionsJPanelLayout = 'GroupLayout':new(erlang:get({This, blankGenericProfileActionsJPanel})),
        (fun(Target_N72425) -> (erlang:get({Target_N72425, '$class'})):setLayout(Target_N72425, BlankGenericProfileActionsJPanelLayout) end)(erlang:get({This, blankGenericProfileActionsJPanel})),
        (erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):setHorizontalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72476) -> (erlang:get({Target_N72476, '$class'})):addGap(Target_N72476, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):setVerticalGroup(BlankGenericProfileActionsJPanelLayout, (fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):addGap(Target_N72577, 0, 275, 'Short':'MAX_VALUE'()) end)((erlang:get({BlankGenericProfileActionsJPanelLayout, '$class'})):createParallelGroup(BlankGenericProfileActionsJPanelLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N72661) -> (erlang:get({Target_N72661, '$class'})):addTab(Target_N72661, "Actions", erlang:get({This, blankGenericProfileActionsJPanel})) end)(erlang:get({This, genericJTabbedPane})),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, genericJTabbedPane})).

savedCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (fun(Target_N72762) -> (erlang:get({Target_N72762, '$class'})):isSelected(Target_N72762) end)(erlang:get({This, savedCaptureJRadioButton})) of
                true ->
                (fun(Target_N72789) -> (erlang:get({Target_N72789, '$class'})):putF(Target_N72789, "Selected", This, "savedCaptureJRadioButtonActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N72826) -> (erlang:get({Target_N72826, '$class'})):add(Target_N72826, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72868) -> (erlang:get({Target_N72868, '$class'})):remove(Target_N72868, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N72910) -> (erlang:get({Target_N72910, '$class'})):setSelected(Target_N72910, false) end)(erlang:get({This, screenCaptureJRadioButton})),
                (fun(Target_N72940) -> (erlang:get({Target_N72940, '$class'})):save(Target_N72940) end)((erlang:get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N72982) -> (erlang:get({Target_N72982, '$class'})):put(Target_N72982, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "savedCaptureJRadioButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

screenCaptureJRadioButtonActionPerformed(This, Evt) ->
        try
            case (fun(Target_N73135) -> (erlang:get({Target_N73135, '$class'})):isSelected(Target_N73135) end)(erlang:get({This, screenCaptureJRadioButton})) of
                true ->
                (fun(Target_N73162) -> (erlang:get({Target_N73162, '$class'})):putF(Target_N73162, "Selected", This, "screenCaptureJRadioButtonActionPerformed") end)(erlang:get({This, logUtil})),
                (fun(Target_N73199) -> (erlang:get({Target_N73199, '$class'})):add(Target_N73199, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N73241) -> (erlang:get({Target_N73241, '$class'})):remove(Target_N73241, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
                (fun(Target_N73283) -> (erlang:get({Target_N73283, '$class'})):setSelected(Target_N73283, false) end)(erlang:get({This, savedCaptureJRadioButton})),
                (fun(Target_N73313) -> (erlang:get({Target_N73313, '$class'})):save(Target_N73313) end)((erlang:get({This, '$class'})):getGenericProfiles(This));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73355) -> (erlang:get({Target_N73355, '$class'})):put(Target_N73355, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "screenCaptureJRadioButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

captureMotionAnalysisJCheckBoxActionPerformed(This, Evt) ->
        try
            case (fun(Target_N73508) -> (erlang:get({Target_N73508, '$class'})):isSelected(Target_N73508) end)(erlang:get({This, captureMotionAnalysisJCheckBox})) of
                true ->
                (fun(Target_N73584) -> (erlang:get({Target_N73584, '$class'})):add(Target_N73584, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73535) -> (erlang:get({Target_N73535, '$class'})):remove(Target_N73535, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73629) -> (erlang:get({Target_N73629, '$class'})):save(Target_N73629) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73668) -> (erlang:get({Target_N73668, '$class'})):put(Target_N73668, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

captureComparisonJCheckBoxActionPerformed(This, Evt) ->
        try
            case (fun(Target_N73821) -> (erlang:get({Target_N73821, '$class'})):isSelected(Target_N73821) end)(erlang:get({This, captureComparisonJCheckBox})) of
                true ->
                (fun(Target_N73897) -> (erlang:get({Target_N73897, '$class'})):add(Target_N73897, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
                false ->
                (fun(Target_N73848) -> (erlang:get({Target_N73848, '$class'})):remove(Target_N73848, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))
            end,
            (fun(Target_N73942) -> (erlang:get({Target_N73942, '$class'})):save(Target_N73942) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73981) -> (erlang:get({Target_N73981, '$class'})):put(Target_N73981, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "captureComparisonJCheckBoxActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
updateProfileUI(This, ProfileNameString) when (is_list(ProfileNameString) orelse ProfileNameString =:= undefined) ->
        (fun(Target_N74126) -> (erlang:get({Target_N74126, '$class'})):removeAll(Target_N74126) end)((erlang:get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
        case (ProfileNameString =/= undefined) of
            true ->
            GenericProfileActionsJPanel = 'GenericProfileActionsJPanel':new(),
            (erlang:get({This, '$class'})):setSelectedGenericProfile(This, (fun(Target_N74268) -> (erlang:get({Target_N74268, '$class'})):get(Target_N74268, ProfileNameString) end)((erlang:get({This, '$class'})):getGenericProfiles(This))),
            (fun(Target_N74308) -> (erlang:get({Target_N74308, '$class'})):setGenericProfileActions(Target_N74308, 'GenericProfileActions':new(GenericProfileActionsJPanel, ProfileNameString)) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This)),
            (erlang:get({GenericProfileActionsJPanel, '$class'})):setGenericProfileActions(GenericProfileActionsJPanel, (fun(Target_N74382) -> (erlang:get({Target_N74382, '$class'})):getGenericProfileActions(Target_N74382) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This))),
            (erlang:get({GenericProfileActionsJPanel, '$class'})):selectFirstElement(GenericProfileActionsJPanel),
            Layout = (fun(Target_N74442) -> (erlang:get({Target_N74442, '$class'})):getLayout(Target_N74442) end)((erlang:get({This, '$class'})):getBlankGenericProfileActionsJPanel(This)),
            (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74506) -> (erlang:get({Target_N74506, '$class'})):addComponent(Target_N74506, GenericProfileActionsJPanel, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74513) -> (erlang:get({Target_N74513, '$class'})):addGap(Target_N74513, 0, 395, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74674) -> (erlang:get({Target_N74674, '$class'})):addComponent(Target_N74674, GenericProfileActionsJPanel, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N74681) -> (erlang:get({Target_N74681, '$class'})):addGap(Target_N74681, 0, 256, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
            (erlang:get({This, '$class'})):updateProfileOptions(This),
            (fun(Target_N74844) -> (erlang:get({Target_N74844, '$class'})):putF(Target_N74844, "Setting Configuration Profile JPanel", This, "updateProfileUI") end)(erlang:get({This, logUtil}));
            false ->
            (fun(Target_N74173) -> (erlang:get({Target_N74173, '$class'})):putF(Target_N74173, "Null Configuration Profile", This, "updateProfileUI") end)(erlang:get({This, logUtil}))
        end;
updateProfileUI(This, Argument1) ->
    'JPanel':updateProfileUI(This, Argument1).

% throws Exception
selectFirstElement(This) ->
        (fun(Target_N74944) -> (erlang:get({Target_N74944, '$class'})):setModel(Target_N74944, (fun(Target_N74964) -> (erlang:get({Target_N74964, '$class'})):getListModel(Target_N74964) end)((fun(Target_N74971) -> (erlang:get({Target_N74971, '$class'})):getDefaultListModelHelper(Target_N74971) end)((erlang:get({This, '$class'})):getGenericProfiles(This)))) end)(erlang:get({This, genericProfilesJList})),
        case ((fun(Target_N75001) -> (erlang:get({Target_N75001, '$class'})):getSize(Target_N75001) end)((fun(Target_N75008) -> (erlang:get({Target_N75008, '$class'})):getModel(Target_N75008) end)(erlang:get({This, genericProfilesJList}))) > 0) of
            true ->
            (fun(Target_N75041) -> (erlang:get({Target_N75041, '$class'})):setSelectedValue(Target_N75041, (fun(Target_N75061) -> (erlang:get({Target_N75061, '$class'})):getElementAt(Target_N75061, 0) end)((fun(Target_N75068) -> (erlang:get({Target_N75068, '$class'})):getModel(Target_N75068) end)(erlang:get({This, genericProfilesJList}))), true) end)(erlang:get({This, genericProfilesJList})),
            (erlang:get({This, '$class'})):updateProfileUI(This, (fun(Target_N75120) -> (erlang:get({Target_N75120, '$class'})):getElementAt(Target_N75120, 0) end)((fun(Target_N75127) -> (erlang:get({Target_N75127, '$class'})):getModel(Target_N75127) end)(erlang:get({This, genericProfilesJList}))));
            false -> ok
        end.

% throws Exception
updateProfileOptions(This) ->
        (fun(Target_N75208) -> (erlang:get({Target_N75208, '$class'})):putF(Target_N75208, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
        GenericProfile = (erlang:get({This, '$class'})):getSelectedGenericProfile(This),
        Vector = (erlang:get({GenericProfile, '$class'})):getGenericProfileDataWorkerTypeVector(GenericProfile),
        (fun(Target_N75341) -> (erlang:get({Target_N75341, '$class'})):setSelected(Target_N75341, false) end)(erlang:get({This, screenCaptureJRadioButton})),
        (fun(Target_N75371) -> (erlang:get({Target_N75371, '$class'})):setSelected(Target_N75371, false) end)(erlang:get({This, savedCaptureJRadioButton})),
        (fun(Target_N75401) -> (erlang:get({Target_N75401, '$class'})):setSelected(Target_N75401, false) end)(erlang:get({This, captureComparisonJCheckBox})),
        (fun(Target_N75431) -> (erlang:get({Target_N75431, '$class'})):setSelected(Target_N75431, false) end)(erlang:get({This, captureMotionAnalysisJCheckBox})),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            GenericProfileDataWorkerType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (fun(Target_N75581) -> (erlang:get({Target_N75581, '$class'})):putF(Target_N75581, allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({GenericProfile, '$class'})):getName(GenericProfile), " has GenericProfileDataWorkerType: "]), (erlang:get({GenericProfileDataWorkerType, '$class'})):toString(GenericProfileDataWorkerType)]), This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
            case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) of
                true ->
                (fun(Target_N76018) -> (erlang:get({Target_N76018, '$class'})):putF(Target_N76018, "Screen Capture Selected", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N76055) -> (erlang:get({Target_N76055, '$class'})):setSelected(Target_N76055, true) end)(erlang:get({This, screenCaptureJRadioButton}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SAVED_CAPTURE'))) of
                true ->
                (fun(Target_N75943) -> (erlang:get({Target_N75943, '$class'})):putF(Target_N75943, "Saved Capture Selected", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75980) -> (erlang:get({Target_N75980, '$class'})):setSelected(Target_N75980, true) end)(erlang:get({This, savedCaptureJRadioButton}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) of
                true ->
                (fun(Target_N75868) -> (erlang:get({Target_N75868, '$class'})):putF(Target_N75868, "Checking Comparison Box", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75905) -> (erlang:get({Target_N75905, '$class'})):setSelected(Target_N75905, true) end)(erlang:get({This, captureComparisonJCheckBox}));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) of
                true ->
                (fun(Target_N75793) -> (erlang:get({Target_N75793, '$class'})):putF(Target_N75793, "Checking Motion Box", This, "updateProfileOptions") end)(erlang:get({This, logUtil})),
                (fun(Target_N75830) -> (erlang:get({Target_N75830, '$class'})):setSelected(Target_N75830, true) end)(erlang:get({This, captureMotionAnalysisJCheckBox}));
                false -> ok
            end
            end
            end
            end
        end, lists:seq(0, Size - 1)),
        case ((not (fun(Target_N76162) -> (erlang:get({Target_N76162, '$class'})):isSelected(Target_N76162) end)(erlang:get({This, screenCaptureJRadioButton}))) andalso (not (fun(Target_N76186) -> (erlang:get({Target_N76186, '$class'})):isSelected(Target_N76186) end)(erlang:get({This, savedCaptureJRadioButton})))) of
            true ->
            (fun(Target_N76215) -> (erlang:get({Target_N76215, '$class'})):setSelected(Target_N76215, true) end)(erlang:get({This, screenCaptureJRadioButton})),
            (fun(Target_N76245) -> (erlang:get({Target_N76245, '$class'})):add(Target_N76245, erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'SCREEN_CAPTURE'))) end)((erlang:get({This, '$class'})):getSelectedGenericProfile(This));
            false -> ok
        end,
        (fun(Target_N76290) -> (erlang:get({Target_N76290, '$class'})):putF(Target_N76290, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, "updateProfileOptions") end)(erlang:get({This, logUtil})).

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
            ProfileNameString = (fun(Target_N76751) -> (erlang:get({Target_N76751, '$class'})):getSelectedValue(Target_N76751) end)(erlang:get({This, genericProfilesJList})),
            (erlang:get({This, '$class'})):updateProfileUI(This, ProfileNameString)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76840) -> (erlang:get({Target_N76840, '$class'})):put(Target_N76840, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "genericProfilesJListValueChanged", E) end)(erlang:get({This, logUtil}))
        end.

deleteProfileJButtonActionPerformed(This, Evt) ->
        try
            AnyType = (fun(Target_N76997) -> (erlang:get({Target_N76997, '$class'})):getSelectedValues(Target_N76997) end)(erlang:get({This, genericProfilesJList})),
            lists:foreach(fun(Index) ->
                NextSelectedValueString = array:get(Index, AnyType),
                (fun(Target_N77107) -> (erlang:get({Target_N77107, '$class'})):remove(Target_N77107, NextSelectedValueString) end)((erlang:get({This, '$class'})):getGenericProfiles(This))
            end, lists:seq(0, array:size(AnyType) - 1)),
            (erlang:get({This, '$class'})):selectFirstElement(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77246) -> (erlang:get({Target_N77246, '$class'})):put(Target_N77246, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "deleteProfileJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

okNewProfileJButtonActionPerformed(This, Evt) ->
        try
            NewProfileName = (fun(Target_N77407) -> (erlang:get({Target_N77407, '$class'})):getText(Target_N77407) end)(erlang:get({This, newProfileNameJTextField})),
            (fun(Target_N77445) -> (erlang:get({Target_N77445, '$class'})):add(Target_N77445, NewProfileName) end)((erlang:get({This, '$class'})):getGenericProfiles(This)),
            (fun(Target_N77479) -> (erlang:get({Target_N77479, '$class'})):setModel(Target_N77479, (fun(Target_N77499) -> (erlang:get({Target_N77499, '$class'})):getListModel(Target_N77499) end)((fun(Target_N77506) -> (erlang:get({Target_N77506, '$class'})):getDefaultListModelHelper(Target_N77506) end)((erlang:get({This, '$class'})):getGenericProfiles(This)))) end)(erlang:get({This, genericProfilesJList})),
            (fun(Target_N77532) -> (erlang:get({Target_N77532, '$class'})):setSelectedValue(Target_N77532, NewProfileName, true) end)(erlang:get({This, genericProfilesJList})),
            (fun(Target_N77570) -> (erlang:get({Target_N77570, '$class'})):setVisible(Target_N77570, false) end)(erlang:get({This, newProfileJDialog})),
            (erlang:get({This, '$class'})):updateProfileUI(This, NewProfileName)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77642) -> (erlang:get({Target_N77642, '$class'})):put(Target_N77642, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okNewProfileJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

newProfileJButtonActionPerformed(This, Evt) ->
        (fun(Target_N77787) -> (erlang:get({Target_N77787, '$class'})):setVisible(Target_N77787, true) end)(erlang:get({This, newProfileJDialog})).

