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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, commonSeps}, 'CommonSeps':getInstance()),
    put({This, imageStrings}, 'ImageStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66630) -> (get({Target_N66630, '$class'})):start(Target_N66630) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        put({This, widthReductionTextField}, 'JTextField':new()),
        put({This, jLabel5}, 'JLabel':new()),
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, jLabel4}, 'JLabel':new()),
        put({This, jLabel6}, 'JLabel':new()),
        put({This, heightReductionTextField}, 'JTextField':new()),
        put({This, generateJButton}, 'JButton':new()),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, totalFramesJComboBox}, 'JComboBox':new()),
        Size = 70,
        AnimationStringArray2 = array:new((Size - 1), {default, undefined}),
        lists:foreach(fun(Index) ->
            array:set((Index - 1), allbinary_java:to_string(Index), AnimationStringArray2)
        end, lists:seq(1, Size - 1)),
        (get({get({This, totalFramesJComboBox}), '$class'})):setModel(get({This, totalFramesJComboBox}), 'DefaultComboBoxModel':new(AnimationStringArray2)),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, totalAnimationsJComboBox}, 'JComboBox':new()),
        AnimationStringArray = array:new((Size - 1), {default, undefined}),
        lists:foreach(fun(Index) ->
            array:set((Index - 1), allbinary_java:to_string(Index), AnimationStringArray)
        end, lists:seq(1, Size - 1)),
        (get({get({This, totalAnimationsJComboBox}), '$class'})):setModel(get({This, totalAnimationsJComboBox}), 'DefaultComboBoxModel':new(AnimationStringArray)),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, spriteTypeJComboBox}, 'JComboBox':new()),
        (get({get({This, spriteTypeJComboBox}), '$class'})):setModel(get({This, spriteTypeJComboBox}), 'DefaultComboBoxModel':new(array:from_list([get({'SpriteSplitterUtil':getInstance(), 'DIRECTIONAL_ANIMATIONS'}), get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_ANIMATIONS'}), get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_SPRITE'})]))),
        put({This, jLabel7}, 'JLabel':new()),
        put({This, increaseWidthTextField}, 'JTextField':new()),
        put({This, jLabel8}, 'JLabel':new()),
        put({This, increaseHeightTextField}, 'JTextField':new()),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setText(get({This, writeOverOriginalJCheckBox}), "Write Over Original"),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):addActionListener(get({This, writeOverOriginalJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, widthReductionTextField}), '$class'})):setText(get({This, widthReductionTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, widthReductionTextField}), '$class'})):addActionListener(get({This, widthReductionTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel5}), '$class'})):setText(get({This, jLabel5}), "Less Width:"),
        (get({get({This, jLabel4}), '$class'})):setText(get({This, jLabel4}), "Results:"),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N69476) -> (get({Target_N69476, '$class'})):addGroup(Target_N69476, (fun(Target_N69528) -> (get({Target_N69528, '$class'})):addGap(Target_N69528, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N69535) -> (get({Target_N69535, '$class'})):addComponent(Target_N69535, get({This, jLabel4})) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N69623) -> (get({Target_N69623, '$class'})):addGroup(Target_N69623, (fun(Target_N69675) -> (get({Target_N69675, '$class'})):addGap(Target_N69675, 0, 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N69682) -> (get({Target_N69682, '$class'})):addComponent(Target_N69682, get({This, jLabel4})) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, jLabel6}), '$class'})):setText(get({This, jLabel6}), "Less Height:"),
        (get({get({This, heightReductionTextField}), '$class'})):setText(get({This, heightReductionTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Row Total:"),
        (get({get({This, totalFramesJComboBox}), '$class'})):setSelectedIndex(get({This, totalFramesJComboBox}), 1),
        (get({get({This, totalFramesJComboBox}), '$class'})):addActionListener(get({This, totalFramesJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Column Total :"),
        (get({get({This, totalAnimationsJComboBox}), '$class'})):setSelectedIndex(get({This, totalAnimationsJComboBox}), 3),
        (get({get({This, totalAnimationsJComboBox}), '$class'})):addActionListener(get({This, totalAnimationsJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Type:"),
        (get({get({This, spriteTypeJComboBox}), '$class'})):addActionListener(get({This, spriteTypeJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N70553) -> (get({Target_N70553, '$class'})):addGroup(Target_N70553, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70629) -> (get({Target_N70629, '$class'})):addContainerGap(Target_N70629, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70636) -> (get({Target_N70636, '$class'})):addComponent(Target_N70636, get({This, spriteTypeJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 172, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70643) -> (get({Target_N70643, '$class'})):addPreferredGap(Target_N70643, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70650) -> (get({Target_N70650, '$class'})):addComponent(Target_N70650, get({This, jLabel3})) end)((fun(Target_N70657) -> (get({Target_N70657, '$class'})):addPreferredGap(Target_N70657, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70664) -> (get({Target_N70664, '$class'})):addComponent(Target_N70664, get({This, totalAnimationsJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 39, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70671) -> (get({Target_N70671, '$class'})):addPreferredGap(Target_N70671, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70678) -> (get({Target_N70678, '$class'})):addComponent(Target_N70678, get({This, jLabel2})) end)((fun(Target_N70685) -> (get({Target_N70685, '$class'})):addPreferredGap(Target_N70685, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70692) -> (get({Target_N70692, '$class'})):addComponent(Target_N70692, get({This, totalFramesJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 48, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70699) -> (get({Target_N70699, '$class'})):addPreferredGap(Target_N70699, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N70706) -> (get({Target_N70706, '$class'})):addComponent(Target_N70706, get({This, jLabel1})) end)((fun(Target_N70713) -> (get({Target_N70713, '$class'})):addContainerGap(Target_N70713) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N71118) -> (get({Target_N71118, '$class'})):addGroup(Target_N71118, (fun(Target_N71170) -> (get({Target_N71170, '$class'})):addGroup(Target_N71170, (fun(Target_N71238) -> (get({Target_N71238, '$class'})):addComponent(Target_N71238, get({This, spriteTypeJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71245) -> (get({Target_N71245, '$class'})):addComponent(Target_N71245, get({This, jLabel3})) end)((fun(Target_N71252) -> (get({Target_N71252, '$class'})):addComponent(Target_N71252, get({This, totalAnimationsJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71259) -> (get({Target_N71259, '$class'})):addComponent(Target_N71259, get({This, jLabel2})) end)((fun(Target_N71266) -> (get({Target_N71266, '$class'})):addComponent(Target_N71266, get({This, totalFramesJComboBox}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71273) -> (get({Target_N71273, '$class'})):addComponent(Target_N71273, get({This, jLabel1})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))))) end)((fun(Target_N71177) -> (get({Target_N71177, '$class'})):addContainerGap(Target_N71177, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, jLabel7}), '$class'})):setText(get({This, jLabel7}), "More Width:"),
        (get({get({This, increaseWidthTextField}), '$class'})):setText(get({This, increaseWidthTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, increaseWidthTextField}), '$class'})):addActionListener(get({This, increaseWidthTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel8}), '$class'})):setText(get({This, jLabel8}), "More Height:"),
        (get({get({This, increaseHeightTextField}), '$class'})):setText(get({This, increaseHeightTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71906) -> (get({Target_N71906, '$class'})):addGroup(Target_N71906, (fun(Target_N72063) -> (get({Target_N72063, '$class'})):addContainerGap(Target_N72063) end)((fun(Target_N72070) -> (get({Target_N72070, '$class'})):addGroup(Target_N72070, (fun(Target_N72103) -> (get({Target_N72103, '$class'})):addGroup(Target_N72103, (fun(Target_N72222) -> (get({Target_N72222, '$class'})):addGap(Target_N72222, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N72229) -> (get({Target_N72229, '$class'})):addGroup(Target_N72229, (fun(Target_N72254) -> (get({Target_N72254, '$class'})):addGroup(Target_N72254, (fun(Target_N72406) -> (get({Target_N72406, '$class'})):addComponent(Target_N72406, get({This, increaseHeightTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72413) -> (get({Target_N72413, '$class'})):addPreferredGap(Target_N72413, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72420) -> (get({Target_N72420, '$class'})):addComponent(Target_N72420, get({This, jLabel8})) end)((fun(Target_N72427) -> (get({Target_N72427, '$class'})):addPreferredGap(Target_N72427, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72434) -> (get({Target_N72434, '$class'})):addComponent(Target_N72434, get({This, increaseWidthTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72441) -> (get({Target_N72441, '$class'})):addPreferredGap(Target_N72441, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72448) -> (get({Target_N72448, '$class'})):addComponent(Target_N72448, get({This, jLabel7})) end)((fun(Target_N72455) -> (get({Target_N72455, '$class'})):addPreferredGap(Target_N72455, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72462) -> (get({Target_N72462, '$class'})):addComponent(Target_N72462, get({This, heightReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72469) -> (get({Target_N72469, '$class'})):addPreferredGap(Target_N72469, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72476) -> (get({Target_N72476, '$class'})):addComponent(Target_N72476, get({This, jLabel6})) end)((fun(Target_N72483) -> (get({Target_N72483, '$class'})):addPreferredGap(Target_N72483, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72490) -> (get({Target_N72490, '$class'})):addComponent(Target_N72490, get({This, widthReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72497) -> (get({Target_N72497, '$class'})):addPreferredGap(Target_N72497, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72504) -> (get({Target_N72504, '$class'})):addComponent(Target_N72504, get({This, jLabel5})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))))))))))) end)((fun(Target_N72261) -> (get({Target_N72261, '$class'})):addGroup(Target_N72261, (fun(Target_N72313) -> (get({Target_N72313, '$class'})):addComponent(Target_N72313, get({This, generateJButton})) end)((fun(Target_N72320) -> (get({Target_N72320, '$class'})):addPreferredGap(Target_N72320, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72327) -> (get({Target_N72327, '$class'})):addComponent(Target_N72327, get({This, writeOverOriginalJCheckBox})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N72110) -> (get({Target_N72110, '$class'})):addComponent(Target_N72110, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N72077) -> (get({Target_N72077, '$class'})):addContainerGap(Target_N72077) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71913) -> (get({Target_N71913, '$class'})):addGroup(Target_N71913, (fun(Target_N71965) -> (get({Target_N71965, '$class'})):addGap(Target_N71965, 78, 78, 78) end)((fun(Target_N71972) -> (get({Target_N71972, '$class'})):addComponent(Target_N71972, get({This, jPanel2}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 415, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N73025) -> (get({Target_N73025, '$class'})):addGroup(Target_N73025, (fun(Target_N73077) -> (get({Target_N73077, '$class'})):addComponent(Target_N73077, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N73084) -> (get({Target_N73084, '$class'})):addPreferredGap(Target_N73084, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73091) -> (get({Target_N73091, '$class'})):addGroup(Target_N73091, (fun(Target_N73735) -> (get({Target_N73735, '$class'})):addComponent(Target_N73735, get({This, generateJButton})) end)((fun(Target_N73742) -> (get({Target_N73742, '$class'})):addComponent(Target_N73742, get({This, writeOverOriginalJCheckBox})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N73098) -> (get({Target_N73098, '$class'})):addPreferredGap(Target_N73098, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73105) -> (get({Target_N73105, '$class'})):addGroup(Target_N73105, (fun(Target_N73232) -> (get({Target_N73232, '$class'})):addGroup(Target_N73232, (fun(Target_N73498) -> (get({Target_N73498, '$class'})):addComponent(Target_N73498, get({This, heightReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73505) -> (get({Target_N73505, '$class'})):addComponent(Target_N73505, get({This, jLabel6})) end)((fun(Target_N73512) -> (get({Target_N73512, '$class'})):addComponent(Target_N73512, get({This, widthReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73519) -> (get({Target_N73519, '$class'})):addComponent(Target_N73519, get({This, jLabel5})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N73239) -> (get({Target_N73239, '$class'})):addGroup(Target_N73239, (fun(Target_N73291) -> (get({Target_N73291, '$class'})):addComponent(Target_N73291, get({This, increaseHeightTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73298) -> (get({Target_N73298, '$class'})):addComponent(Target_N73298, get({This, jLabel8})) end)((fun(Target_N73305) -> (get({Target_N73305, '$class'})):addComponent(Target_N73305, get({This, increaseWidthTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73312) -> (get({Target_N73312, '$class'})):addComponent(Target_N73312, get({This, jLabel7})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N73112) -> (get({Target_N73112, '$class'})):addPreferredGap(Target_N73112, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N73119) -> (get({Target_N73119, '$class'})):addComponent(Target_N73119, get({This, jPanel2}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

spriteTypeJComboBoxActionPerformed(This, Evt) ->
        SpriteSplitterUtil = 'SpriteSplitterUtil':getInstance(),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), array:get((get({get({This, spriteTypeJComboBox}), '$class'})):getSelectedIndex(get({This, spriteTypeJComboBox})), get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), array:get(((get({get({This, spriteTypeJComboBox}), '$class'})):getSelectedIndex(get({This, spriteTypeJComboBox})) + 1), get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))).

totalAnimationsJComboBoxActionPerformed(This, Evt) ->
        ok.

totalFramesJComboBoxActionPerformed(This, Evt) ->
        ok.

widthReductionTextFieldActionPerformed(This, Evt) ->
        ok.

increaseWidthTextFieldActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'VISIT'}), This, get({get({This, commonStrings}), 'VISIT'})),
        put({This, result}, GeneratedBufferedImage),
        (fun(Target_N75322) -> (get({Target_N75322, '$class'})):repaint(Target_N75322) end)((get({This, '$class'})):getParent(This)),
        put({local, file}, array:get(Index, (get({get({This, imageProcessorInput}), '$class'})):getFiles(get({This, imageProcessorInput})))),
        case (not (get({get({This, writeOverOriginalJCheckBox}), '$class'})):isSelected(get({This, writeOverOriginalJCheckBox}))) of
            true ->
            put({local, filePath}, (get({get({local, file}), '$class'})):getAbsolutePath(get({local, file}))),
            ExtensionIndex = allbinary_java:index_of(get({local, filePath}), get({get({This, imageStrings}), 'PNG_EXTENSION'})),
            put({local, filePath}, (fun(Target_N75562) -> (get({Target_N75562, '$class'})):toString(Target_N75562) end)((fun(Target_N75569) -> (get({Target_N75569, '$class'})):append(Target_N75569, get({get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N75576) -> (get({Target_N75576, '$class'})):append(Target_N75576, Name) end)((fun(Target_N75583) -> (get({Target_N75583, '$class'})):append(Target_N75583, get({get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N75590) -> (get({Target_N75590, '$class'})):append(Target_N75590, string:slice(get({local, filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            put({local, file}, 'JavaFile':new(get({local, filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(get({This, result}), get({get({This, imageStrings}), 'PNG'}), get({local, file})),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N75872) -> (get({Target_N75872, '$class'})):toString(Target_N75872) end)((fun(Target_N75879) -> (get({Target_N75879, '$class'})):appendboolean(Target_N75879, IsWritten) end)((fun(Target_N75886) -> (get({Target_N75886, '$class'})):append(Target_N75886, " Wrote: ") end)((fun(Target_N75893) -> (get({Target_N75893, '$class'})):append(Target_N75893, (fun(Target_N75929) -> (get({Target_N75929, '$class'})):toString(Target_N75929, get({local, file})) end)('StringUtil':getInstance())) end)((fun(Target_N75900) -> (get({Target_N75900, '$class'})):append(Target_N75900, "File: ") end)('StringMaker':new()))))), This, get({get({This, commonStrings}), 'RUN'}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

