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
        (fun(Target_N66240) -> (erlang:get({Target_N66240, '$class'})):putF(Target_N66240, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, capturedImageActionScriptOutputInterface}, CapturedImageActionScriptOutputInterface),
        (erlang:get({This, '$class'})):set(This).

set(This) ->
        (erlang:get({This, '$class'})):setImageTypeJlistModel(This),
        ImageTypes = (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):getImageTypes(Target_N66445) end)(erlang:get({This, capturedImageActionScriptOutputInterface})),
        Vector = (erlang:get({ImageTypes, '$class'})):getVector(ImageTypes),
        erlang:put({local, ?MODULE, 'N66411', selectedArray}, array:new((erlang:get({Vector, '$class'})):size(Vector), {default, 0})),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            erlang:put({local, ?MODULE, 'N66411', selectedArray}, array:set(allbinary_java:first(Index, Index = Index + 1), (erlang:get({ImageType, '$class'})):getIndex(ImageType), erlang:get({local, ?MODULE, 'N66411', selectedArray})))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N66821) -> (erlang:get({Target_N66821, '$class'})):setSelectedIndices(Target_N66821, erlang:get({local, ?MODULE, 'N66411', selectedArray})) end)(erlang:get({This, itemTypesJList})),
        case (fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):isSaved(Target_N66855) end)(erlang:get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):setSelected(Target_N66882, true) end)(erlang:get({This, saveJCheckBox}));
            false -> ok
        end,
        case (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):isSaved(Target_N66915) end)(erlang:get({This, capturedImageActionScriptOutputInterface})) of
            true ->
            (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):setSelected(Target_N66942, true) end)(erlang:get({This, displayJCheckBox}));
            false -> ok
        end,
        (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):log(Target_N66975) end)(erlang:get({This, capturedImageActionScriptOutputInterface})).

update(This) ->
        AnyType = (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):getSelectedValues(Target_N67031) end)(erlang:get({This, itemTypesJList})),
        ImageTypes = 'ImageTypes':valueOf(AnyType),
        (fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):setImageTypes(Target_N67128, ImageTypes) end)(erlang:get({This, capturedImageActionScriptOutputInterface})),
        case (fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):isSelected(Target_N67162) end)(erlang:get({This, saveJCheckBox})) of
            true ->
            (fun(Target_N67226) -> (erlang:get({Target_N67226, '$class'})):setSaved(Target_N67226, true) end)(erlang:get({This, capturedImageActionScriptOutputInterface}));
            false ->
            (fun(Target_N67189) -> (erlang:get({Target_N67189, '$class'})):setSaved(Target_N67189, false) end)(erlang:get({This, capturedImageActionScriptOutputInterface}))
        end,
        case (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):isSelected(Target_N67259) end)(erlang:get({This, displayJCheckBox})) of
            true ->
            (fun(Target_N67323) -> (erlang:get({Target_N67323, '$class'})):setDisplay(Target_N67323, true) end)(erlang:get({This, capturedImageActionScriptOutputInterface}));
            false ->
            (fun(Target_N67286) -> (erlang:get({Target_N67286, '$class'})):setDisplay(Target_N67286, false) end)(erlang:get({This, capturedImageActionScriptOutputInterface}))
        end,
        (fun(Target_N67356) -> (erlang:get({Target_N67356, '$class'})):log(Target_N67356) end)(erlang:get({This, capturedImageActionScriptOutputInterface})).

