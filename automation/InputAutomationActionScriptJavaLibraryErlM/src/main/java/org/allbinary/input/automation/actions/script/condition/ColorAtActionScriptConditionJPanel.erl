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
% package org.allbinary.input.automation.actions.script.condition
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.media.image.analysis.ColorRangeInterface
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface
% import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel.ColorAtActionScriptConditionJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel.ColorAtActionScriptConditionJPanel_Anon_initComponents_2

-module('ColorAtActionScriptConditionJPanel').
-allbinary_package('org.allbinary.input.automation.actions.script.condition').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, colorAtActionScriptConditionInterface, undefined),
    allbinary_java:init_field(This, blueJLabel, undefined),
    allbinary_java:init_field(This, colorAtActionJButton, undefined),
    allbinary_java:init_field(This, colorAtActionJDialog, undefined),
    allbinary_java:init_field(This, colorAtXJTextField, undefined),
    allbinary_java:init_field(This, colorAtYJTextField, undefined),
    allbinary_java:init_field(This, colorRangeJLabel, undefined),
    allbinary_java:init_field(This, greenJLabel, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, locationJLabel, undefined),
    allbinary_java:init_field(This, maxBlueJTextField, undefined),
    allbinary_java:init_field(This, maxGreenJTextField, undefined),
    allbinary_java:init_field(This, maxJLabel, undefined),
    allbinary_java:init_field(This, maxRedJTextField, undefined),
    allbinary_java:init_field(This, minBlueJTextField, undefined),
    allbinary_java:init_field(This, minGreenJTextField, undefined),
    allbinary_java:init_field(This, minJLabel, undefined),
    allbinary_java:init_field(This, minRedJTextField, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, redJLabel, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    allbinary_java:init_field(This, xJLabel, undefined),
    allbinary_java:init_field(This, yJLabel, undefined),
    ok.


new(ColorAtActionScriptConditionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ColorAtActionScriptConditionInterface),
    This.

'$init'(This, ColorAtActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66179) -> (erlang:get({Target_N66179, '$class'})):putF(Target_N66179, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, colorAtActionScriptConditionInterface}, ColorAtActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        ColorRangeInterface = (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):getColorRangeInterface(Target_N66358) end)(erlang:get({This, colorAtActionScriptConditionInterface})),
        (fun(Target_N66396) -> (erlang:get({Target_N66396, '$class'})):setText(Target_N66396, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinRed(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):setText(Target_N66457, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxRed(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):setText(Target_N66518, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinGreen(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):setText(Target_N66579, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxGreen(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):setText(Target_N66640, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinBlue(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)),
        (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):setText(Target_N66701, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxBlue(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):setText(Target_N66762, allbinary_java:to_string(erlang:get({(fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):getPoint(Target_N66806) end)(erlang:get({This, colorAtActionScriptConditionInterface})), x}))) end)((erlang:get({This, '$class'})):getColorAtXJTextField(This)),
        (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):setText(Target_N66834, allbinary_java:to_string(erlang:get({(fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):getPoint(Target_N66878) end)(erlang:get({This, colorAtActionScriptConditionInterface})), y}))) end)((erlang:get({This, '$class'})):getColorAtYJTextField(This)),
        (fun(Target_N66906) -> (erlang:get({Target_N66906, '$class'})):log(Target_N66906) end)(erlang:get({This, colorAtActionScriptConditionInterface})).

update(This) ->
        ColorRangeInterface = (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):getColorRangeInterface(Target_N66962) end)(erlang:get({This, colorAtActionScriptConditionInterface})),
        (erlang:get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N67017) -> (erlang:get({Target_N67017, '$class'})):intValue(Target_N67017) end)(allbinary_java:to_string((fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):getText(Target_N67041) end)((erlang:get({This, '$class'})):getMinRedJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):intValue(Target_N67086) end)(allbinary_java:to_string((fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):getText(Target_N67110) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):intValue(Target_N67155) end)(allbinary_java:to_string((fun(Target_N67179) -> (erlang:get({Target_N67179, '$class'})):getText(Target_N67179) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N67224) -> (erlang:get({Target_N67224, '$class'})):intValue(Target_N67224) end)(allbinary_java:to_string((fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):getText(Target_N67248) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):intValue(Target_N67293) end)(allbinary_java:to_string((fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):getText(Target_N67317) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N67362) -> (erlang:get({Target_N67362, '$class'})):intValue(Target_N67362) end)(allbinary_java:to_string((fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):getText(Target_N67386) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This))))),
        XString = (fun(Target_N67422) -> (erlang:get({Target_N67422, '$class'})):getText(Target_N67422) end)((erlang:get({This, '$class'})):getColorAtXJTextField(This)),
        case ((not (fun(Target_N67468) -> (erlang:get({Target_N67468, '$class'})):isEmpty(Target_N67468, XString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):isNumber(Target_N67504, XString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):getPoint(Target_N67559) end)(erlang:get({This, colorAtActionScriptConditionInterface})), x}, list_to_integer(XString));
            false -> ok
        end,
        YString = (fun(Target_N67622) -> (erlang:get({Target_N67622, '$class'})):getText(Target_N67622) end)((erlang:get({This, '$class'})):getColorAtYJTextField(This)),
        case ((not (fun(Target_N67668) -> (erlang:get({Target_N67668, '$class'})):isEmpty(Target_N67668, YString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67704) -> (erlang:get({Target_N67704, '$class'})):isNumber(Target_N67704, YString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N67759) -> (erlang:get({Target_N67759, '$class'})):getPoint(Target_N67759) end)(erlang:get({This, colorAtActionScriptConditionInterface})), y}, list_to_integer(XString));
            false -> ok
        end,
        (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):log(Target_N67814) end)(erlang:get({This, colorAtActionScriptConditionInterface})).

