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
% import org.allbinary.media.image.BufferedImageUtil2
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.MirrorImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JLayeredPane
% import javax.swing.JPanel
% import org.allbinary.image.gui.MirrorSpriteImageJPanel.MirrorSpriteImageJPanel_Anon_process_1
% import org.allbinary.image.gui.MirrorSpriteImageJPanel.MirrorSpriteImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.MirrorSpriteImageJPanel.MirrorSpriteImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.MirrorSpriteImageJPanel.MirrorSpriteImageJPanel_Anon_initComponents_3

-module('MirrorSpriteImageJPanel').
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
    allbinary_java:init_field(This, generateJButton, undefined),
    allbinary_java:init_field(This, horizontalJCheckBox, undefined),
    allbinary_java:init_field(This, imageHeightIsFrameSizeJCheckBox, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLayeredPane1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, jPanel3, undefined),
    allbinary_java:init_field(This, verticleJCheckBox, undefined),
    allbinary_java:init_field(This, writeOverOriginalJCheckBox, undefined),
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
        (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):putF(Target_N66384, "Starting", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66532) -> (erlang:get({Target_N66532, '$class'})):start(Target_N66532) end)('MirrorSpriteImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, jLayeredPane1}, 'JLayeredPane':new()),
        erlang:put({This, jPanel1}, 'MirrorSpriteImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, imageHeightIsFrameSizeJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, verticleJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):setLayout(Target_N67005, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):add(Target_N67056, 0, 507, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67150) -> (erlang:get({Target_N67150, '$class'})):add(Target_N67150, 0, 230, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):setSelected(Target_N67227, true) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):setText(Target_N67257, "Image Height Is Frame Size") end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N67287) -> (erlang:get({Target_N67287, '$class'})):setEnabled(Target_N67287, false) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N67317) -> (erlang:get({Target_N67317, '$class'})):addActionListener(Target_N67317, 'MirrorSpriteImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N67358) -> (erlang:get({Target_N67358, '$class'})):setSelected(Target_N67358, true) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67388) -> (erlang:get({Target_N67388, '$class'})):setText(Target_N67388, "Horizontal") end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67418) -> (erlang:get({Target_N67418, '$class'})):setEnabled(Target_N67418, false) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N67448) -> (erlang:get({Target_N67448, '$class'})):setText(Target_N67448, "Verticle") end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N67478) -> (erlang:get({Target_N67478, '$class'})):setEnabled(Target_N67478, false) end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N67508) -> (erlang:get({Target_N67508, '$class'})):setText(Target_N67508, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N67542) -> (erlang:get({Target_N67542, '$class'})):setText(Target_N67542, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67572) -> (erlang:get({Target_N67572, '$class'})):addActionListener(Target_N67572, 'MirrorSpriteImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, generateJButton})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):setLayout(Target_N67714, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N67765) -> (erlang:get({Target_N67765, '$class'})):add(Target_N67765, (fun(Target_N67810) -> (erlang:get({Target_N67810, '$class'})):add(Target_N67810, erlang:get({This, generateJButton})) end)((fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):addPreferredGap(Target_N67817, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):add(Target_N67824, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N67831) -> (erlang:get({Target_N67831, '$class'})):addPreferredGap(Target_N67831, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67838) -> (erlang:get({Target_N67838, '$class'})):add(Target_N67838, erlang:get({This, imageHeightIsFrameSizeJCheckBox})) end)((fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):addPreferredGap(Target_N67845, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):add(Target_N67852, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):addPreferredGap(Target_N67859, erlang:get(allbinary_java:static_key('LayoutStyle', 'UNRELATED'))) end)((fun(Target_N67866) -> (erlang:get({Target_N67866, '$class'})):add(Target_N67866, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N67873) -> (erlang:get({Target_N67873, '$class'})):addContainerGap(Target_N67873, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68102) -> (erlang:get({Target_N68102, '$class'})):add(Target_N68102, (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):addContainerGap(Target_N68147) end)((fun(Target_N68154) -> (erlang:get({Target_N68154, '$class'})):add(Target_N68154, (fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):add(Target_N68179, erlang:get({This, generateJButton}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 25, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68186) -> (erlang:get({Target_N68186, '$class'})):add(Target_N68186, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68193) -> (erlang:get({Target_N68193, '$class'})):add(Target_N68193, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N68200) -> (erlang:get({Target_N68200, '$class'})):add(Target_N68200, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N68207) -> (erlang:get({Target_N68207, '$class'})):add(Target_N68207, erlang:get({This, imageHeightIsFrameSizeJCheckBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE'))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N68409) -> (erlang:get({Target_N68409, '$class'})):setText(Target_N68409, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N68540) -> (erlang:get({Target_N68540, '$class'})):setLayout(Target_N68540, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N68591) -> (erlang:get({Target_N68591, '$class'})):add(Target_N68591, (fun(Target_N68636) -> (erlang:get({Target_N68636, '$class'})):addContainerGap(Target_N68636, 448, 'Short':'MAX_VALUE'()) end)((fun(Target_N68643) -> (erlang:get({Target_N68643, '$class'})):add(Target_N68643, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N68727) -> (erlang:get({Target_N68727, '$class'})):add(Target_N68727, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):add(Target_N68924, (fun(Target_N69167) -> (erlang:get({Target_N69167, '$class'})):addContainerGap(Target_N69167, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69174) -> (erlang:get({Target_N69174, '$class'})):add(Target_N69174, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N68931) -> (erlang:get({Target_N68931, '$class'})):add(Target_N68931, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68938) -> (erlang:get({Target_N68938, '$class'})):add(Target_N68938, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), (fun(Target_N69000) -> (erlang:get({Target_N69000, '$class'})):addContainerGap(Target_N69000) end)((fun(Target_N69007) -> (erlang:get({Target_N69007, '$class'})):add(Target_N69007, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69014) -> (erlang:get({Target_N69014, '$class'})):addContainerGap(Target_N69014) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69322) -> (erlang:get({Target_N69322, '$class'})):add(Target_N69322, (fun(Target_N69367) -> (erlang:get({Target_N69367, '$class'})):add(Target_N69367, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69374) -> (erlang:get({Target_N69374, '$class'})):addPreferredGap(Target_N69374, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69381) -> (erlang:get({Target_N69381, '$class'})):add(Target_N69381, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69388) -> (erlang:get({Target_N69388, '$class'})):addPreferredGap(Target_N69388, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):add(Target_N69395, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 25, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

imageHeightIsFrameSizeJCheckBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

