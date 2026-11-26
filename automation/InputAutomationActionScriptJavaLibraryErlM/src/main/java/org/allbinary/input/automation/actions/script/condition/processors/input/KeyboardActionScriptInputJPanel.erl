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
        (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):putF(Target_N66350, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, keyActionScriptInputInterface}, KeyActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'DX_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (fun(Target_N66577) -> (erlang:get({Target_N66577, '$class'})):setModel(Target_N66577, DefaultComboBoxModel) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):setModel(Target_N66611, 'KeyNameDefaultComboBoxModelFactory':getInstance()) end)(erlang:get({This, keyNameJComboBox})),
        (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):setModel(Target_N66657, 'KeyCharDefaultComboBoxModelFactory':getInstance()) end)(erlang:get({This, keyIntegerJComboBox})),
        case (fun(Target_N66699) -> (erlang:get({Target_N66699, '$class'})):isNormal(Target_N66699) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N66966) -> (erlang:get({Target_N66966, '$class'})):setSelected(Target_N66966, true) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):setSelected(Target_N66996, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):setSelected(Target_N67026, false) end)(erlang:get({This, releaseJRadioButton}));
            false ->
            case (fun(Target_N66721) -> (erlang:get({Target_N66721, '$class'})):isPress(Target_N66721) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N66868) -> (erlang:get({Target_N66868, '$class'})):setSelected(Target_N66868, false) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):setSelected(Target_N66898, true) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):setSelected(Target_N66928, false) end)(erlang:get({This, releaseJRadioButton}));
            false ->
            case (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):isRelease(Target_N66743) end)(erlang:get({This, keyActionScriptInputInterface})) of
            true ->
            (fun(Target_N66770) -> (erlang:get({Target_N66770, '$class'})):setSelected(Target_N66770, false) end)(erlang:get({This, normalJRadioButton})),
            (fun(Target_N66800) -> (erlang:get({Target_N66800, '$class'})):setSelected(Target_N66800, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):setSelected(Target_N66830, true) end)(erlang:get({This, releaseJRadioButton}));
            false -> ok
        end
        end
        end,
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (fun(Target_N67139) -> (erlang:get({Target_N67139, '$class'})):getModel(Target_N67139) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):getName(Target_N67194) end)((fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):getInputRobotInterface(Target_N67201) end)(erlang:get({This, keyActionScriptInputInterface})))),
        (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):setText(Target_N67227, (fun(Target_N67247) -> (erlang:get({Target_N67247, '$class'})):getText(Target_N67247) end)(erlang:get({This, keyActionScriptInputInterface}))) end)(erlang:get({This, textJTextField})),
        (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):setText(Target_N67272, allbinary_java:to_string((fun(Target_N67309) -> (erlang:get({Target_N67309, '$class'})):getDelayBetweenKeys(Target_N67309) end)(erlang:get({This, keyActionScriptInputInterface})))) end)(erlang:get({This, delayJTextField})),
        (fun(Target_N67336) -> (erlang:get({Target_N67336, '$class'})):setText(Target_N67336, allbinary_java:to_string((fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):getTime(Target_N67373) end)(erlang:get({This, keyActionScriptInputInterface})))) end)(erlang:get({This, timeJTextField})),
        (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):log(Target_N67400) end)(erlang:get({This, keyActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (fun(Target_N67456) -> (erlang:get({Target_N67456, '$class'})):getModel(Target_N67456) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67553) -> (erlang:get({Target_N67553, '$class'})):isEmpty(Target_N67553, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (fun(Target_N67597) -> (erlang:get({Target_N67597, '$class'})):setInputRobotInterface(Target_N67597, (fun(Target_N67617) -> (erlang:get({Target_N67617, '$class'})):get(Target_N67617, SelectedItem) end)('InputRobotFactory':getInstance())) end)(erlang:get({This, keyActionScriptInputInterface}));
            false -> ok
        end.

getSelectedKey(This) ->
        try
        ComboBoxModel = (fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):getModel(Target_N67705) end)(erlang:get({This, keyNameJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):isEmpty(Target_N67802, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            throw({'$return', (fun(Target_N67849) -> (erlang:get({Target_N67849, '$class'})):get(Target_N67849, SelectedItem) end)('KeySingletonFactory':getHashtable())});
            false -> ok
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

updateKeys(This) ->
        Text = (fun(Target_N67945) -> (erlang:get({Target_N67945, '$class'})):getText(Target_N67945) end)(erlang:get({This, textJTextField})),
        (fun(Target_N67983) -> (erlang:get({Target_N67983, '$class'})):setText(Target_N67983, Text) end)(erlang:get({This, keyActionScriptInputInterface})).

% throws Exception
update(This) ->
        (erlang:get({This, '$class'})):updateInputType(This),
        (erlang:get({This, '$class'})):updateKeys(This),
        (fun(Target_N68072) -> (erlang:get({Target_N68072, '$class'})):setTime(Target_N68072, (fun(Target_N68092) -> (erlang:get({Target_N68092, '$class'})):intValue(Target_N68092) end)(allbinary_java:to_string((fun(Target_N68116) -> (erlang:get({Target_N68116, '$class'})):getText(Target_N68116) end)(erlang:get({This, timeJTextField}))))) end)(erlang:get({This, keyActionScriptInputInterface})),
        (fun(Target_N68144) -> (erlang:get({Target_N68144, '$class'})):log(Target_N68144) end)(erlang:get({This, keyActionScriptInputInterface})).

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
        (fun(Target_N69025) -> (erlang:get({Target_N69025, '$class'})):setMinimumSize(Target_N69025, 'Dimension':new(255, 280)) end)(erlang:get({This, keyActionJDialog})),
        (fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):setHorizontalAlignment(Target_N69074, erlang:get(allbinary_java:static_key('SwingConstants', 'CENTER'))) end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69116) -> (erlang:get({Target_N69116, '$class'})):setText(Target_N69116, "Keyboard Input Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69146) -> (erlang:get({Target_N69146, '$class'})):setText(Target_N69146, "Add Key:") end)(erlang:get({This, addKeyJLabel})),
        (fun(Target_N69176) -> (erlang:get({Target_N69176, '$class'})):addActionListener(Target_N69176, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, keyNameJComboBox})),
        (fun(Target_N69285) -> (erlang:get({Target_N69285, '$class'})):setText(Target_N69285, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, timeJTextField})),
        (fun(Target_N69335) -> (erlang:get({Target_N69335, '$class'})):setText(Target_N69335, "Hold Time (ms):") end)(erlang:get({This, holdTimeJLabel})),
        (fun(Target_N69365) -> (erlang:get({Target_N69365, '$class'})):setText(Target_N69365, "Input Type:") end)(erlang:get({This, inputTypeJLabel})),
        (fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):setText(Target_N69395, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, delayJTextField})),
        (fun(Target_N69445) -> (erlang:get({Target_N69445, '$class'})):setText(Target_N69445, "Delay Between Keys (ms):") end)(erlang:get({This, delayBetweenJLabel})),
        (fun(Target_N69475) -> (erlang:get({Target_N69475, '$class'})):setText(Target_N69475, "Text:") end)(erlang:get({This, testJLabel})),
        (fun(Target_N69505) -> (erlang:get({Target_N69505, '$class'})):setText(Target_N69505, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, textJTextField})),
        (fun(Target_N69555) -> (erlang:get({Target_N69555, '$class'})):setText(Target_N69555, "Press") end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N69585) -> (erlang:get({Target_N69585, '$class'})):setBorder(Target_N69585, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N69646) -> (erlang:get({Target_N69646, '$class'})):setMargin(Target_N69646, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N69703) -> (erlang:get({Target_N69703, '$class'})):addActionListener(Target_N69703, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, pressJRadioButton})),
        (fun(Target_N69812) -> (erlang:get({Target_N69812, '$class'})):setText(Target_N69812, "Release") end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N69842) -> (erlang:get({Target_N69842, '$class'})):setBorder(Target_N69842, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N69903) -> (erlang:get({Target_N69903, '$class'})):setMargin(Target_N69903, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N69960) -> (erlang:get({Target_N69960, '$class'})):addActionListener(Target_N69960, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, releaseJRadioButton})),
        (fun(Target_N70069) -> (erlang:get({Target_N70069, '$class'})):setSelected(Target_N70069, true) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70099) -> (erlang:get({Target_N70099, '$class'})):setText(Target_N70099, "Normal") end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70129) -> (erlang:get({Target_N70129, '$class'})):setBorder(Target_N70129, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70190) -> (erlang:get({Target_N70190, '$class'})):setMargin(Target_N70190, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70247) -> (erlang:get({Target_N70247, '$class'})):addActionListener(Target_N70247, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, normalJRadioButton})),
        (fun(Target_N70356) -> (erlang:get({Target_N70356, '$class'})):setSelected(Target_N70356, true) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70386) -> (erlang:get({Target_N70386, '$class'})):setText(Target_N70386, "Simultaneous") end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70416) -> (erlang:get({Target_N70416, '$class'})):setBorder(Target_N70416, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70477) -> (erlang:get({Target_N70477, '$class'})):setMargin(Target_N70477, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70534) -> (erlang:get({Target_N70534, '$class'})):addActionListener(Target_N70534, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, simultaneousJRadioButton})),
        (fun(Target_N70643) -> (erlang:get({Target_N70643, '$class'})):setText(Target_N70643, "Sequence") end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70673) -> (erlang:get({Target_N70673, '$class'})):setBorder(Target_N70673, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70734) -> (erlang:get({Target_N70734, '$class'})):setMargin(Target_N70734, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70791) -> (erlang:get({Target_N70791, '$class'})):addActionListener(Target_N70791, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, sequenceJRadioButton})),
        (fun(Target_N70900) -> (erlang:get({Target_N70900, '$class'})):setText(Target_N70900, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N70930) -> (erlang:get({Target_N70930, '$class'})):setHorizontalTextPosition(Target_N70930, erlang:get(allbinary_java:static_key('SwingConstants', 'CENTER'))) end)(erlang:get({This, okJButton})),
        (fun(Target_N70972) -> (erlang:get({Target_N70972, '$class'})):addActionListener(Target_N70972, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        (fun(Target_N71081) -> (erlang:get({Target_N71081, '$class'})):add(Target_N71081, erlang:get({This, okJButton})) end)(erlang:get({This, jPanel1})),
        (fun(Target_N71118) -> (erlang:get({Target_N71118, '$class'})):addActionListener(Target_N71118, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, keyIntegerJComboBox})),
        KeyActionJDialogLayout = 'GroupLayout':new((fun(Target_N71248) -> (erlang:get({Target_N71248, '$class'})):getContentPane(Target_N71248) end)(erlang:get({This, keyActionJDialog}))),
        (fun(Target_N71288) -> (erlang:get({Target_N71288, '$class'})):setLayout(Target_N71288, KeyActionJDialogLayout) end)((fun(Target_N71295) -> (erlang:get({Target_N71295, '$class'})):getContentPane(Target_N71295) end)(erlang:get({This, keyActionJDialog}))),
        (erlang:get({KeyActionJDialogLayout, '$class'})):setHorizontalGroup(KeyActionJDialogLayout, (fun(Target_N71347) -> (erlang:get({Target_N71347, '$class'})):addComponent(Target_N71347, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71354) -> (erlang:get({Target_N71354, '$class'})):addComponent(Target_N71354, erlang:get({This, titleJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 229, 'Short':'MAX_VALUE'()) end)((fun(Target_N71361) -> (erlang:get({Target_N71361, '$class'})):addGroup(Target_N71361, (fun(Target_N71413) -> (erlang:get({Target_N71413, '$class'})):addContainerGap(Target_N71413) end)((fun(Target_N71420) -> (erlang:get({Target_N71420, '$class'})):addGroup(Target_N71420, (fun(Target_N71453) -> (erlang:get({Target_N71453, '$class'})):addGroup(Target_N71453, (fun(Target_N72663) -> (erlang:get({Target_N72663, '$class'})):addComponent(Target_N72663, erlang:get({This, sequenceJRadioButton})) end)((fun(Target_N72670) -> (erlang:get({Target_N72670, '$class'})):addPreferredGap(Target_N72670, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72677) -> (erlang:get({Target_N72677, '$class'})):addComponent(Target_N72677, erlang:get({This, simultaneousJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71460) -> (erlang:get({Target_N71460, '$class'})):addGroup(Target_N71460, (fun(Target_N72514) -> (erlang:get({Target_N72514, '$class'})):addComponent(Target_N72514, erlang:get({This, delayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 68, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72521) -> (erlang:get({Target_N72521, '$class'})):addPreferredGap(Target_N72521, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N72528) -> (erlang:get({Target_N72528, '$class'})):addComponent(Target_N72528, erlang:get({This, delayBetweenJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71467) -> (erlang:get({Target_N71467, '$class'})):addGroup(Target_N71467, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72397) -> (erlang:get({Target_N72397, '$class'})):addComponent(Target_N72397, erlang:get({This, timeJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 113, 'Short':'MAX_VALUE'()) end)((fun(Target_N72404) -> (erlang:get({Target_N72404, '$class'})):addGap(Target_N72404, 22, 22, 22) end)((fun(Target_N72411) -> (erlang:get({Target_N72411, '$class'})):addComponent(Target_N72411, erlang:get({This, holdTimeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71474) -> (erlang:get({Target_N71474, '$class'})):addGroup(Target_N71474, (fun(Target_N72171) -> (erlang:get({Target_N72171, '$class'})):addPreferredGap(Target_N72171, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 48, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72178) -> (erlang:get({Target_N72178, '$class'})):addComponent(Target_N72178, erlang:get({This, releaseJRadioButton})) end)((fun(Target_N72185) -> (erlang:get({Target_N72185, '$class'})):addPreferredGap(Target_N72185, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72192) -> (erlang:get({Target_N72192, '$class'})):addComponent(Target_N72192, erlang:get({This, pressJRadioButton})) end)((fun(Target_N72199) -> (erlang:get({Target_N72199, '$class'})):addPreferredGap(Target_N72199, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72206) -> (erlang:get({Target_N72206, '$class'})):addComponent(Target_N72206, erlang:get({This, normalJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))) end)((fun(Target_N71481) -> (erlang:get({Target_N71481, '$class'})):addComponent(Target_N71481, erlang:get({This, testJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 60, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71488) -> (erlang:get({Target_N71488, '$class'})):addGroup(Target_N71488, (fun(Target_N71540) -> (erlang:get({Target_N71540, '$class'})):addGroup(Target_N71540, (fun(Target_N71792) -> (erlang:get({Target_N71792, '$class'})):addGroup(Target_N71792, (fun(Target_N71966) -> (erlang:get({Target_N71966, '$class'})):addComponent(Target_N71966, erlang:get({This, keyIntegerJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71973) -> (erlang:get({Target_N71973, '$class'})):addPreferredGap(Target_N71973, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71980) -> (erlang:get({Target_N71980, '$class'})):addComponent(Target_N71980, erlang:get({This, keyNameJComboBox}), 0, 101, 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((fun(Target_N71799) -> (erlang:get({Target_N71799, '$class'})):addComponent(Target_N71799, erlang:get({This, textJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 148, 'Short':'MAX_VALUE'()) end)((fun(Target_N71806) -> (erlang:get({Target_N71806, '$class'})):addComponent(Target_N71806, erlang:get({This, inputAutomationTypeJComboBox}), 0, 148, 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N71547) -> (erlang:get({Target_N71547, '$class'})):addPreferredGap(Target_N71547, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71554) -> (erlang:get({Target_N71554, '$class'})):addGroup(Target_N71554, (fun(Target_N71579) -> (erlang:get({Target_N71579, '$class'})):addComponent(Target_N71579, erlang:get({This, inputTypeJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71586) -> (erlang:get({Target_N71586, '$class'})):addComponent(Target_N71586, erlang:get({This, addKeyJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))))) end)((fun(Target_N71427) -> (erlang:get({Target_N71427, '$class'})):addContainerGap(Target_N71427) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))),
        (erlang:get({KeyActionJDialogLayout, '$class'})):setVerticalGroup(KeyActionJDialogLayout, (fun(Target_N72902) -> (erlang:get({Target_N72902, '$class'})):addGroup(Target_N72902, (fun(Target_N72954) -> (erlang:get({Target_N72954, '$class'})):addContainerGap(Target_N72954) end)((fun(Target_N72961) -> (erlang:get({Target_N72961, '$class'})):addComponent(Target_N72961, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72968) -> (erlang:get({Target_N72968, '$class'})):addPreferredGap(Target_N72968, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72975) -> (erlang:get({Target_N72975, '$class'})):addGroup(Target_N72975, (fun(Target_N74142) -> (erlang:get({Target_N74142, '$class'})):addComponent(Target_N74142, erlang:get({This, sequenceJRadioButton})) end)((fun(Target_N74149) -> (erlang:get({Target_N74149, '$class'})):addComponent(Target_N74149, erlang:get({This, simultaneousJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72982) -> (erlang:get({Target_N72982, '$class'})):addPreferredGap(Target_N72982, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72989) -> (erlang:get({Target_N72989, '$class'})):addGroup(Target_N72989, (fun(Target_N73981) -> (erlang:get({Target_N73981, '$class'})):addComponent(Target_N73981, erlang:get({This, delayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73988) -> (erlang:get({Target_N73988, '$class'})):addComponent(Target_N73988, erlang:get({This, delayBetweenJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72996) -> (erlang:get({Target_N72996, '$class'})):addPreferredGap(Target_N72996, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73003) -> (erlang:get({Target_N73003, '$class'})):addGroup(Target_N73003, (fun(Target_N73820) -> (erlang:get({Target_N73820, '$class'})):addComponent(Target_N73820, erlang:get({This, timeJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73827) -> (erlang:get({Target_N73827, '$class'})):addComponent(Target_N73827, erlang:get({This, holdTimeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73010) -> (erlang:get({Target_N73010, '$class'})):addPreferredGap(Target_N73010, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73017) -> (erlang:get({Target_N73017, '$class'})):addGroup(Target_N73017, (fun(Target_N73688) -> (erlang:get({Target_N73688, '$class'})):addComponent(Target_N73688, erlang:get({This, releaseJRadioButton})) end)((fun(Target_N73695) -> (erlang:get({Target_N73695, '$class'})):addComponent(Target_N73695, erlang:get({This, normalJRadioButton})) end)((fun(Target_N73702) -> (erlang:get({Target_N73702, '$class'})):addComponent(Target_N73702, erlang:get({This, pressJRadioButton})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N73024) -> (erlang:get({Target_N73024, '$class'})):addPreferredGap(Target_N73024, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73031) -> (erlang:get({Target_N73031, '$class'})):addGroup(Target_N73031, (fun(Target_N73527) -> (erlang:get({Target_N73527, '$class'})):addComponent(Target_N73527, erlang:get({This, textJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73534) -> (erlang:get({Target_N73534, '$class'})):addComponent(Target_N73534, erlang:get({This, testJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73038) -> (erlang:get({Target_N73038, '$class'})):addPreferredGap(Target_N73038, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73045) -> (erlang:get({Target_N73045, '$class'})):addGroup(Target_N73045, (fun(Target_N73299) -> (erlang:get({Target_N73299, '$class'})):addComponent(Target_N73299, erlang:get({This, keyNameJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73306) -> (erlang:get({Target_N73306, '$class'})):addComponent(Target_N73306, erlang:get({This, keyIntegerJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73313) -> (erlang:get({Target_N73313, '$class'})):addComponent(Target_N73313, erlang:get({This, addKeyJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N73052) -> (erlang:get({Target_N73052, '$class'})):addPreferredGap(Target_N73052, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73059) -> (erlang:get({Target_N73059, '$class'})):addGroup(Target_N73059, (fun(Target_N73138) -> (erlang:get({Target_N73138, '$class'})):addComponent(Target_N73138, erlang:get({This, inputAutomationTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73145) -> (erlang:get({Target_N73145, '$class'})):addComponent(Target_N73145, erlang:get({This, inputTypeJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73066) -> (erlang:get({Target_N73066, '$class'})):addPreferredGap(Target_N73066, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73073) -> (erlang:get({Target_N73073, '$class'})):addComponent(Target_N73073, erlang:get({This, titleJLabel})) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createSequentialGroup(KeyActionJDialogLayout)))))))))))))))))))) end)((erlang:get({KeyActionJDialogLayout, '$class'})):createParallelGroup(KeyActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N74360) -> (erlang:get({Target_N74360, '$class'})):setText(Target_N74360, "Edit") end)(erlang:get({This, keyActionJButton})),
        (fun(Target_N74390) -> (erlang:get({Target_N74390, '$class'})):addActionListener(Target_N74390, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, keyActionJButton})),
        (fun(Target_N74499) -> (erlang:get({Target_N74499, '$class'})):setText(Target_N74499, "Key:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74617) -> (erlang:get({Target_N74617, '$class'})):addGroup(Target_N74617, (fun(Target_N74669) -> (erlang:get({Target_N74669, '$class'})):addComponent(Target_N74669, erlang:get({This, keyActionJButton})) end)((fun(Target_N74676) -> (erlang:get({Target_N74676, '$class'})):addPreferredGap(Target_N74676, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 49, 'Short':'MAX_VALUE'()) end)((fun(Target_N74683) -> (erlang:get({Target_N74683, '$class'})):addComponent(Target_N74683, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74803) -> (erlang:get({Target_N74803, '$class'})):addGroup(Target_N74803, (fun(Target_N74855) -> (erlang:get({Target_N74855, '$class'})):addComponent(Target_N74855, erlang:get({This, keyActionJButton})) end)((fun(Target_N74862) -> (erlang:get({Target_N74862, '$class'})):addComponent(Target_N74862, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

prependText(This, Integer) ->
        case (Integer =/= undefined) of
            true ->
            NewKey = allbinary_java:string_concat([allbinary_java:string_concat(["&#", (erlang:get({Integer, '$class'})):toString(Integer)]), ";"]),
            (fun(Target_N75058) -> (erlang:get({Target_N75058, '$class'})):setText(Target_N75058, allbinary_java:string_concat([NewKey, (fun(Target_N75090) -> (erlang:get({Target_N75090, '$class'})):getText(Target_N75090) end)(erlang:get({This, textJTextField}))])) end)(erlang:get({This, textJTextField}));
            false -> ok
        end.

keyIntegerJComboBoxActionPerformed(This, Evt) ->
        (fun(Target_N75168) -> (erlang:get({Target_N75168, '$class'})):getSelectedIndex(Target_N75168) end)(erlang:get({This, keyIntegerJComboBox})),
        (fun(Target_N75195) -> (erlang:get({Target_N75195, '$class'})):setSelectedIndex(Target_N75195, (fun(Target_N75215) -> (erlang:get({Target_N75215, '$class'})):getSelectedIndex(Target_N75215) end)(erlang:get({This, keyIntegerJComboBox}))) end)(erlang:get({This, keyNameJComboBox})).

sequenceJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N75299) -> (erlang:get({Target_N75299, '$class'})):isSelected(Target_N75299) end)(erlang:get({This, sequenceJRadioButton})) of
            true ->
            (fun(Target_N75326) -> (erlang:get({Target_N75326, '$class'})):setText(Target_N75326, erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'})) end)(erlang:get({This, delayJTextField})),
            (fun(Target_N75376) -> (erlang:get({Target_N75376, '$class'})):setSelected(Target_N75376, false) end)(erlang:get({This, simultaneousJRadioButton}));
            false -> ok
        end.

simultaneousJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N75476) -> (erlang:get({Target_N75476, '$class'})):isSelected(Target_N75476) end)(erlang:get({This, simultaneousJRadioButton})) of
            true ->
            (fun(Target_N75503) -> (erlang:get({Target_N75503, '$class'})):setText(Target_N75503, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, delayJTextField})),
            (fun(Target_N75553) -> (erlang:get({Target_N75553, '$class'})):setSelected(Target_N75553, false) end)(erlang:get({This, sequenceJRadioButton}));
            false -> ok
        end.

keyNameJComboBoxActionPerformed(This, Evt) ->
        Integer = (erlang:get({This, '$class'})):getSelectedKey(This),
        (erlang:get({This, '$class'})):prependText(This, Integer),
        (fun(Target_N75721) -> (erlang:get({Target_N75721, '$class'})):setSelectedIndex(Target_N75721, (fun(Target_N75741) -> (erlang:get({Target_N75741, '$class'})):getSelectedIndex(Target_N75741) end)(erlang:get({This, keyNameJComboBox}))) end)(erlang:get({This, keyIntegerJComboBox})).

okJButtonActionPerformed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):update(This),
            (fun(Target_N75852) -> (erlang:get({Target_N75852, '$class'})):setVisible(Target_N75852, false) end)((erlang:get({This, '$class'})):getKeyActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75898) -> (erlang:get({Target_N75898, '$class'})):put(Target_N75898, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

keyActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N76043) -> (erlang:get({Target_N76043, '$class'})):setVisible(Target_N76043, true) end)((erlang:get({This, '$class'})):getKeyActionJDialog(This)).

normalJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N76140) -> (erlang:get({Target_N76140, '$class'})):isSelected(Target_N76140) end)(erlang:get({This, normalJRadioButton})) of
            true ->
            (fun(Target_N76167) -> (erlang:get({Target_N76167, '$class'})):setNormal(Target_N76167) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76190) -> (erlang:get({Target_N76190, '$class'})):setSelected(Target_N76190, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N76220) -> (erlang:get({Target_N76220, '$class'})):setSelected(Target_N76220, false) end)(erlang:get({This, releaseJRadioButton}));
            false -> ok
        end.

releaseJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N76306) -> (erlang:get({Target_N76306, '$class'})):isSelected(Target_N76306) end)(erlang:get({This, releaseJRadioButton})) of
            true ->
            (fun(Target_N76333) -> (erlang:get({Target_N76333, '$class'})):setRelease(Target_N76333, true) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76363) -> (erlang:get({Target_N76363, '$class'})):setPress(Target_N76363, false) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76393) -> (erlang:get({Target_N76393, '$class'})):setSelected(Target_N76393, false) end)(erlang:get({This, pressJRadioButton})),
            (fun(Target_N76423) -> (erlang:get({Target_N76423, '$class'})):setSelected(Target_N76423, false) end)(erlang:get({This, normalJRadioButton}));
            false -> ok
        end.

pressJRadioButtonActionPerformed(This, Evt) ->
        case (fun(Target_N76505) -> (erlang:get({Target_N76505, '$class'})):isSelected(Target_N76505) end)(erlang:get({This, pressJRadioButton})) of
            true ->
            (fun(Target_N76532) -> (erlang:get({Target_N76532, '$class'})):setPress(Target_N76532, true) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76562) -> (erlang:get({Target_N76562, '$class'})):setRelease(Target_N76562, false) end)(erlang:get({This, keyActionScriptInputInterface})),
            (fun(Target_N76592) -> (erlang:get({Target_N76592, '$class'})):setSelected(Target_N76592, false) end)(erlang:get({This, releaseJRadioButton})),
            (fun(Target_N76622) -> (erlang:get({Target_N76622, '$class'})):setSelected(Target_N76622, false) end)(erlang:get({This, normalJRadioButton}));
            false -> ok
        end.