getColorAtXJTextField(This) ->
        erlang:get({This, colorAtXJTextField}).

setColorAtXJTextField(This, ColorAtXJTextField) ->
        erlang:put({This, colorAtXJTextField}, ColorAtXJTextField).

getColorAtYJTextField(This) ->
        erlang:get({This, colorAtYJTextField}).

setColorAtYJTextField(This, ColorAtYJTextField) ->
        erlang:put({This, colorAtYJTextField}, ColorAtYJTextField).

getMaxBlueJTextField(This) ->
        erlang:get({This, maxBlueJTextField}).

setMaxBlueJTextField(This, MaxBlueJTextField) ->
        erlang:put({This, maxBlueJTextField}, MaxBlueJTextField).

getMaxGreenJTextField(This) ->
        erlang:get({This, maxGreenJTextField}).

setMaxGreenJTextField(This, MaxGreenJTextField) ->
        erlang:put({This, maxGreenJTextField}, MaxGreenJTextField).

getMaxRedJTextField(This) ->
        erlang:get({This, maxRedJTextField}).

setMaxRedJTextField(This, MaxRedJTextField) ->
        erlang:put({This, maxRedJTextField}, MaxRedJTextField).

getMinBlueJTextField(This) ->
        erlang:get({This, minBlueJTextField}).

setMinBlueJTextField(This, MinBlueJTextField) ->
        erlang:put({This, minBlueJTextField}, MinBlueJTextField).

getMinGreenJTextField(This) ->
        erlang:get({This, minGreenJTextField}).

setMinGreenJTextField(This, MinGreenJTextField) ->
        erlang:put({This, minGreenJTextField}, MinGreenJTextField).

getMinRedJTextField(This) ->
        erlang:get({This, minRedJTextField}).

setMinRedJTextField(This, MinRedJTextField) ->
        erlang:put({This, minRedJTextField}, MinRedJTextField).

getYJLabel(This) ->
        erlang:get({This, yJLabel}).

setYJLabel(This, YJLabel) ->
        erlang:put({This, yJLabel}, YJLabel).

getColorAtActionJDialog(This) ->
        erlang:get({This, colorAtActionJDialog}).

setColorAtActionJDialog(This, ColorAtActionJDialog) ->
        erlang:put({This, colorAtActionJDialog}, ColorAtActionJDialog).

