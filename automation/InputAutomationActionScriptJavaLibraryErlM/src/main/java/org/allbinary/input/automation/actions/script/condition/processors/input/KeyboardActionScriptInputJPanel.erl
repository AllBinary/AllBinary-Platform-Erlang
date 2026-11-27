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
% package org.allbinary.input.automation.actions.script.condition.processors.input
% import javax.swing.DefaultComboBoxModel
% import javax.swing.ComboBoxModel
% import org.allbinary.input.KeySingletonFactory
% import org.allbinary.input.automation.robot.InputRobot
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.TempInputRobotNames
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.Insets
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.BorderFactory
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JRadioButton
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import javax.swing.SwingConstants
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_3
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_4
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_5
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_6
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_7
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_8
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel.KeyboardActionScriptInputJPanel_Anon_initComponents_9
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory
% import org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory

-module('KeyboardActionScriptInputJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, keyActionScriptInputInterface, undefined),
    allbinary_java:init_field(This, addKeyJLabel, undefined),
    allbinary_java:init_field(This, delayBetweenJLabel, undefined),
    allbinary_java:init_field(This, delayJTextField, undefined),
    allbinary_java:init_field(This, holdTimeJLabel, undefined),
    allbinary_java:init_field(This, inputAutomationTypeJComboBox, undefined),
    allbinary_java:init_field(This, inputTypeJLabel, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, keyActionJButton, undefined),
    allbinary_java:init_field(This, keyActionJDialog, undefined),
    allbinary_java:init_field(This, keyIntegerJComboBox, undefined),
    allbinary_java:init_field(This, keyNameJComboBox, undefined),
    allbinary_java:init_field(This, normalJRadioButton, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, pressJRadioButton, undefined),
    allbinary_java:init_field(This, releaseJRadioButton, undefined),
    allbinary_java:init_field(This, sequenceJRadioButton, undefined),
    allbinary_java:init_field(This, simultaneousJRadioButton, undefined),
    allbinary_java:init_field(This, testJLabel, undefined),
    allbinary_java:init_field(This, textJTextField, undefined),
    allbinary_java:init_field(This, timeJTextField, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(KeyActionScriptInputInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, KeyActionScriptInputInterface),
    This.

'$init'(This, KeyActionScriptInputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):putF(Target_N66785, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, keyActionScriptInputInterface}, KeyActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'DX_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (fun(Target_N67012) -> (erlang:get({Target_N67012, '$class'})):setModel(Target_N67012, DefaultComboBoxModel) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (fun(Target_N67046) -> (erlang:get({Target_N67046, '$class'})):setModel(Target_N67046, 'KeyNameDefaultComboBoxModelFactory':getInstance()) end)(erlang:get({This, keyNameJComboBox})),
        (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):setModel(Target_N67092, 'KeyCharDefaultComboBoxModelFactory':getInstance()) end)(erlang:get({This, keyIntegerJComboBox})),
        case (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):isNormal(Target_N67134) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):setSelected(Target_N67401, true) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N67431) -> (erlang:get({Target_N67431, '$class'})):setSelected(Target_N67431, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N67461) -> (erlang:get({Target_N67461, '$class'})):setSelected(Target_N67461, false) end)(erlang:get({This, releaseJRadioButton}));
            false ->
            case (fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):isPress(Target_N67156) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N67303) -> (erlang:get({Target_N67303, '$class'})):setSelected(Target_N67303, false) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N67333) -> (erlang:get({Target_N67333, '$class'})):setSelected(Target_N67333, true) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):setSelected(Target_N67363, false) end)(erlang:get({This, releaseJRadioButton}));
            false ->
            case (fun(Target_N67178) -> (erlang:get({Target_N67178, '$class'})):isRelease(Target_N67178) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):setSelected(Target_N67205, false) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N67235) -> (erlang:get({Target_N67235, '$class'})):setSelected(Target_N67235, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):setSelected(Target_N67265, true) end)(erlang:get({This, releaseJRadioButton}));
            false -> ok
        end
        end
        end,
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):getModel(Target_N67574) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N67629) -> (erlang:get({Target_N67629, '$class'})):getName(Target_N67629) end)((fun(Target_N67636) -> (erlang:get({Target_N67636, '$class'})):getInputRobotInterface(Target_N67636) end)(erlang:get({This, keyActionScriptInputInterface})))),
        (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):setText(Target_N67662, (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):getText(Target_N67682) end)(erlang:get({This, keyActionScriptInputInterface}))) end)(erlang:get({This, textJTextField})),
        (fun(Target_N67707) -> (erlang:get({Target_N67707, '$class'})):setText(Target_N67707, allbinary_java:to_string((fun(Target_N67744) -> (erlang:get({Target_N67744, '$class'})):getDelayBetweenKeys(Target_N67744) end)(erlang:get({This, keyActionScriptInputInterface})))) end)(erlang:get({This, delayJTextField})),
        (fun(Target_N67771) -> (erlang:get({Target_N67771, '$class'})):setText(Target_N67771, allbinary_java:to_string((fun(Target_N67808) -> (erlang:get({Target_N67808, '$class'})):getTime(Target_N67808) end)(erlang:get({This, keyActionScriptInputInterface})))) end)(erlang:get({This, timeJTextField})),
        (fun(Target_N67835) -> (erlang:get({Target_N67835, '$class'})):log(Target_N67835) end)(erlang:get({This, keyActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):getModel(Target_N67891) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67988) -> (erlang:get({Target_N67988, '$class'})):isEmpty(Target_N67988, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):setInputRobotInterface(Target_N68032, (fun(Target_N68052) -> (erlang:get({Target_N68052, '$class'})):get(Target_N68052, SelectedItem) end)('InputRobotFactory':getInstance())) end)(erlang:get({This, keyActionScriptInputInterface}));
            false -> ok
        end.

