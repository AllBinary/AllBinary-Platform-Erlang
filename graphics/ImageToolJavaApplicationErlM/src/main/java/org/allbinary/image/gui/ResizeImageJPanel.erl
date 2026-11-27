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
% import java.awt.image.BufferedImage
% import java.awt.image.Raster
% import java.io.File
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_process_1
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_update_1
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_updateFor16Above_1
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_updateFor16Below_1
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_initComponents_3
% import org.allbinary.image.gui.ResizeImageJPanel.ResizeImageJPanel_Anon_initComponents_4

-module('ResizeImageJPanel').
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
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, aboveJButton, undefined),
    allbinary_java:init_field(This, adjustFor16AboveJButton, undefined),
    allbinary_java:init_field(This, adjustFor16BelowJButton, undefined),
    allbinary_java:init_field(This, floatPercentJTextField, undefined),
    allbinary_java:init_field(This, jComboBox1, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jTextField1, undefined),
    allbinary_java:init_field(This, jTextField2, undefined),
    allbinary_java:init_field(This, updateJButton, undefined),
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
        erlang:put({This, imageProcessorInput}, ImageProcessorInput),
        erlang:put({local, ?MODULE, 'N66430', numberStringArray}, array:new(101, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66430', numberStringArray}, array:set(0, allbinary_java:to_string((-1)), erlang:get({local, ?MODULE, 'N66430', numberStringArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66430', numberStringArray}, array:set(Index, allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66430', numberStringArray})))
        end, lists:seq(1, 100 - 1)),
        (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):setModel(Target_N66719, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N66430', numberStringArray}))) end)(erlang:get({This, jComboBox1})),
        Araster = (fun(Target_N66785) -> (erlang:get({Target_N66785, '$class'})):getAlphaRaster(Target_N66785) end)(array:get(0, (fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):getBufferedImageArray(Target_N66799) end)(erlang:get({This, imageProcessorInput})))),
        case (Araster =:= undefined) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string("there is no Alpha channel!!!!!!!!!")]);
            false ->
            io:format("~ts~n", [allbinary_java:to_string("Alpha channel found !")])
        end.

process(This) ->
        (fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):start(Target_N67003) end)('ResizeImageJPanel_Anon_process_1':new(This)).

update(This) ->
        (fun(Target_N67055) -> (erlang:get({Target_N67055, '$class'})):start(Target_N67055) end)('ResizeImageJPanel_Anon_update_1':new(This)).

updateFor16Above(This) ->
        (fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):start(Target_N67107) end)('ResizeImageJPanel_Anon_updateFor16Above_1':new(This)).

updateFor16Below(This) ->
        (fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):start(Target_N67159) end)('ResizeImageJPanel_Anon_updateFor16Below_1':new(This)).

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