setImageTypeJlistModel(This) ->
        DefaultListModel = 'DefaultListModel':new(),
        Vector = 'InputImageType':getAllAsVector(),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            ImageType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({DefaultListModel, '$class'})):addElement(DefaultListModel, (erlang:get({ImageType, '$class'})):getName(ImageType))
        end, lists:seq(0, Size - 1)),
        (fun(Target_N67711) -> (erlang:get({Target_N67711, '$class'})):setModel(Target_N67711, DefaultListModel) end)(erlang:get({This, itemTypesJList})).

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
        (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):setMinimumSize(Target_N68176, 'Dimension':new(250, 250)) end)(erlang:get({This, capturedImageActionJDialog})),
        (fun(Target_N68225) -> (erlang:get({Target_N68225, '$class'})):setText(Target_N68225, "Image Output Options") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N68255) -> (erlang:get({Target_N68255, '$class'})):setText(Target_N68255, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N68285) -> (erlang:get({Target_N68285, '$class'})):addActionListener(Target_N68285, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        (fun(Target_N68394) -> (erlang:get({Target_N68394, '$class'})):setText(Target_N68394, "Save To File") end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68424) -> (erlang:get({Target_N68424, '$class'})):setBorder(Target_N68424, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68485) -> (erlang:get({Target_N68485, '$class'})):setMargin(Target_N68485, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, saveJCheckBox})),
        (fun(Target_N68542) -> (erlang:get({Target_N68542, '$class'})):setText(Target_N68542, "Display") end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):setBorder(Target_N68572, 'BorderFactory':createEmptyBorder(0, 0, 0, 0)) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68633) -> (erlang:get({Target_N68633, '$class'})):setMargin(Target_N68633, 'Insets':new(0, 0, 0, 0)) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68690) -> (erlang:get({Target_N68690, '$class'})):addActionListener(Target_N68690, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, displayJCheckBox})),
        (fun(Target_N68799) -> (erlang:get({Target_N68799, '$class'})):setModel(Target_N68799, 'AbstractListModel':new() % Java anonymous class body: implement it as a module
%             erlang:put({This, strings}, array:from_list(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]))
%             ok % getSize
%             ok % getElementAt
) end)(erlang:get({This, itemTypesJList})),
        (fun(Target_N69011) -> (erlang:get({Target_N69011, '$class'})):setViewportView(Target_N69011, erlang:get({This, itemTypesJList})) end)(erlang:get({This, jScrollPane1})),
        CapturedImageActionJDialogLayout = 'GroupLayout':new((fun(Target_N69069) -> (erlang:get({Target_N69069, '$class'})):getContentPane(Target_N69069) end)(erlang:get({This, capturedImageActionJDialog}))),
        (fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):setLayout(Target_N69109, CapturedImageActionJDialogLayout) end)((fun(Target_N69116) -> (erlang:get({Target_N69116, '$class'})):getContentPane(Target_N69116) end)(erlang:get({This, capturedImageActionJDialog}))),
        (erlang:get({CapturedImageActionJDialogLayout, '$class'})):setHorizontalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69168) -> (erlang:get({Target_N69168, '$class'})):addGroup(Target_N69168, (fun(Target_N69220) -> (erlang:get({Target_N69220, '$class'})):addContainerGap(Target_N69220) end)((fun(Target_N69227) -> (erlang:get({Target_N69227, '$class'})):addGroup(Target_N69227, (fun(Target_N69252) -> (erlang:get({Target_N69252, '$class'})):addGroup(Target_N69252, (fun(Target_N69647) -> (erlang:get({Target_N69647, '$class'})):addComponent(Target_N69647, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 216, 'Short':'MAX_VALUE'()) end)((fun(Target_N69654) -> (erlang:get({Target_N69654, '$class'})):addContainerGap(Target_N69654) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69259) -> (erlang:get({Target_N69259, '$class'})):addGroup(Target_N69259, (fun(Target_N69380) -> (erlang:get({Target_N69380, '$class'})):addGroup(Target_N69380, (fun(Target_N69413) -> (erlang:get({Target_N69413, '$class'})):addGroup(Target_N69413, (fun(Target_N69581) -> (erlang:get({Target_N69581, '$class'})):addComponent(Target_N69581, erlang:get({This, okJButton})) end)((fun(Target_N69588) -> (erlang:get({Target_N69588, '$class'})):addGap(Target_N69588, 84, 84, 84) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69420) -> (erlang:get({Target_N69420, '$class'})):addGroup(Target_N69420, (fun(Target_N69472) -> (erlang:get({Target_N69472, '$class'})):addComponent(Target_N69472, erlang:get({This, saveJCheckBox}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'})) end)((fun(Target_N69479) -> (erlang:get({Target_N69479, '$class'})):addComponent(Target_N69479, erlang:get({This, displayJCheckBox})) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N69387) -> (erlang:get({Target_N69387, '$class'})):addContainerGap(Target_N69387) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((fun(Target_N69266) -> (erlang:get({Target_N69266, '$class'})):addGroup(Target_N69266, (fun(Target_N69318) -> (erlang:get({Target_N69318, '$class'})):addComponent(Target_N69318, erlang:get({This, titleJLabel})) end)((fun(Target_N69325) -> (erlang:get({Target_N69325, '$class'})):addGap(Target_N69325, 61, 61, 61) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({CapturedImageActionJDialogLayout, '$class'})):setVerticalGroup(CapturedImageActionJDialogLayout, (fun(Target_N69756) -> (erlang:get({Target_N69756, '$class'})):addGroup(Target_N69756, (fun(Target_N69808) -> (erlang:get({Target_N69808, '$class'})):addContainerGap(Target_N69808) end)((fun(Target_N69815) -> (erlang:get({Target_N69815, '$class'})):addComponent(Target_N69815, erlang:get({This, okJButton})) end)((fun(Target_N69822) -> (erlang:get({Target_N69822, '$class'})):addGap(Target_N69822, 9, 9, 9) end)((fun(Target_N69829) -> (erlang:get({Target_N69829, '$class'})):addComponent(Target_N69829, erlang:get({This, displayJCheckBox})) end)((fun(Target_N69836) -> (erlang:get({Target_N69836, '$class'})):addPreferredGap(Target_N69836, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69843) -> (erlang:get({Target_N69843, '$class'})):addComponent(Target_N69843, erlang:get({This, saveJCheckBox})) end)((fun(Target_N69850) -> (erlang:get({Target_N69850, '$class'})):addPreferredGap(Target_N69850, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69857) -> (erlang:get({Target_N69857, '$class'})):addComponent(Target_N69857, erlang:get({This, jScrollPane1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 105, 'Short':'MAX_VALUE'()) end)((fun(Target_N69864) -> (erlang:get({Target_N69864, '$class'})):addGap(Target_N69864, 5, 5, 5) end)((fun(Target_N69871) -> (erlang:get({Target_N69871, '$class'})):addComponent(Target_N69871, erlang:get({This, titleJLabel})) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createSequentialGroup(CapturedImageActionJDialogLayout)))))))))))) end)((erlang:get({CapturedImageActionJDialogLayout, '$class'})):createParallelGroup(CapturedImageActionJDialogLayout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):setMinimumSize(This, 'Dimension':new(100, 0)),
        (fun(Target_N70125) -> (erlang:get({Target_N70125, '$class'})):setText(Target_N70125, "Edit") end)(erlang:get({This, capturedImageActionJButton})),
        (fun(Target_N70155) -> (erlang:get({Target_N70155, '$class'})):addActionListener(Target_N70155, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, capturedImageActionJButton})),
        (fun(Target_N70264) -> (erlang:get({Target_N70264, '$class'})):setText(Target_N70264, "Capture Image:") end)(erlang:get({This, jLabel1})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70382) -> (erlang:get({Target_N70382, '$class'})):addGroup(Target_N70382, (fun(Target_N70434) -> (erlang:get({Target_N70434, '$class'})):addComponent(Target_N70434, erlang:get({This, capturedImageActionJButton})) end)((fun(Target_N70441) -> (erlang:get({Target_N70441, '$class'})):addPreferredGap(Target_N70441, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70448) -> (erlang:get({Target_N70448, '$class'})):addComponent(Target_N70448, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70580) -> (erlang:get({Target_N70580, '$class'})):addGroup(Target_N70580, (fun(Target_N70632) -> (erlang:get({Target_N70632, '$class'})):addComponent(Target_N70632, erlang:get({This, capturedImageActionJButton})) end)((fun(Target_N70639) -> (erlang:get({Target_N70639, '$class'})):addComponent(Target_N70639, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

displayJCheckBoxActionPerformed(This, Evt) ->
        ok.

okJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This),
        (fun(Target_N70828) -> (erlang:get({Target_N70828, '$class'})):setVisible(Target_N70828, false) end)((erlang:get({This, '$class'})):getCapturedImageActionJDialog(This)).

capturedImageActionJButtonActionPerformed(This, Evt) ->
        (fun(Target_N70921) -> (erlang:get({Target_N70921, '$class'})):setVisible(Target_N70921, true) end)((erlang:get({This, '$class'})):getCapturedImageActionJDialog(This)).

