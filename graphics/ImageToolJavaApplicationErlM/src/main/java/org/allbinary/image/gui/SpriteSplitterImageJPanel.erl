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
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_process_1
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_3
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_4
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_5
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_6
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_7
% import org.allbinary.image.gui.SpriteSplitterImageJPanel.SpriteSplitterImageJPanel_Anon_initComponents_8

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
        (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):start(Target_N66828) end)('SpriteSplitterImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, widthReductionTextField}, 'JTextField':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, jPanel1}, 'SpriteSplitterImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField}, 'JTextField':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, totalFramesJComboBox}, 'JComboBox':new()),
        Size = 70,
        erlang:put({local, ?MODULE, 'N66869', animationStringArray2}, array:new((Size - 1), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66869', animationStringArray2}, array:set((Index - 1), allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66869', animationStringArray2})))
        end, lists:seq(1, Size - 1)),
        (fun(Target_N67485) -> (erlang:get({Target_N67485, '$class'})):setModel(Target_N67485, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N66869', animationStringArray2}))) end)(erlang:get({This, totalFramesJComboBox})),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, totalAnimationsJComboBox}, 'JComboBox':new()),
        erlang:put({local, ?MODULE, 'N66869', animationStringArray}, array:new((Size - 1), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66869', animationStringArray}, array:set((Index - 1), allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66869', animationStringArray})))
        end, lists:seq(1, Size - 1)),
        (fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):setModel(Target_N67816, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N66869', animationStringArray}))) end)(erlang:get({This, totalAnimationsJComboBox})),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, spriteTypeJComboBox}, 'JComboBox':new()),
        (fun(Target_N67933) -> (erlang:get({Target_N67933, '$class'})):setModel(Target_N67933, 'DefaultComboBoxModel':new(array:from_list([erlang:get({'SpriteSplitterUtil':getInstance(), 'DIRECTIONAL_ANIMATIONS'}), erlang:get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_ANIMATIONS'}), erlang:get({'SpriteSplitterUtil':getInstance(), 'HORIZONTAL_SPRITE'})]))) end)(erlang:get({This, spriteTypeJComboBox})),
        erlang:put({This, jLabel7}, 'JLabel':new()),
        erlang:put({This, increaseWidthTextField}, 'JTextField':new()),
        erlang:put({This, jLabel8}, 'JLabel':new()),
        erlang:put({This, increaseHeightTextField}, 'JTextField':new()),
        (fun(Target_N68202) -> (erlang:get({Target_N68202, '$class'})):setText(Target_N68202, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N68232) -> (erlang:get({Target_N68232, '$class'})):addActionListener(Target_N68232, 'SpriteSplitterImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N68273) -> (erlang:get({Target_N68273, '$class'})):setText(Target_N68273, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):addActionListener(Target_N68323, 'SpriteSplitterImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N68364) -> (erlang:get({Target_N68364, '$class'})):setText(Target_N68364, "Less Width:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N68394) -> (erlang:get({Target_N68394, '$class'})):setText(Target_N68394, "Results:") end)(erlang:get({This, jLabel4})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N68477) -> (erlang:get({Target_N68477, '$class'})):setLayout(Target_N68477, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68528) -> (erlang:get({Target_N68528, '$class'})):addGroup(Target_N68528, (fun(Target_N68580) -> (erlang:get({Target_N68580, '$class'})):addGap(Target_N68580, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N68587) -> (erlang:get({Target_N68587, '$class'})):addComponent(Target_N68587, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68675) -> (erlang:get({Target_N68675, '$class'})):addGroup(Target_N68675, (fun(Target_N68727) -> (erlang:get({Target_N68727, '$class'})):addGap(Target_N68727, 0, 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N68734) -> (erlang:get({Target_N68734, '$class'})):addComponent(Target_N68734, erlang:get({This, jLabel4})) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout)))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N68805) -> (erlang:get({Target_N68805, '$class'})):setText(Target_N68805, "Less Height:") end)(erlang:get({This, jLabel6})),
        (fun(Target_N68835) -> (erlang:get({Target_N68835, '$class'})):setText(Target_N68835, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField})),
        (fun(Target_N68885) -> (erlang:get({Target_N68885, '$class'})):setText(Target_N68885, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N68915) -> (erlang:get({Target_N68915, '$class'})):addActionListener(Target_N68915, 'SpriteSplitterImageJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, generateJButton})),
        (fun(Target_N68956) -> (erlang:get({Target_N68956, '$class'})):setText(Target_N68956, "Row Total:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N68986) -> (erlang:get({Target_N68986, '$class'})):setSelectedIndex(Target_N68986, 1) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N69016) -> (erlang:get({Target_N69016, '$class'})):addActionListener(Target_N69016, 'SpriteSplitterImageJPanel_Anon_initComponents_5':new(This)) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N69057) -> (erlang:get({Target_N69057, '$class'})):setText(Target_N69057, "Column Total :") end)(erlang:get({This, jLabel2})),
        (fun(Target_N69087) -> (erlang:get({Target_N69087, '$class'})):setSelectedIndex(Target_N69087, 3) end)(erlang:get({This, totalAnimationsJComboBox})),
        (fun(Target_N69117) -> (erlang:get({Target_N69117, '$class'})):addActionListener(Target_N69117, 'SpriteSplitterImageJPanel_Anon_initComponents_6':new(This)) end)(erlang:get({This, totalAnimationsJComboBox})),
        (fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):setText(Target_N69158, "Type:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N69188) -> (erlang:get({Target_N69188, '$class'})):addActionListener(Target_N69188, 'SpriteSplitterImageJPanel_Anon_initComponents_7':new(This)) end)(erlang:get({This, spriteTypeJComboBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N69282) -> (erlang:get({Target_N69282, '$class'})):setLayout(Target_N69282, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69333) -> (erlang:get({Target_N69333, '$class'})):addGroup(Target_N69333, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N69409) -> (erlang:get({Target_N69409, '$class'})):addContainerGap(Target_N69409, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69416) -> (erlang:get({Target_N69416, '$class'})):addComponent(Target_N69416, erlang:get({This, spriteTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 172, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69423) -> (erlang:get({Target_N69423, '$class'})):addPreferredGap(Target_N69423, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69430) -> (erlang:get({Target_N69430, '$class'})):addComponent(Target_N69430, erlang:get({This, jLabel3})) end)((fun(Target_N69437) -> (erlang:get({Target_N69437, '$class'})):addPreferredGap(Target_N69437, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69444) -> (erlang:get({Target_N69444, '$class'})):addComponent(Target_N69444, erlang:get({This, totalAnimationsJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 39, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69451) -> (erlang:get({Target_N69451, '$class'})):addPreferredGap(Target_N69451, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69458) -> (erlang:get({Target_N69458, '$class'})):addComponent(Target_N69458, erlang:get({This, jLabel2})) end)((fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):addPreferredGap(Target_N69465, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69472) -> (erlang:get({Target_N69472, '$class'})):addComponent(Target_N69472, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 48, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69479) -> (erlang:get({Target_N69479, '$class'})):addPreferredGap(Target_N69479, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69486) -> (erlang:get({Target_N69486, '$class'})):addComponent(Target_N69486, erlang:get({This, jLabel1})) end)((fun(Target_N69493) -> (erlang:get({Target_N69493, '$class'})):addContainerGap(Target_N69493) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N69898) -> (erlang:get({Target_N69898, '$class'})):addGroup(Target_N69898, (fun(Target_N69950) -> (erlang:get({Target_N69950, '$class'})):addGroup(Target_N69950, (fun(Target_N70018) -> (erlang:get({Target_N70018, '$class'})):addComponent(Target_N70018, erlang:get({This, spriteTypeJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70025) -> (erlang:get({Target_N70025, '$class'})):addComponent(Target_N70025, erlang:get({This, jLabel3})) end)((fun(Target_N70032) -> (erlang:get({Target_N70032, '$class'})):addComponent(Target_N70032, erlang:get({This, totalAnimationsJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70039) -> (erlang:get({Target_N70039, '$class'})):addComponent(Target_N70039, erlang:get({This, jLabel2})) end)((fun(Target_N70046) -> (erlang:get({Target_N70046, '$class'})):addComponent(Target_N70046, erlang:get({This, totalFramesJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70053) -> (erlang:get({Target_N70053, '$class'})):addComponent(Target_N70053, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))))) end)((fun(Target_N69957) -> (erlang:get({Target_N69957, '$class'})):addContainerGap(Target_N69957, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):setText(Target_N70329, "More Width:") end)(erlang:get({This, jLabel7})),
        (fun(Target_N70359) -> (erlang:get({Target_N70359, '$class'})):setText(Target_N70359, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, increaseWidthTextField})),
        (fun(Target_N70409) -> (erlang:get({Target_N70409, '$class'})):addActionListener(Target_N70409, 'SpriteSplitterImageJPanel_Anon_initComponents_8':new(This)) end)(erlang:get({This, increaseWidthTextField})),
        (fun(Target_N70450) -> (erlang:get({Target_N70450, '$class'})):setText(Target_N70450, "More Height:") end)(erlang:get({This, jLabel8})),
        (fun(Target_N70480) -> (erlang:get({Target_N70480, '$class'})):setText(Target_N70480, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, increaseHeightTextField})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70618) -> (erlang:get({Target_N70618, '$class'})):addGroup(Target_N70618, (fun(Target_N70775) -> (erlang:get({Target_N70775, '$class'})):addContainerGap(Target_N70775) end)((fun(Target_N70782) -> (erlang:get({Target_N70782, '$class'})):addGroup(Target_N70782, (fun(Target_N70815) -> (erlang:get({Target_N70815, '$class'})):addGroup(Target_N70815, (fun(Target_N70934) -> (erlang:get({Target_N70934, '$class'})):addGap(Target_N70934, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N70941) -> (erlang:get({Target_N70941, '$class'})):addGroup(Target_N70941, (fun(Target_N70966) -> (erlang:get({Target_N70966, '$class'})):addGroup(Target_N70966, (fun(Target_N71118) -> (erlang:get({Target_N71118, '$class'})):addComponent(Target_N71118, erlang:get({This, increaseHeightTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71125) -> (erlang:get({Target_N71125, '$class'})):addPreferredGap(Target_N71125, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71132) -> (erlang:get({Target_N71132, '$class'})):addComponent(Target_N71132, erlang:get({This, jLabel8})) end)((fun(Target_N71139) -> (erlang:get({Target_N71139, '$class'})):addPreferredGap(Target_N71139, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71146) -> (erlang:get({Target_N71146, '$class'})):addComponent(Target_N71146, erlang:get({This, increaseWidthTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71153) -> (erlang:get({Target_N71153, '$class'})):addPreferredGap(Target_N71153, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71160) -> (erlang:get({Target_N71160, '$class'})):addComponent(Target_N71160, erlang:get({This, jLabel7})) end)((fun(Target_N71167) -> (erlang:get({Target_N71167, '$class'})):addPreferredGap(Target_N71167, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71174) -> (erlang:get({Target_N71174, '$class'})):addComponent(Target_N71174, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71181) -> (erlang:get({Target_N71181, '$class'})):addPreferredGap(Target_N71181, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71188) -> (erlang:get({Target_N71188, '$class'})):addComponent(Target_N71188, erlang:get({This, jLabel6})) end)((fun(Target_N71195) -> (erlang:get({Target_N71195, '$class'})):addPreferredGap(Target_N71195, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71202) -> (erlang:get({Target_N71202, '$class'})):addComponent(Target_N71202, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71209) -> (erlang:get({Target_N71209, '$class'})):addPreferredGap(Target_N71209, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71216) -> (erlang:get({Target_N71216, '$class'})):addComponent(Target_N71216, erlang:get({This, jLabel5})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))))))))))) end)((fun(Target_N70973) -> (erlang:get({Target_N70973, '$class'})):addGroup(Target_N70973, (fun(Target_N71025) -> (erlang:get({Target_N71025, '$class'})):addComponent(Target_N71025, erlang:get({This, generateJButton})) end)((fun(Target_N71032) -> (erlang:get({Target_N71032, '$class'})):addPreferredGap(Target_N71032, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71039) -> (erlang:get({Target_N71039, '$class'})):addComponent(Target_N71039, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70822) -> (erlang:get({Target_N70822, '$class'})):addComponent(Target_N70822, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N70789) -> (erlang:get({Target_N70789, '$class'})):addContainerGap(Target_N70789) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):addGroup(Target_N70625, (fun(Target_N70677) -> (erlang:get({Target_N70677, '$class'})):addGap(Target_N70677, 78, 78, 78) end)((fun(Target_N70684) -> (erlang:get({Target_N70684, '$class'})):addComponent(Target_N70684, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 415, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71737) -> (erlang:get({Target_N71737, '$class'})):addGroup(Target_N71737, (fun(Target_N71789) -> (erlang:get({Target_N71789, '$class'})):addComponent(Target_N71789, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71796) -> (erlang:get({Target_N71796, '$class'})):addPreferredGap(Target_N71796, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71803) -> (erlang:get({Target_N71803, '$class'})):addGroup(Target_N71803, (fun(Target_N72447) -> (erlang:get({Target_N72447, '$class'})):addComponent(Target_N72447, erlang:get({This, generateJButton})) end)((fun(Target_N72454) -> (erlang:get({Target_N72454, '$class'})):addComponent(Target_N72454, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N71810) -> (erlang:get({Target_N71810, '$class'})):addPreferredGap(Target_N71810, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71817) -> (erlang:get({Target_N71817, '$class'})):addGroup(Target_N71817, (fun(Target_N71944) -> (erlang:get({Target_N71944, '$class'})):addGroup(Target_N71944, (fun(Target_N72210) -> (erlang:get({Target_N72210, '$class'})):addComponent(Target_N72210, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72217) -> (erlang:get({Target_N72217, '$class'})):addComponent(Target_N72217, erlang:get({This, jLabel6})) end)((fun(Target_N72224) -> (erlang:get({Target_N72224, '$class'})):addComponent(Target_N72224, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72231) -> (erlang:get({Target_N72231, '$class'})):addComponent(Target_N72231, erlang:get({This, jLabel5})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N71951) -> (erlang:get({Target_N71951, '$class'})):addGroup(Target_N71951, (fun(Target_N72003) -> (erlang:get({Target_N72003, '$class'})):addComponent(Target_N72003, erlang:get({This, increaseHeightTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72010) -> (erlang:get({Target_N72010, '$class'})):addComponent(Target_N72010, erlang:get({This, jLabel8})) end)((fun(Target_N72017) -> (erlang:get({Target_N72017, '$class'})):addComponent(Target_N72017, erlang:get({This, increaseWidthTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72024) -> (erlang:get({Target_N72024, '$class'})):addComponent(Target_N72024, erlang:get({This, jLabel7})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N71824) -> (erlang:get({Target_N71824, '$class'})):addPreferredGap(Target_N71824, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71831) -> (erlang:get({Target_N71831, '$class'})):addComponent(Target_N71831, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

spriteTypeJComboBoxActionPerformed(This, Evt) ->
        SpriteSplitterUtil = 'SpriteSplitterUtil':getInstance(),
        (fun(Target_N72842) -> (erlang:get({Target_N72842, '$class'})):setText(Target_N72842, array:get((fun(Target_N72865) -> (erlang:get({Target_N72865, '$class'})):getSelectedIndex(Target_N72865) end)(erlang:get({This, spriteTypeJComboBox})), erlang:get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))) end)(erlang:get({This, jLabel1})),
        (fun(Target_N72907) -> (erlang:get({Target_N72907, '$class'})):setText(Target_N72907, array:get(((fun(Target_N72934) -> (erlang:get({Target_N72934, '$class'})):getSelectedIndex(Target_N72934) end)(erlang:get({This, spriteTypeJComboBox})) + 1), erlang:get({SpriteSplitterUtil, 'ANIMATIONS_LABELS'}))) end)(erlang:get({This, jLabel2})).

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
        (fun(Target_N73939) -> (erlang:get({Target_N73939, '$class'})):putF(Target_N73939, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, result}, GeneratedBufferedImage),
        (fun(Target_N74034) -> (erlang:get({Target_N74034, '$class'})):repaint(Target_N74034) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N73928', file}, array:get(Index, (fun(Target_N74080) -> (erlang:get({Target_N74080, '$class'})):getFiles(Target_N74080) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N74123) -> (erlang:get({Target_N74123, '$class'})):isSelected(Target_N74123) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N73928', filePath}, (fun(Target_N74159) -> (erlang:get({Target_N74159, '$class'})):getAbsolutePath(Target_N74159) end)(erlang:get({local, ?MODULE, 'N73928', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N73928', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N73928', filePath}, (fun(Target_N74274) -> (erlang:get({Target_N74274, '$class'})):toString(Target_N74274) end)((fun(Target_N74281) -> (erlang:get({Target_N74281, '$class'})):append(Target_N74281, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N74288) -> (erlang:get({Target_N74288, '$class'})):append(Target_N74288, Name) end)((fun(Target_N74295) -> (erlang:get({Target_N74295, '$class'})):append(Target_N74295, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N74302) -> (erlang:get({Target_N74302, '$class'})):append(Target_N74302, string:slice(erlang:get({local, ?MODULE, 'N73928', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N73928', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N73928', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N73928', file})),
        (fun(Target_N74564) -> (erlang:get({Target_N74564, '$class'})):putF(Target_N74564, (fun(Target_N74584) -> (erlang:get({Target_N74584, '$class'})):toString(Target_N74584) end)((fun(Target_N74591) -> (erlang:get({Target_N74591, '$class'})):appendboolean(Target_N74591, IsWritten) end)((fun(Target_N74598) -> (erlang:get({Target_N74598, '$class'})):append(Target_N74598, " Wrote: ") end)((fun(Target_N74605) -> (erlang:get({Target_N74605, '$class'})):append(Target_N74605, (fun(Target_N74641) -> (erlang:get({Target_N74641, '$class'})):toString(Target_N74641, erlang:get({local, ?MODULE, 'N73928', file})) end)('StringUtil':getInstance())) end)((fun(Target_N74612) -> (erlang:get({Target_N74612, '$class'})):append(Target_N74612, "File: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

