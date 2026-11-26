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
        (fun(Target_N66089) -> (erlang:get({Target_N66089, '$class'})):putF(Target_N66089, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, colorAtActionScriptConditionInterface}, ColorAtActionScriptConditionInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        ColorRangeInterface = (fun(Target_N66268) -> (erlang:get({Target_N66268, '$class'})):getColorRangeInterface(Target_N66268) end)(erlang:get({This, colorAtActionScriptConditionInterface})),
        (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):setText(Target_N66306, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinRed(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N66367) -> (erlang:get({Target_N66367, '$class'})):setText(Target_N66367, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxRed(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N66428) -> (erlang:get({Target_N66428, '$class'})):setText(Target_N66428, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinGreen(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):setText(Target_N66489, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxGreen(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):setText(Target_N66550, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMinBlue(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)),
        (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):setText(Target_N66611, allbinary_java:to_string((erlang:get({ColorRangeInterface, '$class'})):getMaxBlue(ColorRangeInterface))) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N66672) -> (erlang:get({Target_N66672, '$class'})):setText(Target_N66672, allbinary_java:to_string(erlang:get({(fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):getPoint(Target_N66716) end)(erlang:get({This, colorAtActionScriptConditionInterface})), x}))) end)((erlang:get({This, '$class'})):getColorAtXJTextField(This)),
        (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):setText(Target_N66744, allbinary_java:to_string(erlang:get({(fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):getPoint(Target_N66788) end)(erlang:get({This, colorAtActionScriptConditionInterface})), y}))) end)((erlang:get({This, '$class'})):getColorAtYJTextField(This)),
        (fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):log(Target_N66816) end)(erlang:get({This, colorAtActionScriptConditionInterface})).

