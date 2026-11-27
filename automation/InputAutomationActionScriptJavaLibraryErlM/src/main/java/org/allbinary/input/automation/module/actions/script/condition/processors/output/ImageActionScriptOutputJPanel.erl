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
% package org.allbinary.input.automation.module.actions.script.condition.processors.output
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.swing.DefaultListModel
% import org.allbinary.input.media.image.InputImageType
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.Insets
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.AbstractListModel
% import javax.swing.BorderFactory
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JDialog
% import javax.swing.JLabel
% import javax.swing.JList
% import javax.swing.JPanel
% import javax.swing.JScrollPane
% import javax.swing.LayoutStyle
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel.ImageActionScriptOutputJPanel_Anon_initComponents_1
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel.ImageActionScriptOutputJPanel_Anon_initComponents_2
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel.ImageActionScriptOutputJPanel_Anon_initComponents_3
% import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel.ImageActionScriptOutputJPanel_Anon_initComponents_4

-module('ImageActionScriptOutputJPanel').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, capturedImageActionScriptOutputInterface, undefined),
    allbinary_java:init_field(This, capturedImageActionJButton, undefined),
    allbinary_java:init_field(This, capturedImageActionJDialog, undefined),
    allbinary_java:init_field(This, displayJCheckBox, undefined),
    allbinary_java:init_field(This, itemTypesJList, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jScrollPane1, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, saveJCheckBox, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new(CapturedImageActionScriptOutputInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CapturedImageActionScriptOutputInterface),
    This.

'$init'(This, CapturedImageActionScriptOutputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (fun(Target_N66474) -> (erlang:get({Target_N66474, '$class'})):putF(Target_N66474, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, capturedImageActionScriptOutputInterface}, CapturedImageActionScriptOutputInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        (erlang:get({This, '$class'})):setImageTypeJlistModel(This),
        ImageTypes = (fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):getImageTypes(Target_N66679) end)(erlang:get({This, capturedImageActionScriptOutputInterface})),
        Vector = (erlang:get({ImageTypes, '$class'})):getVector(ImageTypes),
        erlang:put({local, ?MODULE, 'N66645', selectedArray}, array:new((erlang:get({Vector, '$class'})):size(Vector), {default, 0})),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            erlang:put({local, ?MODULE, 'N66645', selectedArray}, array:set(allbinary_java:first(Index, Index = Index + 1), (erlang:get({ImageType, '$class'})):getIndex(ImageType), erlang:get({local, ?MODULE, 'N66645', selectedArray})))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67055) -> (erlang:get({Target_N67055, '$class'})):setSelectedIndices(Target_N67055, erlang:get({local, ?MODULE, 'N66645', selectedArray})) end)(erlang:get({This, itemTypesJList})),
        case (fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):isSaved(Target_N67089) end)(erlang:get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (fun(Target_N67116) -> (erlang:get({Target_N67116, '$class'})):setSelected(Target_N67116, true) end)(erlang:get({This, saveJCheckBox}));
            false -> ok
        end,
        case (fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):isSaved(Target_N67149) end)(erlang:get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):setSelected(Target_N67176, true) end)(erlang:get({This, displayJCheckBox}));
            false -> ok
        end,
        (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):log(Target_N67209) end)(erlang:get({This, capturedImageActionScriptOutputInterface})).

update(This) ->
        AnyType = (fun(Target_N67265) -> (erlang:get({Target_N67265, '$class'})):getSelectedValues(Target_N67265) end)(erlang:get({This, itemTypesJList})),
        ImageTypes = 'ImageTypes':valueOf(AnyType),
        (fun(Target_N67362) -> (erlang:get({Target_N67362, '$class'})):setImageTypes(Target_N67362, ImageTypes) end)(erlang:get({This, capturedImageActionScriptOutputInterface})),
        case (fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):isSelected(Target_N67396) end)(erlang:get({This, saveJCheckBox})) of
            true ->
            (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):setSaved(Target_N67460, true) end)(erlang:get({This, capturedImageActionScriptOutputInterface}));
            false ->
            (fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):setSaved(Target_N67423, false) end)(erlang:get({This, capturedImageActionScriptOutputInterface}))
        end,
        case (fun(Target_N67493) -> (erlang:get({Target_N67493, '$class'})):isSelected(Target_N67493) end)(erlang:get({This, displayJCheckBox})) of
            true ->
            (fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):setDisplay(Target_N67557, true) end)(erlang:get({This, capturedImageActionScriptOutputInterface}));
            false ->
            (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):setDisplay(Target_N67520, false) end)(erlang:get({This, capturedImageActionScriptOutputInterface}))
        end,
        (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):log(Target_N67590) end)(erlang:get({This, capturedImageActionScriptOutputInterface})).

