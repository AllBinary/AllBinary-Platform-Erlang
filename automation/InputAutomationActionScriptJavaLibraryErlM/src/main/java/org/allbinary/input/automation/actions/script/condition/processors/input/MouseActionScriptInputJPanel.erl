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
% import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface
% import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel.MouseActionScriptInputJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel.MouseActionScriptInputJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel.MouseActionScriptInputJPanel_Anon_initComponents_3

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
        (fun(Target_N66500) -> (erlang:get({Target_N66500, '$class'})):putF(Target_N66500, (erlang:get({'CommonLabels':getInstance(), 'START'}) + MouseActionScriptInputInterface), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, mouseActionScriptInputInterface}, MouseActionScriptInputInterface),
        DefaultComboBoxModel = 'DefaultComboBoxModel':new(),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'LOW_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('TempInputRobotNames', 'SYS_NAME'))),
        (erlang:get({DefaultComboBoxModel, '$class'})):addElement(DefaultComboBoxModel, erlang:get(allbinary_java:static_key('InputRobot', 'NAME'))),
        (fun(Target_N66791) -> (erlang:get({Target_N66791, '$class'})):setModel(Target_N66791, DefaultComboBoxModel) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        InputTypeComboBoxModel = (fun(Target_N66923) -> (erlang:get({Target_N66923, '$class'})):getModel(Target_N66923) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        (erlang:get({InputTypeComboBoxModel, '$class'})):setSelectedItem(InputTypeComboBoxModel, (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):getName(Target_N66978) end)((fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):getInputRobotInterface(Target_N66985) end)(erlang:get({This, mouseActionScriptInputInterface})))),
        case ((((fun(Target_N67022) -> (erlang:get({Target_N67022, '$class'})):getButtonClicks(Target_N67022) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
            true ->
            (fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):setSelected(Target_N67109, true) end)(erlang:get({This, button1JCheckBox}));
            false ->
            (fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):setSelected(Target_N67072, false) end)(erlang:get({This, button1JCheckBox}))
        end,
        case ((((fun(Target_N67153) -> (erlang:get({Target_N67153, '$class'})):getButtonClicks(Target_N67153) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
            true ->
            (fun(Target_N67240) -> (erlang:get({Target_N67240, '$class'})):setSelected(Target_N67240, true) end)(erlang:get({This, button2JCheckBox}));
            false ->
            (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):setSelected(Target_N67203, false) end)(erlang:get({This, button2JCheckBox}))
        end,
        (fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):setText(Target_N67273, allbinary_java:to_string((fun(Target_N67310) -> (erlang:get({Target_N67310, '$class'})):getTime(Target_N67310) end)(erlang:get({This, mouseActionScriptInputInterface})))) end)(erlang:get({This, mouseDelayJTextField})),
        (fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):setText(Target_N67337, allbinary_java:to_string(erlang:get({(fun(Target_N67381) -> (erlang:get({Target_N67381, '$class'})):getPoint(Target_N67381) end)(erlang:get({This, mouseActionScriptInputInterface})), x}))) end)(erlang:get({This, mouseXJTextField})),
        (fun(Target_N67409) -> (erlang:get({Target_N67409, '$class'})):setText(Target_N67409, allbinary_java:to_string(erlang:get({(fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):getPoint(Target_N67453) end)(erlang:get({This, mouseActionScriptInputInterface})), y}))) end)(erlang:get({This, mouseYJTextField})),
        (fun(Target_N67481) -> (erlang:get({Target_N67481, '$class'})):log(Target_N67481) end)(erlang:get({This, mouseActionScriptInputInterface})).

% throws Exception
updateInputType(This) ->
        ComboBoxModel = (fun(Target_N67544) -> (erlang:get({Target_N67544, '$class'})):getModel(Target_N67544) end)(erlang:get({This, inputAutomationTypeJComboBox})),
        SelectedItem = (erlang:get({ComboBoxModel, '$class'})):getSelectedItem(ComboBoxModel),
        case (not (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):isEmpty(Target_N67648, SelectedItem) end)('StringValidationUtil':getInstance())) of
            true ->
            (fun(Target_N67692) -> (erlang:get({Target_N67692, '$class'})):setInputRobotInterface(Target_N67692, (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):get(Target_N67712, SelectedItem) end)('InputRobotFactory':getInstance())) end)(erlang:get({This, mouseActionScriptInputInterface}));
            false -> ok
        end.

