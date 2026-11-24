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

-module('ImageActionScriptOutputJPanel').
-allbinary_package('org.allbinary.input.automation.module.actions.script.condition.processors.output').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, CapturedImageActionScriptOutputInterface),
    This.

'$init'(This, CapturedImageActionScriptOutputInterface) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, capturedImageActionScriptOutputInterface}, CapturedImageActionScriptOutputInterface),
        (get({This, '$class'})):set(This).

set(This) ->
        (get({This, '$class'})):setImageTypeJlistModel(This),
        ImageTypes = (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):getImageTypes(get({This, capturedImageActionScriptOutputInterface})),
        Vector = (get({ImageTypes, '$class'})):getVector(ImageTypes),
        SelectedArray = array:new((get({Vector, '$class'})):size(Vector), {default, 0}),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (get({Vector, '$class'})):get(Vector, Index),
            array:set(allbinary_java:first(Index, Index = Index + 1), (get({ImageType, '$class'})):getIndex(ImageType), SelectedArray)
        end, lists:seq(0, Size - 1)),
        (get({get({This, itemTypesJList}), '$class'})):setSelectedIndices(get({This, itemTypesJList}), SelectedArray),
        case (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):isSaved(get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (get({get({This, saveJCheckBox}), '$class'})):setSelected(get({This, saveJCheckBox}), true);
            false -> ok
        end,
        case (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):isSaved(get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (get({get({This, displayJCheckBox}), '$class'})):setSelected(get({This, displayJCheckBox}), true);
            false -> ok
        end,
        (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):log(get({This, capturedImageActionScriptOutputInterface})).

update(This) ->
        AnyType = (get({get({This, itemTypesJList}), '$class'})):getSelectedValues(get({This, itemTypesJList})),
        ImageTypes = 'ImageTypes':valueOf(AnyType),
        (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):setImageTypes(get({This, capturedImageActionScriptOutputInterface}), ImageTypes),
        case (get({get({This, saveJCheckBox}), '$class'})):isSelected(get({This, saveJCheckBox})) of
            true ->
            (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):setSaved(get({This, capturedImageActionScriptOutputInterface}), true);
            false ->
            (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):setSaved(get({This, capturedImageActionScriptOutputInterface}), false)
        end,
        case (get({get({This, displayJCheckBox}), '$class'})):isSelected(get({This, displayJCheckBox})) of
            true ->
            (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):setDisplay(get({This, capturedImageActionScriptOutputInterface}), true);
            false ->
            (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):setDisplay(get({This, capturedImageActionScriptOutputInterface}), false)
        end,
        (get({get({This, capturedImageActionScriptOutputInterface}), '$class'})):log(get({This, capturedImageActionScriptOutputInterface})).

setImageTypeJlistModel(This) ->
        DefaultListModel = 'DefaultListModel':new(),
        Vector = 'InputImageType':getAllAsVector(),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (get({Vector, '$class'})):get(Vector, Index),
            (get({DefaultListModel, '$class'})):addElement(DefaultListModel, (get({ImageType, '$class'})):getName(ImageType))
        end, lists:seq(0, Size - 1)),
        (get({get({This, itemTypesJList}), '$class'})):setModel(get({This, itemTypesJList}), DefaultListModel).

getCapturedImageActionJDialog(This) ->
        get({This, capturedImageActionJDialog}).

setCapturedImageActionJDialog(This, CapturedImageActionJDialog) ->
        put({This, capturedImageActionJDialog}, CapturedImageActionJDialog).

initComponents(This) ->
        put({This, capturedImageActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, saveJCheckBox}, 'JCheckBox':new()),
        put({This, displayJCheckBox}, 'JCheckBox':new()),
        put({This, jScrollPane1}, 'JScrollPane':new()),
        put({This, itemTypesJList}, 'JList':new()),
        put({This, capturedImageActionJButton}, 'JButton':new()),
        put({This, jLabel1}, 'JLabel':new()),
        (get({get({This, capturedImageActionJDialog}), '$class'})):setMinimumSize(get({This, capturedImageActionJDialog}), 'Dimension':new(250, 250)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "Image Output Options"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, saveJCheckBox}), '$class'})):setText(get({This, saveJCheckBox}), "Save To File"),
        (get({get({This, saveJCheckBox}), '$class'})):setBorder(get({This, saveJCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, saveJCheckBox}), '$class'})):setMargin(get({This, saveJCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, displayJCheckBox}), '$class'})):setText(get({This, displayJCheckBox}), "Display"),
        (get({get({This, displayJCheckBox}), '$class'})):setBorder(get({This, displayJCheckBox}), 'BorderFactory':createEmptyBorder(0, 0, 0, 0)),
        (get({get({This, displayJCheckBox}), '$class'})):setMargin(get({This, displayJCheckBox}), 'Insets':new(0, 0, 0, 0)),
        (get({get({This, displayJCheckBox}), '$class'})):addActionListener(get({This, displayJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, itemTypesJList}), '$class'})):setModel(get({This, itemTypesJList}), 'AbstractListModel':new() % Java anonymous class body: implement it as a module
%             put({This, strings}, array:from_list(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]))
%             ok % getSize
%             ok % getElementAt
),
        (get({get({This, jScrollPane1}), '$class'})):setViewportView(get({This, jScrollPane1}), get({This, itemTypesJList})),
        CapturedImageActionJDialogLayout = 'GroupLayout':new((get({get({This, capturedImageActionJDialog}), '$class'})):getContentPane(get({This, capturedImageActionJDialog}))),
        (fun(Target_N69109) -> (get({Target_N69109, '$class'})):setLayout(Target_N69109, CapturedImageActionJDialogLayout) end)((get({get({This, capturedImageActionJDialog}), '$class'})):getContentPane(get({This, capturedImageActionJDialog}))),
        (get({CapturedImageActionJDialogLayout, '$class'})):setHorizontalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69168) -> (get({Target_N69168, '$class'})):addGroup(Target_N69168, (fun(Target_N69220) -> (get({Target_N69220, '$class'})):addContainerGap(Target_N69220) end)((fun(Target_N69227) -> (get({Target_N69227, '$class'})):addGroup(Target_N69227, (fun(Target_N69252) -> (get({Target_N69252, '$class'})):addGroup(Target_N69252, (fun(Target_N69647) -> (get({Target_N69647, '$class'})):addComponent(Target_N69647, get({This, jScrollPane1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 216, 'Short':'MAX_VALUE'()) end)((fun(Target_N69654) -> (get({Target_N69654, '$class'})):addContainerGap(Target_N69654) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69259) -> (get({Target_N69259, '$class'})):addGroup(Target_N69259, (fun(Target_N69380) -> (get({Target_N69380, '$class'})):addGroup(Target_N69380, (fun(Target_N69413) -> (get({Target_N69413, '$class'})):addGroup(Target_N69413, (fun(Target_N69581) -> (get({Target_N69581, '$class'})):addComponent(Target_N69581, get({This, okJButton})) end)((fun(Target_N69588) -> (get({Target_N69588, '$class'})):addGap(Target_N69588, 84, 84, 84) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69420) -> (get({Target_N69420, '$class'})):addGroup(Target_N69420, (fun(Target_N69472) -> (get({Target_N69472, '$class'})):addComponent(Target_N69472, get({This, saveJCheckBox}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((fun(Target_N69479) -> (get({Target_N69479, '$class'})):addComponent(Target_N69479, get({This, displayJCheckBox})) end)((get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N69387) -> (get({Target_N69387, '$class'})):addContainerGap(Target_N69387) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69266) -> (get({Target_N69266, '$class'})):addGroup(Target_N69266, (fun(Target_N69318) -> (get({Target_N69318, '$class'})):addComponent(Target_N69318, get({This, titleJLabel})) end)((fun(Target_N69325) -> (get({Target_N69325, '$class'})):addGap(Target_N69325, 61, 61, 61) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({CapturedImageActionJDialogLayout, '$class'})):setVerticalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69756) -> (get({Target_N69756, '$class'})):addGroup(Target_N69756, (fun(Target_N69808) -> (get({Target_N69808, '$class'})):addContainerGap(Target_N69808) end)((fun(Target_N69815) -> (get({Target_N69815, '$class'})):addComponent(Target_N69815, get({This, okJButton})) end)((fun(Target_N69822) -> (get({Target_N69822, '$class'})):addGap(Target_N69822, 9, 9, 9) end)((fun(Target_N69829) -> (get({Target_N69829, '$class'})):addComponent(Target_N69829, get({This, displayJCheckBox})) end)((fun(Target_N69836) -> (get({Target_N69836, '$class'})):addPreferredGap(Target_N69836, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69843) -> (get({Target_N69843, '$class'})):addComponent(Target_N69843, get({This, saveJCheckBox})) end)((fun(Target_N69850) -> (get({Target_N69850, '$class'})):addPreferredGap(Target_N69850, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69857) -> (get({Target_N69857, '$class'})):addComponent(Target_N69857, get({This, jScrollPane1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 105, 'Short':'MAX_VALUE'()) end)((fun(Target_N69864) -> (get({Target_N69864, '$class'})):addGap(Target_N69864, 5, 5, 5) end)((fun(Target_N69871) -> (get({Target_N69871, '$class'})):addComponent(Target_N69871, get({This, titleJLabel})) end)((get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))))))))))) end)((get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (get({get({This, capturedImageActionJButton}), '$class'})):setText(get({This, capturedImageActionJButton}), "Edit"),
        (get({get({This, capturedImageActionJButton}), '$class'})):addActionListener(get({This, capturedImageActionJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Capture Image:"),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70382) -> (get({Target_N70382, '$class'})):addGroup(Target_N70382, (fun(Target_N70434) -> (get({Target_N70434, '$class'})):addComponent(Target_N70434, get({This, capturedImageActionJButton})) end)((fun(Target_N70441) -> (get({Target_N70441, '$class'})):addPreferredGap(Target_N70441, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70448) -> (get({Target_N70448, '$class'})):addComponent(Target_N70448, get({This, jLabel1})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70580) -> (get({Target_N70580, '$class'})):addGroup(Target_N70580, (fun(Target_N70632) -> (get({Target_N70632, '$class'})):addComponent(Target_N70632, get({This, capturedImageActionJButton})) end)((fun(Target_N70639) -> (get({Target_N70639, '$class'})):addComponent(Target_N70639, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

displayJCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):update(This),
        (fun(Target_N70828) -> (get({Target_N70828, '$class'})):setVisible(Target_N70828, false) end)((get({This, '$class'})):getCapturedImageActionJDialog(This)).

capturedImageActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N70921) -> (get({Target_N70921, '$class'})):setVisible(Target_N70921, true) end)((get({This, '$class'})):getCapturedImageActionJDialog(This)).

