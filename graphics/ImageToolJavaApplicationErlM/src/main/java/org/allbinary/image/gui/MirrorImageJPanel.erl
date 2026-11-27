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
% package org.allbinary.image.gui
% import java.awt.Graphics
% import java.awt.image.BufferedImage
% import java.awt.image.RenderedImage
% import java.io.File
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.MirrorImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.ButtonGroup
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JLayeredPane
% import javax.swing.JPanel
% import javax.swing.JRadioButton
% import org.allbinary.image.gui.MirrorImageJPanel.MirrorImageJPanel_Anon_process_1
% import org.allbinary.image.gui.MirrorImageJPanel.MirrorImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.MirrorImageJPanel.MirrorImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.MirrorImageJPanel.MirrorImageJPanel_Anon_initComponents_3

-module('MirrorImageJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessorInputCompositeInterface
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessorInputCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, result, undefined),
    allbinary_java:init_field(This, buttonGroup, undefined),
    allbinary_java:init_field(This, generateJButton, undefined),
    allbinary_java:init_field(This, horizontalJCheckBox, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLayeredPane1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, jPanel3, undefined),
    allbinary_java:init_field(This, renameJRadioButton, undefined),
    allbinary_java:init_field(This, verticleJCheckBox, undefined),
    allbinary_java:init_field(This, writeOverOriginalJRadioButton, undefined),
    ok.


new(ImageProcessorInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (fun(Target_N66394) -> (erlang:get({Target_N66394, '$class'})):putF(Target_N66394, "Starting", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):start(Target_N66542) end)('MirrorImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, jLayeredPane1}, 'JLayeredPane':new()),
        erlang:put({This, buttonGroup}, 'ButtonGroup':new()),
        erlang:put({This, jPanel1}, 'MirrorImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, verticleJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, renameJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, writeOverOriginalJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N67047) -> (erlang:get({Target_N67047, '$class'})):setLayout(Target_N67047, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):add(Target_N67098, 0, 522, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):add(Target_N67192, 0, 230, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N67269) -> (erlang:get({Target_N67269, '$class'})):setSelected(Target_N67269, true) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):setText(Target_N67299, "Horizontal") end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67329) -> (erlang:get({Target_N67329, '$class'})):setEnabled(Target_N67329, false) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):setText(Target_N67359, "Verticle") end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):setEnabled(Target_N67389, false) end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):setText(Target_N67419, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):addActionListener(Target_N67449, 'MirrorImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, generateJButton})),
        (fun(Target_N67490) -> (erlang:get({Target_N67490, '$class'})):setText(Target_N67490, "Save As filename_mirror") end)(erlang:get({This, renameJRadioButton})),
        (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):addActionListener(Target_N67520, 'MirrorImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, renameJRadioButton})),
        (fun(Target_N67561) -> (erlang:get({Target_N67561, '$class'})):setText(Target_N67561, "Write Over Original") end)(erlang:get({This, writeOverOriginalJRadioButton})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N67692) -> (erlang:get({Target_N67692, '$class'})):setLayout(Target_N67692, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N67743) -> (erlang:get({Target_N67743, '$class'})):add(Target_N67743, (fun(Target_N67788) -> (erlang:get({Target_N67788, '$class'})):add(Target_N67788, 37, 37, 37) end)((fun(Target_N67795) -> (erlang:get({Target_N67795, '$class'})):add(Target_N67795, erlang:get({This, generateJButton})) end)((fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):addPreferredGap(Target_N67802, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):add(Target_N67809, erlang:get({This, renameJRadioButton})) end)((fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):addPreferredGap(Target_N67816, erlang:get(allbinary_java:static_key('LayoutStyle', 'UNRELATED'))) end)((fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):add(Target_N67823, erlang:get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):addPreferredGap(Target_N67830, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67837) -> (erlang:get({Target_N67837, '$class'})):add(Target_N67837, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N67844) -> (erlang:get({Target_N67844, '$class'})):addPreferredGap(Target_N67844, erlang:get(allbinary_java:static_key('LayoutStyle', 'UNRELATED'))) end)((fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):add(Target_N67851, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N67858) -> (erlang:get({Target_N67858, '$class'})):addContainerGap(Target_N67858, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68103) -> (erlang:get({Target_N68103, '$class'})):add(Target_N68103, (fun(Target_N68148) -> (erlang:get({Target_N68148, '$class'})):addContainerGap(Target_N68148) end)((fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):add(Target_N68155, (fun(Target_N68180) -> (erlang:get({Target_N68180, '$class'})):add(Target_N68180, erlang:get({This, generateJButton})) end)((fun(Target_N68187) -> (erlang:get({Target_N68187, '$class'})):add(Target_N68187, erlang:get({This, renameJRadioButton})) end)((fun(Target_N68194) -> (erlang:get({Target_N68194, '$class'})):add(Target_N68194, erlang:get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N68201) -> (erlang:get({Target_N68201, '$class'})):add(Target_N68201, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N68208) -> (erlang:get({Target_N68208, '$class'})):add(Target_N68208, erlang:get({This, horizontalJCheckBox})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE'))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N68322) -> (erlang:get({Target_N68322, '$class'})):setText(Target_N68322, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N68453) -> (erlang:get({Target_N68453, '$class'})):setLayout(Target_N68453, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N68504) -> (erlang:get({Target_N68504, '$class'})):add(Target_N68504, (fun(Target_N68549) -> (erlang:get({Target_N68549, '$class'})):addContainerGap(Target_N68549, 433, 'Short':'MAX_VALUE'()) end)((fun(Target_N68556) -> (erlang:get({Target_N68556, '$class'})):add(Target_N68556, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N68640) -> (erlang:get({Target_N68640, '$class'})):add(Target_N68640, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68837) -> (erlang:get({Target_N68837, '$class'})):add(Target_N68837, (fun(Target_N69080) -> (erlang:get({Target_N69080, '$class'})):addContainerGap(Target_N69080, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):add(Target_N69087, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N68844) -> (erlang:get({Target_N68844, '$class'})):add(Target_N68844, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68851) -> (erlang:get({Target_N68851, '$class'})):add(Target_N68851, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), (fun(Target_N68913) -> (erlang:get({Target_N68913, '$class'})):addContainerGap(Target_N68913) end)((fun(Target_N68920) -> (erlang:get({Target_N68920, '$class'})):add(Target_N68920, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68927) -> (erlang:get({Target_N68927, '$class'})):addContainerGap(Target_N68927) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69234) -> (erlang:get({Target_N69234, '$class'})):add(Target_N69234, (fun(Target_N69279) -> (erlang:get({Target_N69279, '$class'})):add(Target_N69279, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69286) -> (erlang:get({Target_N69286, '$class'})):addPreferredGap(Target_N69286, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69293) -> (erlang:get({Target_N69293, '$class'})):add(Target_N69293, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):addPreferredGap(Target_N69300, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69307) -> (erlang:get({Target_N69307, '$class'})):add(Target_N69307, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 25, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

renameJRadioButtonActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