getSelectedKey(This) ->
        try
        ComboBoxModel = (fun(Target_N68140) -> (erlang:get({Target_N68140, '$class'})):getModel(Target_N68140) end)(erlang:get({This, keyNameJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):isEmpty(Target_N68237, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', (fun(Target_N68284) -> (erlang:get({Target_N68284, '$class'})):get(Target_N68284, SelectedItem) end)('KeySingletonFactory':getHashtable())});
            false -> ok
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateKeys(This) ->
        Text = (fun(Target_N68380) -> (erlang:get({Target_N68380, '$class'})):getText(Target_N68380) end)(erlang:get({This, textJTextField})),
        (fun(Target_N68418) -> (erlang:get({Target_N68418, '$class'})):setText(Target_N68418, Text) end)(erlang:get({This, keyActionScriptInputInterface})).

% throws Exception
update(This) ->
        (erlang:get({This, '$class'})):updateInputType(This),
        (erlang:get({This, '$class'})):updateKeys(This),
        (fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):setTime(Target_N68507, (fun(Target_N68527) -> (erlang:get({Target_N68527, '$class'})):intValue(Target_N68527) end)(allbinary_java:to_string((fun(Target_N68551) -> (erlang:get({Target_N68551, '$class'})):getText(Target_N68551) end)(erlang:get({This, timeJTextField}))))) end)(erlang:get({This, keyActionScriptInputInterface})),
        (fun(Target_N68579) -> (erlang:get({Target_N68579, '$class'})):log(Target_N68579) end)(erlang:get({This, keyActionScriptInputInterface})).

getKeyActionJDialog(This) ->
        erlang:get({This, keyActionJDialog}).

setKeyActionJDialog(This, KeyActionJDialog) ->
        erlang:put({This, keyActionJDialog}, KeyActionJDialog).

initComponents(This) ->
        erlang:put({This, keyActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, addKeyJLabel}, 'JLabel':new()),
        erlang:put({This, keyNameJComboBox}, 'JComboBox':new()),
        erlang:put({This, timeJTextField}, 'JTextField':new()),
        erlang:put({This, holdTimeJLabel}, 'JLabel':new()),
        erlang:put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        erlang:put({This, inputTypeJLabel}, 'JLabel':new()),
        erlang:put({This, delayJTextField}, 'JTextField':new()),
        erlang:put({This, delayBetweenJLabel}, 'JLabel':new()),
        erlang:put({This, testJLabel}, 'JLabel':new()),
        erlang:put({This, textJTextField}, 'JTextField':new()),
        erlang:put({This, pressJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, releaseJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, normalJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, simultaneousJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, sequenceJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, keyIntegerJComboBox}, 'JComboBox':new()),
        erlang:put({This, keyActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N69460) -> (erlang:get({Target_N69460, '$class'})):setMinimumSize(Target_N69460, 'Dimension':new(255, 280)) end)(erlang:get({This, keyActionJDialog})),
        (fun(Target_N69509) -> (erlang:get({Target_N69509, '$class'})):setHorizontalAlignment(Target_N69509, erlang:get(allbinary_java:static_key('SwingConstants', 'CENTER'))) end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69551) -> (erlang:get({Target_N69551, '$class'})):setText(Target_N69551, "Keyboard Input Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69581) -> (erlang:get({Target_N69581, '$class'})):setText(Target_N69581, "Add Key:") end)(erlang:get({This, addKeyJLabel})),
        (fun(Target_N69611) -> (erlang:get({Target_N69611, '$class'})):addActionListener(Target_N69611, 'KeyboardActionScriptInputJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, keyNameJComboBox})),
        (fun(Target_N69652) -> (erlang:get({Target_N69652, '$class'})):setText(Target_N69652, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, timeJTextField})),
        (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):setText(Target_N69702, "Hold Time (ms):") end)(erlang:get({This, holdTimeJLabel})),
        (fun(Target_N69732) -> (erlang:get({Target_N69732, '$class'})):setText(Target_N69732, "Input Type:") end)(erlang:get({This, inputTypeJLabel})),
        (fun(Target_N69762) -> (erlang:get({Target_N69762, '$class'})):setText(Target_N69762, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, delayJTextField})),
        (fun(Target_N69812) -> (erlang:get({Target_N69812, '$class'})):setText(Target_N69812, "Delay Between Keys (ms):") end)(erlang:get({This, delayBetweenJLabel})),
        (fun(Target_N69842) -> (erlang:get({Target_N69842, '$class'})):setText(Target_N69842, "Text:") end)(erlang:get({This, testJLabel})),
        (fun(Target_N69872) -> (erlang:get({Target_N69872, '$class'})):setText(Target_N69872, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, textJTextField})),
        (fun(Target_N69922) -> (erlang:get({Target_N69922, '$class'})):setText(Target_N69922, "Press") end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N69952) -> (erlang:get({Target_N69952, '$class'})):setBorder(Target_N69952, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N70013) -> (erlang:get({Target_N70013, '$class'})):setMargin(Target_N70013, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N70070) -> (erlang:get({Target_N70070, '$class'})):addActionListener(Target_N70070, 'KeyboardActionScriptInputJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N70111) -> (erlang:get({Target_N70111, '$class'})):setText(Target_N70111, "Release") end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N70141) -> (erlang:get({Target_N70141, '$class'})):setBorder(Target_N70141, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N70202) -> (erlang:get({Target_N70202, '$class'})):setMargin(Target_N70202, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N70259) -> (erlang:get({Target_N70259, '$class'})):addActionListener(Target_N70259, 'KeyboardActionScriptInputJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N70300) -> (erlang:get({Target_N70300, '$class'})):setSelected(Target_N70300, true) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):setText(Target_N70330, "Normal") end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70360) -> (erlang:get({Target_N70360, '$class'})):setBorder(Target_N70360, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70421) -> (erlang:get({Target_N70421, '$class'})):setMargin(Target_N70421, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70478) -> (erlang:get({Target_N70478, '$class'})):addActionListener(Target_N70478, 'KeyboardActionScriptInputJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70519) -> (erlang:get({Target_N70519, '$class'})):setSelected(Target_N70519, true) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70549) -> (erlang:get({Target_N70549, '$class'})):setText(Target_N70549, "Simultaneous") end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70579) -> (erlang:get({Target_N70579, '$class'})):setBorder(Target_N70579, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70640) -> (erlang:get({Target_N70640, '$class'})):setMargin(Target_N70640, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70697) -> (erlang:get({Target_N70697, '$class'})):addActionListener(Target_N70697, 'KeyboardActionScriptInputJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70738) -> (erlang:get({Target_N70738, '$class'})):setText(Target_N70738, "Sequence") end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70768) -> (erlang:get({Target_N70768, '$class'})):setBorder(Target_N70768, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70829) -> (erlang:get({Target_N70829, '$class'})):setMargin(Target_N70829, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70886) -> (erlang:get({Target_N70886, '$class'})):addActionListener(Target_N70886, 'KeyboardActionScriptInputJPanel_Anon_initComponents_6':new(This)) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70927) -> (erlang:get({Target_N70927, '$class'})):setText(Target_N70927, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N70957) -> (erlang:get({Target_N70957, '$class'})):setHorizontalTextPosition(Target_N70957, erlang:get(allbinary_java:static_key('SwingConstants', 'CENTER'))) end)(erlang:get({This, okJButton})),
        (fun(Target_N70999) -> (erlang:get({Target_N70999, '$class'})):addActionListener(Target_N70999, 'KeyboardActionScriptInputJPanel_Anon_initComponents_7':new(This)) end)(erlang:get({This, okJButton})),
        (fun(Target_N71040) -> (erlang:get({Target_N71040, '$class'})):add(Target_N71040, erlang:get({This, okJButton})) end)(erlang:get({This, jPanel1})),
        (fun(Target_N71077) -> (erlang:get({Target_N71077, '$class'})):addActionListener(Target_N71077, 'KeyboardActionScriptInputJPanel_Anon_initComponents_8':new(This)) end)(erlang:get({This, keyIntegerJComboBox})),
        KeyActionJDialogLayout = 'GroupLayout':new((fun(Target_N71139) -> (erlang:get({Target_N71139, '$class'})):getContentPane(Target_N71139) end)(erlang:get({This, keyActionJDialog}))),
        (fun(Target_N71179) -> (erlang:get({Target_N71179, '$class'})):setLayout(Target_N71179, KeyActionJDialogLayout) end)((fun(Target_N71186) -> (erlang:get({Target_N71186, '$class'})):getContentPane(Target_N71186) end)(erlang:get({This, keyActionJDialog}))),
        (erlang:get({KeyActionJDialogLayout, '$class'})):setHorizontalGroup(KeyActionJDialogLayout, (fun(Target_N71238) -> (erlang:get({Target_N71238, '$class'})):addComponent(Target_N71238, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71245) -> (erlang:get({Target_N71245, '$class'})):addComponent(Target_N71245, erlang:get({This, titleJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71252) -> (erlang:get({Target_N71252, '$class'})):addGroup(Target_N71252, (fun(Target_N71304) -> (erlang:get({Target_N71304, '$class'})):addContainerGap(Target_N71304) end)((fun(Target_N71311) -> (erlang:get({Target_N71311, '$class'})):addGroup(Target_N71311, (fun(Target_N71344) -> (erlang:get({Target_N71344, '$class'})):addGroup(Target_N71344, (fun(Target_N72554) -> (erlang:get({Target_N72554, '$class'})):addComponent(Target_N72554, erlang:get({This, sequenceJRadioButton})) end)((fun(Target_N72561) -> (erlang:get({Target_N72561, '$class'})):addPreferredGap(Target_N72561, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72568) -> (erlang:get({Target_N72568, '$class'})):addComponent(Target_N72568, erlang:get({This, simultaneousJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71351) -> (erlang:get({Target_N71351, '$class'})):addGroup(Target_N71351, (fun(Target_N72405) -> (erlang:get({Target_N72405, '$class'})):addComponent(Target_N72405, erlang:get({This, delayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 68, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72412) -> (erlang:get({Target_N72412, '$class'})):addPreferredGap(Target_N72412, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N72419) -> (erlang:get({Target_N72419, '$class'})):addComponent(Target_N72419, erlang:get({This, delayBetweenJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71358) -> (erlang:get({Target_N71358, '$class'})):addGroup(Target_N71358, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72288) -> (erlang:get({Target_N72288, '$class'})):addComponent(Target_N72288, erlang:get({This, timeJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 113, 'Short':'MAX_VALUE'()) end)((fun(Target_N72295) -> (erlang:get({Target_N72295, '$class'})):addGap(Target_N72295, 22, 22, 22) end)((fun(Target_N72302) -> (erlang:get({Target_N72302, '$class'})):addComponent(Target_N72302, erlang:get({This, holdTimeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71365) -> (erlang:get({Target_N71365, '$class'})):addGroup(Target_N71365, (fun(Target_N72062) -> (erlang:get({Target_N72062, '$class'})):addPreferredGap(Target_N72062, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 48, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72069) -> (erlang:get({Target_N72069, '$class'})):addComponent(Target_N72069, erlang:get({This, releaseJRadioButton})) end)((fun(Target_N72076) -> (erlang:get({Target_N72076, '$class'})):addPreferredGap(Target_N72076, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72083) -> (erlang:get({Target_N72083, '$class'})):addComponent(Target_N72083, erlang:get({This, pressJRadioButton})) end)((fun(Target_N72090) -> (erlang:get({Target_N72090, '$class'})):addPreferredGap(Target_N72090, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72097) -> (erlang:get({Target_N72097, '$class'})):addComponent(Target_N72097, erlang:get({This, normalJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))) end)((fun(Target_N71372) -> (erlang:get({Target_N71372, '$class'})):addComponent(Target_N71372, erlang:get({This, testJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 60, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71379) -> (erlang:get({Target_N71379, '$class'})):addGroup(Target_N71379, (fun(Target_N71431) -> (erlang:get({Target_N71431, '$class'})):addGroup(Target_N71431, (fun(Target_N71683) -> (erlang:get({Target_N71683, '$class'})):addGroup(Target_N71683, (fun(Target_N71857) -> (erlang:get({Target_N71857, '$class'})):addComponent(Target_N71857, erlang:get({This, keyIntegerJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71864) -> (erlang:get({Target_N71864, '$class'})):addPreferredGap(Target_N71864, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71871) -> (erlang:get({Target_N71871, '$class'})):addComponent(Target_N71871, erlang:get({This, keyNameJComboBox}), 0, 101, 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71690) -> (erlang:get({Target_N71690, '$class'})):addComponent(Target_N71690, erlang:get({This, textJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 148, 'Short':'MAX_VALUE'()) end)((fun(Target_N71697) -> (erlang:get({Target_N71697, '$class'})):addComponent(Target_N71697, erlang:get({This, inputAutomationTypeJComboBox}), 0, 148, 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N71438) -> (erlang:get({Target_N71438, '$class'})):addPreferredGap(Target_N71438, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71445) -> (erlang:get({Target_N71445, '$class'})):addGroup(Target_N71445, (fun(Target_N71470) -> (erlang:get({Target_N71470, '$class'})):addComponent(Target_N71470, erlang:get({This, inputTypeJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71477) -> (erlang:get({Target_N71477, '$class'})):addComponent(Target_N71477, erlang:get({This, addKeyJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))))) end)((fun(Target_N71318) -> (erlang:get({Target_N71318, '$class'})):addContainerGap(Target_N71318) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))),
        (erlang:get({KeyActionJDialogLayout, '$class'})):setVerticalGroup(KeyActionJDialogLayout, (fun(Target_N72793) -> (erlang:get({Target_N72793, '$class'})):addGroup(Target_N72793, (fun(Target_N72845) -> (erlang:get({Target_N72845, '$class'})):addContainerGap(Target_N72845) end)((fun(Target_N72852) -> (erlang:get({Target_N72852, '$class'})):addComponent(Target_N72852, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72859) -> (erlang:get({Target_N72859, '$class'})):addPreferredGap(Target_N72859, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72866) -> (erlang:get({Target_N72866, '$class'})):addGroup(Target_N72866, (fun(Target_N74033) -> (erlang:get({Target_N74033, '$class'})):addComponent(Target_N74033, erlang:get({This, sequenceJRadioButton})) end)((fun(Target_N74040) -> (erlang:get({Target_N74040, '$class'})):addComponent(Target_N74040, erlang:get({This, simultaneousJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72873) -> (erlang:get({Target_N72873, '$class'})):addPreferredGap(Target_N72873, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72880) -> (erlang:get({Target_N72880, '$class'})):addGroup(Target_N72880, (fun(Target_N73872) -> (erlang:get({Target_N73872, '$class'})):addComponent(Target_N73872, erlang:get({This, delayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73879) -> (erlang:get({Target_N73879, '$class'})):addComponent(Target_N73879, erlang:get({This, delayBetweenJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72887) -> (erlang:get({Target_N72887, '$class'})):addPreferredGap(Target_N72887, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72894) -> (erlang:get({Target_N72894, '$class'})):addGroup(Target_N72894, (fun(Target_N73711) -> (erlang:get({Target_N73711, '$class'})):addComponent(Target_N73711, erlang:get({This, timeJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73718) -> (erlang:get({Target_N73718, '$class'})):addComponent(Target_N73718, erlang:get({This, holdTimeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72901) -> (erlang:get({Target_N72901, '$class'})):addPreferredGap(Target_N72901, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72908) -> (erlang:get({Target_N72908, '$class'})):addGroup(Target_N72908, (fun(Target_N73579) -> (erlang:get({Target_N73579, '$class'})):addComponent(Target_N73579, erlang:get({This, releaseJRadioButton})) end)((fun(Target_N73586) -> (erlang:get({Target_N73586, '$class'})):addComponent(Target_N73586, erlang:get({This, normalJRadioButton})) end)((fun(Target_N73593) -> (erlang:get({Target_N73593, '$class'})):addComponent(Target_N73593, erlang:get({This, pressJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72915) -> (erlang:get({Target_N72915, '$class'})):addPreferredGap(Target_N72915, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72922) -> (erlang:get({Target_N72922, '$class'})):addGroup(Target_N72922, (fun(Target_N73418) -> (erlang:get({Target_N73418, '$class'})):addComponent(Target_N73418, erlang:get({This, textJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73425) -> (erlang:get({Target_N73425, '$class'})):addComponent(Target_N73425, erlang:get({This, testJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72929) -> (erlang:get({Target_N72929, '$class'})):addPreferredGap(Target_N72929, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72936) -> (erlang:get({Target_N72936, '$class'})):addGroup(Target_N72936, (fun(Target_N73190) -> (erlang:get({Target_N73190, '$class'})):addComponent(Target_N73190, erlang:get({This, keyNameJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73197) -> (erlang:get({Target_N73197, '$class'})):addComponent(Target_N73197, erlang:get({This, keyIntegerJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73204) -> (erlang:get({Target_N73204, '$class'})):addComponent(Target_N73204, erlang:get({This, addKeyJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72943) -> (erlang:get({Target_N72943, '$class'})):addPreferredGap(Target_N72943, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72950) -> (erlang:get({Target_N72950, '$class'})):addGroup(Target_N72950, (fun(Target_N73029) -> (erlang:get({Target_N73029, '$class'})):addComponent(Target_N73029, erlang:get({This, inputAutomationTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73036) -> (erlang:get({Target_N73036, '$class'})):addComponent(Target_N73036, erlang:get({This, inputTypeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72957) -> (erlang:get({Target_N72957, '$class'})):addPreferredGap(Target_N72957, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72964) -> (erlang:get({Target_N72964, '$class'})):addComponent(Target_N72964, erlang:get({This, titleJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))))))))))))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N74251) -> (erlang:get({Target_N74251, '$class'})):setText(Target_N74251, "Edit") end)(erlang:get({This, keyActionJButton})),
        (fun(Target_N74281) -> (erlang:get({Target_N74281, '$class'})):addActionListener(Target_N74281, 'KeyboardActionScriptInputJPanel_Anon_initComponents_9':new(This)) end)(erlang:get({This, keyActionJButton})),
        (fun(Target_N74322) -> (erlang:get({Target_N74322, '$class'})):setText(Target_N74322, "Key:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74440) -> (erlang:get({Target_N74440, '$class'})):addGroup(Target_N74440, (fun(Target_N74492) -> (erlang:get({Target_N74492, '$class'})):addComponent(Target_N74492, erlang:get({This, keyActionJButton})) end)((fun(Target_N74499) -> (erlang:get({Target_N74499, '$class'})):addPreferredGap(Target_N74499, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 49, 'Short':'MAX_VALUE'()) end)((fun(Target_N74506) -> (erlang:get({Target_N74506, '$class'})):addComponent(Target_N74506, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74626) -> (erlang:get({Target_N74626, '$class'})):addGroup(Target_N74626, (fun(Target_N74678) -> (erlang:get({Target_N74678, '$class'})):addComponent(Target_N74678, erlang:get({This, keyActionJButton})) end)((fun(Target_N74685) -> (erlang:get({Target_N74685, '$class'})):addComponent(Target_N74685, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

prependText(This, Integer) ->
        case (Integer =/= undefined) of
            true ->
            NewKey = allbinary_java:string_concat([allbinary_java:string_concat(["&#", (erlang:get({Integer, '$class'})):toString(Integer)]), ";"]),
            (fun(Target_N74881) -> (erlang:get({Target_N74881, '$class'})):setText(Target_N74881, allbinary_java:string_concat([NewKey, (fun(Target_N74913) -> (erlang:get({Target_N74913, '$class'})):getText(Target_N74913) end)(erlang:get({This, textJTextField}))])) end)(erlang:get({This, textJTextField}));
            false -> ok
        end.

keyIntegerJComboBoxActionPerformed(This, Evt) ->
        (fun(Target_N74991) -> (erlang:get({Target_N74991, '$class'})):getSelectedIndex(Target_N74991) end)(erlang:get({This, keyIntegerJComboBox})),
        (fun(Target_N75018) -> (erlang:get({Target_N75018, '$class'})):setSelectedIndex(Target_N75018, (fun(Target_N75038) -> (erlang:get({Target_N75038, '$class'})):getSelectedIndex(Target_N75038) end)(erlang:get({This, keyIntegerJComboBox}))) end)(erlang:get({This, keyNameJComboBox})).

sequenceJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N75122) -> (erlang:get({Target_N75122, '$class'})):isSelected(Target_N75122) end)(erlang:get({This, sequenceJRadioButton})) of
            true ->
            (fun(Target_N75149) -> (erlang:get({Target_N75149, '$class'})):setText(Target_N75149, erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'})) end)(erlang:get({This, delayJTextField})),
            (fun(Target_N75199) -> (erlang:get({Target_N75199, '$class'})):setSelected(Target_N75199, false) end)(erlang:get({This, simultaneousJRadioButton}));
            false -> ok
        end.

simultaneousJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N75299) -> (erlang:get({Target_N75299, '$class'})):isSelected(Target_N75299) end)(erlang:get({This, simultaneousJRadioButton})) of
            true ->
            (fun(Target_N75326) -> (erlang:get({Target_N75326, '$class'})):setText(Target_N75326, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, delayJTextField})),
            (fun(Target_N75376) -> (erlang:get({Target_N75376, '$class'})):setSelected(Target_N75376, false) end)(erlang:get({This, sequenceJRadioButton}));
            false -> ok
        end.

keyNameJComboBoxActionPerformed(This, Evt) ->
        Integer = (erlang:get({This, '$class'})):getSelectedKey(This),
        (erlang:get({This, '$class'})):prependText(This, Integer),
        (fun(Target_N75544) -> (erlang:get({Target_N75544, '$class'})):setSelectedIndex(Target_N75544, (fun(Target_N75564) -> (erlang:get({Target_N75564, '$class'})):getSelectedIndex(Target_N75564) end)(erlang:get({This, keyNameJComboBox}))) end)(erlang:get({This, keyIntegerJComboBox})).

okJButtonActionPerformed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):update(This),
            (fun(Target_N75675) -> (erlang:get({Target_N75675, '$class'})):setVisible(Target_N75675, false) end)((erlang:get({This, '$class'})):getKeyActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75721) -> (erlang:get({Target_N75721, '$class'})):put(Target_N75721, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

keyActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N75866) -> (erlang:get({Target_N75866, '$class'})):setVisible(Target_N75866, true) end)((erlang:get({This, '$class'})):getKeyActionJDialog(This)).

normalJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N75963) -> (erlang:get({Target_N75963, '$class'})):isSelected(Target_N75963) end)(erlang:get({This, normalJRadioButton})) of
            true ->
            (fun(Target_N75990) -> (erlang:get({Target_N75990, '$class'})):setNormal(Target_N75990) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76013) -> (erlang:get({Target_N76013, '$class'})):setSelected(Target_N76013, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N76043) -> (erlang:get({Target_N76043, '$class'})):setSelected(Target_N76043, false) end)(erlang:get({This, releaseJRadioButton}));
            false -> ok
        end.

releaseJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N76129) -> (erlang:get({Target_N76129, '$class'})):isSelected(Target_N76129) end)(erlang:get({This, releaseJRadioButton})) of
            true ->
            (fun(Target_N76156) -> (erlang:get({Target_N76156, '$class'})):setRelease(Target_N76156, true) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76186) -> (erlang:get({Target_N76186, '$class'})):setPress(Target_N76186, false) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76216) -> (erlang:get({Target_N76216, '$class'})):setSelected(Target_N76216, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N76246) -> (erlang:get({Target_N76246, '$class'})):setSelected(Target_N76246, false) end)(erlang:get({This, normalJRadioButton}));
            false -> ok
        end.

pressJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N76328) -> (erlang:get({Target_N76328, '$class'})):isSelected(Target_N76328) end)(erlang:get({This, pressJRadioButton})) of
            true ->
            (fun(Target_N76355) -> (erlang:get({Target_N76355, '$class'})):setPress(Target_N76355, true) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76385) -> (erlang:get({Target_N76385, '$class'})):setRelease(Target_N76385, false) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76415) -> (erlang:get({Target_N76415, '$class'})):setSelected(Target_N76415, false) end)(erlang:get({This, releaseJRadioButton})),
            (fun(Target_N76445) -> (erlang:get({Target_N76445, '$class'})):setSelected(Target_N76445, false) end)(erlang:get({This, normalJRadioButton}));
            false -> ok
        end.

