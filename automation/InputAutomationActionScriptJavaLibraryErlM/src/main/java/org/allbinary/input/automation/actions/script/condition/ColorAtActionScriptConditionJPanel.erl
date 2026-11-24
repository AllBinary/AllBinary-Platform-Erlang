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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, ColorAtActionScriptConditionInterface),
    This.

'$init'(This, ColorAtActionScriptConditionInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, colorAtActionScriptConditionInterface}, ColorAtActionScriptConditionInterface),
        (get({This, '$class'})):set(This).

set(This) ->
        ColorRangeInterface = (get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getColorRangeInterface(get({This, colorAtActionScriptConditionInterface})),
        (fun(Target_N66306) -> (get({Target_N66306, '$class'})):setText(Target_N66306, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMinRed(ColorRangeInterface))) end)((get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N66367) -> (get({Target_N66367, '$class'})):setText(Target_N66367, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMaxRed(ColorRangeInterface))) end)((get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N66428) -> (get({Target_N66428, '$class'})):setText(Target_N66428, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMinGreen(ColorRangeInterface))) end)((get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N66489) -> (get({Target_N66489, '$class'})):setText(Target_N66489, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMaxGreen(ColorRangeInterface))) end)((get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N66550) -> (get({Target_N66550, '$class'})):setText(Target_N66550, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMinBlue(ColorRangeInterface))) end)((get({This, '$class'})):getMinBlueJTextField(This)),
        (fun(Target_N66611) -> (get({Target_N66611, '$class'})):setText(Target_N66611, allbinary_java:to_string((get({ColorRangeInterface, '$class'})):getMaxBlue(ColorRangeInterface))) end)((get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N66672) -> (get({Target_N66672, '$class'})):setText(Target_N66672, allbinary_java:to_string(get({(get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getPoint(get({This, colorAtActionScriptConditionInterface})), x}))) end)((get({This, '$class'})):getColorAtXJTextField(This)),
        (fun(Target_N66744) -> (get({Target_N66744, '$class'})):setText(Target_N66744, allbinary_java:to_string(get({(get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getPoint(get({This, colorAtActionScriptConditionInterface})), y}))) end)((get({This, '$class'})):getColorAtYJTextField(This)),
        (get({get({This, colorAtActionScriptConditionInterface}), '$class'})):log(get({This, colorAtActionScriptConditionInterface})).

update(This) ->
        ColorRangeInterface = (get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getColorRangeInterface(get({This, colorAtActionScriptConditionInterface})),
        (get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N66927) -> (get({Target_N66927, '$class'})):intValue(Target_N66927) end)(allbinary_java:to_string((fun(Target_N66951) -> (get({Target_N66951, '$class'})):getText(Target_N66951) end)((get({This, '$class'})):getMinRedJTextField(This))))),
        (get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N66996) -> (get({Target_N66996, '$class'})):intValue(Target_N66996) end)(allbinary_java:to_string((fun(Target_N67020) -> (get({Target_N67020, '$class'})):getText(Target_N67020) end)((get({This, '$class'})):getMaxRedJTextField(This))))),
        (get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N67065) -> (get({Target_N67065, '$class'})):intValue(Target_N67065) end)(allbinary_java:to_string((fun(Target_N67089) -> (get({Target_N67089, '$class'})):getText(Target_N67089) end)((get({This, '$class'})):getMinGreenJTextField(This))))),
        (get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N67134) -> (get({Target_N67134, '$class'})):intValue(Target_N67134) end)(allbinary_java:to_string((fun(Target_N67158) -> (get({Target_N67158, '$class'})):getText(Target_N67158) end)((get({This, '$class'})):getMaxGreenJTextField(This))))),
        (get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N67203) -> (get({Target_N67203, '$class'})):intValue(Target_N67203) end)(allbinary_java:to_string((fun(Target_N67227) -> (get({Target_N67227, '$class'})):getText(Target_N67227) end)((get({This, '$class'})):getMinBlueJTextField(This))))),
        (get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N67272) -> (get({Target_N67272, '$class'})):intValue(Target_N67272) end)(allbinary_java:to_string((fun(Target_N67296) -> (get({Target_N67296, '$class'})):getText(Target_N67296) end)((get({This, '$class'})):getMaxBlueJTextField(This))))),
        XString = (fun(Target_N67332) -> (get({Target_N67332, '$class'})):getText(Target_N67332) end)((get({This, '$class'})):getColorAtXJTextField(This)),
        case ((not (fun(Target_N67378) -> (get({Target_N67378, '$class'})):isEmpty(Target_N67378, XString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67414) -> (get({Target_N67414, '$class'})):isNumber(Target_N67414, XString) end)('StringValidationUtil':getInstance())) of
            true ->
            put({(get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getPoint(get({This, colorAtActionScriptConditionInterface})), x}, list_to_integer(XString));
            false -> ok
        end,
        YString = (fun(Target_N67532) -> (get({Target_N67532, '$class'})):getText(Target_N67532) end)((get({This, '$class'})):getColorAtYJTextField(This)),
        case ((not (fun(Target_N67578) -> (get({Target_N67578, '$class'})):isEmpty(Target_N67578, YString) end)('StringValidationUtil':getInstance())) andalso (fun(Target_N67614) -> (get({Target_N67614, '$class'})):isNumber(Target_N67614, YString) end)('StringValidationUtil':getInstance())) of
            true ->
            put({(get({get({This, colorAtActionScriptConditionInterface}), '$class'})):getPoint(get({This, colorAtActionScriptConditionInterface})), y}, list_to_integer(XString));
            false -> ok
        end,
        (get({get({This, colorAtActionScriptConditionInterface}), '$class'})):log(get({This, colorAtActionScriptConditionInterface})).

getColorAtXJTextField(This) ->
        get({This, colorAtXJTextField}).

setColorAtXJTextField(This, ColorAtXJTextField) ->
        put({This, colorAtXJTextField}, ColorAtXJTextField).

getColorAtYJTextField(This) ->
        get({This, colorAtYJTextField}).

setColorAtYJTextField(This, ColorAtYJTextField) ->
        put({This, colorAtYJTextField}, ColorAtYJTextField).

getMaxBlueJTextField(This) ->
        get({This, maxBlueJTextField}).

setMaxBlueJTextField(This, MaxBlueJTextField) ->
        put({This, maxBlueJTextField}, MaxBlueJTextField).

getMaxGreenJTextField(This) ->
        get({This, maxGreenJTextField}).

setMaxGreenJTextField(This, MaxGreenJTextField) ->
        put({This, maxGreenJTextField}, MaxGreenJTextField).

getMaxRedJTextField(This) ->
        get({This, maxRedJTextField}).

setMaxRedJTextField(This, MaxRedJTextField) ->
        put({This, maxRedJTextField}, MaxRedJTextField).

getMinBlueJTextField(This) ->
        get({This, minBlueJTextField}).

setMinBlueJTextField(This, MinBlueJTextField) ->
        put({This, minBlueJTextField}, MinBlueJTextField).

getMinGreenJTextField(This) ->
        get({This, minGreenJTextField}).

setMinGreenJTextField(This, MinGreenJTextField) ->
        put({This, minGreenJTextField}, MinGreenJTextField).

getMinRedJTextField(This) ->
        get({This, minRedJTextField}).

setMinRedJTextField(This, MinRedJTextField) ->
        put({This, minRedJTextField}, MinRedJTextField).

getYJLabel(This) ->
        get({This, yJLabel}).

setYJLabel(This, YJLabel) ->
        put({This, yJLabel}, YJLabel).

getColorAtActionJDialog(This) ->
        get({This, colorAtActionJDialog}).

setColorAtActionJDialog(This, ColorAtActionJDialog) ->
        put({This, colorAtActionJDialog}, ColorAtActionJDialog).

initComponents(This) ->
        put({This, colorAtActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, locationJLabel}, 'JLabel':new()),
        put({This, colorAtXJTextField}, 'JTextField':new()),
        put({This, xJLabel}, 'JLabel':new()),
        put({This, yJLabel}, 'JLabel':new()),
        put({This, colorAtYJTextField}, 'JTextField':new()),
        put({This, colorRangeJLabel}, 'JLabel':new()),
        put({This, redJLabel}, 'JLabel':new()),
        put({This, minJLabel}, 'JLabel':new()),
        put({This, maxJLabel}, 'JLabel':new()),
        put({This, greenJLabel}, 'JLabel':new()),
        put({This, blueJLabel}, 'JLabel':new()),
        put({This, minRedJTextField}, 'JTextField':new()),
        put({This, maxRedJTextField}, 'JTextField':new()),
        put({This, maxGreenJTextField}, 'JTextField':new()),
        put({This, minBlueJTextField}, 'JTextField':new()),
        put({This, maxBlueJTextField}, 'JTextField':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, minGreenJTextField}, 'JTextField':new()),
        put({This, colorAtActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, colorAtActionJDialog}), '$class'})):setMinimumSize(get({This, colorAtActionJDialog}), 'Dimension':new(350, 250)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "              Color At Action Options            "),
        (get({get({This, locationJLabel}), '$class'})):setText(get({This, locationJLabel}), "Location:"),
        (get({get({This, xJLabel}), '$class'})):setText(get({This, xJLabel}), "X:"),
        (get({get({This, yJLabel}), '$class'})):setText(get({This, yJLabel}), "Y:"),
        (get({get({This, colorRangeJLabel}), '$class'})):setText(get({This, colorRangeJLabel}), "Color Range"),
        (get({get({This, redJLabel}), '$class'})):setText(get({This, redJLabel}), "Red:"),
        (get({get({This, minJLabel}), '$class'})):setText(get({This, minJLabel}), "Minimum"),
        (get({get({This, maxJLabel}), '$class'})):setText(get({This, maxJLabel}), "Maximum"),
        (get({get({This, greenJLabel}), '$class'})):setText(get({This, greenJLabel}), "Green:"),
        (get({get({This, blueJLabel}), '$class'})):setText(get({This, blueJLabel}), "Blue:"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        ColorAtActionJDialogLayout = 'GroupLayout':new((get({get({This, colorAtActionJDialog}), '$class'})):getContentPane(get({This, colorAtActionJDialog}))),
        (fun(Target_N70205) -> (get({Target_N70205, '$class'})):setLayout(Target_N70205, ColorAtActionJDialogLayout) end)((get({get({This, colorAtActionJDialog}), '$class'})):getContentPane(get({This, colorAtActionJDialog}))),
        (get({ColorAtActionJDialogLayout, '$class'})):setHorizontalGroup(ColorAtActionJDialogLayout, (fun(Target_N70264) -> (get({Target_N70264, '$class'})):addGroup(Target_N70264, (fun(Target_N70316) -> (get({Target_N70316, '$class'})):addGroup(Target_N70316, (fun(Target_N70349) -> (get({Target_N70349, '$class'})):addGroup(Target_N70349, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N72002) -> (get({Target_N72002, '$class'})):addGap(Target_N72002, 33, 33, 33) end)((fun(Target_N72009) -> (get({Target_N72009, '$class'})):addComponent(Target_N72009, get({This, titleJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N70356) -> (get({Target_N70356, '$class'})):addGroup(Target_N70356, (fun(Target_N70408) -> (get({Target_N70408, '$class'})):addGap(Target_N70408, 22, 22, 22) end)((fun(Target_N70415) -> (get({Target_N70415, '$class'})):addGroup(Target_N70415, (fun(Target_N71410) -> (get({Target_N71410, '$class'})):addComponent(Target_N71410, get({This, colorAtYJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 44, 'Short':'MAX_VALUE'()) end)((fun(Target_N71417) -> (get({Target_N71417, '$class'})):addGroup(Target_N71417, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), (fun(Target_N71584) -> (get({Target_N71584, '$class'})):addGroup(Target_N71584, (fun(Target_N71632) -> (get({Target_N71632, '$class'})):addComponent(Target_N71632, get({This, maxGreenJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 43, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71639) -> (get({Target_N71639, '$class'})):addComponent(Target_N71639, get({This, maxRedJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 43, 'Short':'MAX_VALUE'()) end)((fun(Target_N71646) -> (get({Target_N71646, '$class'})):addComponent(Target_N71646, get({This, maxBlueJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N71591) -> (get({Target_N71591, '$class'})):addGap(Target_N71591, 1, 1, 1) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((fun(Target_N71424) -> (get({Target_N71424, '$class'})):addComponent(Target_N71424, get({This, maxJLabel}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})))))) end)((fun(Target_N70422) -> (get({Target_N70422, '$class'})):addGap(Target_N70422, 24, 24, 24) end)((fun(Target_N70429) -> (get({Target_N70429, '$class'})):addComponent(Target_N70429, get({This, yJLabel})) end)((fun(Target_N70436) -> (get({Target_N70436, '$class'})):addGap(Target_N70436, 6, 6, 6) end)((fun(Target_N70443) -> (get({Target_N70443, '$class'})):addGroup(Target_N70443, (fun(Target_N70468) -> (get({Target_N70468, '$class'})):addGroup(Target_N70468, (fun(Target_N70539) -> (get({Target_N70539, '$class'})):addGap(Target_N70539, 16, 16, 16) end)((fun(Target_N70546) -> (get({Target_N70546, '$class'})):addGroup(Target_N70546, (fun(Target_N70988) -> (get({Target_N70988, '$class'})):addComponent(Target_N70988, get({This, colorAtXJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N70995) -> (get({Target_N70995, '$class'})):addComponent(Target_N70995, get({This, minRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71002) -> (get({Target_N71002, '$class'})):addComponent(Target_N71002, get({This, minJLabel}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71009) -> (get({Target_N71009, '$class'})):addComponent(Target_N71009, get({This, minGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((fun(Target_N71016) -> (get({Target_N71016, '$class'})):addComponent(Target_N71016, get({This, minBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 40, 'Short':'MAX_VALUE'()) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))) end)((fun(Target_N70553) -> (get({Target_N70553, '$class'})):addGroup(Target_N70553, (fun(Target_N70578) -> (get({Target_N70578, '$class'})):addGroup(Target_N70578, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70838) -> (get({Target_N70838, '$class'})):addGap(Target_N70838, 18, 18, 18) end)((fun(Target_N70845) -> (get({Target_N70845, '$class'})):addComponent(Target_N70845, get({This, xJLabel})) end)((fun(Target_N70852) -> (get({Target_N70852, '$class'})):addPreferredGap(Target_N70852, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70859) -> (get({Target_N70859, '$class'})):addComponent(Target_N70859, get({This, locationJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))) end)((fun(Target_N70585) -> (get({Target_N70585, '$class'})):addGroup(Target_N70585, (fun(Target_N70641) -> (get({Target_N70641, '$class'})):addGap(Target_N70641, 29, 29, 29) end)((fun(Target_N70648) -> (get({Target_N70648, '$class'})):addGroup(Target_N70648, (fun(Target_N70673) -> (get({Target_N70673, '$class'})):addComponent(Target_N70673, get({This, colorRangeJLabel})) end)((fun(Target_N70680) -> (get({Target_N70680, '$class'})):addComponent(Target_N70680, get({This, redJLabel})) end)((fun(Target_N70687) -> (get({Target_N70687, '$class'})):addComponent(Target_N70687, get({This, greenJLabel})) end)((fun(Target_N70694) -> (get({Target_N70694, '$class'})):addComponent(Target_N70694, get({This, blueJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false)))) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))) end)((fun(Target_N70475) -> (get({Target_N70475, '$class'})):addComponent(Target_N70475, get({This, okJButton})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70323) -> (get({Target_N70323, '$class'})):addContainerGap(Target_N70323) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({ColorAtActionJDialogLayout, '$class'})):setVerticalGroup(ColorAtActionJDialogLayout, (fun(Target_N72089) -> (get({Target_N72089, '$class'})):addGroup(Target_N72089, (fun(Target_N72141) -> (get({Target_N72141, '$class'})):addContainerGap(Target_N72141) end)((fun(Target_N72148) -> (get({Target_N72148, '$class'})):addGroup(Target_N72148, (fun(Target_N72235) -> (get({Target_N72235, '$class'})):addGroup(Target_N72235, (fun(Target_N73241) -> (get({Target_N73241, '$class'})):addComponent(Target_N73241, get({This, maxBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73248) -> (get({Target_N73248, '$class'})):addPreferredGap(Target_N73248, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73255) -> (get({Target_N73255, '$class'})):addComponent(Target_N73255, get({This, maxGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73262) -> (get({Target_N73262, '$class'})):addPreferredGap(Target_N73262, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73269) -> (get({Target_N73269, '$class'})):addComponent(Target_N73269, get({This, maxRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73276) -> (get({Target_N73276, '$class'})):addPreferredGap(Target_N73276, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73283) -> (get({Target_N73283, '$class'})):addComponent(Target_N73283, get({This, maxJLabel})) end)((fun(Target_N73290) -> (get({Target_N73290, '$class'})):addPreferredGap(Target_N73290, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73297) -> (get({Target_N73297, '$class'})):addComponent(Target_N73297, get({This, colorAtYJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73304) -> (get({Target_N73304, '$class'})):addGap(Target_N73304, 14, 14, 14) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))) end)((fun(Target_N72242) -> (get({Target_N72242, '$class'})):addGroup(Target_N72242, (fun(Target_N72294) -> (get({Target_N72294, '$class'})):addComponent(Target_N72294, get({This, okJButton})) end)((fun(Target_N72301) -> (get({Target_N72301, '$class'})):addPreferredGap(Target_N72301, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N72308) -> (get({Target_N72308, '$class'})):addGroup(Target_N72308, (fun(Target_N73046) -> (get({Target_N73046, '$class'})):addComponent(Target_N73046, get({This, minBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73053) -> (get({Target_N73053, '$class'})):addComponent(Target_N73053, get({This, blueJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72315) -> (get({Target_N72315, '$class'})):addPreferredGap(Target_N72315, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72322) -> (get({Target_N72322, '$class'})):addGroup(Target_N72322, (fun(Target_N72885) -> (get({Target_N72885, '$class'})):addComponent(Target_N72885, get({This, minGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72892) -> (get({Target_N72892, '$class'})):addComponent(Target_N72892, get({This, greenJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72329) -> (get({Target_N72329, '$class'})):addPreferredGap(Target_N72329, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72336) -> (get({Target_N72336, '$class'})):addGroup(Target_N72336, (fun(Target_N72724) -> (get({Target_N72724, '$class'})):addComponent(Target_N72724, get({This, redJLabel})) end)((fun(Target_N72731) -> (get({Target_N72731, '$class'})):addComponent(Target_N72731, get({This, minRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72343) -> (get({Target_N72343, '$class'})):addPreferredGap(Target_N72343, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72350) -> (get({Target_N72350, '$class'})):addGroup(Target_N72350, (fun(Target_N72611) -> (get({Target_N72611, '$class'})):addComponent(Target_N72611, get({This, colorRangeJLabel})) end)((fun(Target_N72618) -> (get({Target_N72618, '$class'})):addComponent(Target_N72618, get({This, minJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72357) -> (get({Target_N72357, '$class'})):addPreferredGap(Target_N72357, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72364) -> (get({Target_N72364, '$class'})):addGroup(Target_N72364, (fun(Target_N72412) -> (get({Target_N72412, '$class'})):addComponent(Target_N72412, get({This, yJLabel})) end)((fun(Target_N72419) -> (get({Target_N72419, '$class'})):addComponent(Target_N72419, get({This, colorAtXJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72426) -> (get({Target_N72426, '$class'})):addComponent(Target_N72426, get({This, locationJLabel})) end)((fun(Target_N72433) -> (get({Target_N72433, '$class'})):addComponent(Target_N72433, get({This, xJLabel})) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N72371) -> (get({Target_N72371, '$class'})):addGap(Target_N72371, 15, 15, 15) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout)))))))))))))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72155) -> (get({Target_N72155, '$class'})):addPreferredGap(Target_N72155, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72162) -> (get({Target_N72162, '$class'})):addComponent(Target_N72162, get({This, titleJLabel})) end)((fun(Target_N72169) -> (get({Target_N72169, '$class'})):addContainerGap(Target_N72169) end)((get({ColorAtActionJDialogLayout, '$class'})):createSequentialGroup(ColorAtActionJDialogLayout))))))) end)((get({ColorAtActionJDialogLayout, '$class'})):createParallelGroup(ColorAtActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setPreferredSize(This, 'Dimension':new(100, 0)),
        (get({get({This, colorAtActionJButton}), '$class'})):setText(get({This, colorAtActionJButton}), "Edit"),
        (get({get({This, colorAtActionJButton}), '$class'})):addActionListener(get({This, colorAtActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Color At:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N74015) -> (get({Target_N74015, '$class'})):addGroup(Target_N74015, (fun(Target_N74067) -> (get({Target_N74067, '$class'})):addComponent(Target_N74067, get({This, colorAtActionJButton})) end)((fun(Target_N74074) -> (get({Target_N74074, '$class'})):addPreferredGap(Target_N74074, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 15, 'Short':'MAX_VALUE'()) end)((fun(Target_N74081) -> (get({Target_N74081, '$class'})):addComponent(Target_N74081, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N74201) -> (get({Target_N74201, '$class'})):addGroup(Target_N74201, (fun(Target_N74253) -> (get({Target_N74253, '$class'})):addComponent(Target_N74253, get({This, colorAtActionJButton})) end)((fun(Target_N74260) -> (get({Target_N74260, '$class'})):addComponent(Target_N74260, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

okJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):update(This),
        (fun(Target_N74390) -> (get({Target_N74390, '$class'})):setVisible(Target_N74390, false) end)((get({This, '$class'})):getColorAtActionJDialog(This)).

colorAtActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N74483) -> (get({Target_N74483, '$class'})):setVisible(Target_N74483, true) end)((get({This, '$class'})):getColorAtActionJDialog(This)).