initComponents(This) ->
        erlang:put({This, colorAtActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, locationJLabel}, 'JLabel':new()),
        erlang:put({This, colorAtXJTextField}, 'JTextField':new()),
        erlang:put({This, xJLabel}, 'JLabel':new()),
        erlang:put({This, yJLabel}, 'JLabel':new()),
        erlang:put({This, colorAtYJTextField}, 'JTextField':new()),
        erlang:put({This, colorRangeJLabel}, 'JLabel':new()),
        erlang:put({This, redJLabel}, 'JLabel':new()),
        erlang:put({This, minJLabel}, 'JLabel':new()),
        erlang:put({This, maxJLabel}, 'JLabel':new()),
        erlang:put({This, greenJLabel}, 'JLabel':new()),
        erlang:put({This, blueJLabel}, 'JLabel':new()),
        erlang:put({This, minRedJTextField}, 'JTextField':new()),
        erlang:put({This, maxRedJTextField}, 'JTextField':new()),
        erlang:put({This, maxGreenJTextField}, 'JTextField':new()),
        erlang:put({This, minBlueJTextField}, 'JTextField':new()),
        erlang:put({This, maxBlueJTextField}, 'JTextField':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, minGreenJTextField}, 'JTextField':new()),
        erlang:put({This, colorAtActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):setMinimumSize(Target_N69746, 'Dimension':new(350, 250)) end)(erlang:get({This, colorAtActionJDialog})),
        (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):setText(Target_N69795, "              Color At Action Options            ") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69825) -> (erlang:get({Target_N69825, '$class'})):setText(Target_N69825, "Location:") end)(erlang:get({This, locationJLabel})),
        (fun(Target_N69855) -> (erlang:get({Target_N69855, '$class'})):setText(Target_N69855, "X:") end)(erlang:get({This, xJLabel})),
        (fun(Target_N69885) -> (erlang:get({Target_N69885, '$class'})):setText(Target_N69885, "Y:") end)(erlang:get({This, yJLabel})),
        (fun(Target_N69915) -> (erlang:get({Target_N69915, '$class'})):setText(Target_N69915, "Color Range") end)(erlang:get({This, colorRangeJLabel})),
        (fun(Target_N69945) -> (erlang:get({Target_N69945, '$class'})):setText(Target_N69945, "Red:") end)(erlang:get({This, redJLabel})),
        (fun(Target_N69975) -> (erlang:get({Target_N69975, '$class'})):setText(Target_N69975, "Minimum") end)(erlang:get({This, minJLabel})),
        (fun(Target_N70005) -> (erlang:get({Target_N70005, '$class'})):setText(Target_N70005, "Maximum") end)(erlang:get({This, maxJLabel})),
        (fun(Target_N70035) -> (erlang:get({Target_N70035, '$class'})):setText(Target_N70035, "Green:") end)(erlang:get({This, greenJLabel})),
        (fun(Target_N70065) -> (erlang:get({Target_N70065, '$class'})):setText(Target_N70065, "Blue:") end)(erlang:get({This, blueJLabel})),
        (fun(Target_N70095) -> (erlang:get({Target_N70095, '$class'})):setText(Target_N70095, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N70125) -> (erlang:get({Target_N70125, '$class'})):addActionListener(Target_N70125, 'ColorAtActionScriptConditionJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        ColorAtActionJDialogLayout = 'GroupLayout':new((fun(Target_N70187) -> (erlang:get({Target_N70187, '$class'})):getContentPane(Target_N70187) end)(erlang:get({This, colorAtActionJDialog}))),
        (fun(Target_N70227) -> (erlang:get({Target_N70227, '$class'})):setLayout(Target_N70227, ColorAtActionJDialogLayout) end)((fun(Target_N70234) -> (erlang:get({Target_N70234, '$class'})):getContentPane(Target_N70234) end)(erlang:get({This, colorAtActionJDialog}))),
        (erlang:get({ColorAtActionJDialogLayout, '$class'})):setHorizontalGroup(ColorAtActionJDialogLayout, (fun(Target_N70286) -> (erlang:get({Target_N70286, '$class'})):addGroup(Target_N70286, (fun(Target_N70338) -> (erlang:get({Target_N70338, '$class'})):addGroup(Target_N70338, (fun(Target_N70371) -> (erlang:get({Target_N70371, '$class'})):addGroup(Target_N70371, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72024) -> (erlang:get({Target_N72024, '$class'})):addGap(Target_N72024, 33, 33, 33) end)((fun(Target_N72031) -> (erlang:get({Target_N72031, '$class'})):addComponent(Target_N72031, erlang:get({This, titleJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N70378) -> (erlang:get({Target_N70378, '$class'})):addGroup(Target_N70378, (fun(Target_N70430) -> (erlang:get({Target_N70430, '$class'})):addGap(Target_N70430, 22, 22, 22) end)((fun(Target_N70437) -> (erlang:get({Target_N70437, '$class'})):addGroup(Target_N70437, (fun(Target_N71432) -> (erlang:get({Target_N71432, '$class'})):addComponent(Target_N71432, erlang:get({This, colorAtYJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 44, 'Short':'MAX_VALUE'()) end)((fun(Target_N71439) -> (erlang:get({Target_N71439, '$class'})):addGroup(Target_N71439, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N71606) -> (erlang:get({Target_N71606, '$class'})):addGroup(Target_N71606, (fun(Target_N71654) -> (erlang:get({Target_N71654, '$class'})):addComponent(Target_N71654, erlang:get({This, maxGreenJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 43, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71661) -> (erlang:get({Target_N71661, '$class'})):addComponent(Target_N71661, erlang:get({This, maxRedJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 43, 'Short':'MAX_VALUE'()) end)((fun(Target_N71668) -> (erlang:get({Target_N71668, '$class'})):addComponent(Target_N71668, erlang:get({This, maxBlueJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N71613) -> (erlang:get({Target_N71613, '$class'})):addGap(Target_N71613, 1, 1, 1) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N71446) -> (erlang:get({Target_N71446, '$class'})):addComponent(Target_N71446, erlang:get({This, maxJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N70444) -> (erlang:get({Target_N70444, '$class'})):addGap(Target_N70444, 24, 24, 24) end)((fun(Target_N70451) -> (erlang:get({Target_N70451, '$class'})):addComponent(Target_N70451, erlang:get({This, yJLabel})) end)((fun(Target_N70458) -> (erlang:get({Target_N70458, '$class'})):addGap(Target_N70458, 6, 6, 6) end)((fun(Target_N70465) -> (erlang:get({Target_N70465, '$class'})):addGroup(Target_N70465, (fun(Target_N70490) -> (erlang:get({Target_N70490, '$class'})):addGroup(Target_N70490, (fun(Target_N70561) -> (erlang:get({Target_N70561, '$class'})):addGap(Target_N70561, 16, 16, 16) end)((fun(Target_N70568) -> (erlang:get({Target_N70568, '$class'})):addGroup(Target_N70568, (fun(Target_N71010) -> (erlang:get({Target_N71010, '$class'})):addComponent(Target_N71010, erlang:get({This, colorAtXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71017) -> (erlang:get({Target_N71017, '$class'})):addComponent(Target_N71017, erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71024) -> (erlang:get({Target_N71024, '$class'})):addComponent(Target_N71024, erlang:get({This, minJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71031) -> (erlang:get({Target_N71031, '$class'})):addComponent(Target_N71031, erlang:get({This, minGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71038) -> (erlang:get({Target_N71038, '$class'})):addComponent(Target_N71038, erlang:get({This, minBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N70575) -> (erlang:get({Target_N70575, '$class'})):addGroup(Target_N70575, (fun(Target_N70600) -> (erlang:get({Target_N70600, '$class'})):addGroup(Target_N70600, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70860) -> (erlang:get({Target_N70860, '$class'})):addGap(Target_N70860, 18, 18, 18) end)((fun(Target_N70867) -> (erlang:get({Target_N70867, '$class'})):addComponent(Target_N70867, erlang:get({This, xJLabel})) end)((fun(Target_N70874) -> (erlang:get({Target_N70874, '$class'})):addPreferredGap(Target_N70874, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70881) -> (erlang:get({Target_N70881, '$class'})):addComponent(Target_N70881, erlang:get({This, locationJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))) end)((fun(Target_N70607) -> (erlang:get({Target_N70607, '$class'})):addGroup(Target_N70607, (fun(Target_N70663) -> (erlang:get({Target_N70663, '$class'})):addGap(Target_N70663, 29, 29, 29) end)((fun(Target_N70670) -> (erlang:get({Target_N70670, '$class'})):addGroup(Target_N70670, (fun(Target_N70695) -> (erlang:get({Target_N70695, '$class'})):addComponent(Target_N70695, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N70702) -> (erlang:get({Target_N70702, '$class'})):addComponent(Target_N70702, erlang:get({This, redJLabel})) end)((fun(Target_N70709) -> (erlang:get({Target_N70709, '$class'})):addComponent(Target_N70709, erlang:get({This, greenJLabel})) end)((fun(Target_N70716) -> (erlang:get({Target_N70716, '$class'})):addComponent(Target_N70716, erlang:get({This, blueJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))) end)((fun(Target_N70497) -> (erlang:get({Target_N70497, '$class'})):addComponent(Target_N70497, erlang:get({This, okJButton})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70345) -> (erlang:get({Target_N70345, '$class'})):addContainerGap(Target_N70345) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({ColorAtActionJDialogLayout, '$class'})):setVerticalGroup(ColorAtActionJDialogLayout, (fun(Target_N72111) -> (erlang:get({Target_N72111, '$class'})):addGroup(Target_N72111, (fun(Target_N72163) -> (erlang:get({Target_N72163, '$class'})):addContainerGap(Target_N72163) end)((fun(Target_N72170) -> (erlang:get({Target_N72170, '$class'})):addGroup(Target_N72170, (fun(Target_N72257) -> (erlang:get({Target_N72257, '$class'})):addGroup(Target_N72257, (fun(Target_N73263) -> (erlang:get({Target_N73263, '$class'})):addComponent(Target_N73263, erlang:get({This, maxBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73270) -> (erlang:get({Target_N73270, '$class'})):addPreferredGap(Target_N73270, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73277) -> (erlang:get({Target_N73277, '$class'})):addComponent(Target_N73277, erlang:get({This, maxGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73284) -> (erlang:get({Target_N73284, '$class'})):addPreferredGap(Target_N73284, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73291) -> (erlang:get({Target_N73291, '$class'})):addComponent(Target_N73291, erlang:get({This, maxRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73298) -> (erlang:get({Target_N73298, '$class'})):addPreferredGap(Target_N73298, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73305) -> (erlang:get({Target_N73305, '$class'})):addComponent(Target_N73305, erlang:get({This, maxJLabel})) end)((fun(Target_N73312) -> (erlang:get({Target_N73312, '$class'})):addPreferredGap(Target_N73312, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73319) -> (erlang:get({Target_N73319, '$class'})):addComponent(Target_N73319, erlang:get({This, colorAtYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73326) -> (erlang:get({Target_N73326, '$class'})):addGap(Target_N73326, 14, 14, 14) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))) end)((fun(Target_N72264) -> (erlang:get({Target_N72264, '$class'})):addGroup(Target_N72264, (fun(Target_N72316) -> (erlang:get({Target_N72316, '$class'})):addComponent(Target_N72316, erlang:get({This, okJButton})) end)((fun(Target_N72323) -> (erlang:get({Target_N72323, '$class'})):addPreferredGap(Target_N72323, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N72330) -> (erlang:get({Target_N72330, '$class'})):addGroup(Target_N72330, (fun(Target_N73068) -> (erlang:get({Target_N73068, '$class'})):addComponent(Target_N73068, erlang:get({This, minBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73075) -> (erlang:get({Target_N73075, '$class'})):addComponent(Target_N73075, erlang:get({This, blueJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72337) -> (erlang:get({Target_N72337, '$class'})):addPreferredGap(Target_N72337, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72344) -> (erlang:get({Target_N72344, '$class'})):addGroup(Target_N72344, (fun(Target_N72907) -> (erlang:get({Target_N72907, '$class'})):addComponent(Target_N72907, erlang:get({This, minGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72914) -> (erlang:get({Target_N72914, '$class'})):addComponent(Target_N72914, erlang:get({This, greenJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72351) -> (erlang:get({Target_N72351, '$class'})):addPreferredGap(Target_N72351, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72358) -> (erlang:get({Target_N72358, '$class'})):addGroup(Target_N72358, (fun(Target_N72746) -> (erlang:get({Target_N72746, '$class'})):addComponent(Target_N72746, erlang:get({This, redJLabel})) end)((fun(Target_N72753) -> (erlang:get({Target_N72753, '$class'})):addComponent(Target_N72753, erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72365) -> (erlang:get({Target_N72365, '$class'})):addPreferredGap(Target_N72365, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72372) -> (erlang:get({Target_N72372, '$class'})):addGroup(Target_N72372, (fun(Target_N72633) -> (erlang:get({Target_N72633, '$class'})):addComponent(Target_N72633, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N72640) -> (erlang:get({Target_N72640, '$class'})):addComponent(Target_N72640, erlang:get({This, minJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72379) -> (erlang:get({Target_N72379, '$class'})):addPreferredGap(Target_N72379, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72386) -> (erlang:get({Target_N72386, '$class'})):addGroup(Target_N72386, (fun(Target_N72434) -> (erlang:get({Target_N72434, '$class'})):addComponent(Target_N72434, erlang:get({This, yJLabel})) end)((fun(Target_N72441) -> (erlang:get({Target_N72441, '$class'})):addComponent(Target_N72441, erlang:get({This, colorAtXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72448) -> (erlang:get({Target_N72448, '$class'})):addComponent(Target_N72448, erlang:get({This, locationJLabel})) end)((fun(Target_N72455) -> (erlang:get({Target_N72455, '$class'})):addComponent(Target_N72455, erlang:get({This, xJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N72393) -> (erlang:get({Target_N72393, '$class'})):addGap(Target_N72393, 15, 15, 15) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72177) -> (erlang:get({Target_N72177, '$class'})):addPreferredGap(Target_N72177, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72184) -> (erlang:get({Target_N72184, '$class'})):addComponent(Target_N72184, erlang:get({This, titleJLabel})) end)((fun(Target_N72191) -> (erlang:get({Target_N72191, '$class'})):addContainerGap(Target_N72191) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N73780) -> (erlang:get({Target_N73780, '$class'})):setText(Target_N73780, "Edit") end)(erlang:get({This, colorAtActionJButton})),
        (fun(Target_N73810) -> (erlang:get({Target_N73810, '$class'})):addActionListener(Target_N73810, 'ColorAtActionScriptConditionJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, colorAtActionJButton})),
        (fun(Target_N73851) -> (erlang:get({Target_N73851, '$class'})):setText(Target_N73851, "Color At:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N73969) -> (erlang:get({Target_N73969, '$class'})):addGroup(Target_N73969, (fun(Target_N74021) -> (erlang:get({Target_N74021, '$class'})):addComponent(Target_N74021, erlang:get({This, colorAtActionJButton})) end)((fun(Target_N74028) -> (erlang:get({Target_N74028, '$class'})):addPreferredGap(Target_N74028, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N74035) -> (erlang:get({Target_N74035, '$class'})):addComponent(Target_N74035, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74155) -> (erlang:get({Target_N74155, '$class'})):addGroup(Target_N74155, (fun(Target_N74207) -> (erlang:get({Target_N74207, '$class'})):addComponent(Target_N74207, erlang:get({This, colorAtActionJButton})) end)((fun(Target_N74214) -> (erlang:get({Target_N74214, '$class'})):addComponent(Target_N74214, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N74344) -> (erlang:get({Target_N74344, '$class'})):setVisible(Target_N74344, false) end)((erlang:get({This, '$class'})):getColorAtActionJDialog(This)).

colorAtActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74437) -> (erlang:get({Target_N74437, '$class'})):setVisible(Target_N74437, true) end)((erlang:get({This, '$class'})):getColorAtActionJDialog(This)).

