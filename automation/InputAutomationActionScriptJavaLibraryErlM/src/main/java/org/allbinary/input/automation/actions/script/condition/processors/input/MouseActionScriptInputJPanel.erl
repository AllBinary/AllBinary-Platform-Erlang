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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, MouseActionScriptInputInterface),
    This.

'$init'(This, MouseActionScriptInputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (get({'CommonLabels':getInstance(), 'START'}) + MouseActionScriptInputInterface), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, mouseActionScriptInputInterface}, MouseActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, get(allbinary_java:static_key('TempInputRobotNames', 'LOW_NAME'))),
        (get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, get(allbinary_java:static_key('TempInputRobotNames', 'SYS_NAME'))),
        (get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (get({get({This, inputAutomationTypeJComboBox}), '$class'})):setModel(get({This, inputAutomationTypeJComboBox}), DefaultComboBoxModel),
        (get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (get({get({This, inputAutomationTypeJComboBox}), '$class'})):getModel(get({This, inputAutomationTypeJComboBox})),
        (get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N66833) -> (get({Target_N66833, '$class'})):getName(Target_N66833) end)((get({get({This, mouseActionScriptInputInterface}), '$class'})):getInputRobotInterface(get({This, mouseActionScriptInputInterface})))),
        case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
            true ->
            (get({get({This, button1JCheckBox}), '$class'})):setSelected(get({This, button1JCheckBox}), true);
            false ->
            (get({get({This, button1JCheckBox}), '$class'})):setSelected(get({This, button1JCheckBox}), false)
        end,
        case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
            true ->
            (get({get({This, button2JCheckBox}), '$class'})):setSelected(get({This, button2JCheckBox}), true);
            false ->
            (get({get({This, button2JCheckBox}), '$class'})):setSelected(get({This, button2JCheckBox}), false)
        end,
        (get({get({This, mouseDelayJTextField}), '$class'})):setText(get({This, mouseDelayJTextField}), allbinary_java:to_string((get({get({This, mouseActionScriptInputInterface}), '$class'})):getTime(get({This, mouseActionScriptInputInterface})))),
        (get({get({This, mouseXJTextField}), '$class'})):setText(get({This, mouseXJTextField}), allbinary_java:to_string(get({(get({get({This, mouseActionScriptInputInterface}), '$class'})):getPoint(get({This, mouseActionScriptInputInterface})), x}))),
        (get({get({This, mouseYJTextField}), '$class'})):setText(get({This, mouseYJTextField}), allbinary_java:to_string(get({(get({get({This, mouseActionScriptInputInterface}), '$class'})):getPoint(get({This, mouseActionScriptInputInterface})), y}))),
        (get({get({This, mouseActionScriptInputInterface}), '$class'})):log(get({This, mouseActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (get({get({This, inputAutomationTypeJComboBox}), '$class'})):getModel(get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67503) -> (get({Target_N67503, '$class'})):isEmpty(Target_N67503, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (get({get({This, mouseActionScriptInputInterface}), '$class'})):setInputRobotInterface(get({This, mouseActionScriptInputInterface}), (fun(Target_N67567) -> (get({Target_N67567, '$class'})):get(Target_N67567, SelectedItem) end)('InputRobotFactory':getInstance()));
            false -> ok
        end.

% throws Exception
update(This) ->
        (get({This, '$class'})):updateInputType(This),
        (get({get({This, mouseActionScriptInputInterface}), '$class'})):setTime(get({This, mouseActionScriptInputInterface}), allbinary_java:to_string((get({get({This, mouseDelayJTextField}), '$class'})):getText(get({This, mouseDelayJTextField})))),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Button State: ", (get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface}))]), This, "update"),
        case (get({get({This, button1JCheckBox}), '$class'})):isSelected(get({This, button1JCheckBox})) of
            true ->
            case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =:= 0) of
                true ->
                (get({get({This, mouseActionScriptInputInterface}), '$class'})):setButtonClicks(get({This, mouseActionScriptInputInterface}), ((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) bor get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Button 1 Selected: ", (get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface}))]), This, "update");
                false -> ok
            end;
            false ->
            case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
                true ->
                (get({get({This, mouseActionScriptInputInterface}), '$class'})):setButtonClicks(get({This, mouseActionScriptInputInterface}), ((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) bxor get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Button 1 Deselected: ", (get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface}))]), This, "update");
                false -> ok
            end
        end,
        case (get({get({This, button2JCheckBox}), '$class'})):isSelected(get({This, button2JCheckBox})) of
            true ->
            case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =:= 0) of
                true ->
                (get({get({This, mouseActionScriptInputInterface}), '$class'})):setButtonClicks(get({This, mouseActionScriptInputInterface}), ((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) bor get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Button 2 Selected: ", (get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface}))]), This, "update");
                false -> ok
            end;
            false ->
            case ((((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) band get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
                true ->
                (get({get({This, mouseActionScriptInputInterface}), '$class'})):setButtonClicks(get({This, mouseActionScriptInputInterface}), ((get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface})) bxor get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))),
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Button 2 Deselected: ", (get({get({This, mouseActionScriptInputInterface}), '$class'})):getButtonClicks(get({This, mouseActionScriptInputInterface}))]), This, "update");
                false -> ok
            end
        end,
        MouseXString = (get({get({This, mouseXJTextField}), '$class'})):getText(get({This, mouseXJTextField})),
        case ((not (fun(Target_N68679) -> (get({Target_N68679, '$class'})):isEmpty(Target_N68679, MouseXString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N68715) -> (get({Target_N68715, '$class'})):isNumber(Target_N68715, MouseXString) end)('StringValidationUtil':getInstance())) of
            true ->
            put({(get({get({This, mouseActionScriptInputInterface}), '$class'})):getPoint(get({This, mouseActionScriptInputInterface})), x}, list_to_integer(MouseXString));
            false -> ok
        end,
        MouseYString = (get({get({This, mouseYJTextField}), '$class'})):getText(get({This, mouseYJTextField})),
        case ((not (fun(Target_N68879) -> (get({Target_N68879, '$class'})):isEmpty(Target_N68879, MouseYString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N68915) -> (get({Target_N68915, '$class'})):isNumber(Target_N68915, MouseYString) end)('StringValidationUtil':getInstance())) of
            true ->
            put({(get({get({This, mouseActionScriptInputInterface}), '$class'})):getPoint(get({This, mouseActionScriptInputInterface})), y}, list_to_integer(MouseYString));
            false -> ok
        end,
        (get({get({This, mouseActionScriptInputInterface}), '$class'})):log(get({This, mouseActionScriptInputInterface})).

getMouseActionJDialog(This) ->
        get({This, mouseActionJDialog}).

setMouseActionJDialog(This, MouseActionJDialog) ->
        put({This, mouseActionJDialog}, MouseActionJDialog).

initComponents(This) ->
        put({This, mouseActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, button1JCheckBox}, 'JCheckBox':new()),
        put({This, button2JCheckBox}, 'JCheckBox':new()),
        put({This, jLabel4}, 'JLabel':new()),
        put({This, mouseXJTextField}, 'JTextField':new()),
        put({This, jLabel5}, 'JLabel':new()),
        put({This, mouseYJTextField}, 'JTextField':new()),
        put({This, inputTypeJLabel}, 'JLabel':new()),
        put({This, inputAutomationTypeJComboBox}, 'JComboBox':new()),
        put({This, jLabel6}, 'JLabel':new()),
        put({This, mouseDelayJTextField}, 'JTextField':new()),
        put({This, mouseActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, mouseActionJDialog}), '$class'})):setMinimumSize(get({This, mouseActionJDialog}), 'Dimension':new(275, 185)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "Mouse Input Options"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Buttons:"),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Move To:"),
        (get({get({This, button1JCheckBox}), '$class'})):setText(get({This, button1JCheckBox}), get({'CommonPhoneStrings':getInstance(), 'ONE'})),
        (get({get({This, button1JCheckBox}), '$class'})):setBorder(get({This, button1JCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, button1JCheckBox}), '$class'})):setMargin(get({This, button1JCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, button2JCheckBox}), '$class'})):setText(get({This, button2JCheckBox}), get({'CommonPhoneStrings':getInstance(), 'TWO'})),
        (get({get({This, button2JCheckBox}), '$class'})):setBorder(get({This, button2JCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, button2JCheckBox}), '$class'})):setMargin(get({This, button2JCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, button2JCheckBox}), '$class'})):addActionListener(get({This, button2JCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel4}), '$class'})):setText(get({This, jLabel4}), "x:"),
        (get({get({This, mouseXJTextField}), '$class'})):setText(get({This, mouseXJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, jLabel5}), '$class'})):setText(get({This, jLabel5}), "y:"),
        (get({get({This, mouseYJTextField}), '$class'})):setText(get({This, mouseYJTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, inputTypeJLabel}), '$class'})):setText(get({This, inputTypeJLabel}), "Input Type:"),
        (get({get({This, jLabel6}), '$class'})):setText(get({This, jLabel6}), "Delay:"),
        (get({get({This, mouseDelayJTextField}), '$class'})):setText(get({This, mouseDelayJTextField}), "100"),
        MouseActionJDialogLayout = 'GroupLayout':new((get({get({This, mouseActionJDialog}), '$class'})):getContentPane(get({This, mouseActionJDialog}))),
        (fun(Target_N70780) -> (get({Target_N70780, '$class'})):setLayout(Target_N70780, MouseActionJDialogLayout) end)((get({get({This, mouseActionJDialog}), '$class'})):getContentPane(get({This, mouseActionJDialog}))),
        (get({MouseActionJDialogLayout, '$class'})):setHorizontalGroup(MouseActionJDialogLayout, (fun(Target_N70839) -> (get({Target_N70839, '$class'})):addGroup(Target_N70839, (fun(Target_N70891) -> (get({Target_N70891, '$class'})):addContainerGap(Target_N70891) end)((fun(Target_N70898) -> (get({Target_N70898, '$class'})):addGroup(Target_N70898, (fun(Target_N70931) -> (get({Target_N70931, '$class'})):addGroup(Target_N70931, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71026) -> (get({Target_N71026, '$class'})):addGroup(Target_N71026, (fun(Target_N71352) -> (get({Target_N71352, '$class'})):addGroup(Target_N71352, (fun(Target_N71781) -> (get({Target_N71781, '$class'})):addComponent(Target_N71781, get({This, mouseYJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N71788) -> (get({Target_N71788, '$class'})):addPreferredGap(Target_N71788, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71795) -> (get({Target_N71795, '$class'})):addComponent(Target_N71795, get({This, jLabel5})) end)((fun(Target_N71802) -> (get({Target_N71802, '$class'})):addPreferredGap(Target_N71802, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71809) -> (get({Target_N71809, '$class'})):addGroup(Target_N71809, (fun(Target_N71834) -> (get({Target_N71834, '$class'})):addGroup(Target_N71834, (fun(Target_N71967) -> (get({Target_N71967, '$class'})):addComponent(Target_N71967, get({This, mouseXJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 59, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71974) -> (get({Target_N71974, '$class'})):addPreferredGap(Target_N71974, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 5, 'Short':'MAX_VALUE'()) end)((fun(Target_N71981) -> (get({Target_N71981, '$class'})):addComponent(Target_N71981, get({This, jLabel4})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71841) -> (get({Target_N71841, '$class'})):addGroup(Target_N71841, (fun(Target_N71893) -> (get({Target_N71893, '$class'})):addComponent(Target_N71893, get({This, okJButton})) end)((fun(Target_N71900) -> (get({Target_N71900, '$class'})):addPreferredGap(Target_N71900, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))))) end)((fun(Target_N71359) -> (get({Target_N71359, '$class'})):addGroup(Target_N71359, (fun(Target_N71688) -> (get({Target_N71688, '$class'})):addComponent(Target_N71688, get({This, button2JCheckBox})) end)((fun(Target_N71695) -> (get({Target_N71695, '$class'})):addPreferredGap(Target_N71695, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71702) -> (get({Target_N71702, '$class'})):addComponent(Target_N71702, get({This, button1JCheckBox})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71366) -> (get({Target_N71366, '$class'})):addGroup(Target_N71366, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71590) -> (get({Target_N71590, '$class'})):addComponent(Target_N71590, get({This, inputAutomationTypeJComboBox}), 0, 154, 'Short':'MAX_VALUE'()) end)((fun(Target_N71597) -> (get({Target_N71597, '$class'})):addPreferredGap(Target_N71597, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71373) -> (get({Target_N71373, '$class'})):addGroup(Target_N71373, (fun(Target_N71504) -> (get({Target_N71504, '$class'})):addGap(Target_N71504, 45, 45, 45) end)((fun(Target_N71511) -> (get({Target_N71511, '$class'})):addComponent(Target_N71511, get({This, titleJLabel})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71380) -> (get({Target_N71380, '$class'})):addComponent(Target_N71380, get({This, mouseDelayJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 154, 'Short':'MAX_VALUE'()) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N71033) -> (get({Target_N71033, '$class'})):addGroup(Target_N71033, (fun(Target_N71058) -> (get({Target_N71058, '$class'})):addGroup(Target_N71058, (fun(Target_N71203) -> (get({Target_N71203, '$class'})):addPreferredGap(Target_N71203, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71210) -> (get({Target_N71210, '$class'})):addGroup(Target_N71210, (fun(Target_N71235) -> (get({Target_N71235, '$class'})):addComponent(Target_N71235, get({This, jLabel6})) end)((fun(Target_N71242) -> (get({Target_N71242, '$class'})):addComponent(Target_N71242, get({This, jLabel3})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71065) -> (get({Target_N71065, '$class'})):addGroup(Target_N71065, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71141) -> (get({Target_N71141, '$class'})):addGap(Target_N71141, 25, 25, 25) end)((fun(Target_N71148) -> (get({Target_N71148, '$class'})):addComponent(Target_N71148, get({This, jLabel2})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N70938) -> (get({Target_N70938, '$class'})):addComponent(Target_N70938, get({This, inputTypeJLabel})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70905) -> (get({Target_N70905, '$class'})):addContainerGap(Target_N70905) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({MouseActionJDialogLayout, '$class'})):setVerticalGroup(MouseActionJDialogLayout, (fun(Target_N72266) -> (get({Target_N72266, '$class'})):addGroup(Target_N72266, (fun(Target_N72318) -> (get({Target_N72318, '$class'})):addContainerGap(Target_N72318) end)((fun(Target_N72325) -> (get({Target_N72325, '$class'})):addComponent(Target_N72325, get({This, okJButton})) end)((fun(Target_N72332) -> (get({Target_N72332, '$class'})):addPreferredGap(Target_N72332, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N72339) -> (get({Target_N72339, '$class'})):addGroup(Target_N72339, (fun(Target_N73004) -> (get({Target_N73004, '$class'})):addComponent(Target_N73004, get({This, mouseXJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73011) -> (get({Target_N73011, '$class'})):addComponent(Target_N73011, get({This, mouseYJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73018) -> (get({Target_N73018, '$class'})):addComponent(Target_N73018, get({This, jLabel5})) end)((fun(Target_N73025) -> (get({Target_N73025, '$class'})):addComponent(Target_N73025, get({This, jLabel4})) end)((fun(Target_N73032) -> (get({Target_N73032, '$class'})):addComponent(Target_N73032, get({This, jLabel3})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))))) end)((fun(Target_N72346) -> (get({Target_N72346, '$class'})):addPreferredGap(Target_N72346, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72353) -> (get({Target_N72353, '$class'})):addGroup(Target_N72353, (fun(Target_N72843) -> (get({Target_N72843, '$class'})):addComponent(Target_N72843, get({This, mouseDelayJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72850) -> (get({Target_N72850, '$class'})):addComponent(Target_N72850, get({This, jLabel6})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72360) -> (get({Target_N72360, '$class'})):addPreferredGap(Target_N72360, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72367) -> (get({Target_N72367, '$class'})):addGroup(Target_N72367, (fun(Target_N72621) -> (get({Target_N72621, '$class'})):addGroup(Target_N72621, (fun(Target_N72728) -> (get({Target_N72728, '$class'})):addComponent(Target_N72728, get({This, button2JCheckBox})) end)((fun(Target_N72735) -> (get({Target_N72735, '$class'})):addComponent(Target_N72735, get({This, button1JCheckBox})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72628) -> (get({Target_N72628, '$class'})):addComponent(Target_N72628, get({This, jLabel2}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 15, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72374) -> (get({Target_N72374, '$class'})):addPreferredGap(Target_N72374, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72381) -> (get({Target_N72381, '$class'})):addGroup(Target_N72381, (fun(Target_N72460) -> (get({Target_N72460, '$class'})):addComponent(Target_N72460, get({This, inputAutomationTypeJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72467) -> (get({Target_N72467, '$class'})):addComponent(Target_N72467, get({This, inputTypeJLabel})) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72388) -> (get({Target_N72388, '$class'})):addPreferredGap(Target_N72388, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72395) -> (get({Target_N72395, '$class'})):addComponent(Target_N72395, get({This, titleJLabel})) end)((get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))))))))))))) end)((get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (get({get({This, mouseActionJButton}), '$class'})):setText(get({This, mouseActionJButton}), "Edit"),
        (get({get({This, mouseActionJButton}), '$class'})):addActionListener(get({This, mouseActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Mouse:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73616) -> (get({Target_N73616, '$class'})):addGroup(Target_N73616, (fun(Target_N73668) -> (get({Target_N73668, '$class'})):addComponent(Target_N73668, get({This, mouseActionJButton})) end)((fun(Target_N73675) -> (get({Target_N73675, '$class'})):addPreferredGap(Target_N73675, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N73682) -> (get({Target_N73682, '$class'})):addComponent(Target_N73682, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73802) -> (get({Target_N73802, '$class'})):addGroup(Target_N73802, (fun(Target_N73854) -> (get({Target_N73854, '$class'})):addComponent(Target_N73854, get({This, mouseActionJButton})) end)((fun(Target_N73861) -> (get({Target_N73861, '$class'})):addComponent(Target_N73861, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

button2JCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        try
            (get({This, '$class'})):update(This),
            (fun(Target_N74054) -> (get({Target_N74054, '$class'})):setVisible(Target_N74054, false) end)((get({This, '$class'})):getMouseActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E)
        end.

mouseActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74245) -> (get({Target_N74245, '$class'})):setVisible(Target_N74245, true) end)((get({This, '$class'})):getMouseActionJDialog(This)).