initComponents(This) ->
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, jComboBox1}, 'JComboBox':new()),
        erlang:put({This, aboveJButton}, 'JButton':new()),
        erlang:put({This, jTextField1}, 'JTextField':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, jTextField2}, 'JTextField':new()),
        erlang:put({This, updateJButton}, 'JButton':new()),
        erlang:put({This, floatPercentJTextField}, 'JTextField':new()),
        erlang:put({This, adjustFor16AboveJButton}, 'JButton':new()),
        erlang:put({This, adjustFor16BelowJButton}, 'JButton':new()),
        (fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):setText(Target_N67683, "Percent:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):setModel(Target_N67713, 'DefaultComboBoxModel':new(array:from_list(["Item 1", "Item 2", "Item 3", "Item 4"]))) end)(erlang:get({This, jComboBox1})),
        (fun(Target_N67797) -> (erlang:get({Target_N67797, '$class'})):setText(Target_N67797, "Process") end)(erlang:get({This, aboveJButton})),
        (fun(Target_N67827) -> (erlang:get({Target_N67827, '$class'})):addActionListener(Target_N67827, 'ResizeImageJPanel_Anon_initComponents_1':new(This)) end)(erlang:get({This, aboveJButton})),
        (fun(Target_N67868) -> (erlang:get({Target_N67868, '$class'})):setText(Target_N67868, "Width:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):setText(Target_N67898, "Height:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N67928) -> (erlang:get({Target_N67928, '$class'})):setText(Target_N67928, "Update") end)(erlang:get({This, updateJButton})),
        (fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):addActionListener(Target_N67958, 'ResizeImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, updateJButton})),
        (fun(Target_N67999) -> (erlang:get({Target_N67999, '$class'})):setText(Target_N67999, "-1.000000") end)(erlang:get({This, floatPercentJTextField})),
        (fun(Target_N68029) -> (erlang:get({Target_N68029, '$class'})):setMinimumSize(Target_N68029, 'Dimension':new(120, 22)) end)(erlang:get({This, floatPercentJTextField})),
        (fun(Target_N68078) -> (erlang:get({Target_N68078, '$class'})):setText(Target_N68078, "Adjust for 16 Above") end)(erlang:get({This, adjustFor16AboveJButton})),
        (fun(Target_N68108) -> (erlang:get({Target_N68108, '$class'})):addActionListener(Target_N68108, 'ResizeImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, adjustFor16AboveJButton})),
        (fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):setText(Target_N68149, "Adjust for 16 Below") end)(erlang:get({This, adjustFor16BelowJButton})),
        (fun(Target_N68179) -> (erlang:get({Target_N68179, '$class'})):addActionListener(Target_N68179, 'ResizeImageJPanel_Anon_initComponents_4':new(This)) end)(erlang:get({This, adjustFor16BelowJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68308) -> (erlang:get({Target_N68308, '$class'})):addGroup(Target_N68308, (fun(Target_N68929) -> (erlang:get({Target_N68929, '$class'})):addGap(Target_N68929, 0, 250, 'Short':'MAX_VALUE'()) end)((fun(Target_N68936) -> (erlang:get({Target_N68936, '$class'})):addComponent(Target_N68936, erlang:get({This, aboveJButton})) end)((fun(Target_N68943) -> (erlang:get({Target_N68943, '$class'})):addPreferredGap(Target_N68943, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68950) -> (erlang:get({Target_N68950, '$class'})):addComponent(Target_N68950, erlang:get({This, updateJButton})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((fun(Target_N68315) -> (erlang:get({Target_N68315, '$class'})):addGroup(Target_N68315, (fun(Target_N68367) -> (erlang:get({Target_N68367, '$class'})):addContainerGap(Target_N68367, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68374) -> (erlang:get({Target_N68374, '$class'})):addGroup(Target_N68374, (fun(Target_N68739) -> (erlang:get({Target_N68739, '$class'})):addComponent(Target_N68739, erlang:get({This, adjustFor16BelowJButton})) end)((fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):addComponent(Target_N68746, erlang:get({This, adjustFor16AboveJButton})) end)((fun(Target_N68753) -> (erlang:get({Target_N68753, '$class'})):addComponent(Target_N68753, erlang:get({This, floatPercentJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N68381) -> (erlang:get({Target_N68381, '$class'})):addPreferredGap(Target_N68381, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):addGroup(Target_N68388, (fun(Target_N68567) -> (erlang:get({Target_N68567, '$class'})):addComponent(Target_N68567, erlang:get({This, jTextField2})) end)((fun(Target_N68574) -> (erlang:get({Target_N68574, '$class'})):addComponent(Target_N68574, erlang:get({This, jTextField1})) end)((fun(Target_N68581) -> (erlang:get({Target_N68581, '$class'})):addComponent(Target_N68581, erlang:get({This, jComboBox1}), 0, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N68395) -> (erlang:get({Target_N68395, '$class'})):addPreferredGap(Target_N68395, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N68402) -> (erlang:get({Target_N68402, '$class'})):addGroup(Target_N68402, (fun(Target_N68435) -> (erlang:get({Target_N68435, '$class'})):addComponent(Target_N68435, erlang:get({This, jLabel3})) end)((fun(Target_N68442) -> (erlang:get({Target_N68442, '$class'})):addComponent(Target_N68442, erlang:get({This, jLabel2})) end)((fun(Target_N68449) -> (erlang:get({Target_N68449, '$class'})):addComponent(Target_N68449, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N68409) -> (erlang:get({Target_N68409, '$class'})):addContainerGap(Target_N68409) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69078) -> (erlang:get({Target_N69078, '$class'})):addGroup(Target_N69078, (fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):addContainerGap(Target_N69130, 175, 'Short':'MAX_VALUE'()) end)((fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):addGroup(Target_N69137, (fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):addComponent(Target_N69788, erlang:get({This, updateJButton})) end)((fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):addComponent(Target_N69795, erlang:get({This, aboveJButton})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N69144) -> (erlang:get({Target_N69144, '$class'})):addGap(Target_N69144, 18, 18, 18) end)((fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):addGroup(Target_N69151, (fun(Target_N69620) -> (erlang:get({Target_N69620, '$class'})):addComponent(Target_N69620, erlang:get({This, adjustFor16BelowJButton})) end)((fun(Target_N69627) -> (erlang:get({Target_N69627, '$class'})):addComponent(Target_N69627, erlang:get({This, jTextField2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69634) -> (erlang:get({Target_N69634, '$class'})):addComponent(Target_N69634, erlang:get({This, jLabel3})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):addPreferredGap(Target_N69158, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69165) -> (erlang:get({Target_N69165, '$class'})):addGroup(Target_N69165, (fun(Target_N69440) -> (erlang:get({Target_N69440, '$class'})):addComponent(Target_N69440, erlang:get({This, adjustFor16AboveJButton})) end)((fun(Target_N69447) -> (erlang:get({Target_N69447, '$class'})):addComponent(Target_N69447, erlang:get({This, jLabel2})) end)((fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):addComponent(Target_N69454, erlang:get({This, jTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N69172) -> (erlang:get({Target_N69172, '$class'})):addPreferredGap(Target_N69172, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69179) -> (erlang:get({Target_N69179, '$class'})):addGroup(Target_N69179, (fun(Target_N69212) -> (erlang:get({Target_N69212, '$class'})):addComponent(Target_N69212, erlang:get({This, floatPercentJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):addComponent(Target_N69219, erlang:get({This, jComboBox1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69226) -> (erlang:get({Target_N69226, '$class'})):addComponent(Target_N69226, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):addContainerGap(Target_N69186) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

aboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

updateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This).

adjustFor16AboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateFor16Above(This).

adjustFor16BelowJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateFor16Below(This).