setImageTypeJlistModel(This) ->
        DefaultListModel = 'DefaultListModel':new(),
        Vector = 'InputImageType':getAllAsVector(),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({DefaultListModel, '$class'})):addElement(DefaultListModel, (erlang:get({ImageType, '$class'})):getName(ImageType))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67945) -> (erlang:get({Target_N67945, '$class'})):setModel(Target_N67945, DefaultListModel) end)(erlang:get({This, itemTypesJList})).

getCapturedImageActionJDialog(This) ->
        erlang:get({This, capturedImageActionJDialog}).

setCapturedImageActionJDialog(This, CapturedImageActionJDialog) ->
        erlang:put({This, capturedImageActionJDialog}, CapturedImageActionJDialog).

initComponents(This) ->
        erlang:put({This, capturedImageActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, saveJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, displayJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jScrollPane1}, 'JScrollPane':new()),
        erlang:put({This, itemTypesJList}, 'JList':new()),
        erlang:put({This, capturedImageActionJButton}, 'JButton':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        (fun(Target_N68410) -> (erlang:get({Target_N68410, '$class'})):setMinimumSize(Target_N68410, 'Dimension':new(250, 250)) end)(erlang:get({This, capturedImageActionJDialog})),
        (fun(Target_N68459) -> (erlang:get({Target_N68459, '$class'})):setText(Target_N68459, "Image Output Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N68489) -> (erlang:get({Target_N68489, '$class'})):setText(Target_N68489, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N68519) -> (erlang:get({Target_N68519, '$class'})):addActionListener(Target_N68519, 'ImageActionScriptOutputJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        (fun(Target_N68560) -> (erlang:get({Target_N68560, '$class'})):setText(Target_N68560, "Save To File") end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68590) -> (erlang:get({Target_N68590, '$class'})):setBorder(Target_N68590, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):setMargin(Target_N68651, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68708) -> (erlang:get({Target_N68708, '$class'})):setText(Target_N68708, "Display") end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68738) -> (erlang:get({Target_N68738, '$class'})):setBorder(Target_N68738, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68799) -> (erlang:get({Target_N68799, '$class'})):setMargin(Target_N68799, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68856) -> (erlang:get({Target_N68856, '$class'})):addActionListener(Target_N68856, 'ImageActionScriptOutputJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68897) -> (erlang:get({Target_N68897, '$class'})):setModel(Target_N68897, 'ImageActionScriptOutputJPanel_Anon_initComponents_3':new()) end)(erlang:get({This, itemTypesJList})),
        (fun(Target_N68935) -> (erlang:get({Target_N68935, '$class'})):setViewportView(Target_N68935, erlang:get({This, itemTypesJList})) end)(erlang:get({This, jScrollPane1})),
        CapturedImageActionJDialogLayout = 'GroupLayout':new((fun(Target_N68993) -> (erlang:get({Target_N68993, '$class'})):getContentPane(Target_N68993) end)(erlang:get({This, capturedImageActionJDialog}))),
        (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):setLayout(Target_N69033, CapturedImageActionJDialogLayout) end)((fun(Target_N69040) -> (erlang:get({Target_N69040, '$class'})):getContentPane(Target_N69040) end)(erlang:get({This, capturedImageActionJDialog}))),
        (erlang:get({CapturedImageActionJDialogLayout, '$class'})):setHorizontalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69092) -> (erlang:get({Target_N69092, '$class'})):addGroup(Target_N69092, (fun(Target_N69144) -> (erlang:get({Target_N69144, '$class'})):addContainerGap(Target_N69144) end)((fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):addGroup(Target_N69151, (fun(Target_N69176) -> (erlang:get({Target_N69176, '$class'})):addGroup(Target_N69176, (fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):addComponent(Target_N69571, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 216, 'Short':'MAX_VALUE'()) end)((fun(Target_N69578) -> (erlang:get({Target_N69578, '$class'})):addContainerGap(Target_N69578) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69183) -> (erlang:get({Target_N69183, '$class'})):addGroup(Target_N69183, (fun(Target_N69304) -> (erlang:get({Target_N69304, '$class'})):addGroup(Target_N69304, (fun(Target_N69337) -> (erlang:get({Target_N69337, '$class'})):addGroup(Target_N69337, (fun(Target_N69505) -> (erlang:get({Target_N69505, '$class'})):addComponent(Target_N69505, erlang:get({This, okJButton})) end)((fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):addGap(Target_N69512, 84, 84, 84) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69344) -> (erlang:get({Target_N69344, '$class'})):addGroup(Target_N69344, (fun(Target_N69396) -> (erlang:get({Target_N69396, '$class'})):addComponent(Target_N69396, erlang:get({This, saveJCheckBox}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((fun(Target_N69403) -> (erlang:get({Target_N69403, '$class'})):addComponent(Target_N69403, erlang:get({This, displayJCheckBox})) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N69311) -> (erlang:get({Target_N69311, '$class'})):addContainerGap(Target_N69311) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69190) -> (erlang:get({Target_N69190, '$class'})):addGroup(Target_N69190, (fun(Target_N69242) -> (erlang:get({Target_N69242, '$class'})):addComponent(Target_N69242, erlang:get({This, titleJLabel})) end)((fun(Target_N69249) -> (erlang:get({Target_N69249, '$class'})):addGap(Target_N69249, 61, 61, 61) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({CapturedImageActionJDialogLayout, '$class'})):setVerticalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69680) -> (erlang:get({Target_N69680, '$class'})):addGroup(Target_N69680, (fun(Target_N69732) -> (erlang:get({Target_N69732, '$class'})):addContainerGap(Target_N69732) end)((fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):addComponent(Target_N69739, erlang:get({This, okJButton})) end)((fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):addGap(Target_N69746, 9, 9, 9) end)((fun(Target_N69753) -> (erlang:get({Target_N69753, '$class'})):addComponent(Target_N69753, erlang:get({This, displayJCheckBox})) end)((fun(Target_N69760) -> (erlang:get({Target_N69760, '$class'})):addPreferredGap(Target_N69760, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69767) -> (erlang:get({Target_N69767, '$class'})):addComponent(Target_N69767, erlang:get({This, saveJCheckBox})) end)((fun(Target_N69774) -> (erlang:get({Target_N69774, '$class'})):addPreferredGap(Target_N69774, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69781) -> (erlang:get({Target_N69781, '$class'})):addComponent(Target_N69781, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 105, 'Short':'MAX_VALUE'()) end)((fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):addGap(Target_N69788, 5, 5, 5) end)((fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):addComponent(Target_N69795, erlang:get({This, titleJLabel})) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))))))))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N70049) -> (erlang:get({Target_N70049, '$class'})):setText(Target_N70049, "Edit") end)(erlang:get({This, capturedImageActionJButton})),
        (fun(Target_N70079) -> (erlang:get({Target_N70079, '$class'})):addActionListener(Target_N70079, 'ImageActionScriptOutputJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, capturedImageActionJButton})),
        (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):setText(Target_N70120, "Capture Image:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70238) -> (erlang:get({Target_N70238, '$class'})):addGroup(Target_N70238, (fun(Target_N70290) -> (erlang:get({Target_N70290, '$class'})):addComponent(Target_N70290, erlang:get({This, capturedImageActionJButton})) end)((fun(Target_N70297) -> (erlang:get({Target_N70297, '$class'})):addPreferredGap(Target_N70297, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70304) -> (erlang:get({Target_N70304, '$class'})):addComponent(Target_N70304, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70436) -> (erlang:get({Target_N70436, '$class'})):addGroup(Target_N70436, (fun(Target_N70488) -> (erlang:get({Target_N70488, '$class'})):addComponent(Target_N70488, erlang:get({This, capturedImageActionJButton})) end)((fun(Target_N70495) -> (erlang:get({Target_N70495, '$class'})):addComponent(Target_N70495, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

displayJCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N70684) -> (erlang:get({Target_N70684, '$class'})):setVisible(Target_N70684, false) end)((erlang:get({This, '$class'})):getCapturedImageActionJDialog(This)).

capturedImageActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N70777) -> (erlang:get({Target_N70777, '$class'})):setVisible(Target_N70777, true) end)((erlang:get({This, '$class'})):getCapturedImageActionJDialog(This)).

