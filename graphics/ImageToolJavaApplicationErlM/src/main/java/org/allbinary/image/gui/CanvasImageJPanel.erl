% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import java.io.IOException
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.CanvasExpandUtil
% import org.allbinary.media.image.CanvasTrimUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_process_1
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_initComponents_3
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_initComponents_4
% import org.allbinary.image.gui.CanvasImageJPanel.CanvasImageJPanel_Anon_initComponents_5

-module('CanvasImageJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageProcessedVisitor
-allbinary_super(['JPanel']).
-allbinary_implements(['ImageProcessedVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, result, undefined),
    allbinary_java:init_field(This, generateJButton, undefined),
    allbinary_java:init_field(This, heightReductionTextField, undefined),
    allbinary_java:init_field(This, heightReductionTextField1, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jLabel7, undefined),
    allbinary_java:init_field(This, jLabel8, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, widthReductionTextField, undefined),
    allbinary_java:init_field(This, widthReductionTextField1, undefined),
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
        (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):start(Target_N66752) end)('CanvasImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jPanel1}, 'CanvasImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, widthReductionTextField}, 'JTextField':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField}, 'JTextField':new()),
        erlang:put({This, widthReductionTextField1}, 'JTextField':new()),
        erlang:put({This, jLabel7}, 'JLabel':new()),
        erlang:put({This, jLabel8}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField1}, 'JTextField':new()),
        (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):setSelected(Target_N67223, true) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N67253) -> (erlang:get({Target_N67253, '$class'})):setText(Target_N67253, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N67283) -> (erlang:get({Target_N67283, '$class'})):addActionListener(Target_N67283, 'CanvasImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):setLayout(Target_N67377, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):addGap(Target_N67428, 0, 0, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67529) -> (erlang:get({Target_N67529, '$class'})):addGap(Target_N67529, 0, 196, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):setText(Target_N67613, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67643) -> (erlang:get({Target_N67643, '$class'})):addActionListener(Target_N67643, 'CanvasImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, generateJButton})),
        (fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):setText(Target_N67684, "Results:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):setText(Target_N67714, "Right:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N67744) -> (erlang:get({Target_N67744, '$class'})):setText(Target_N67744, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):addActionListener(Target_N67794, 'CanvasImageJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N67835) -> (erlang:get({Target_N67835, '$class'})):setText(Target_N67835, "Bottom") end)(erlang:get({This, jLabel6})),
        (fun(Target_N67865) -> (erlang:get({Target_N67865, '$class'})):setText(Target_N67865, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField})),
        (fun(Target_N67915) -> (erlang:get({Target_N67915, '$class'})):setText(Target_N67915, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField1})),
        (fun(Target_N67965) -> (erlang:get({Target_N67965, '$class'})):addActionListener(Target_N67965, 'CanvasImageJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, widthReductionTextField1})),
        (fun(Target_N68006) -> (erlang:get({Target_N68006, '$class'})):setText(Target_N68006, "Top") end)(erlang:get({This, jLabel7})),
        (fun(Target_N68036) -> (erlang:get({Target_N68036, '$class'})):setText(Target_N68036, "Left:") end)(erlang:get({This, jLabel8})),
        (fun(Target_N68066) -> (erlang:get({Target_N68066, '$class'})):setText(Target_N68066, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField1})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):setLayout(Target_N68169, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N68220) -> (erlang:get({Target_N68220, '$class'})):addGroup(Target_N68220, (fun(Target_N68272) -> (erlang:get({Target_N68272, '$class'})):addContainerGap(Target_N68272, 140, 'Short':'MAX_VALUE'()) end)((fun(Target_N68279) -> (erlang:get({Target_N68279, '$class'})):addComponent(Target_N68279, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):addPreferredGap(Target_N68286, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):addComponent(Target_N68293, erlang:get({This, jLabel6})) end)((fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):addPreferredGap(Target_N68300, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68307) -> (erlang:get({Target_N68307, '$class'})):addComponent(Target_N68307, erlang:get({This, heightReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68314) -> (erlang:get({Target_N68314, '$class'})):addPreferredGap(Target_N68314, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68321) -> (erlang:get({Target_N68321, '$class'})):addComponent(Target_N68321, erlang:get({This, jLabel7})) end)((fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):addPreferredGap(Target_N68328, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68335) -> (erlang:get({Target_N68335, '$class'})):addComponent(Target_N68335, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):addPreferredGap(Target_N68342, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68349) -> (erlang:get({Target_N68349, '$class'})):addComponent(Target_N68349, erlang:get({This, jLabel5})) end)((fun(Target_N68356) -> (erlang:get({Target_N68356, '$class'})):addPreferredGap(Target_N68356, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68363) -> (erlang:get({Target_N68363, '$class'})):addComponent(Target_N68363, erlang:get({This, widthReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):addPreferredGap(Target_N68370, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68377) -> (erlang:get({Target_N68377, '$class'})):addComponent(Target_N68377, erlang:get({This, jLabel8})) end)((fun(Target_N68384) -> (erlang:get({Target_N68384, '$class'})):addContainerGap(Target_N68384) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68893) -> (erlang:get({Target_N68893, '$class'})):addGroup(Target_N68893, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N68969) -> (erlang:get({Target_N68969, '$class'})):addGroup(Target_N68969, (fun(Target_N69029) -> (erlang:get({Target_N69029, '$class'})):addGroup(Target_N69029, (fun(Target_N69435) -> (erlang:get({Target_N69435, '$class'})):addComponent(Target_N69435, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69442) -> (erlang:get({Target_N69442, '$class'})):addComponent(Target_N69442, erlang:get({This, jLabel5})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N69036) -> (erlang:get({Target_N69036, '$class'})):addGroup(Target_N69036, (fun(Target_N69228) -> (erlang:get({Target_N69228, '$class'})):addComponent(Target_N69228, erlang:get({This, heightReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69235) -> (erlang:get({Target_N69235, '$class'})):addComponent(Target_N69235, erlang:get({This, jLabel7})) end)((fun(Target_N69242) -> (erlang:get({Target_N69242, '$class'})):addComponent(Target_N69242, erlang:get({This, widthReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69249) -> (erlang:get({Target_N69249, '$class'})):addComponent(Target_N69249, erlang:get({This, jLabel8})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69043) -> (erlang:get({Target_N69043, '$class'})):addGroup(Target_N69043, (fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):addComponent(Target_N69095, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69102) -> (erlang:get({Target_N69102, '$class'})):addComponent(Target_N69102, erlang:get({This, jLabel6})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N68976) -> (erlang:get({Target_N68976, '$class'})):addGap(Target_N68976, 0, 16, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69652) -> (erlang:get({Target_N69652, '$class'})):addGroup(Target_N69652, (fun(Target_N69821) -> (erlang:get({Target_N69821, '$class'})):addContainerGap(Target_N69821) end)((fun(Target_N69828) -> (erlang:get({Target_N69828, '$class'})):addGroup(Target_N69828, (fun(Target_N69853) -> (erlang:get({Target_N69853, '$class'})):addGroup(Target_N69853, (fun(Target_N70007) -> (erlang:get({Target_N70007, '$class'})):addGap(Target_N70007, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N70014) -> (erlang:get({Target_N70014, '$class'})):addGroup(Target_N70014, (fun(Target_N70039) -> (erlang:get({Target_N70039, '$class'})):addGroup(Target_N70039, (fun(Target_N70110) -> (erlang:get({Target_N70110, '$class'})):addComponent(Target_N70110, erlang:get({This, generateJButton})) end)((fun(Target_N70117) -> (erlang:get({Target_N70117, '$class'})):addPreferredGap(Target_N70117, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70124) -> (erlang:get({Target_N70124, '$class'})):addComponent(Target_N70124, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N70046) -> (erlang:get({Target_N70046, '$class'})):addComponent(Target_N70046, erlang:get({This, jLabel4})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N69860) -> (erlang:get({Target_N69860, '$class'})):addGroup(Target_N69860, (fun(Target_N69912) -> (erlang:get({Target_N69912, '$class'})):addComponent(Target_N69912, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69919) -> (erlang:get({Target_N69919, '$class'})):addContainerGap(Target_N69919) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N69659) -> (erlang:get({Target_N69659, '$class'})):addGroup(Target_N69659, (fun(Target_N69711) -> (erlang:get({Target_N69711, '$class'})):addGap(Target_N69711, 78, 78, 78) end)((fun(Target_N69718) -> (erlang:get({Target_N69718, '$class'})):addComponent(Target_N69718, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70261) -> (erlang:get({Target_N70261, '$class'})):addGroup(Target_N70261, (fun(Target_N70313) -> (erlang:get({Target_N70313, '$class'})):addComponent(Target_N70313, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70320) -> (erlang:get({Target_N70320, '$class'})):addPreferredGap(Target_N70320, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70327) -> (erlang:get({Target_N70327, '$class'})):addComponent(Target_N70327, erlang:get({This, jLabel4})) end)((fun(Target_N70334) -> (erlang:get({Target_N70334, '$class'})):addPreferredGap(Target_N70334, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70341) -> (erlang:get({Target_N70341, '$class'})):addGroup(Target_N70341, (fun(Target_N70468) -> (erlang:get({Target_N70468, '$class'})):addComponent(Target_N70468, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N70475) -> (erlang:get({Target_N70475, '$class'})):addComponent(Target_N70475, erlang:get({This, generateJButton})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70348) -> (erlang:get({Target_N70348, '$class'})):addPreferredGap(Target_N70348, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70355) -> (erlang:get({Target_N70355, '$class'})):addComponent(Target_N70355, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

widthReductionTextFieldActionPerformed(This, Evt) ->
        ok.

widthReductionTextField1ActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        (fun(Target_N71455) -> (erlang:get({Target_N71455, '$class'})):putF(Target_N71455, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, result}, GeneratedBufferedImage),
        (fun(Target_N71550) -> (erlang:get({Target_N71550, '$class'})):repaint(Target_N71550) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N71444', file}, array:get(Index, (fun(Target_N71596) -> (erlang:get({Target_N71596, '$class'})):getFiles(Target_N71596) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N71639) -> (erlang:get({Target_N71639, '$class'})):isSelected(Target_N71639) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71444', filePath}, (fun(Target_N71675) -> (erlang:get({Target_N71675, '$class'})):getAbsolutePath(Target_N71675) end)(erlang:get({local, ?MODULE, 'N71444', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71444', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N71444', filePath}, (fun(Target_N71790) -> (erlang:get({Target_N71790, '$class'})):toString(Target_N71790) end)((fun(Target_N71797) -> (erlang:get({Target_N71797, '$class'})):append(Target_N71797, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N71804) -> (erlang:get({Target_N71804, '$class'})):append(Target_N71804, Name) end)((fun(Target_N71811) -> (erlang:get({Target_N71811, '$class'})):append(Target_N71811, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N71818) -> (erlang:get({Target_N71818, '$class'})):append(Target_N71818, string:slice(erlang:get({local, ?MODULE, 'N71444', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N71444', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N71444', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N71444', file})),
        (fun(Target_N72080) -> (erlang:get({Target_N72080, '$class'})):putF(Target_N72080, (fun(Target_N72100) -> (erlang:get({Target_N72100, '$class'})):toString(Target_N72100) end)((fun(Target_N72107) -> (erlang:get({Target_N72107, '$class'})):appendboolean(Target_N72107, IsWritten) end)((fun(Target_N72114) -> (erlang:get({Target_N72114, '$class'})):append(Target_N72114, " Wrote: ") end)((fun(Target_N72121) -> (erlang:get({Target_N72121, '$class'})):append(Target_N72121, (fun(Target_N72157) -> (erlang:get({Target_N72157, '$class'})):toString(Target_N72157, erlang:get({local, ?MODULE, 'N71444', file})) end)('StringUtil':getInstance())) end)((fun(Target_N72128) -> (erlang:get({Target_N72128, '$class'})):append(Target_N72128, "File: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

