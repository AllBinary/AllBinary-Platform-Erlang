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
% import java.awt.event.InputEvent
% import javax.swing.DefaultComboBoxModel
% import javax.swing.ComboBoxModel
% import org.allbinary.input.automation.robot.InputRobot
% import org.allbinary.input.automation.robot.InputRobotFactory
% import org.allbinary.input.automation.robot.TempInputRobotNames
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.Insets
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.BorderFactory
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JComboBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('MouseActionScriptInputJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition.processors.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, mouseActionScriptInputInterface, undefined),
    allbinary_java:init_field(This, button1JCheckBox, undefined),
    allbinary_java:init_field(This, button2JCheckBox, undefined),
    allbinary_java:init_field(This, inputAutomationTypeJComboBox, undefined),
    allbinary_java:init_field(This, inputTypeJLabel, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, mouseActionJButton, undefined),
    allbinary_java:init_field(This, mouseActionJDialog, undefined),
    allbinary_java:init_field(This, mouseDelayJTextField, undefined),
    allbinary_java:init_field(This, mouseXJTextField, undefined),
    allbinary_java:init_field(This, mouseYJTextField, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(MouseActionScriptInputInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MouseActionScriptInputInterface),
    This.

'$init'(This, MouseActionScriptInputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):putF(Target_N66355, (erlang:get({'CommonLabels':getInstance(), 'START'}) + MouseActionScriptInputInterface), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, mouseActionScriptInputInterface}, MouseActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'LOW_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'SYS_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (fun(Target_N66646) -> (erlang:get({Target_N66646, '$class'})):setModel(Target_N66646, DefaultComboBoxModel) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (fun(Target_N66778) -> (erlang:get({Target_N66778, '$class'})):getModel(Target_N66778) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N66833) -> (erlang:get({Target_N66833, '$class'})):getName(Target_N66833) end)((fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):getInputRobotInterface(Target_N66840) end)(erlang:get({This, mouseActionScriptInputInterface})))),
        case ((((fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):getButtonClicks(Target_N66877) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
            true ->
            (fun(Target_N66964) -> (erlang:get({Target_N66964, '$class'})):setSelected(Target_N66964, true) end)(erlang:get({This, button1JCheckBox}));
            false ->
            (fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):setSelected(Target_N66927, false) end)(erlang:get({This, button1JCheckBox}))
        end,
        case ((((fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):getButtonClicks(Target_N67008) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
            true ->
            (fun(Target_N67095) -> (erlang:get({Target_N67095, '$class'})):setSelected(Target_N67095, true) end)(erlang:get({This, button2JCheckBox}));
            false ->
            (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):setSelected(Target_N67058, false) end)(erlang:get({This, button2JCheckBox}))
        end,
        (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):setText(Target_N67128, allbinary_java:to_string((fun(Target_N67165) -> (erlang:get({Target_N67165, '$class'})):getTime(Target_N67165) end)(erlang:get({This, mouseActionScriptInputInterface})))) end)(erlang:get({This, mouseDelayJTextField})),
        (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):setText(Target_N67192, allbinary_java:to_string(erlang:get({(fun(Target_N67236) -> (erlang:get({Target_N67236, '$class'})):getPoint(Target_N67236) end)(erlang:get({This, mouseActionScriptInputInterface})), x}))) end)(erlang:get({This, mouseXJTextField})),
        (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):setText(Target_N67264, allbinary_java:to_string(erlang:get({(fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):getPoint(Target_N67308) end)(erlang:get({This, mouseActionScriptInputInterface})), y}))) end)(erlang:get({This, mouseYJTextField})),
        (fun(Target_N67336) -> (erlang:get({Target_N67336, '$class'})):log(Target_N67336) end)(erlang:get({This, mouseActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (fun(Target_N67399) -> (erlang:get({Target_N67399, '$class'})):getModel(Target_N67399) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67503) -> (erlang:get({Target_N67503, '$class'})):isEmpty(Target_N67503, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):setInputRobotInterface(Target_N67547, (fun(Target_N67567) -> (erlang:get({Target_N67567, '$class'})):get(Target_N67567, SelectedItem) end)('InputRobotFactory':getInstance())) end)(erlang:get({This, mouseActionScriptInputInterface}));
            false -> ok
        end.

% throws Exception
update(This) ->
        (erlang:get({This, '$class'})):updateInputType(This),
        (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):setTime(Target_N67662, allbinary_java:to_string((fun(Target_N67699) -> (erlang:get({Target_N67699, '$class'})):getText(Target_N67699) end)(erlang:get({This, mouseDelayJTextField})))) end)(erlang:get({This, mouseActionScriptInputInterface})),
        (fun(Target_N67726) -> (erlang:get({Target_N67726, '$class'})):putF(Target_N67726, allbinary_java:string_concat(["Button State: ", (fun(Target_N67754) -> (erlang:get({Target_N67754, '$class'})):getButtonClicks(Target_N67754) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil})),
        case (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):isSelected(Target_N67787) end)(erlang:get({This, button1JCheckBox})) of
            true ->
            case ((((fun(Target_N68023) -> (erlang:get({Target_N68023, '$class'})):getButtonClicks(Target_N68023) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =:= 0) of
                true ->
                (fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):setButtonClicks(Target_N68073, ((fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):getButtonClicks(Target_N68097) end)(erlang:get({This, mouseActionScriptInputInterface})) bor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68139) -> (erlang:get({Target_N68139, '$class'})):putF(Target_N68139, allbinary_java:string_concat(["Button 1 Selected: ", (fun(Target_N68167) -> (erlang:get({Target_N68167, '$class'})):getButtonClicks(Target_N68167) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case ((((fun(Target_N67825) -> (erlang:get({Target_N67825, '$class'})):getButtonClicks(Target_N67825) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
                true ->
                (fun(Target_N67875) -> (erlang:get({Target_N67875, '$class'})):setButtonClicks(Target_N67875, ((fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):getButtonClicks(Target_N67899) end)(erlang:get({This, mouseActionScriptInputInterface})) bxor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N67941) -> (erlang:get({Target_N67941, '$class'})):putF(Target_N67941, allbinary_java:string_concat(["Button 1 Deselected: ", (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):getButtonClicks(Target_N67969) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        case (fun(Target_N68206) -> (erlang:get({Target_N68206, '$class'})):isSelected(Target_N68206) end)(erlang:get({This, button2JCheckBox})) of
            true ->
            case ((((fun(Target_N68442) -> (erlang:get({Target_N68442, '$class'})):getButtonClicks(Target_N68442) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =:= 0) of
                true ->
                (fun(Target_N68492) -> (erlang:get({Target_N68492, '$class'})):setButtonClicks(Target_N68492, ((fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):getButtonClicks(Target_N68516) end)(erlang:get({This, mouseActionScriptInputInterface})) bor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68558) -> (erlang:get({Target_N68558, '$class'})):putF(Target_N68558, allbinary_java:string_concat(["Button 2 Selected: ", (fun(Target_N68586) -> (erlang:get({Target_N68586, '$class'})):getButtonClicks(Target_N68586) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case ((((fun(Target_N68244) -> (erlang:get({Target_N68244, '$class'})):getButtonClicks(Target_N68244) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
                true ->
                (fun(Target_N68294) -> (erlang:get({Target_N68294, '$class'})):setButtonClicks(Target_N68294, ((fun(Target_N68318) -> (erlang:get({Target_N68318, '$class'})):getButtonClicks(Target_N68318) end)(erlang:get({This, mouseActionScriptInputInterface})) bxor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68360) -> (erlang:get({Target_N68360, '$class'})):putF(Target_N68360, allbinary_java:string_concat(["Button 2 Deselected: ", (fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):getButtonClicks(Target_N68388) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        MouseXString = (fun(Target_N68633) -> (erlang:get({Target_N68633, '$class'})):getText(Target_N68633) end)(erlang:get({This, mouseXJTextField})),
        case ((not (fun(Target_N68679) -> (erlang:get({Target_N68679, '$class'})):isEmpty(Target_N68679, MouseXString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N68715) -> (erlang:get({Target_N68715, '$class'})):isNumber(Target_N68715, MouseXString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N68770) -> (erlang:get({Target_N68770, '$class'})):getPoint(Target_N68770) end)(erlang:get({This, mouseActionScriptInputInterface})), x}, list_to_integer(MouseXString));
            false -> ok
        end,
        MouseYString = (fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):getText(Target_N68833) end)(erlang:get({This, mouseYJTextField})),
        case ((not (fun(Target_N68879) -> (erlang:get({Target_N68879, '$class'})):isEmpty(Target_N68879, MouseYString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):isNumber(Target_N68915, MouseYString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N68970) -> (erlang:get({Target_N68970, '$class'})):getPoint(Target_N68970) end)(erlang:get({This, mouseActionScriptInputInterface})), y}, list_to_integer(MouseYString));
            false -> ok
        end,
        (fun(Target_N69025) -> (erlang:get({Target_N69025, '$class'})):log(Target_N69025) end)(erlang:get({This, mouseActionScriptInputInterface})).

getMouseActionJDialog(This) ->
        erlang:get({This, mouseActionJDialog}).

setMouseActionJDialog(This, MouseActionJDialog) ->
        erlang:put({This, mouseActionJDialog}, MouseActionJDialog).

initComponents(This) ->
        erlang:put({This, mouseActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, button1JCheckBox}, 'JCheckBox':new()),
        erlang:put({This, button2JCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, mouseXJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, mouseYJTextField}, 'JTextField':new()),
        erlang:put({This, inputTypeJLabel}, 'JLabel':new()),
        erlang:put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, mouseDelayJTextField}, 'JTextField':new()),
        erlang:put({This, mouseActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):setMinimumSize(Target_N69746, 'Dimension':new(275, 185)) end)(erlang:get({This, mouseActionJDialog})),
        (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):setText(Target_N69795, "Mouse Input Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69825) -> (erlang:get({Target_N69825, '$class'})):setText(Target_N69825, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N69855) -> (erlang:get({Target_N69855, '$class'})):addActionListener(Target_N69855, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        (fun(Target_N69964) -> (erlang:get({Target_N69964, '$class'})):setText(Target_N69964, "Buttons:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N69994) -> (erlang:get({Target_N69994, '$class'})):setText(Target_N69994, "Move To:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N70024) -> (erlang:get({Target_N70024, '$class'})):setText(Target_N70024, erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'})) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70074) -> (erlang:get({Target_N70074, '$class'})):setBorder(Target_N70074, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70135) -> (erlang:get({Target_N70135, '$class'})):setMargin(Target_N70135, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70192) -> (erlang:get({Target_N70192, '$class'})):setText(Target_N70192, erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'})) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70242) -> (erlang:get({Target_N70242, '$class'})):setBorder(Target_N70242, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70303) -> (erlang:get({Target_N70303, '$class'})):setMargin(Target_N70303, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70360) -> (erlang:get({Target_N70360, '$class'})):addActionListener(Target_N70360, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):setText(Target_N70469, "x:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):setText(Target_N70499, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, mouseXJTextField})),
        (fun(Target_N70549) -> (erlang:get({Target_N70549, '$class'})):setText(Target_N70549, "y:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N70579) -> (erlang:get({Target_N70579, '$class'})):setText(Target_N70579, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, mouseYJTextField})),
        (fun(Target_N70629) -> (erlang:get({Target_N70629, '$class'})):setText(Target_N70629, "Input Type:") end)(erlang:get({This, inputTypeJLabel})),
        (fun(Target_N70659) -> (erlang:get({Target_N70659, '$class'})):setText(Target_N70659, "Delay:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N70689) -> (erlang:get({Target_N70689, '$class'})):setText(Target_N70689, "100") end)(erlang:get({This, mouseDelayJTextField})),
        MouseActionJDialogLayout = 'GroupLayout':new((fun(Target_N70740) -> (erlang:get({Target_N70740, '$class'})):getContentPane(Target_N70740) end)(erlang:get({This, mouseActionJDialog}))),
        (fun(Target_N70780) -> (erlang:get({Target_N70780, '$class'})):setLayout(Target_N70780, MouseActionJDialogLayout) end)((fun(Target_N70787) -> (erlang:get({Target_N70787, '$class'})):getContentPane(Target_N70787) end)(erlang:get({This, mouseActionJDialog}))),
        (erlang:get({MouseActionJDialogLayout, '$class'})):setHorizontalGroup(MouseActionJDialogLayout, (fun(Target_N70839) -> (erlang:get({Target_N70839, '$class'})):addGroup(Target_N70839, (fun(Target_N70891) -> (erlang:get({Target_N70891, '$class'})):addContainerGap(Target_N70891) end)((fun(Target_N70898) -> (erlang:get({Target_N70898, '$class'})):addGroup(Target_N70898, (fun(Target_N70931) -> (erlang:get({Target_N70931, '$class'})):addGroup(Target_N70931, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71026) -> (erlang:get({Target_N71026, '$class'})):addGroup(Target_N71026, (fun(Target_N71352) -> (erlang:get({Target_N71352, '$class'})):addGroup(Target_N71352, (fun(Target_N71781) -> (erlang:get({Target_N71781, '$class'})):addComponent(Target_N71781, erlang:get({This, mouseYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N71788) -> (erlang:get({Target_N71788, '$class'})):addPreferredGap(Target_N71788, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71795) -> (erlang:get({Target_N71795, '$class'})):addComponent(Target_N71795, erlang:get({This, jLabel5})) end)((fun(Target_N71802) -> (erlang:get({Target_N71802, '$class'})):addPreferredGap(Target_N71802, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71809) -> (erlang:get({Target_N71809, '$class'})):addGroup(Target_N71809, (fun(Target_N71834) -> (erlang:get({Target_N71834, '$class'})):addGroup(Target_N71834, (fun(Target_N71967) -> (erlang:get({Target_N71967, '$class'})):addComponent(Target_N71967, erlang:get({This, mouseXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 59, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71974) -> (erlang:get({Target_N71974, '$class'})):addPreferredGap(Target_N71974, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 5, 'Short':'MAX_VALUE'()) end)((fun(Target_N71981) -> (erlang:get({Target_N71981, '$class'})):addComponent(Target_N71981, erlang:get({This, jLabel4})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71841) -> (erlang:get({Target_N71841, '$class'})):addGroup(Target_N71841, (fun(Target_N71893) -> (erlang:get({Target_N71893, '$class'})):addComponent(Target_N71893, erlang:get({This, okJButton})) end)((fun(Target_N71900) -> (erlang:get({Target_N71900, '$class'})):addPreferredGap(Target_N71900, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))))) end)((fun(Target_N71359) -> (erlang:get({Target_N71359, '$class'})):addGroup(Target_N71359, (fun(Target_N71688) -> (erlang:get({Target_N71688, '$class'})):addComponent(Target_N71688, erlang:get({This, button2JCheckBox})) end)((fun(Target_N71695) -> (erlang:get({Target_N71695, '$class'})):addPreferredGap(Target_N71695, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71702) -> (erlang:get({Target_N71702, '$class'})):addComponent(Target_N71702, erlang:get({This, button1JCheckBox})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71366) -> (erlang:get({Target_N71366, '$class'})):addGroup(Target_N71366, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71590) -> (erlang:get({Target_N71590, '$class'})):addComponent(Target_N71590, erlang:get({This, inputAutomationTypeJComboBox}), 0, 154, 'Short':'MAX_VALUE'()) end)((fun(Target_N71597) -> (erlang:get({Target_N71597, '$class'})):addPreferredGap(Target_N71597, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71373) -> (erlang:get({Target_N71373, '$class'})):addGroup(Target_N71373, (fun(Target_N71504) -> (erlang:get({Target_N71504, '$class'})):addGap(Target_N71504, 45, 45, 45) end)((fun(Target_N71511) -> (erlang:get({Target_N71511, '$class'})):addComponent(Target_N71511, erlang:get({This, titleJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71380) -> (erlang:get({Target_N71380, '$class'})):addComponent(Target_N71380, erlang:get({This, mouseDelayJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 154, 'Short':'MAX_VALUE'()) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N71033) -> (erlang:get({Target_N71033, '$class'})):addGroup(Target_N71033, (fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):addGroup(Target_N71058, (fun(Target_N71203) -> (erlang:get({Target_N71203, '$class'})):addPreferredGap(Target_N71203, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71210) -> (erlang:get({Target_N71210, '$class'})):addGroup(Target_N71210, (fun(Target_N71235) -> (erlang:get({Target_N71235, '$class'})):addComponent(Target_N71235, erlang:get({This, jLabel6})) end)((fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):addComponent(Target_N71242, erlang:get({This, jLabel3})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71065) -> (erlang:get({Target_N71065, '$class'})):addGroup(Target_N71065, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71141) -> (erlang:get({Target_N71141, '$class'})):addGap(Target_N71141, 25, 25, 25) end)((fun(Target_N71148) -> (erlang:get({Target_N71148, '$class'})):addComponent(Target_N71148, erlang:get({This, jLabel2})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N70938) -> (erlang:get({Target_N70938, '$class'})):addComponent(Target_N70938, erlang:get({This, inputTypeJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70905) -> (erlang:get({Target_N70905, '$class'})):addContainerGap(Target_N70905) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({MouseActionJDialogLayout, '$class'})):setVerticalGroup(MouseActionJDialogLayout, (fun(Target_N72266) -> (erlang:get({Target_N72266, '$class'})):addGroup(Target_N72266, (fun(Target_N72318) -> (erlang:get({Target_N72318, '$class'})):addContainerGap(Target_N72318) end)((fun(Target_N72325) -> (erlang:get({Target_N72325, '$class'})):addComponent(Target_N72325, erlang:get({This, okJButton})) end)((fun(Target_N72332) -> (erlang:get({Target_N72332, '$class'})):addPreferredGap(Target_N72332, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N72339) -> (erlang:get({Target_N72339, '$class'})):addGroup(Target_N72339, (fun(Target_N73004) -> (erlang:get({Target_N73004, '$class'})):addComponent(Target_N73004, erlang:get({This, mouseXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73011) -> (erlang:get({Target_N73011, '$class'})):addComponent(Target_N73011, erlang:get({This, mouseYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73018) -> (erlang:get({Target_N73018, '$class'})):addComponent(Target_N73018, erlang:get({This, jLabel5})) end)((fun(Target_N73025) -> (erlang:get({Target_N73025, '$class'})):addComponent(Target_N73025, erlang:get({This, jLabel4})) end)((fun(Target_N73032) -> (erlang:get({Target_N73032, '$class'})):addComponent(Target_N73032, erlang:get({This, jLabel3})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))))) end)((fun(Target_N72346) -> (erlang:get({Target_N72346, '$class'})):addPreferredGap(Target_N72346, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72353) -> (erlang:get({Target_N72353, '$class'})):addGroup(Target_N72353, (fun(Target_N72843) -> (erlang:get({Target_N72843, '$class'})):addComponent(Target_N72843, erlang:get({This, mouseDelayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72850) -> (erlang:get({Target_N72850, '$class'})):addComponent(Target_N72850, erlang:get({This, jLabel6})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72360) -> (erlang:get({Target_N72360, '$class'})):addPreferredGap(Target_N72360, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72367) -> (erlang:get({Target_N72367, '$class'})):addGroup(Target_N72367, (fun(Target_N72621) -> (erlang:get({Target_N72621, '$class'})):addGroup(Target_N72621, (fun(Target_N72728) -> (erlang:get({Target_N72728, '$class'})):addComponent(Target_N72728, erlang:get({This, button2JCheckBox})) end)((fun(Target_N72735) -> (erlang:get({Target_N72735, '$class'})):addComponent(Target_N72735, erlang:get({This, button1JCheckBox})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72628) -> (erlang:get({Target_N72628, '$class'})):addComponent(Target_N72628, erlang:get({This, jLabel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 15, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72374) -> (erlang:get({Target_N72374, '$class'})):addPreferredGap(Target_N72374, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72381) -> (erlang:get({Target_N72381, '$class'})):addGroup(Target_N72381, (fun(Target_N72460) -> (erlang:get({Target_N72460, '$class'})):addComponent(Target_N72460, erlang:get({This, inputAutomationTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72467) -> (erlang:get({Target_N72467, '$class'})):addComponent(Target_N72467, erlang:get({This, inputTypeJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72388) -> (erlang:get({Target_N72388, '$class'})):addPreferredGap(Target_N72388, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72395) -> (erlang:get({Target_N72395, '$class'})):addComponent(Target_N72395, erlang:get({This, titleJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))))))))))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N73359) -> (erlang:get({Target_N73359, '$class'})):setText(Target_N73359, "Edit") end)(erlang:get({This, mouseActionJButton})),
        (fun(Target_N73389) -> (erlang:get({Target_N73389, '$class'})):addActionListener(Target_N73389, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, mouseActionJButton})),
        (fun(Target_N73498) -> (erlang:get({Target_N73498, '$class'})):setText(Target_N73498, "Mouse:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73616) -> (erlang:get({Target_N73616, '$class'})):addGroup(Target_N73616, (fun(Target_N73668) -> (erlang:get({Target_N73668, '$class'})):addComponent(Target_N73668, erlang:get({This, mouseActionJButton})) end)((fun(Target_N73675) -> (erlang:get({Target_N73675, '$class'})):addPreferredGap(Target_N73675, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N73682) -> (erlang:get({Target_N73682, '$class'})):addComponent(Target_N73682, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73802) -> (erlang:get({Target_N73802, '$class'})):addGroup(Target_N73802, (fun(Target_N73854) -> (erlang:get({Target_N73854, '$class'})):addComponent(Target_N73854, erlang:get({This, mouseActionJButton})) end)((fun(Target_N73861) -> (erlang:get({Target_N73861, '$class'})):addComponent(Target_N73861, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

button2JCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):update(This),
            (fun(Target_N74054) -> (erlang:get({Target_N74054, '$class'})):setVisible(Target_N74054, false) end)((erlang:get({This, '$class'})):getMouseActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74100) -> (erlang:get({Target_N74100, '$class'})):put(Target_N74100, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

mouseActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74245) -> (erlang:get({Target_N74245, '$class'})):setVisible(Target_N74245, true) end)((erlang:get({This, '$class'})):getMouseActionJDialog(This)).

