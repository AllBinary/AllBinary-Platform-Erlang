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
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.SpriteSplitterUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('SpriteSplitterImageJPanel').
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
    allbinary_java:init_field(This, increaseHeightTextField, undefined),
    allbinary_java:init_field(This, increaseWidthTextField, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jLabel7, undefined),
    allbinary_java:init_field(This, jLabel8, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, spriteTypeJComboBox, undefined),
    allbinary_java:init_field(This, totalAnimationsJComboBox, undefined),
    allbinary_java:init_field(This, totalFramesJComboBox, undefined),
    allbinary_java:init_field(This, widthReductionTextField, undefined),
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
        (fun(Target_N66630) -> (erlang:get({Target_N66630, '$class'})):start(Target_N66630) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, widthReductionTextField}, 'JTextField':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField}, 'JTextField':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, totalFramesJComboBox}, 'JComboBox':new()),
        Size = 70,
        erlang:put({local, ?MODULE, 'N67491', animationStringArray2}, array:new((Size - 1), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67491', animationStringArray2}, array:set((Index - 1), allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N67491', animationStringArray2})))
        end, lists:seq(1, Size - 1)),
        (fun(Target_N68297) -> (erlang:get({Target_N68297, '$class'})):setModel(Target_N68297, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N67491', animationStringArray2}))) end)(erlang:get({This, totalFramesJComboBox})),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, totalAnimationsJComboBox}, 'JComboBox':new()),
        erlang:put({local, ?MODULE, 'N67491', animationStringArray}, array:new((Size - 1), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67491', animationStringArray}, array:set((Index - 1), allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N67491', animationStringArray})))
        end, lists:seq(1, Size - 1)),
        (fun(Target_N68628) -> (erlang:get({Target_N68628, '$class'})):setModel(Target_N68628, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N67491', animationStringArray}))) end)(erlang:get({This, totalAnimationsJComboBox})),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, spriteTypeJComboBox}, 'JComboBox':new()),
        (fun(Target_N68745) -> (erlang:get({Target_N68745, '$class'})):setModel(Target_N68745, 'DefaultComboBoxModel':new(array:from_list([erlang:get({'SpriteSplitterUtil':getInstance(), 'DIRECTIONAL_ANIMATIONS'}), erlang:get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_ANIMATIONS'}), erlang:get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_SPRITE'})]))) end)(erlang:get({This, spriteTypeJComboBox})),
        erlang:put({This, jLabel7}, 'JLabel':new()),
        erlang:put({This, increaseWidthTextField}, 'JTextField':new()),
        erlang:put({This, jLabel8}, 'JLabel':new()),
        erlang:put({This, increaseHeightTextField}, 'JTextField':new()),
        (fun(Target_N69014) -> (erlang:get({Target_N69014, '$class'})):setText(Target_N69014, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N69044) -> (erlang:get({Target_N69044, '$class'})):addActionListener(Target_N69044, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N69153) -> (erlang:get({Target_N69153, '$class'})):setText(Target_N69153, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N69203) -> (erlang:get({Target_N69203, '$class'})):addActionListener(Target_N69203, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N69312) -> (erlang:get({Target_N69312, '$class'})):setText(Target_N69312, "Less Width:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N69342) -> (erlang:get({Target_N69342, '$class'})):setText(Target_N69342, "Results:") end)(erlang:get({This, jLabel4})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N69425) -> (erlang:get({Target_N69425, '$class'})):setLayout(Target_N69425, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N69476) -> (erlang:get({Target_N69476, '$class'})):addGroup(Target_N69476, (fun(Target_N69528) -> (erlang:get({Target_N69528, '$class'})):addGap(Target_N69528, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N69535) -> (erlang:get({Target_N69535, '$class'})):addComponent(Target_N69535, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):addGroup(Target_N69623, (fun(Target_N69675) -> (erlang:get({Target_N69675, '$class'})):addGap(Target_N69675, 0, 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N69682) -> (erlang:get({Target_N69682, '$class'})):addComponent(Target_N69682, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N69753) -> (erlang:get({Target_N69753, '$class'})):setText(Target_N69753, "Less Height:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N69783) -> (erlang:get({Target_N69783, '$class'})):setText(Target_N69783, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField})),
        (fun(Target_N69833) -> (erlang:get({Target_N69833, '$class'})):setText(Target_N69833, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N69863) -> (erlang:get({Target_N69863, '$class'})):addActionListener(Target_N69863, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        (fun(Target_N69972) -> (erlang:get({Target_N69972, '$class'})):setText(Target_N69972, "Row Total:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N70002) -> (erlang:get({Target_N70002, '$class'})):setSelectedIndex(Target_N70002, 1) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):addActionListener(Target_N70032, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N70141) -> (erlang:get({Target_N70141, '$class'})):setText(Target_N70141, "Column Total :") end)(erlang:get({This, jLabel2})),
        (fun(Target_N70171) -> (erlang:get({Target_N70171, '$class'})):setSelectedIndex(Target_N70171, 3) end)(erlang:get({This, totalAnimationsJComboBox})),
        (fun(Target_N70201) -> (erlang:get({Target_N70201, '$class'})):addActionListener(Target_N70201, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, totalAnimationsJComboBox})),
        (fun(Target_N70310) -> (erlang:get({Target_N70310, '$class'})):setText(Target_N70310, "Type:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N70340) -> (erlang:get({Target_N70340, '$class'})):addActionListener(Target_N70340, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, spriteTypeJComboBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N70502) -> (erlang:get({Target_N70502, '$class'})):setLayout(Target_N70502, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N70553) -> (erlang:get({Target_N70553, '$class'})):addGroup(Target_N70553, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70629) -> (erlang:get({Target_N70629, '$class'})):addContainerGap(Target_N70629, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70636) -> (erlang:get({Target_N70636, '$class'})):addComponent(Target_N70636, erlang:get({This, spriteTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 172, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70643) -> (erlang:get({Target_N70643, '$class'})):addPreferredGap(Target_N70643, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70650) -> (erlang:get({Target_N70650, '$class'})):addComponent(Target_N70650, erlang:get({This, jLabel3})) end)((fun(Target_N70657) -> (erlang:get({Target_N70657, '$class'})):addPreferredGap(Target_N70657, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70664) -> (erlang:get({Target_N70664, '$class'})):addComponent(Target_N70664, erlang:get({This, totalAnimationsJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 39, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70671) -> (erlang:get({Target_N70671, '$class'})):addPreferredGap(Target_N70671, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70678) -> (erlang:get({Target_N70678, '$class'})):addComponent(Target_N70678, erlang:get({This, jLabel2})) end)((fun(Target_N70685) -> (erlang:get({Target_N70685, '$class'})):addPreferredGap(Target_N70685, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70692) -> (erlang:get({Target_N70692, '$class'})):addComponent(Target_N70692, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 48, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70699) -> (erlang:get({Target_N70699, '$class'})):addPreferredGap(Target_N70699, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70706) -> (erlang:get({Target_N70706, '$class'})):addComponent(Target_N70706, erlang:get({This, jLabel1})) end)((fun(Target_N70713) -> (erlang:get({Target_N70713, '$class'})):addContainerGap(Target_N70713) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N71118) -> (erlang:get({Target_N71118, '$class'})):addGroup(Target_N71118, (fun(Target_N71170) -> (erlang:get({Target_N71170, '$class'})):addGroup(Target_N71170, (fun(Target_N71238) -> (erlang:get({Target_N71238, '$class'})):addComponent(Target_N71238, erlang:get({This, spriteTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71245) -> (erlang:get({Target_N71245, '$class'})):addComponent(Target_N71245, erlang:get({This, jLabel3})) end)((fun(Target_N71252) -> (erlang:get({Target_N71252, '$class'})):addComponent(Target_N71252, erlang:get({This, totalAnimationsJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71259) -> (erlang:get({Target_N71259, '$class'})):addComponent(Target_N71259, erlang:get({This, jLabel2})) end)((fun(Target_N71266) -> (erlang:get({Target_N71266, '$class'})):addComponent(Target_N71266, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71273) -> (erlang:get({Target_N71273, '$class'})):addComponent(Target_N71273, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))))) end)((fun(Target_N71177) -> (erlang:get({Target_N71177, '$class'})):addContainerGap(Target_N71177, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N71549) -> (erlang:get({Target_N71549, '$class'})):setText(Target_N71549, "More Width:") end)(erlang:get({This, jLabel7})),
        (fun(Target_N71579) -> (erlang:get({Target_N71579, '$class'})):setText(Target_N71579, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, increaseWidthTextField})),
        (fun(Target_N71629) -> (erlang:get({Target_N71629, '$class'})):addActionListener(Target_N71629, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, increaseWidthTextField})),
        (fun(Target_N71738) -> (erlang:get({Target_N71738, '$class'})):setText(Target_N71738, "More Height:") end)(erlang:get({This, jLabel8})),
        (fun(Target_N71768) -> (erlang:get({Target_N71768, '$class'})):setText(Target_N71768, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, increaseHeightTextField})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71906) -> (erlang:get({Target_N71906, '$class'})):addGroup(Target_N71906, (fun(Target_N72063) -> (erlang:get({Target_N72063, '$class'})):addContainerGap(Target_N72063) end)((fun(Target_N72070) -> (erlang:get({Target_N72070, '$class'})):addGroup(Target_N72070, (fun(Target_N72103) -> (erlang:get({Target_N72103, '$class'})):addGroup(Target_N72103, (fun(Target_N72222) -> (erlang:get({Target_N72222, '$class'})):addGap(Target_N72222, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N72229) -> (erlang:get({Target_N72229, '$class'})):addGroup(Target_N72229, (fun(Target_N72254) -> (erlang:get({Target_N72254, '$class'})):addGroup(Target_N72254, (fun(Target_N72406) -> (erlang:get({Target_N72406, '$class'})):addComponent(Target_N72406, erlang:get({This, increaseHeightTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72413) -> (erlang:get({Target_N72413, '$class'})):addPreferredGap(Target_N72413, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72420) -> (erlang:get({Target_N72420, '$class'})):addComponent(Target_N72420, erlang:get({This, jLabel8})) end)((fun(Target_N72427) -> (erlang:get({Target_N72427, '$class'})):addPreferredGap(Target_N72427, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72434) -> (erlang:get({Target_N72434, '$class'})):addComponent(Target_N72434, erlang:get({This, increaseWidthTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72441) -> (erlang:get({Target_N72441, '$class'})):addPreferredGap(Target_N72441, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72448) -> (erlang:get({Target_N72448, '$class'})):addComponent(Target_N72448, erlang:get({This, jLabel7})) end)((fun(Target_N72455) -> (erlang:get({Target_N72455, '$class'})):addPreferredGap(Target_N72455, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72462) -> (erlang:get({Target_N72462, '$class'})):addComponent(Target_N72462, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72469) -> (erlang:get({Target_N72469, '$class'})):addPreferredGap(Target_N72469, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72476) -> (erlang:get({Target_N72476, '$class'})):addComponent(Target_N72476, erlang:get({This, jLabel6})) end)((fun(Target_N72483) -> (erlang:get({Target_N72483, '$class'})):addPreferredGap(Target_N72483, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72490) -> (erlang:get({Target_N72490, '$class'})):addComponent(Target_N72490, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72497) -> (erlang:get({Target_N72497, '$class'})):addPreferredGap(Target_N72497, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72504) -> (erlang:get({Target_N72504, '$class'})):addComponent(Target_N72504, erlang:get({This, jLabel5})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))))))))))) end)((fun(Target_N72261) -> (erlang:get({Target_N72261, '$class'})):addGroup(Target_N72261, (fun(Target_N72313) -> (erlang:get({Target_N72313, '$class'})):addComponent(Target_N72313, erlang:get({This, generateJButton})) end)((fun(Target_N72320) -> (erlang:get({Target_N72320, '$class'})):addPreferredGap(Target_N72320, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72327) -> (erlang:get({Target_N72327, '$class'})):addComponent(Target_N72327, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N72110) -> (erlang:get({Target_N72110, '$class'})):addComponent(Target_N72110, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72077) -> (erlang:get({Target_N72077, '$class'})):addContainerGap(Target_N72077) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71913) -> (erlang:get({Target_N71913, '$class'})):addGroup(Target_N71913, (fun(Target_N71965) -> (erlang:get({Target_N71965, '$class'})):addGap(Target_N71965, 78, 78, 78) end)((fun(Target_N71972) -> (erlang:get({Target_N71972, '$class'})):addComponent(Target_N71972, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 415, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73025) -> (erlang:get({Target_N73025, '$class'})):addGroup(Target_N73025, (fun(Target_N73077) -> (erlang:get({Target_N73077, '$class'})):addComponent(Target_N73077, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N73084) -> (erlang:get({Target_N73084, '$class'})):addPreferredGap(Target_N73084, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73091) -> (erlang:get({Target_N73091, '$class'})):addGroup(Target_N73091, (fun(Target_N73735) -> (erlang:get({Target_N73735, '$class'})):addComponent(Target_N73735, erlang:get({This, generateJButton})) end)((fun(Target_N73742) -> (erlang:get({Target_N73742, '$class'})):addComponent(Target_N73742, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73098) -> (erlang:get({Target_N73098, '$class'})):addPreferredGap(Target_N73098, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73105) -> (erlang:get({Target_N73105, '$class'})):addGroup(Target_N73105, (fun(Target_N73232) -> (erlang:get({Target_N73232, '$class'})):addGroup(Target_N73232, (fun(Target_N73498) -> (erlang:get({Target_N73498, '$class'})):addComponent(Target_N73498, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73505) -> (erlang:get({Target_N73505, '$class'})):addComponent(Target_N73505, erlang:get({This, jLabel6})) end)((fun(Target_N73512) -> (erlang:get({Target_N73512, '$class'})):addComponent(Target_N73512, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73519) -> (erlang:get({Target_N73519, '$class'})):addComponent(Target_N73519, erlang:get({This, jLabel5})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N73239) -> (erlang:get({Target_N73239, '$class'})):addGroup(Target_N73239, (fun(Target_N73291) -> (erlang:get({Target_N73291, '$class'})):addComponent(Target_N73291, erlang:get({This, increaseHeightTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73298) -> (erlang:get({Target_N73298, '$class'})):addComponent(Target_N73298, erlang:get({This, jLabel8})) end)((fun(Target_N73305) -> (erlang:get({Target_N73305, '$class'})):addComponent(Target_N73305, erlang:get({This, increaseWidthTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73312) -> (erlang:get({Target_N73312, '$class'})):addComponent(Target_N73312, erlang:get({This, jLabel7})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N73112) -> (erlang:get({Target_N73112, '$class'})):addPreferredGap(Target_N73112, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73119) -> (erlang:get({Target_N73119, '$class'})):addComponent(Target_N73119, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

spriteTypeJComboBoxActionPerformed(This, Evt) ->
        SpriteSplitterUtil = 'SpriteSplitterUtil':getInstance(),
        (fun(Target_N74130) -> (erlang:get({Target_N74130, '$class'})):setText(Target_N74130, array:get((fun(Target_N74153) -> (erlang:get({Target_N74153, '$class'})):getSelectedIndex(Target_N74153) end)(erlang:get({This, spriteTypeJComboBox})), erlang:get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))) end)(erlang:get({This, jLabel1})),
        (fun(Target_N74195) -> (erlang:get({Target_N74195, '$class'})):setText(Target_N74195, array:get(((fun(Target_N74222) -> (erlang:get({Target_N74222, '$class'})):getSelectedIndex(Target_N74222) end)(erlang:get({This, spriteTypeJComboBox})) + 1), erlang:get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))) end)(erlang:get({This, jLabel2})).

totalAnimationsJComboBoxActionPerformed(This, Evt) ->
        ok.

totalFramesJComboBoxActionPerformed(This, Evt) ->
        ok.

widthReductionTextFieldActionPerformed(This, Evt) ->
        ok.

increaseWidthTextFieldActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        (fun(Target_N75227) -> (erlang:get({Target_N75227, '$class'})):putF(Target_N75227, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, result}, GeneratedBufferedImage),
        (fun(Target_N75322) -> (erlang:get({Target_N75322, '$class'})):repaint(Target_N75322) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N75216', file}, array:get(Index, (fun(Target_N75368) -> (erlang:get({Target_N75368, '$class'})):getFiles(Target_N75368) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N75411) -> (erlang:get({Target_N75411, '$class'})):isSelected(Target_N75411) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N75216', filePath}, (fun(Target_N75447) -> (erlang:get({Target_N75447, '$class'})):getAbsolutePath(Target_N75447) end)(erlang:get({local, ?MODULE, 'N75216', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N75216', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N75216', filePath}, (fun(Target_N75562) -> (erlang:get({Target_N75562, '$class'})):toString(Target_N75562) end)((fun(Target_N75569) -> (erlang:get({Target_N75569, '$class'})):append(Target_N75569, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N75576) -> (erlang:get({Target_N75576, '$class'})):append(Target_N75576, Name) end)((fun(Target_N75583) -> (erlang:get({Target_N75583, '$class'})):append(Target_N75583, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N75590) -> (erlang:get({Target_N75590, '$class'})):append(Target_N75590, string:slice(erlang:get({local, ?MODULE, 'N75216', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N75216', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N75216', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N75216', file})),
        (fun(Target_N75852) -> (erlang:get({Target_N75852, '$class'})):putF(Target_N75852, (fun(Target_N75872) -> (erlang:get({Target_N75872, '$class'})):toString(Target_N75872) end)((fun(Target_N75879) -> (erlang:get({Target_N75879, '$class'})):appendboolean(Target_N75879, IsWritten) end)((fun(Target_N75886) -> (erlang:get({Target_N75886, '$class'})):append(Target_N75886, " Wrote: ") end)((fun(Target_N75893) -> (erlang:get({Target_N75893, '$class'})):append(Target_N75893, (fun(Target_N75929) -> (erlang:get({Target_N75929, '$class'})):toString(Target_N75929, erlang:get({local, ?MODULE, 'N75216', file})) end)('StringUtil':getInstance())) end)((fun(Target_N75900) -> (erlang:get({Target_N75900, '$class'})):append(Target_N75900, "File: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