update(This) ->
        ColorRangeInterface = (fun(Target_N66872) -> (erlang:get({Target_N66872, '$class'})):getColorRangeInterface(Target_N66872) end)(erlang:get({This, colorAtActionScriptConditionInterface})),
        (erlang:get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):intValue(Target_N66927) end)(allbinary_java:to_string((fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):getText(Target_N66951) end)((erlang:get({This, '$class'})):getMinRedJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N66996) -> (erlang:get({Target_N66996, '$class'})):intValue(Target_N66996) end)(allbinary_java:to_string((fun(Target_N67020) -> (erlang:get({Target_N67020, '$class'})):getText(Target_N67020) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N67065) -> (erlang:get({Target_N67065, '$class'})):intValue(Target_N67065) end)(allbinary_java:to_string((fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):getText(Target_N67089) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):intValue(Target_N67134) end)(allbinary_java:to_string((fun(Target_N67158) -> (erlang:get({Target_N67158, '$class'})):getText(Target_N67158) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):intValue(Target_N67203) end)(allbinary_java:to_string((fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):getText(Target_N67227) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This))))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N67272) -> (erlang:get({Target_N67272, '$class'})):intValue(Target_N67272) end)(allbinary_java:to_string((fun(Target_N67296) -> (erlang:get({Target_N67296, '$class'})):getText(Target_N67296) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This))))),
        XString = (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):getText(Target_N67332) end)((erlang:get({This, '$class'})):getColorAtXJTextField(This)),
        case ((not (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):isEmpty(Target_N67378, XString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67414) -> (erlang:get({Target_N67414, '$class'})):isNumber(Target_N67414, XString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N67469) -> (erlang:get({Target_N67469, '$class'})):getPoint(Target_N67469) end)(erlang:get({This, colorAtActionScriptConditionInterface})), x}, list_to_integer(XString));
            false -> ok
        end,
        YString = (fun(Target_N67532) -> (erlang:get({Target_N67532, '$class'})):getText(Target_N67532) end)((erlang:get({This, '$class'})):getColorAtYJTextField(This)),
        case ((not (fun(Target_N67578) -> (erlang:get({Target_N67578, '$class'})):isEmpty(Target_N67578, YString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67614) -> (erlang:get({Target_N67614, '$class'})):isNumber(Target_N67614, YString) end)('StringValidationUtil':getInstance())) of
            true ->
            erlang:put({(fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):getPoint(Target_N67669) end)(erlang:get({This, colorAtActionScriptConditionInterface})), y}, list_to_integer(XString));
            false -> ok
        end,
        (fun(Target_N67724) -> (erlang:get({Target_N67724, '$class'})):log(Target_N67724) end)(erlang:get({This, colorAtActionScriptConditionInterface})).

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
        (fun(Target_N69656) -> (erlang:get({Target_N69656, '$class'})):setMinimumSize(Target_N69656, 'Dimension':new(350, 250)) end)(erlang:get({This, colorAtActionJDialog})),
        (fun(Target_N69705) -> (erlang:get({Target_N69705, '$class'})):setText(Target_N69705, "              Color At Action Options            ") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N69735) -> (erlang:get({Target_N69735, '$class'})):setText(Target_N69735, "Location:") end)(erlang:get({This, locationJLabel})),
        (fun(Target_N69765) -> (erlang:get({Target_N69765, '$class'})):setText(Target_N69765, "X:") end)(erlang:get({This, xJLabel})),
        (fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):setText(Target_N69795, "Y:") end)(erlang:get({This, yJLabel})),
        (fun(Target_N69825) -> (erlang:get({Target_N69825, '$class'})):setText(Target_N69825, "Color Range") end)(erlang:get({This, colorRangeJLabel})),
        (fun(Target_N69855) -> (erlang:get({Target_N69855, '$class'})):setText(Target_N69855, "Red:") end)(erlang:get({This, redJLabel})),
        (fun(Target_N69885) -> (erlang:get({Target_N69885, '$class'})):setText(Target_N69885, "Minimum") end)(erlang:get({This, minJLabel})),
        (fun(Target_N69915) -> (erlang:get({Target_N69915, '$class'})):setText(Target_N69915, "Maximum") end)(erlang:get({This, maxJLabel})),
        (fun(Target_N69945) -> (erlang:get({Target_N69945, '$class'})):setText(Target_N69945, "Green:") end)(erlang:get({This, greenJLabel})),
        (fun(Target_N69975) -> (erlang:get({Target_N69975, '$class'})):setText(Target_N69975, "Blue:") end)(erlang:get({This, blueJLabel})),
        (fun(Target_N70005) -> (erlang:get({Target_N70005, '$class'})):setText(Target_N70005, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N70035) -> (erlang:get({Target_N70035, '$class'})):addActionListener(Target_N70035, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        ColorAtActionJDialogLayout = 'GroupLayout':new((fun(Target_N70165) -> (erlang:get({Target_N70165, '$class'})):getContentPane(Target_N70165) end)(erlang:get({This, colorAtActionJDialog}))),
        (fun(Target_N70205) -> (erlang:get({Target_N70205, '$class'})):setLayout(Target_N70205, ColorAtActionJDialogLayout) end)((fun(Target_N70212) -> (erlang:get({Target_N70212, '$class'})):getContentPane(Target_N70212) end)(erlang:get({This, colorAtActionJDialog}))),
        (erlang:get({ColorAtActionJDialogLayout, '$class'})):setHorizontalGroup(ColorAtActionJDialogLayout, (fun(Target_N70264) -> (erlang:get({Target_N70264, '$class'})):addGroup(Target_N70264, (fun(Target_N70316) -> (erlang:get({Target_N70316, '$class'})):addGroup(Target_N70316, (fun(Target_N70349) -> (erlang:get({Target_N70349, '$class'})):addGroup(Target_N70349, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72002) -> (erlang:get({Target_N72002, '$class'})):addGap(Target_N72002, 33, 33, 33) end)((fun(Target_N72009) -> (erlang:get({Target_N72009, '$class'})):addComponent(Target_N72009, erlang:get({This, titleJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N70356) -> (erlang:get({Target_N70356, '$class'})):addGroup(Target_N70356, (fun(Target_N70408) -> (erlang:get({Target_N70408, '$class'})):addGap(Target_N70408, 22, 22, 22) end)((fun(Target_N70415) -> (erlang:get({Target_N70415, '$class'})):addGroup(Target_N70415, (fun(Target_N71410) -> (erlang:get({Target_N71410, '$class'})):addComponent(Target_N71410, erlang:get({This, colorAtYJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 44, 'Short':'MAX_VALUE'()) end)((fun(Target_N71417) -> (erlang:get({Target_N71417, '$class'})):addGroup(Target_N71417, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N71584) -> (erlang:get({Target_N71584, '$class'})):addGroup(Target_N71584, (fun(Target_N71632) -> (erlang:get({Target_N71632, '$class'})):addComponent(Target_N71632, erlang:get({This, maxGreenJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 43, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71639) -> (erlang:get({Target_N71639, '$class'})):addComponent(Target_N71639, erlang:get({This, maxRedJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 43, 'Short':'MAX_VALUE'()) end)((fun(Target_N71646) -> (erlang:get({Target_N71646, '$class'})):addComponent(Target_N71646, erlang:get({This, maxBlueJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N71591) -> (erlang:get({Target_N71591, '$class'})):addGap(Target_N71591, 1, 1, 1) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N71424) -> (erlang:get({Target_N71424, '$class'})):addComponent(Target_N71424, erlang:get({This, maxJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N70422) -> (erlang:get({Target_N70422, '$class'})):addGap(Target_N70422, 24, 24, 24) end)((fun(Target_N70429) -> (erlang:get({Target_N70429, '$class'})):addComponent(Target_N70429, erlang:get({This, yJLabel})) end)((fun(Target_N70436) -> (erlang:get({Target_N70436, '$class'})):addGap(Target_N70436, 6, 6, 6) end)((fun(Target_N70443) -> (erlang:get({Target_N70443, '$class'})):addGroup(Target_N70443, (fun(Target_N70468) -> (erlang:get({Target_N70468, '$class'})):addGroup(Target_N70468, (fun(Target_N70539) -> (erlang:get({Target_N70539, '$class'})):addGap(Target_N70539, 16, 16, 16) end)((fun(Target_N70546) -> (erlang:get({Target_N70546, '$class'})):addGroup(Target_N70546, (fun(Target_N70988) -> (erlang:get({Target_N70988, '$class'})):addComponent(Target_N70988, erlang:get({This, colorAtXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N70995) -> (erlang:get({Target_N70995, '$class'})):addComponent(Target_N70995, erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71002) -> (erlang:get({Target_N71002, '$class'})):addComponent(Target_N71002, erlang:get({This, minJLabel}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71009) -> (erlang:get({Target_N71009, '$class'})):addComponent(Target_N71009, erlang:get({This, minGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71016) -> (erlang:get({Target_N71016, '$class'})):addComponent(Target_N71016, erlang:get({This, minBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N70553) -> (erlang:get({Target_N70553, '$class'})):addGroup(Target_N70553, (fun(Target_N70578) -> (erlang:get({Target_N70578, '$class'})):addGroup(Target_N70578, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70838) -> (erlang:get({Target_N70838, '$class'})):addGap(Target_N70838, 18, 18, 18) end)((fun(Target_N70845) -> (erlang:get({Target_N70845, '$class'})):addComponent(Target_N70845, erlang:get({This, xJLabel})) end)((fun(Target_N70852) -> (erlang:get({Target_N70852, '$class'})):addPreferredGap(Target_N70852, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70859) -> (erlang:get({Target_N70859, '$class'})):addComponent(Target_N70859, erlang:get({This, locationJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))) end)((fun(Target_N70585) -> (erlang:get({Target_N70585, '$class'})):addGroup(Target_N70585, (fun(Target_N70641) -> (erlang:get({Target_N70641, '$class'})):addGap(Target_N70641, 29, 29, 29) end)((fun(Target_N70648) -> (erlang:get({Target_N70648, '$class'})):addGroup(Target_N70648, (fun(Target_N70673) -> (erlang:get({Target_N70673, '$class'})):addComponent(Target_N70673, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N70680) -> (erlang:get({Target_N70680, '$class'})):addComponent(Target_N70680, erlang:get({This, redJLabel})) end)((fun(Target_N70687) -> (erlang:get({Target_N70687, '$class'})):addComponent(Target_N70687, erlang:get({This, greenJLabel})) end)((fun(Target_N70694) -> (erlang:get({Target_N70694, '$class'})):addComponent(Target_N70694, erlang:get({This, blueJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))) end)((fun(Target_N70475) -> (erlang:get({Target_N70475, '$class'})):addComponent(Target_N70475, erlang:get({This, okJButton})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70323) -> (erlang:get({Target_N70323, '$class'})):addContainerGap(Target_N70323) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({ColorAtActionJDialogLayout, '$class'})):setVerticalGroup(ColorAtActionJDialogLayout, (fun(Target_N72089) -> (erlang:get({Target_N72089, '$class'})):addGroup(Target_N72089, (fun(Target_N72141) -> (erlang:get({Target_N72141, '$class'})):addContainerGap(Target_N72141) end)((fun(Target_N72148) -> (erlang:get({Target_N72148, '$class'})):addGroup(Target_N72148, (fun(Target_N72235) -> (erlang:get({Target_N72235, '$class'})):addGroup(Target_N72235, (fun(Target_N73241) -> (erlang:get({Target_N73241, '$class'})):addComponent(Target_N73241, erlang:get({This, maxBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73248) -> (erlang:get({Target_N73248, '$class'})):addPreferredGap(Target_N73248, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73255) -> (erlang:get({Target_N73255, '$class'})):addComponent(Target_N73255, erlang:get({This, maxGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73262) -> (erlang:get({Target_N73262, '$class'})):addPreferredGap(Target_N73262, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73269) -> (erlang:get({Target_N73269, '$class'})):addComponent(Target_N73269, erlang:get({This, maxRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73276) -> (erlang:get({Target_N73276, '$class'})):addPreferredGap(Target_N73276, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73283) -> (erlang:get({Target_N73283, '$class'})):addComponent(Target_N73283, erlang:get({This, maxJLabel})) end)((fun(Target_N73290) -> (erlang:get({Target_N73290, '$class'})):addPreferredGap(Target_N73290, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73297) -> (erlang:get({Target_N73297, '$class'})):addComponent(Target_N73297, erlang:get({This, colorAtYJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73304) -> (erlang:get({Target_N73304, '$class'})):addGap(Target_N73304, 14, 14, 14) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))) end)((fun(Target_N72242) -> (erlang:get({Target_N72242, '$class'})):addGroup(Target_N72242, (fun(Target_N72294) -> (erlang:get({Target_N72294, '$class'})):addComponent(Target_N72294, erlang:get({This, okJButton})) end)((fun(Target_N72301) -> (erlang:get({Target_N72301, '$class'})):addPreferredGap(Target_N72301, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N72308) -> (erlang:get({Target_N72308, '$class'})):addGroup(Target_N72308, (fun(Target_N73046) -> (erlang:get({Target_N73046, '$class'})):addComponent(Target_N73046, erlang:get({This, minBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73053) -> (erlang:get({Target_N73053, '$class'})):addComponent(Target_N73053, erlang:get({This, blueJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72315) -> (erlang:get({Target_N72315, '$class'})):addPreferredGap(Target_N72315, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72322) -> (erlang:get({Target_N72322, '$class'})):addGroup(Target_N72322, (fun(Target_N72885) -> (erlang:get({Target_N72885, '$class'})):addComponent(Target_N72885, erlang:get({This, minGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72892) -> (erlang:get({Target_N72892, '$class'})):addComponent(Target_N72892, erlang:get({This, greenJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72329) -> (erlang:get({Target_N72329, '$class'})):addPreferredGap(Target_N72329, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72336) -> (erlang:get({Target_N72336, '$class'})):addGroup(Target_N72336, (fun(Target_N72724) -> (erlang:get({Target_N72724, '$class'})):addComponent(Target_N72724, erlang:get({This, redJLabel})) end)((fun(Target_N72731) -> (erlang:get({Target_N72731, '$class'})):addComponent(Target_N72731, erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72343) -> (erlang:get({Target_N72343, '$class'})):addPreferredGap(Target_N72343, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72350) -> (erlang:get({Target_N72350, '$class'})):addGroup(Target_N72350, (fun(Target_N72611) -> (erlang:get({Target_N72611, '$class'})):addComponent(Target_N72611, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N72618) -> (erlang:get({Target_N72618, '$class'})):addComponent(Target_N72618, erlang:get({This, minJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72357) -> (erlang:get({Target_N72357, '$class'})):addPreferredGap(Target_N72357, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72364) -> (erlang:get({Target_N72364, '$class'})):addGroup(Target_N72364, (fun(Target_N72412) -> (erlang:get({Target_N72412, '$class'})):addComponent(Target_N72412, erlang:get({This, yJLabel})) end)((fun(Target_N72419) -> (erlang:get({Target_N72419, '$class'})):addComponent(Target_N72419, erlang:get({This, colorAtXJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72426) -> (erlang:get({Target_N72426, '$class'})):addComponent(Target_N72426, erlang:get({This, locationJLabel})) end)((fun(Target_N72433) -> (erlang:get({Target_N72433, '$class'})):addComponent(Target_N72433, erlang:get({This, xJLabel})) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N72371) -> (erlang:get({Target_N72371, '$class'})):addGap(Target_N72371, 15, 15, 15) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72155) -> (erlang:get({Target_N72155, '$class'})):addPreferredGap(Target_N72155, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72162) -> (erlang:get({Target_N72162, '$class'})):addComponent(Target_N72162, erlang:get({This, titleJLabel})) end)((fun(Target_N72169) -> (erlang:get({Target_N72169, '$class'})):addContainerGap(Target_N72169) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))))) end)((erlang:get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setPreferredSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N73758) -> (erlang:get({Target_N73758, '$class'})):setText(Target_N73758, "Edit") end)(erlang:get({This, colorAtActionJButton})),
        (fun(Target_N73788) -> (erlang:get({Target_N73788, '$class'})):addActionListener(Target_N73788, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, colorAtActionJButton})),
        (fun(Target_N73897) -> (erlang:get({Target_N73897, '$class'})):setText(Target_N73897, "Color At:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74015) -> (erlang:get({Target_N74015, '$class'})):addGroup(Target_N74015, (fun(Target_N74067) -> (erlang:get({Target_N74067, '$class'})):addComponent(Target_N74067, erlang:get({This, colorAtActionJButton})) end)((fun(Target_N74074) -> (erlang:get({Target_N74074, '$class'})):addPreferredGap(Target_N74074, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N74081) -> (erlang:get({Target_N74081, '$class'})):addComponent(Target_N74081, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74201) -> (erlang:get({Target_N74201, '$class'})):addGroup(Target_N74201, (fun(Target_N74253) -> (erlang:get({Target_N74253, '$class'})):addComponent(Target_N74253, erlang:get({This, colorAtActionJButton})) end)((fun(Target_N74260) -> (erlang:get({Target_N74260, '$class'})):addComponent(Target_N74260, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N74390) -> (erlang:get({Target_N74390, '$class'})):setVisible(Target_N74390, false) end)((erlang:get({This, '$class'})):getColorAtActionJDialog(This)).

colorAtActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74483) -> (erlang:get({Target_N74483, '$class'})):setVisible(Target_N74483, true) end)((erlang:get({This, '$class'})):getColorAtActionJDialog(This)).

