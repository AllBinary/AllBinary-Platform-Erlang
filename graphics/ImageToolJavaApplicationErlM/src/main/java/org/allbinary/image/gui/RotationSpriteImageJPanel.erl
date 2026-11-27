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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageJ2SERotationUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import org.allbinary.image.gui.RotationSpriteImageJPanel.RotationSpriteImageJPanel_Anon_process_1
% import org.allbinary.image.gui.RotationSpriteImageJPanel.RotationSpriteImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.RotationSpriteImageJPanel.RotationSpriteImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.RotationSpriteImageJPanel.RotationSpriteImageJPanel_Anon_initComponents_3

-module('RotationSpriteImageJPanel').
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
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, jPanel3, undefined),
    allbinary_java:init_field(This, totalAngleJComboBox, undefined),
    allbinary_java:init_field(This, totalFramesJComboBox, undefined),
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
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):start(Target_N66550) end)('RotationSpriteImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, jPanel1}, 'RotationSpriteImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, totalFramesJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, totalAngleJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):setLayout(Target_N67026, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67077) -> (erlang:get({Target_N67077, '$class'})):add(Target_N67077, 0, 436, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):add(Target_N67171, 0, 227, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N67248) -> (erlang:get({Target_N67248, '$class'})):setModel(Target_N67248, 'DefaultComboBoxModel':new(array:from_list([erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}), erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}), "18", "20", "36"]))) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N67374) -> (erlang:get({Target_N67374, '$class'})):setText(Target_N67374, "Total Frames:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):setText(Target_N67404, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67434) -> (erlang:get({Target_N67434, '$class'})):addActionListener(Target_N67434, 'RotationSpriteImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, generateJButton})),
        (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):setModel(Target_N67475, 'DefaultComboBoxModel':new(array:from_list(["360", "90"]))) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N67549) -> (erlang:get({Target_N67549, '$class'})):addActionListener(Target_N67549, 'RotationSpriteImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N67590) -> (erlang:get({Target_N67590, '$class'})):setText(Target_N67590, "Total Angle:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N67620) -> (erlang:get({Target_N67620, '$class'})):setText(Target_N67620, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N67755) -> (erlang:get({Target_N67755, '$class'})):setLayout(Target_N67755, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):add(Target_N67806, (fun(Target_N67851) -> (erlang:get({Target_N67851, '$class'})):addContainerGap(Target_N67851, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67858) -> (erlang:get({Target_N67858, '$class'})):add(Target_N67858, erlang:get({This, generateJButton})) end)((fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):addPreferredGap(Target_N67865, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67872) -> (erlang:get({Target_N67872, '$class'})):add(Target_N67872, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N67879) -> (erlang:get({Target_N67879, '$class'})):addPreferredGap(Target_N67879, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67886) -> (erlang:get({Target_N67886, '$class'})):add(Target_N67886, erlang:get({This, totalAngleJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67893) -> (erlang:get({Target_N67893, '$class'})):addPreferredGap(Target_N67893, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67900) -> (erlang:get({Target_N67900, '$class'})):add(Target_N67900, erlang:get({This, jLabel3})) end)((fun(Target_N67907) -> (erlang:get({Target_N67907, '$class'})):addPreferredGap(Target_N67907, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67914) -> (erlang:get({Target_N67914, '$class'})):add(Target_N67914, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67921) -> (erlang:get({Target_N67921, '$class'})):addPreferredGap(Target_N67921, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):add(Target_N67928, erlang:get({This, jLabel1})) end)((fun(Target_N67935) -> (erlang:get({Target_N67935, '$class'})):add(Target_N67935, 8, 8, 8) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68315) -> (erlang:get({Target_N68315, '$class'})):add(Target_N68315, (fun(Target_N68360) -> (erlang:get({Target_N68360, '$class'})):add(Target_N68360, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):add(Target_N68367, erlang:get({This, jLabel3})) end)((fun(Target_N68374) -> (erlang:get({Target_N68374, '$class'})):add(Target_N68374, erlang:get({This, totalAngleJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68381) -> (erlang:get({Target_N68381, '$class'})):add(Target_N68381, erlang:get({This, generateJButton})) end)((fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):add(Target_N68388, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):add(Target_N68395, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE')))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N68620) -> (erlang:get({Target_N68620, '$class'})):setText(Target_N68620, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N68751) -> (erlang:get({Target_N68751, '$class'})):setLayout(Target_N68751, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N68802) -> (erlang:get({Target_N68802, '$class'})):add(Target_N68802, (fun(Target_N68847) -> (erlang:get({Target_N68847, '$class'})):addContainerGap(Target_N68847, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N68854) -> (erlang:get({Target_N68854, '$class'})):add(Target_N68854, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N68938) -> (erlang:get({Target_N68938, '$class'})):add(Target_N68938, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69135) -> (erlang:get({Target_N69135, '$class'})):add(Target_N69135, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69142) -> (erlang:get({Target_N69142, '$class'})):add(Target_N69142, (fun(Target_N69273) -> (erlang:get({Target_N69273, '$class'})):addContainerGap(Target_N69273) end)((fun(Target_N69280) -> (erlang:get({Target_N69280, '$class'})):add(Target_N69280, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69287) -> (erlang:get({Target_N69287, '$class'})):addContainerGap(Target_N69287) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N69149) -> (erlang:get({Target_N69149, '$class'})):add(Target_N69149, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69461) -> (erlang:get({Target_N69461, '$class'})):add(Target_N69461, (fun(Target_N69506) -> (erlang:get({Target_N69506, '$class'})):add(Target_N69506, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69513) -> (erlang:get({Target_N69513, '$class'})):addPreferredGap(Target_N69513, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69520) -> (erlang:get({Target_N69520, '$class'})):add(Target_N69520, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69527) -> (erlang:get({Target_N69527, '$class'})):addPreferredGap(Target_N69527, erlang:get(allbinary_java:static_key('LayoutStyle', 'UNRELATED'))) end)((fun(Target_N69534) -> (erlang:get({Target_N69534, '$class'})):add(Target_N69534, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

totalAngleJComboBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

