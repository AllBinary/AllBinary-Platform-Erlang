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

-module('KeyboardActionScriptInputJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, KeyActionScriptInputInterface),
    This.

'$init'(This, KeyActionScriptInputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, keyActionScriptInputInterface}, KeyActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, get(allbinary_java:static_key('TempInputRobotNames', 'DX_NAME'))),
        (get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (get({get({This, inputAutomationTypeJComboBox}), '$class'})):setModel(get({This, inputAutomationTypeJComboBox}), DefaultComboBoxModel),
        (get({get({This, keyNameJComboBox}), '$class'})):setModel(get({This, keyNameJComboBox}), 'KeyNameDefaultComboBoxModelFactory':getInstance()),
        (get({get({This, keyIntegerJComboBox}), '$class'})):setModel(get({This, keyIntegerJComboBox}), 'KeyCharDefaultComboBoxModelFactory':getInstance()),
        case (get({get({This, keyActionScriptInputInterface}), '$class'})):isNormal(get({This, keyActionScriptInputInterface})) of
            true ->
            (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), true),
            (get({get({This, pressJRadioButton}), '$class'})):setSelected(get({This, pressJRadioButton}), false),
            (get({get({This, releaseJRadioButton}), '$class'})):setSelected(get({This, releaseJRadioButton}), false);
            false ->
            case (get({get({This, keyActionScriptInputInterface}), '$class'})):isPress(get({This, keyActionScriptInputInterface})) of
            true ->
            (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), false),
            (get({get({This, pressJRadioButton}), '$class'})):setSelected(get({This, pressJRadioButton}), true),
            (get({get({This, releaseJRadioButton}), '$class'})):setSelected(get({This, releaseJRadioButton}), false);
            false ->
            case (get({get({This, keyActionScriptInputInterface}), '$class'})):isRelease(get({This, keyActionScriptInputInterface})) of
            true ->
            (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), false),
            (get({get({This, pressJRadioButton}), '$class'})):setSelected(get({This, pressJRadioButton}), false),
            (get({get({This, releaseJRadioButton}), '$class'})):setSelected(get({This, releaseJRadioButton}), true);
            false -> ok
        end
        end
        end,
        (get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (get({get({This, inputAutomationTypeJComboBox}), '$class'})):getModel(get({This, inputAutomationTypeJComboBox})),
        (get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N67194) -> (get({Target_N67194, '$class'})):getName(Target_N67194) end)((get({get({This, keyActionScriptInputInterface}), '$class'})):getInputRobotInterface(get({This, keyActionScriptInputInterface})))),
        (get({get({This, textJTextField}), '$class'})):setText(get({This, textJTextField}), (get({get({This, keyActionScriptInputInterface}), '$class'})):getText(get({This, keyActionScriptInputInterface}))),
        (get({get({This, delayJTextField}), '$class'})):setText(get({This, delayJTextField}), allbinary_java:to_string((get({get({This, keyActionScriptInputInterface}), '$class'})):getDelayBetweenKeys(get({This, keyActionScriptInputInterface})))),
        (get({get({This, timeJTextField}), '$class'})):setText(get({This, timeJTextField}), allbinary_java:to_string((get({get({This, keyActionScriptInputInterface}), '$class'})):getTime(get({This, keyActionScriptInputInterface})))),
        (get({get({This, keyActionScriptInputInterface}), '$class'})):log(get({This, keyActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (get({get({This, inputAutomationTypeJComboBox}), '$class'})):getModel(get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67553) -> (get({Target_N67553, '$class'})):isEmpty(Target_N67553, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setInputRobotInterface(get({This, keyActionScriptInputInterface}), (fun(Target_N67617) -> (get({Target_N67617, '$class'})):get(Target_N67617, SelectedItem) end)('InputRobotFactory':getInstance()));
            false -> ok
        end.

getSelectedKey(This) ->
        try
        ComboBoxModel = (get({get({This, keyNameJComboBox}), '$class'})):getModel(get({This, keyNameJComboBox})),
        SelectedItem = (get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67802) -> (get({Target_N67802, '$class'})):isEmpty(Target_N67802, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', (fun(Target_N67849) -> (get({Target_N67849, '$class'})):get(Target_N67849, SelectedItem) end)('KeySingletonFactory':getHashtable())});
            false -> ok
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateKeys(This) ->
        Text = (get({get({This, textJTextField}), '$class'})):getText(get({This, textJTextField})),
        (get({get({This, keyActionScriptInputInterface}), '$class'})):setText(get({This, keyActionScriptInputInterface}), Text).

% throws Exception
update(This) ->
        (get({This, '$class'})):updateInputType(This),
        (get({This, '$class'})):updateKeys(This),
        (get({get({This, keyActionScriptInputInterface}), '$class'})):setTime(get({This, keyActionScriptInputInterface}), (fun(Target_N68092) -> (get({Target_N68092, '$class'})):intValue(Target_N68092) end)(allbinary_java:to_string((get({get({This, timeJTextField}), '$class'})):getText(get({This, timeJTextField}))))),
        (get({get({This, keyActionScriptInputInterface}), '$class'})):log(get({This, keyActionScriptInputInterface})).

getKeyActionJDialog(This) ->
        get({This, keyActionJDialog}).

setKeyActionJDialog(This, KeyActionJDialog) ->
        put({This, keyActionJDialog}, KeyActionJDialog).

initComponents(This) ->
        put({This, keyActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, addKeyJLabel}, 'JLabel':new()),
        put({This, keyNameJComboBox}, 'JComboBox':new()),
        put({This, timeJTextField}, 'JTextField':new()),
        put({This, holdTimeJLabel}, 'JLabel':new()),
        put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        put({This, inputTypeJLabel}, 'JLabel':new()),
        put({This, delayJTextField}, 'JTextField':new()),
        put({This, delayBetweenJLabel}, 'JLabel':new()),
        put({This, testJLabel}, 'JLabel':new()),
        put({This, textJTextField}, 'JTextField':new()),
        put({This, pressJRadioButton}, 'JRadioButton':new()),
        put({This, releaseJRadioButton}, 'JRadioButton':new()),
        put({This, normalJRadioButton}, 'JRadioButton':new()),
        put({This, simultaneousJRadioButton}, 'JRadioButton':new()),
        put({This, sequenceJRadioButton}, 'JRadioButton':new()),
        put({This, jPanel1}, 'JPanel':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, keyIntegerJComboBox}, 'JComboBox':new()),
        put({This, keyActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, keyActionJDialog}), '$class'})):setMinimumSize(get({This, keyActionJDialog}), 'Dimension':new(255, 280)),
        (get({get({This, titleJLabel}), '$class'})):setHorizontalAlignment(get({This, titleJLabel}), get(allbinary_java:static_key('SwingConstants', 'CENTER'))),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "Keyboard Input Options"),
        (get({get({This, addKeyJLabel}), '$class'})):setText(get({This, addKeyJLabel}), "Add Key:"),
        (get({get({This, keyNameJComboBox}), '$class'})):addActionListener(get({This, keyNameJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, timeJTextField}), '$class'})):setText(get({This, timeJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, holdTimeJLabel}), '$class'})):setText(get({This, holdTimeJLabel}), "Hold Time (ms):"),
        (get({get({This, inputTypeJLabel}), '$class'})):setText(get({This, inputTypeJLabel}), "Input Type:"),
        (get({get({This, delayJTextField}), '$class'})):setText(get({This, delayJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, delayBetweenJLabel}), '$class'})):setText(get({This, delayBetweenJLabel}), "Delay Between Keys (ms):"),
        (get({get({This, testJLabel}), '$class'})):setText(get({This, testJLabel}), "Text:"),
        (get({get({This, textJTextField}), '$class'})):setText(get({This, textJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, pressJRadioButton}), '$class'})):setText(get({This, pressJRadioButton}), "Press"),
        (get({get({This, pressJRadioButton}), '$class'})):setBorder(get({This, pressJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, pressJRadioButton}), '$class'})):setMargin(get({This, pressJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, pressJRadioButton}), '$class'})):addActionListener(get({This, pressJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, releaseJRadioButton}), '$class'})):setText(get({This, releaseJRadioButton}), "Release"),
        (get({get({This, releaseJRadioButton}), '$class'})):setBorder(get({This, releaseJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, releaseJRadioButton}), '$class'})):setMargin(get({This, releaseJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, releaseJRadioButton}), '$class'})):addActionListener(get({This, releaseJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), true),
        (get({get({This, normalJRadioButton}), '$class'})):setText(get({This, normalJRadioButton}), "Normal"),
        (get({get({This, normalJRadioButton}), '$class'})):setBorder(get({This, normalJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, normalJRadioButton}), '$class'})):setMargin(get({This, normalJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, normalJRadioButton}), '$class'})):addActionListener(get({This, normalJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, simultaneousJRadioButton}), '$class'})):setSelected(get({This, simultaneousJRadioButton}), true),
        (get({get({This, simultaneousJRadioButton}), '$class'})):setText(get({This, simultaneousJRadioButton}), "Simultaneous"),
        (get({get({This, simultaneousJRadioButton}), '$class'})):setBorder(get({This, simultaneousJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, simultaneousJRadioButton}), '$class'})):setMargin(get({This, simultaneousJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, simultaneousJRadioButton}), '$class'})):addActionListener(get({This, simultaneousJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, sequenceJRadioButton}), '$class'})):setText(get({This, sequenceJRadioButton}), "Sequence"),
        (get({get({This, sequenceJRadioButton}), '$class'})):setBorder(get({This, sequenceJRadioButton}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, sequenceJRadioButton}), '$class'})):setMargin(get({This, sequenceJRadioButton}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, sequenceJRadioButton}), '$class'})):addActionListener(get({This, sequenceJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):setHorizontalTextPosition(get({This, okJButton}), get(allbinary_java:static_key('SwingConstants', 'CENTER'))),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), get({This, okJButton})),
        (get({get({This, keyIntegerJComboBox}), '$class'})):addActionListener(get({This, keyIntegerJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        KeyActionJDialogLayout = 'GroupLayout':new((get({get({This, keyActionJDialog}), '$class'})):getContentPane(get({This, keyActionJDialog}))),
        (fun(Target_N71288) -> (get({Target_N71288, '$class'})):setLayout(Target_N71288, KeyActionJDialogLayout) end)((get({get({This, keyActionJDialog}), '$class'})):getContentPane(get({This, keyActionJDialog}))),
        (get({KeyActionJDialogLayout, '$class'})):setHorizontalGroup(KeyActionJDialogLayout, (fun(Target_N71347) -> (get({Target_N71347, '$class'})):addComponent(Target_N71347, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71354) -> (get({Target_N71354, '$class'})):addComponent(Target_N71354, get({This, titleJLabel}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71361) -> (get({Target_N71361, '$class'})):addGroup(Target_N71361, (fun(Target_N71413) -> (get({Target_N71413, '$class'})):addContainerGap(Target_N71413) end)((fun(Target_N71420) -> (get({Target_N71420, '$class'})):addGroup(Target_N71420, (fun(Target_N71453) -> (get({Target_N71453, '$class'})):addGroup(Target_N71453, (fun(Target_N72663) -> (get({Target_N72663, '$class'})):addComponent(Target_N72663, get({This, sequenceJRadioButton})) end)((fun(Target_N72670) -> (get({Target_N72670, '$class'})):addPreferredGap(Target_N72670, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72677) -> (get({Target_N72677, '$class'})):addComponent(Target_N72677, get({This, simultaneousJRadioButton})) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71460) -> (get({Target_N71460, '$class'})):addGroup(Target_N71460, (fun(Target_N72514) -> (get({Target_N72514, '$class'})):addComponent(Target_N72514, get({This, delayJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 68, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72521) -> (get({Target_N72521, '$class'})):addPreferredGap(Target_N72521, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N72528) -> (get({Target_N72528, '$class'})):addComponent(Target_N72528, get({This, delayBetweenJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71467) -> (get({Target_N71467, '$class'})):addGroup(Target_N71467, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72397) -> (get({Target_N72397, '$class'})):addComponent(Target_N72397, get({This, timeJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 113, 'Short':'MAX_VALUE'()) end)((fun(Target_N72404) -> (get({Target_N72404, '$class'})):addGap(Target_N72404, 22, 22, 22) end)((fun(Target_N72411) -> (get({Target_N72411, '$class'})):addComponent(Target_N72411, get({This, holdTimeJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71474) -> (get({Target_N71474, '$class'})):addGroup(Target_N71474, (fun(Target_N72171) -> (get({Target_N72171, '$class'})):addPreferredGap(Target_N72171, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 48, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72178) -> (get({Target_N72178, '$class'})):addComponent(Target_N72178, get({This, releaseJRadioButton})) end)((fun(Target_N72185) -> (get({Target_N72185, '$class'})):addPreferredGap(Target_N72185, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72192) -> (get({Target_N72192, '$class'})):addComponent(Target_N72192, get({This, pressJRadioButton})) end)((fun(Target_N72199) -> (get({Target_N72199, '$class'})):addPreferredGap(Target_N72199, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72206) -> (get({Target_N72206, '$class'})):addComponent(Target_N72206, get({This, normalJRadioButton})) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))) end)((fun(Target_N71481) -> (get({Target_N71481, '$class'})):addComponent(Target_N71481, get({This, testJLabel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 60, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71488) -> (get({Target_N71488, '$class'})):addGroup(Target_N71488, (fun(Target_N71540) -> (get({Target_N71540, '$class'})):addGroup(Target_N71540, (fun(Target_N71792) -> (get({Target_N71792, '$class'})):addGroup(Target_N71792, (fun(Target_N71966) -> (get({Target_N71966, '$class'})):addComponent(Target_N71966, get({This, keyIntegerJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71973) -> (get({Target_N71973, '$class'})):addPreferredGap(Target_N71973, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71980) -> (get({Target_N71980, '$class'})):addComponent(Target_N71980, get({This, keyNameJComboBox}), 0, 101, 'Short':'MAX_VALUE'()) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71799) -> (get({Target_N71799, '$class'})):addComponent(Target_N71799, get({This, textJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 148, 'Short':'MAX_VALUE'()) end)((fun(Target_N71806) -> (get({Target_N71806, '$class'})):addComponent(Target_N71806, get({This, inputAutomationTypeJComboBox}), 0, 148, 'Short':'MAX_VALUE'()) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N71547) -> (get({Target_N71547, '$class'})):addPreferredGap(Target_N71547, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71554) -> (get({Target_N71554, '$class'})):addGroup(Target_N71554, (fun(Target_N71579) -> (get({Target_N71579, '$class'})):addComponent(Target_N71579, get({This, inputTypeJLabel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71586) -> (get({Target_N71586, '$class'})):addComponent(Target_N71586, get({This, addKeyJLabel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))))) end)((fun(Target_N71427) -> (get({Target_N71427, '$class'})):addContainerGap(Target_N71427) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))),
        (get({KeyActionJDialogLayout, '$class'})):setVerticalGroup(KeyActionJDialogLayout, (fun(Target_N72902) -> (get({Target_N72902, '$class'})):addGroup(Target_N72902, (fun(Target_N72954) -> (get({Target_N72954, '$class'})):addContainerGap(Target_N72954) end)((fun(Target_N72961) -> (get({Target_N72961, '$class'})):addComponent(Target_N72961, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72968) -> (get({Target_N72968, '$class'})):addPreferredGap(Target_N72968, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72975) -> (get({Target_N72975, '$class'})):addGroup(Target_N72975, (fun(Target_N74142) -> (get({Target_N74142, '$class'})):addComponent(Target_N74142, get({This, sequenceJRadioButton})) end)((fun(Target_N74149) -> (get({Target_N74149, '$class'})):addComponent(Target_N74149, get({This, simultaneousJRadioButton})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72982) -> (get({Target_N72982, '$class'})):addPreferredGap(Target_N72982, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72989) -> (get({Target_N72989, '$class'})):addGroup(Target_N72989, (fun(Target_N73981) -> (get({Target_N73981, '$class'})):addComponent(Target_N73981, get({This, delayJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73988) -> (get({Target_N73988, '$class'})):addComponent(Target_N73988, get({This, delayBetweenJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72996) -> (get({Target_N72996, '$class'})):addPreferredGap(Target_N72996, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73003) -> (get({Target_N73003, '$class'})):addGroup(Target_N73003, (fun(Target_N73820) -> (get({Target_N73820, '$class'})):addComponent(Target_N73820, get({This, timeJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73827) -> (get({Target_N73827, '$class'})):addComponent(Target_N73827, get({This, holdTimeJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73010) -> (get({Target_N73010, '$class'})):addPreferredGap(Target_N73010, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73017) -> (get({Target_N73017, '$class'})):addGroup(Target_N73017, (fun(Target_N73688) -> (get({Target_N73688, '$class'})):addComponent(Target_N73688, get({This, releaseJRadioButton})) end)((fun(Target_N73695) -> (get({Target_N73695, '$class'})):addComponent(Target_N73695, get({This, normalJRadioButton})) end)((fun(Target_N73702) -> (get({Target_N73702, '$class'})):addComponent(Target_N73702, get({This, pressJRadioButton})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N73024) -> (get({Target_N73024, '$class'})):addPreferredGap(Target_N73024, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73031) -> (get({Target_N73031, '$class'})):addGroup(Target_N73031, (fun(Target_N73527) -> (get({Target_N73527, '$class'})):addComponent(Target_N73527, get({This, textJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73534) -> (get({Target_N73534, '$class'})):addComponent(Target_N73534, get({This, testJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73038) -> (get({Target_N73038, '$class'})):addPreferredGap(Target_N73038, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73045) -> (get({Target_N73045, '$class'})):addGroup(Target_N73045, (fun(Target_N73299) -> (get({Target_N73299, '$class'})):addComponent(Target_N73299, get({This, keyNameJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73306) -> (get({Target_N73306, '$class'})):addComponent(Target_N73306, get({This, keyIntegerJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73313) -> (get({Target_N73313, '$class'})):addComponent(Target_N73313, get({This, addKeyJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N73052) -> (get({Target_N73052, '$class'})):addPreferredGap(Target_N73052, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73059) -> (get({Target_N73059, '$class'})):addGroup(Target_N73059, (fun(Target_N73138) -> (get({Target_N73138, '$class'})):addComponent(Target_N73138, get({This, inputAutomationTypeJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73145) -> (get({Target_N73145, '$class'})):addComponent(Target_N73145, get({This, inputTypeJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73066) -> (get({Target_N73066, '$class'})):addPreferredGap(Target_N73066, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73073) -> (get({Target_N73073, '$class'})):addComponent(Target_N73073, get({This, titleJLabel})) end)((get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))))))))))))))) end)((get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (get({get({This, keyActionJButton}), '$class'})):setText(get({This, keyActionJButton}), "Edit"),
        (get({get({This, keyActionJButton}), '$class'})):addActionListener(get({This, keyActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Key:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74617) -> (get({Target_N74617, '$class'})):addGroup(Target_N74617, (fun(Target_N74669) -> (get({Target_N74669, '$class'})):addComponent(Target_N74669, get({This, keyActionJButton})) end)((fun(Target_N74676) -> (get({Target_N74676, '$class'})):addPreferredGap(Target_N74676, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 49, 'Short':'MAX_VALUE'()) end)((fun(Target_N74683) -> (get({Target_N74683, '$class'})):addComponent(Target_N74683, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74803) -> (get({Target_N74803, '$class'})):addGroup(Target_N74803, (fun(Target_N74855) -> (get({Target_N74855, '$class'})):addComponent(Target_N74855, get({This, keyActionJButton})) end)((fun(Target_N74862) -> (get({Target_N74862, '$class'})):addComponent(Target_N74862, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

prependText(This, Integer) ->
        case (Integer =/= undefined) of
            true ->
            NewKey = allbinary_java:string_concat([allbinary_java:string_concat(["&#", (get({Integer, '$class'})):toString(Integer)]), ";"]),
            (get({get({This, textJTextField}), '$class'})):setText(get({This, textJTextField}), allbinary_java:string_concat([NewKey, (get({get({This, textJTextField}), '$class'})):getText(get({This, textJTextField}))]));
            false -> ok
        end.

keyIntegerJComboBoxActionPerformed(This, Evt) ->
        (get({get({This, keyIntegerJComboBox}), '$class'})):getSelectedIndex(get({This, keyIntegerJComboBox})),
        (get({get({This, keyNameJComboBox}), '$class'})):setSelectedIndex(get({This, keyNameJComboBox}), (get({get({This, keyIntegerJComboBox}), '$class'})):getSelectedIndex(get({This, keyIntegerJComboBox}))).

sequenceJRadioButtonActionPerformed(This, Evt) ->
        case (get({get({This, sequenceJRadioButton}), '$class'})):isSelected(get({This, sequenceJRadioButton})) of
            true ->
            (get({get({This, delayJTextField}), '$class'})):setText(get({This, delayJTextField}), get({'CommonPhoneStrings':getInstance(), 'ONE'})),
            (get({get({This, simultaneousJRadioButton}), '$class'})):setSelected(get({This, simultaneousJRadioButton}), false);
            false -> ok
        end.

simultaneousJRadioButtonActionPerformed(This, Evt) ->
        case (get({get({This, simultaneousJRadioButton}), '$class'})):isSelected(get({This, simultaneousJRadioButton})) of
            true ->
            (get({get({This, delayJTextField}), '$class'})):setText(get({This, delayJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
            (get({get({This, sequenceJRadioButton}), '$class'})):setSelected(get({This, sequenceJRadioButton}), false);
            false -> ok
        end.

keyNameJComboBoxActionPerformed(This, Evt) ->
        Integer = (get({This, '$class'})):getSelectedKey(This),
        (get({This, '$class'})):prependText(This, Integer),
        (get({get({This, keyIntegerJComboBox}), '$class'})):setSelectedIndex(get({This, keyIntegerJComboBox}), (get({get({This, keyNameJComboBox}), '$class'})):getSelectedIndex(get({This, keyNameJComboBox}))).

okJButtonActionPerformed(This, Evt) ->
        try
            (get({This, '$class'})):update(This),
            (fun(Target_N75852) -> (get({Target_N75852, '$class'})):setVisible(Target_N75852, false) end)((get({This, '$class'})):getKeyActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E)
        end.

keyActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N76043) -> (get({Target_N76043, '$class'})):setVisible(Target_N76043, true) end)((get({This, '$class'})):getKeyActionJDialog(This)).

normalJRadioButtonActionPerformed(This, Evt) ->
        case (get({get({This, normalJRadioButton}), '$class'})):isSelected(get({This, normalJRadioButton})) of
            true ->
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setNormal(get({This, keyActionScriptInputInterface})),
            (get({get({This, pressJRadioButton}), '$class'})):setSelected(get({This, pressJRadioButton}), false),
            (get({get({This, releaseJRadioButton}), '$class'})):setSelected(get({This, releaseJRadioButton}), false);
            false -> ok
        end.

releaseJRadioButtonActionPerformed(This, Evt) ->
        case (get({get({This, releaseJRadioButton}), '$class'})):isSelected(get({This, releaseJRadioButton})) of
            true ->
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setRelease(get({This, keyActionScriptInputInterface}), true),
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setPress(get({This, keyActionScriptInputInterface}), false),
            (get({get({This, pressJRadioButton}), '$class'})):setSelected(get({This, pressJRadioButton}), false),
            (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), false);
            false -> ok
        end.

pressJRadioButtonActionPerformed(This, Evt) ->
        case (get({get({This, pressJRadioButton}), '$class'})):isSelected(get({This, pressJRadioButton})) of
            true ->
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setPress(get({This, keyActionScriptInputInterface}), true),
            (get({get({This, keyActionScriptInputInterface}), '$class'})):setRelease(get({This, keyActionScriptInputInterface}), false),
            (get({get({This, releaseJRadioButton}), '$class'})):setSelected(get({This, releaseJRadioButton}), false),
            (get({get({This, normalJRadioButton}), '$class'})):setSelected(get({This, normalJRadioButton}), false);
            false -> ok
        end.