% throws Exception
update(This) ->
        (erlang:get({This, '$class'})):updateInputType(This),
        (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):setTime(Target_N67807, allbinary_java:to_string((fun(Target_N67844) -> (erlang:get({Target_N67844, '$class'})):getText(Target_N67844) end)(erlang:get({This, mouseDelayJTextField})))) end)(erlang:get({This, mouseActionScriptInputInterface})),
        (fun(Target_N67871) -> (erlang:get({Target_N67871, '$class'})):putF(Target_N67871, allbinary_java:string_concat(["Button State: ", (fun(Target_N67899) -> (erlang:get({Target_N67899, '$class'})):getButtonClicks(Target_N67899) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil})),
        case (fun(Target_N67932) -> (erlang:get({Target_N67932, '$class'})):isSelected(Target_N67932) end)(erlang:get({This, button1JCheckBox})) of
            true ->
            case ((((fun(Target_N68168) -> (erlang:get({Target_N68168, '$class'})):getButtonClicks(Target_N68168) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =:= 0) of
                true ->
                (fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):setButtonClicks(Target_N68218, ((fun(Target_N68242) -> (erlang:get({Target_N68242, '$class'})):getButtonClicks(Target_N68242) end)(erlang:get({This, mouseActionScriptInputInterface})) bor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68284) -> (erlang:get({Target_N68284, '$class'})):putF(Target_N68284, allbinary_java:string_concat(["Button 1 Selected: ", (fun(Target_N68312) -> (erlang:get({Target_N68312, '$class'})):getButtonClicks(Target_N68312) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case ((((fun(Target_N67970) -> (erlang:get({Target_N67970, '$class'})):getButtonClicks(Target_N67970) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) =/= 0) of
                true ->
                (fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):setButtonClicks(Target_N68020, ((fun(Target_N68044) -> (erlang:get({Target_N68044, '$class'})):getButtonClicks(Target_N68044) end)(erlang:get({This, mouseActionScriptInputInterface})) bxor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON1_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68086) -> (erlang:get({Target_N68086, '$class'})):putF(Target_N68086, allbinary_java:string_concat(["Button 1 Deselected: ", (fun(Target_N68114) -> (erlang:get({Target_N68114, '$class'})):getButtonClicks(Target_N68114) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        case (fun(Target_N68351) -> (erlang:get({Target_N68351, '$class'})):isSelected(Target_N68351) end)(erlang:get({This, button2JCheckBox})) of
            true ->
            case ((((fun(Target_N68587) -> (erlang:get({Target_N68587, '$class'})):getButtonClicks(Target_N68587) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =:= 0) of
                true ->
                (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):setButtonClicks(Target_N68637, ((fun(Target_N68661) -> (erlang:get({Target_N68661, '$class'})):getButtonClicks(Target_N68661) end)(erlang:get({This, mouseActionScriptInputInterface})) bor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68703) -> (erlang:get({Target_N68703, '$class'})):putF(Target_N68703, allbinary_java:string_concat(["Button 2 Selected: ", (fun(Target_N68731) -> (erlang:get({Target_N68731, '$class'})):getButtonClicks(Target_N68731) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end;
            false ->
            case ((((fun(Target_N68389) -> (erlang:get({Target_N68389, '$class'})):getButtonClicks(Target_N68389) end)(erlang:get({This, mouseActionScriptInputInterface})) band erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) =/= 0) of
                true ->
                (fun(Target_N68439) -> (erlang:get({Target_N68439, '$class'})):setButtonClicks(Target_N68439, ((fun(Target_N68463) -> (erlang:get({Target_N68463, '$class'})):getButtonClicks(Target_N68463) end)(erlang:get({This, mouseActionScriptInputInterface})) bxor erlang:get(allbinary_java:static_key('InputEvent', 'BUTTON2_MASK')))) end)(erlang:get({This, mouseActionScriptInputInterface})),
                (fun(Target_N68505) -> (erlang:get({Target_N68505, '$class'})):putF(Target_N68505, allbinary_java:string_concat(["Button 2 Deselected: ", (fun(Target_N68533) -> (erlang:get({Target_N68533, '$class'})):getButtonClicks(Target_N68533) end)(erlang:get({This, mouseActionScriptInputInterface}))]), This, "update") end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end,
        MouseXString = (fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):getText(Target_N68778) end)(erlang:get({This, mouseXJTextField})),
        case ((not (fun(Target_N68824) -> (erlang:get({Target_N68824, '$class'})):isEmpty(Target_N68824, MouseXString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N68860) -> (erlang:get({Target_N68860, '$class'})):isNumber(Target_N68860, MouseXString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):getPoint(Target_N68915) end)(erlang:get({This, mouseActionScriptInputInterface})), x}, list_to_integer(MouseXString));
            false -> ok
        end,
        MouseYString = (fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):getText(Target_N68978) end)(erlang:get({This, mouseYJTextField})),
        case ((not (fun(Target_N69024) -> (erlang:get({Target_N69024, '$class'})):isEmpty(Target_N69024, MouseYString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N69060) -> (erlang:get({Target_N69060, '$class'})):isNumber(Target_N69060, MouseYString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N69115) -> (erlang:get({Target_N69115, '$class'})):getPoint(Target_N69115) end)(erlang:get({This, mouseActionScriptInputInterface})), y}, list_to_integer(MouseYString));
            false -> ok
        end,
        (fun(Target_N69170) -> (erlang:get({Target_N69170, '$class'})):log(Target_N69170) end)(erlang:get({This, mouseActionScriptInputInterface})).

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
        (fun(Target_N69891) -> (erlang:get({Target_N69891, '$class'})):setMinimumSize(Target_N69891, 'Dimension':new(275, 185)) end)(erlang:get({This, mouseActionJDialog})),
        (fun(Target_N69940) -> (erlang:get({Target_N69940, '$class'})):setText(Target_N69940, "Mouse Input Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69970) -> (erlang:get({Target_N69970, '$class'})):setText(Target_N69970, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N70000) -> (erlang:get({Target_N70000, '$class'})):addActionListener(Target_N70000, 'MouseActionScriptInputJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        (fun(Target_N70041) -> (erlang:get({Target_N70041, '$class'})):setText(Target_N70041, "Buttons:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N70071) -> (erlang:get({Target_N70071, '$class'})):setText(Target_N70071, "Move To:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N70101) -> (erlang:get({Target_N70101, '$class'})):setText(Target_N70101, erlang:get({'CommonPhoneStrings':getInstance(), 'ONE'})) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70151) -> (erlang:get({Target_N70151, '$class'})):setBorder(Target_N70151, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70212) -> (erlang:get({Target_N70212, '$class'})):setMargin(Target_N70212, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, button1JCheckBox})),
        (fun(Target_N70269) -> (erlang:get({Target_N70269, '$class'})):setText(Target_N70269, erlang:get({'CommonPhoneStrings':getInstance(), 'TWO'})) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70319) -> (erlang:get({Target_N70319, '$class'})):setBorder(Target_N70319, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70380) -> (erlang:get({Target_N70380, '$class'})):setMargin(Target_N70380, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70437) -> (erlang:get({Target_N70437, '$class'})):addActionListener(Target_N70437, 'MouseActionScriptInputJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, button2JCheckBox})),
        (fun(Target_N70478) -> (erlang:get({Target_N70478, '$class'})):setText(Target_N70478, "x:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N70508) -> (erlang:get({Target_N70508, '$class'})):setText(Target_N70508, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, mouseXJTextField})),
        (fun(Target_N70558) -> (erlang:get({Target_N70558, '$class'})):setText(Target_N70558, "y:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):setText(Target_N70588, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, mouseYJTextField})),
        (fun(Target_N70638) -> (erlang:get({Target_N70638, '$class'})):setText(Target_N70638, "Input Type:") end)(erlang:get({This, inputTypeJLabel})),
        (fun(Target_N70668) -> (erlang:get({Target_N70668, '$class'})):setText(Target_N70668, "Delay:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N70698) -> (erlang:get({Target_N70698, '$class'})):setText(Target_N70698, "100") end)(erlang:get({This, mouseDelayJTextField})),
        MouseActionJDialogLayout = 'GroupLayout':new((fun(Target_N70749) -> (erlang:get({Target_N70749, '$class'})):getContentPane(Target_N70749) end)(erlang:get({This, mouseActionJDialog}))),
        (fun(Target_N70789) -> (erlang:get({Target_N70789, '$class'})):setLayout(Target_N70789, MouseActionJDialogLayout) end)((fun(Target_N70796) -> (erlang:get({Target_N70796, '$class'})):getContentPane(Target_N70796) end)(erlang:get({This, mouseActionJDialog}))),
        (erlang:get({MouseActionJDialogLayout, '$class'})):setHorizontalGroup(MouseActionJDialogLayout, (fun(Target_N70848) -> (erlang:get({Target_N70848, '$class'})):addGroup(Target_N70848, (fun(Target_N70900) -> (erlang:get({Target_N70900, '$class'})):addContainerGap(Target_N70900) end)((fun(Target_N70907) -> (erlang:get({Target_N70907, '$class'})):addGroup(Target_N70907, (fun(Target_N70940) -> (erlang:get({Target_N70940, '$class'})):addGroup(Target_N70940, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71035) -> (erlang:get({Target_N71035, '$class'})):addGroup(Target_N71035, (fun(Target_N71361) -> (erlang:get({Target_N71361, '$class'})):addGroup(Target_N71361, (fun(Target_N71790) -> (erlang:get({Target_N71790, '$class'})):addComponent(Target_N71790, erlang:get({This, mouseYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N71797) -> (erlang:get({Target_N71797, '$class'})):addPreferredGap(Target_N71797, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71804) -> (erlang:get({Target_N71804, '$class'})):addComponent(Target_N71804, erlang:get({This, jLabel5})) end)((fun(Target_N71811) -> (erlang:get({Target_N71811, '$class'})):addPreferredGap(Target_N71811, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71818) -> (erlang:get({Target_N71818, '$class'})):addGroup(Target_N71818, (fun(Target_N71843) -> (erlang:get({Target_N71843, '$class'})):addGroup(Target_N71843, (fun(Target_N71976) -> (erlang:get({Target_N71976, '$class'})):addComponent(Target_N71976, erlang:get({This, mouseXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 59, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71983) -> (erlang:get({Target_N71983, '$class'})):addPreferredGap(Target_N71983, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 5, 'Short':'MAX_VALUE'()) end)((fun(Target_N71990) -> (erlang:get({Target_N71990, '$class'})):addComponent(Target_N71990, erlang:get({This, jLabel4})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71850) -> (erlang:get({Target_N71850, '$class'})):addGroup(Target_N71850, (fun(Target_N71902) -> (erlang:get({Target_N71902, '$class'})):addComponent(Target_N71902, erlang:get({This, okJButton})) end)((fun(Target_N71909) -> (erlang:get({Target_N71909, '$class'})):addPreferredGap(Target_N71909, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))))) end)((fun(Target_N71368) -> (erlang:get({Target_N71368, '$class'})):addGroup(Target_N71368, (fun(Target_N71697) -> (erlang:get({Target_N71697, '$class'})):addComponent(Target_N71697, erlang:get({This, button2JCheckBox})) end)((fun(Target_N71704) -> (erlang:get({Target_N71704, '$class'})):addPreferredGap(Target_N71704, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71711) -> (erlang:get({Target_N71711, '$class'})):addComponent(Target_N71711, erlang:get({This, button1JCheckBox})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((fun(Target_N71375) -> (erlang:get({Target_N71375, '$class'})):addGroup(Target_N71375, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71599) -> (erlang:get({Target_N71599, '$class'})):addComponent(Target_N71599, erlang:get({This, inputAutomationTypeJComboBox}), 0, 154, 'Short':'MAX_VALUE'()) end)((fun(Target_N71606) -> (erlang:get({Target_N71606, '$class'})):addPreferredGap(Target_N71606, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71382) -> (erlang:get({Target_N71382, '$class'})):addGroup(Target_N71382, (fun(Target_N71513) -> (erlang:get({Target_N71513, '$class'})):addGap(Target_N71513, 45, 45, 45) end)((fun(Target_N71520) -> (erlang:get({Target_N71520, '$class'})):addComponent(Target_N71520, erlang:get({This, titleJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71389) -> (erlang:get({Target_N71389, '$class'})):addComponent(Target_N71389, erlang:get({This, mouseDelayJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 154, 'Short':'MAX_VALUE'()) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N71042) -> (erlang:get({Target_N71042, '$class'})):addGroup(Target_N71042, (fun(Target_N71067) -> (erlang:get({Target_N71067, '$class'})):addGroup(Target_N71067, (fun(Target_N71212) -> (erlang:get({Target_N71212, '$class'})):addPreferredGap(Target_N71212, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71219) -> (erlang:get({Target_N71219, '$class'})):addGroup(Target_N71219, (fun(Target_N71244) -> (erlang:get({Target_N71244, '$class'})):addComponent(Target_N71244, erlang:get({This, jLabel6})) end)((fun(Target_N71251) -> (erlang:get({Target_N71251, '$class'})):addComponent(Target_N71251, erlang:get({This, jLabel3})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N71074) -> (erlang:get({Target_N71074, '$class'})):addGroup(Target_N71074, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N71150) -> (erlang:get({Target_N71150, '$class'})):addGap(Target_N71150, 25, 25, 25) end)((fun(Target_N71157) -> (erlang:get({Target_N71157, '$class'})):addComponent(Target_N71157, erlang:get({This, jLabel2})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))) end)((fun(Target_N70947) -> (erlang:get({Target_N70947, '$class'})):addComponent(Target_N70947, erlang:get({This, inputTypeJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70914) -> (erlang:get({Target_N70914, '$class'})):addContainerGap(Target_N70914) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({MouseActionJDialogLayout, '$class'})):setVerticalGroup(MouseActionJDialogLayout, (fun(Target_N72275) -> (erlang:get({Target_N72275, '$class'})):addGroup(Target_N72275, (fun(Target_N72327) -> (erlang:get({Target_N72327, '$class'})):addContainerGap(Target_N72327) end)((fun(Target_N72334) -> (erlang:get({Target_N72334, '$class'})):addComponent(Target_N72334, erlang:get({This, okJButton})) end)((fun(Target_N72341) -> (erlang:get({Target_N72341, '$class'})):addPreferredGap(Target_N72341, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N72348) -> (erlang:get({Target_N72348, '$class'})):addGroup(Target_N72348, (fun(Target_N73013) -> (erlang:get({Target_N73013, '$class'})):addComponent(Target_N73013, erlang:get({This, mouseXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73020) -> (erlang:get({Target_N73020, '$class'})):addComponent(Target_N73020, erlang:get({This, mouseYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73027) -> (erlang:get({Target_N73027, '$class'})):addComponent(Target_N73027, erlang:get({This, jLabel5})) end)((fun(Target_N73034) -> (erlang:get({Target_N73034, '$class'})):addComponent(Target_N73034, erlang:get({This, jLabel4})) end)((fun(Target_N73041) -> (erlang:get({Target_N73041, '$class'})):addComponent(Target_N73041, erlang:get({This, jLabel3})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))))) end)((fun(Target_N72355) -> (erlang:get({Target_N72355, '$class'})):addPreferredGap(Target_N72355, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72362) -> (erlang:get({Target_N72362, '$class'})):addGroup(Target_N72362, (fun(Target_N72852) -> (erlang:get({Target_N72852, '$class'})):addComponent(Target_N72852, erlang:get({This, mouseDelayJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72859) -> (erlang:get({Target_N72859, '$class'})):addComponent(Target_N72859, erlang:get({This, jLabel6})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72369) -> (erlang:get({Target_N72369, '$class'})):addPreferredGap(Target_N72369, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72376) -> (erlang:get({Target_N72376, '$class'})):addGroup(Target_N72376, (fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):addGroup(Target_N72630, (fun(Target_N72737) -> (erlang:get({Target_N72737, '$class'})):addComponent(Target_N72737, erlang:get({This, button2JCheckBox})) end)((fun(Target_N72744) -> (erlang:get({Target_N72744, '$class'})):addComponent(Target_N72744, erlang:get({This, button1JCheckBox})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72637) -> (erlang:get({Target_N72637, '$class'})):addComponent(Target_N72637, erlang:get({This, jLabel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 15, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72383) -> (erlang:get({Target_N72383, '$class'})):addPreferredGap(Target_N72383, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72390) -> (erlang:get({Target_N72390, '$class'})):addGroup(Target_N72390, (fun(Target_N72469) -> (erlang:get({Target_N72469, '$class'})):addComponent(Target_N72469, erlang:get({This, inputAutomationTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72476) -> (erlang:get({Target_N72476, '$class'})):addComponent(Target_N72476, erlang:get({This, inputTypeJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72397) -> (erlang:get({Target_N72397, '$class'})):addPreferredGap(Target_N72397, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72404) -> (erlang:get({Target_N72404, '$class'})):addComponent(Target_N72404, erlang:get({This, titleJLabel})) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createSequentialGroup(MouseActionJDialogLayout)))))))))))))) end)((erlang:get({MouseActionJDialogLayout, '$class'})):createParallelGroup(MouseActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N73368) -> (erlang:get({Target_N73368, '$class'})):setText(Target_N73368, "Edit") end)(erlang:get({This, mouseActionJButton})),
        (fun(Target_N73398) -> (erlang:get({Target_N73398, '$class'})):addActionListener(Target_N73398, 'MouseActionScriptInputJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, mouseActionJButton})),
        (fun(Target_N73439) -> (erlang:get({Target_N73439, '$class'})):setText(Target_N73439, "Mouse:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73557) -> (erlang:get({Target_N73557, '$class'})):addGroup(Target_N73557, (fun(Target_N73609) -> (erlang:get({Target_N73609, '$class'})):addComponent(Target_N73609, erlang:get({This, mouseActionJButton})) end)((fun(Target_N73616) -> (erlang:get({Target_N73616, '$class'})):addPreferredGap(Target_N73616, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 36, 'Short':'MAX_VALUE'()) end)((fun(Target_N73623) -> (erlang:get({Target_N73623, '$class'})):addComponent(Target_N73623, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73743) -> (erlang:get({Target_N73743, '$class'})):addGroup(Target_N73743, (fun(Target_N73795) -> (erlang:get({Target_N73795, '$class'})):addComponent(Target_N73795, erlang:get({This, mouseActionJButton})) end)((fun(Target_N73802) -> (erlang:get({Target_N73802, '$class'})):addComponent(Target_N73802, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

button2JCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        try
            (erlang:get({This, '$class'})):update(This),
            (fun(Target_N73995) -> (erlang:get({Target_N73995, '$class'})):setVisible(Target_N73995, false) end)((erlang:get({This, '$class'})):getMouseActionJDialog(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74041) -> (erlang:get({Target_N74041, '$class'})):put(Target_N74041, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

mouseActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74186) -> (erlang:get({Target_N74186, '$class'})):setVisible(Target_N74186, true) end)((erlang:get({This, '$class'})):getMouseActionJDialog(This)).

