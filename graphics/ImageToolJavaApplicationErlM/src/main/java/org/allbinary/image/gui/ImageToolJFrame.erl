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
% import java.awt.image.BufferedImage
% import java.io.File
% import java.util.Arrays
% import java.util.Comparator
% import javax.imageio.ImageIO
% import org.allbinary.gui.dialog.FileJDialog
% import org.allbinary.gui.dialog.FileJDialogListenerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.analysis.ColorRange
% import org.allbinary.media.image.analysis.ColorRangeInterface
% import org.allbinary.media.image.analysis.ImageAnalysis
% import org.allbinary.media.image.analysis.ImageAnalysisResults
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JMenu
% import javax.swing.JMenuBar
% import javax.swing.JMenuItem
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.WindowConstants
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_1
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_2
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_3
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_4
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_5
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_6
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_7
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_8
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_9
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_10
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_11
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_12
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_13
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_initComponents_14
% import org.allbinary.image.gui.ImageUnifierJPanel
% import org.allbinary.image.gui.ImageAnalysisResultsJPanel
% import org.allbinary.image.gui.ImageToolJFrame.ImageToolJFrame_Anon_onFiles_1
% import org.allbinary.image.gui.RotationSpriteImageJPanel
% import org.allbinary.image.gui.SpriteSplitterImageJPanel
% import org.allbinary.image.gui.RotationImageJPanel
% import org.allbinary.image.gui.ResizeImageJPanel
% import org.allbinary.image.gui.CreateIconImagesJPanel
% import org.allbinary.image.gui.CanvasImageJPanel
% import org.allbinary.image.gui.MirrorSpriteImageJPanel
% import org.allbinary.image.gui.MirrorImageJPanel

-module('ImageToolJFrame').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FileJDialogListenerInterface
-allbinary_super(['JFrame']).
-allbinary_implements(['FileJDialogListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JFrame', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, imageProcessorInputCompositeInterface}, undefined),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, fileJDialog, undefined),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, analysisActionJDialog, undefined),
    allbinary_java:init_field(This, analyzeJMenuItem, undefined),
    allbinary_java:init_field(This, blueJLabel, undefined),
    allbinary_java:init_field(This, colorRangeJLabel, undefined),
    allbinary_java:init_field(This, createStripImageJMenuItem, undefined),
    allbinary_java:init_field(This, fileJMenu, undefined),
    allbinary_java:init_field(This, generateSpriteSplitterMenuItem, undefined),
    allbinary_java:init_field(This, generateRotationMenuItem, undefined),
    allbinary_java:init_field(This, generateMirrorSpriteMenuItem, undefined),
    allbinary_java:init_field(This, generateRotationSpriteJMenuItem, undefined),
    allbinary_java:init_field(This, greenJLabel, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, mainJMenuBar, undefined),
    allbinary_java:init_field(This, maxBlueJTextField, undefined),
    allbinary_java:init_field(This, maxGreenJTextField, undefined),
    allbinary_java:init_field(This, maxJLabel, undefined),
    allbinary_java:init_field(This, maxRedJTextField, undefined),
    allbinary_java:init_field(This, minBlueJTextField, undefined),
    allbinary_java:init_field(This, minGreenJTextField, undefined),
    allbinary_java:init_field(This, minJLabel, undefined),
    allbinary_java:init_field(This, minRedJTextField, undefined),
    allbinary_java:init_field(This, mirrorJMenuItem, undefined),
    allbinary_java:init_field(This, okJButton, undefined),
    allbinary_java:init_field(This, openImageJMenuItem, undefined),
    allbinary_java:init_field(This, processingJMenu, undefined),
    allbinary_java:init_field(This, redJLabel, undefined),
    allbinary_java:init_field(This, scaleImagesJMenuItem, undefined),
    allbinary_java:init_field(This, canvasImagesJMenuItem, undefined),
    allbinary_java:init_field(This, createIconImagesJMenuItem, undefined),
    allbinary_java:init_field(This, titleJLabel, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JFrame':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        (erlang:get({This, '$class'})):setSize(This, 640, 480),
        (fun(Target_N67165) -> (erlang:get({Target_N67165, '$class'})):setText(Target_N67165, "255") end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N67195) -> (erlang:get({Target_N67195, '$class'})):setText(Target_N67195, "255") end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N67225) -> (erlang:get({Target_N67225, '$class'})):setText(Target_N67225, "255") end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N67255) -> (erlang:get({Target_N67255, '$class'})):setText(Target_N67255, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):setText(Target_N67297, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):setText(Target_N67339, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)),
        erlang:put({This, fileJDialog}, 'FileJDialog':new()),
        (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):addFinishedListener(Target_N67413, This) end)(erlang:get({This, fileJDialog})).

initComponents(This) ->
        erlang:put({This, analysisActionJDialog}, 'JDialog':new()),
        erlang:put({This, titleJLabel}, 'JLabel':new()),
        erlang:put({This, colorRangeJLabel}, 'JLabel':new()),
        erlang:put({This, redJLabel}, 'JLabel':new()),
        erlang:put({This, minJLabel}, 'JLabel':new()),
        erlang:put({This, maxJLabel}, 'JLabel':new()),
        erlang:put({This, greenJLabel}, 'JLabel':new()),
        erlang:put({This, blueJLabel}, 'JLabel':new()),
        erlang:put({This, minRedJTextField}, 'JTextField':new()),
        erlang:put({This, maxRedJTextField}, 'JTextField':new()),
        erlang:put({This, maxGreenJTextField}, 'JTextField':new()),
        erlang:put({This, minBlueJTextField}, 'JTextField':new()),
        erlang:put({This, maxBlueJTextField}, 'JTextField':new()),
        erlang:put({This, okJButton}, 'JButton':new()),
        erlang:put({This, minGreenJTextField}, 'JTextField':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, mainJMenuBar}, 'JMenuBar':new()),
        erlang:put({This, fileJMenu}, 'JMenu':new()),
        erlang:put({This, openImageJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, processingJMenu}, 'JMenu':new()),
        erlang:put({This, analyzeJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, generateSpriteSplitterMenuItem}, 'JMenuItem':new()),
        erlang:put({This, generateRotationMenuItem}, 'JMenuItem':new()),
        erlang:put({This, generateMirrorSpriteMenuItem}, 'JMenuItem':new()),
        erlang:put({This, generateRotationSpriteJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, createStripImageJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, mirrorJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, scaleImagesJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, canvasImagesJMenuItem}, 'JMenuItem':new()),
        erlang:put({This, createIconImagesJMenuItem}, 'JMenuItem':new()),
        (fun(Target_N68432) -> (erlang:get({Target_N68432, '$class'})):setMinimumSize(Target_N68432, 'Dimension':new(350, 250)) end)(erlang:get({This, analysisActionJDialog})),
        (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):setText(Target_N68481, "              Color At Action Options            ") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N68511) -> (erlang:get({Target_N68511, '$class'})):setText(Target_N68511, "Color Range") end)(erlang:get({This, colorRangeJLabel})),
        (fun(Target_N68541) -> (erlang:get({Target_N68541, '$class'})):setText(Target_N68541, "Red:") end)(erlang:get({This, redJLabel})),
        (fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):setText(Target_N68571, "Minimum") end)(erlang:get({This, minJLabel})),
        (fun(Target_N68601) -> (erlang:get({Target_N68601, '$class'})):setText(Target_N68601, "Maximum") end)(erlang:get({This, maxJLabel})),
        (fun(Target_N68631) -> (erlang:get({Target_N68631, '$class'})):setText(Target_N68631, "Green:") end)(erlang:get({This, greenJLabel})),
        (fun(Target_N68661) -> (erlang:get({Target_N68661, '$class'})):setText(Target_N68661, "Blue:") end)(erlang:get({This, blueJLabel})),
        (fun(Target_N68691) -> (erlang:get({Target_N68691, '$class'})):setText(Target_N68691, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):addActionListener(Target_N68721, 'ImageToolJFrame_Anon_initComponents_1':new(This)) end)(erlang:get({This, okJButton})),
        AnalysisActionJDialogLayout = 'GroupLayout':new((fun(Target_N68807) -> (erlang:get({Target_N68807, '$class'})):getContentPane(Target_N68807) end)(erlang:get({This, analysisActionJDialog}))),
        (fun(Target_N68871) -> (erlang:get({Target_N68871, '$class'})):setLayout(Target_N68871, AnalysisActionJDialogLayout) end)((fun(Target_N68878) -> (erlang:get({Target_N68878, '$class'})):getContentPane(Target_N68878) end)(erlang:get({This, analysisActionJDialog}))),
        (erlang:get({AnalysisActionJDialogLayout, '$class'})):setHorizontalGroup(AnalysisActionJDialogLayout, (fun(Target_N68930) -> (erlang:get({Target_N68930, '$class'})):add(Target_N68930, (fun(Target_N68975) -> (erlang:get({Target_N68975, '$class'})):add(Target_N68975, (fun(Target_N69008) -> (erlang:get({Target_N69008, '$class'})):add(Target_N69008, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), (fun(Target_N70120) -> (erlang:get({Target_N70120, '$class'})):add(Target_N70120, 25, 25, 25) end)((fun(Target_N70127) -> (erlang:get({Target_N70127, '$class'})):add(Target_N70127, erlang:get({This, titleJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N69015) -> (erlang:get({Target_N69015, '$class'})):add(Target_N69015, (fun(Target_N69060) -> (erlang:get({Target_N69060, '$class'})):addContainerGap(Target_N69060) end)((fun(Target_N69067) -> (erlang:get({Target_N69067, '$class'})):add(Target_N69067, (fun(Target_N69618) -> (erlang:get({Target_N69618, '$class'})):add(Target_N69618, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, maxJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N69625) -> (erlang:get({Target_N69625, '$class'})):add(Target_N69625, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), (fun(Target_N69687) -> (erlang:get({Target_N69687, '$class'})):addPreferredGap(Target_N69687, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED')), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N69694) -> (erlang:get({Target_N69694, '$class'})):add(Target_N69694, (fun(Target_N69719) -> (erlang:get({Target_N69719, '$class'})):add(Target_N69719, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), (fun(Target_N69821) -> (erlang:get({Target_N69821, '$class'})):add(Target_N69821, (fun(Target_N69869) -> (erlang:get({Target_N69869, '$class'})):add(Target_N69869, erlang:get({This, maxGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 43, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69876) -> (erlang:get({Target_N69876, '$class'})):add(Target_N69876, erlang:get({This, maxBlueJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')))))) end)((fun(Target_N69828) -> (erlang:get({Target_N69828, '$class'})):add(Target_N69828, 1, 1, 1) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N69726) -> (erlang:get({Target_N69726, '$class'})):add(Target_N69726, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, maxRedJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), false)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')))))) end)((fun(Target_N69074) -> (erlang:get({Target_N69074, '$class'})):addPreferredGap(Target_N69074, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69081) -> (erlang:get({Target_N69081, '$class'})):add(Target_N69081, (fun(Target_N69252) -> (erlang:get({Target_N69252, '$class'})):add(Target_N69252, (fun(Target_N69370) -> (erlang:get({Target_N69370, '$class'})):add(Target_N69370, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, okJButton})) end)((fun(Target_N69377) -> (erlang:get({Target_N69377, '$class'})):add(Target_N69377, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 42, 'Short':'MAX_VALUE'()) end)((fun(Target_N69384) -> (erlang:get({Target_N69384, '$class'})):add(Target_N69384, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, minGreenJTextField})) end)((fun(Target_N69391) -> (erlang:get({Target_N69391, '$class'})):add(Target_N69391, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')), erlang:get({This, minBlueJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), false)))))) end)((fun(Target_N69259) -> (erlang:get({Target_N69259, '$class'})):add(Target_N69259, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), erlang:get({This, minJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 58, 'Short':'MAX_VALUE'()) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')))))) end)((fun(Target_N69088) -> (erlang:get({Target_N69088, '$class'})):add(Target_N69088, 29, 29, 29) end)((fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):add(Target_N69095, (fun(Target_N69120) -> (erlang:get({Target_N69120, '$class'})):add(Target_N69120, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N69127) -> (erlang:get({Target_N69127, '$class'})):add(Target_N69127, erlang:get({This, redJLabel})) end)((fun(Target_N69134) -> (erlang:get({Target_N69134, '$class'})):add(Target_N69134, erlang:get({This, greenJLabel})) end)((fun(Target_N69141) -> (erlang:get({Target_N69141, '$class'})):add(Target_N69141, erlang:get({This, blueJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING')))))) end)((fun(Target_N68982) -> (erlang:get({Target_N68982, '$class'})):addContainerGap(Target_N68982) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({AnalysisActionJDialogLayout, '$class'})):setVerticalGroup(AnalysisActionJDialogLayout, (fun(Target_N70207) -> (erlang:get({Target_N70207, '$class'})):add(Target_N70207, (fun(Target_N70252) -> (erlang:get({Target_N70252, '$class'})):addContainerGap(Target_N70252, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N70259) -> (erlang:get({Target_N70259, '$class'})):add(Target_N70259, erlang:get({This, okJButton})) end)((fun(Target_N70266) -> (erlang:get({Target_N70266, '$class'})):add(Target_N70266, 16, 16, 16) end)((fun(Target_N70273) -> (erlang:get({Target_N70273, '$class'})):add(Target_N70273, (fun(Target_N71039) -> (erlang:get({Target_N71039, '$class'})):add(Target_N71039, (fun(Target_N71103) -> (erlang:get({Target_N71103, '$class'})):add(Target_N71103, erlang:get({This, maxBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N71110) -> (erlang:get({Target_N71110, '$class'})):add(Target_N71110, erlang:get({This, minBlueJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE')))))) end)((fun(Target_N71046) -> (erlang:get({Target_N71046, '$class'})):add(Target_N71046, erlang:get({This, blueJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')))))) end)((fun(Target_N70280) -> (erlang:get({Target_N70280, '$class'})):addPreferredGap(Target_N70280, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N70287) -> (erlang:get({Target_N70287, '$class'})):add(Target_N70287, (fun(Target_N70772) -> (erlang:get({Target_N70772, '$class'})):add(Target_N70772, (fun(Target_N70836) -> (erlang:get({Target_N70836, '$class'})):add(Target_N70836, erlang:get({This, maxGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70843) -> (erlang:get({Target_N70843, '$class'})):add(Target_N70843, erlang:get({This, minGreenJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE')))))) end)((fun(Target_N70779) -> (erlang:get({Target_N70779, '$class'})):add(Target_N70779, erlang:get({This, greenJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')))))) end)((fun(Target_N70294) -> (erlang:get({Target_N70294, '$class'})):addPreferredGap(Target_N70294, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N70301) -> (erlang:get({Target_N70301, '$class'})):add(Target_N70301, (fun(Target_N70505) -> (erlang:get({Target_N70505, '$class'})):add(Target_N70505, (fun(Target_N70569) -> (erlang:get({Target_N70569, '$class'})):add(Target_N70569, erlang:get({This, maxRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70576) -> (erlang:get({Target_N70576, '$class'})):add(Target_N70576, erlang:get({This, minRedJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE')))))) end)((fun(Target_N70512) -> (erlang:get({Target_N70512, '$class'})):add(Target_N70512, erlang:get({This, redJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')))))) end)((fun(Target_N70308) -> (erlang:get({Target_N70308, '$class'})):addPreferredGap(Target_N70308, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N70315) -> (erlang:get({Target_N70315, '$class'})):add(Target_N70315, (fun(Target_N70387) -> (erlang:get({Target_N70387, '$class'})):add(Target_N70387, erlang:get({This, maxJLabel})) end)((fun(Target_N70394) -> (erlang:get({Target_N70394, '$class'})):add(Target_N70394, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N70401) -> (erlang:get({Target_N70401, '$class'})):add(Target_N70401, erlang:get({This, minJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE'))))))) end)((fun(Target_N70322) -> (erlang:get({Target_N70322, '$class'})):addPreferredGap(Target_N70322, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N70329) -> (erlang:get({Target_N70329, '$class'})):add(Target_N70329, erlang:get({This, titleJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (fun(Target_N71387) -> (erlang:get({Target_N71387, '$class'})):setLayout(Target_N71387, 'GridLayout':new(1, 0)) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71433) -> (erlang:get({Target_N71433, '$class'})):setLayout(Target_N71433, 'GridLayout':new(1, 0)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N71482) -> (erlang:get({Target_N71482, '$class'})):add(Target_N71482, erlang:get({This, jPanel1})) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N71516) -> (erlang:get({Target_N71516, '$class'})):setText(Target_N71516, "File") end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71546) -> (erlang:get({Target_N71546, '$class'})):addActionListener(Target_N71546, 'ImageToolJFrame_Anon_initComponents_2':new(This)) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71587) -> (erlang:get({Target_N71587, '$class'})):setText(Target_N71587, "Open") end)(erlang:get({This, openImageJMenuItem})),
        (fun(Target_N71617) -> (erlang:get({Target_N71617, '$class'})):addActionListener(Target_N71617, 'ImageToolJFrame_Anon_initComponents_3':new(This)) end)(erlang:get({This, openImageJMenuItem})),
        (fun(Target_N71658) -> (erlang:get({Target_N71658, '$class'})):add(Target_N71658, erlang:get({This, openImageJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N71695) -> (erlang:get({Target_N71695, '$class'})):add(Target_N71695, erlang:get({This, fileJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N71732) -> (erlang:get({Target_N71732, '$class'})):setText(Target_N71732, "Processing") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71762) -> (erlang:get({Target_N71762, '$class'})):addActionListener(Target_N71762, 'ImageToolJFrame_Anon_initComponents_4':new(This)) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71803) -> (erlang:get({Target_N71803, '$class'})):setText(Target_N71803, "Image Analyze") end)(erlang:get({This, analyzeJMenuItem})),
        (fun(Target_N71833) -> (erlang:get({Target_N71833, '$class'})):addActionListener(Target_N71833, 'ImageToolJFrame_Anon_initComponents_5':new(This)) end)(erlang:get({This, analyzeJMenuItem})),
        (fun(Target_N71874) -> (erlang:get({Target_N71874, '$class'})):add(Target_N71874, erlang:get({This, analyzeJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N71911) -> (erlang:get({Target_N71911, '$class'})):setText(Target_N71911, "Mirror Sprite Generator") end)(erlang:get({This, generateMirrorSpriteMenuItem})),
        (fun(Target_N71941) -> (erlang:get({Target_N71941, '$class'})):addActionListener(Target_N71941, 'ImageToolJFrame_Anon_initComponents_6':new(This)) end)(erlang:get({This, generateMirrorSpriteMenuItem})),
        (fun(Target_N71982) -> (erlang:get({Target_N71982, '$class'})):add(Target_N71982, erlang:get({This, generateMirrorSpriteMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72019) -> (erlang:get({Target_N72019, '$class'})):setText(Target_N72019, "Rotation Sprite Generator") end)(erlang:get({This, generateRotationSpriteJMenuItem})),
        (fun(Target_N72049) -> (erlang:get({Target_N72049, '$class'})):addActionListener(Target_N72049, 'ImageToolJFrame_Anon_initComponents_7':new(This)) end)(erlang:get({This, generateRotationSpriteJMenuItem})),
        (fun(Target_N72090) -> (erlang:get({Target_N72090, '$class'})):add(Target_N72090, erlang:get({This, generateRotationSpriteJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72127) -> (erlang:get({Target_N72127, '$class'})):setText(Target_N72127, "Sprite Splitter Generator") end)(erlang:get({This, generateSpriteSplitterMenuItem})),
        (fun(Target_N72157) -> (erlang:get({Target_N72157, '$class'})):addActionListener(Target_N72157, 'ImageToolJFrame_Anon_initComponents_8':new(This)) end)(erlang:get({This, generateSpriteSplitterMenuItem})),
        (fun(Target_N72198) -> (erlang:get({Target_N72198, '$class'})):add(Target_N72198, erlang:get({This, generateSpriteSplitterMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72235) -> (erlang:get({Target_N72235, '$class'})):setText(Target_N72235, "Rotate Image Generator") end)(erlang:get({This, generateRotationMenuItem})),
        (fun(Target_N72265) -> (erlang:get({Target_N72265, '$class'})):addActionListener(Target_N72265, 'ImageToolJFrame_Anon_initComponents_9':new(This)) end)(erlang:get({This, generateRotationMenuItem})),
        (fun(Target_N72306) -> (erlang:get({Target_N72306, '$class'})):add(Target_N72306, erlang:get({This, generateRotationMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72343) -> (erlang:get({Target_N72343, '$class'})):setText(Target_N72343, "Multi Image Unifier") end)(erlang:get({This, createStripImageJMenuItem})),
        (fun(Target_N72373) -> (erlang:get({Target_N72373, '$class'})):addActionListener(Target_N72373, 'ImageToolJFrame_Anon_initComponents_10':new(This)) end)(erlang:get({This, createStripImageJMenuItem})),
        (fun(Target_N72414) -> (erlang:get({Target_N72414, '$class'})):add(Target_N72414, erlang:get({This, createStripImageJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72451) -> (erlang:get({Target_N72451, '$class'})):setText(Target_N72451, "Mirror Image(s)") end)(erlang:get({This, mirrorJMenuItem})),
        (fun(Target_N72481) -> (erlang:get({Target_N72481, '$class'})):addActionListener(Target_N72481, 'ImageToolJFrame_Anon_initComponents_11':new(This)) end)(erlang:get({This, mirrorJMenuItem})),
        (fun(Target_N72522) -> (erlang:get({Target_N72522, '$class'})):add(Target_N72522, erlang:get({This, mirrorJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72559) -> (erlang:get({Target_N72559, '$class'})):setText(Target_N72559, "Scale Image(s)") end)(erlang:get({This, scaleImagesJMenuItem})),
        (fun(Target_N72589) -> (erlang:get({Target_N72589, '$class'})):addActionListener(Target_N72589, 'ImageToolJFrame_Anon_initComponents_12':new(This)) end)(erlang:get({This, scaleImagesJMenuItem})),
        (fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):add(Target_N72630, erlang:get({This, scaleImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72667) -> (erlang:get({Target_N72667, '$class'})):setText(Target_N72667, "Canvas Image(s)") end)(erlang:get({This, canvasImagesJMenuItem})),
        (fun(Target_N72697) -> (erlang:get({Target_N72697, '$class'})):addActionListener(Target_N72697, 'ImageToolJFrame_Anon_initComponents_13':new(This)) end)(erlang:get({This, canvasImagesJMenuItem})),
        (fun(Target_N72738) -> (erlang:get({Target_N72738, '$class'})):add(Target_N72738, erlang:get({This, canvasImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72775) -> (erlang:get({Target_N72775, '$class'})):setText(Target_N72775, "Create Icon Image(s)") end)(erlang:get({This, createIconImagesJMenuItem})),
        (fun(Target_N72805) -> (erlang:get({Target_N72805, '$class'})):addActionListener(Target_N72805, 'ImageToolJFrame_Anon_initComponents_14':new(This)) end)(erlang:get({This, createIconImagesJMenuItem})),
        (fun(Target_N72846) -> (erlang:get({Target_N72846, '$class'})):add(Target_N72846, erlang:get({This, createIconImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72883) -> (erlang:get({Target_N72883, '$class'})):add(Target_N72883, erlang:get({This, processingJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):pack(This).

createStripImageJMenuItemActionPerformed(This, Evt) ->
        try
            ImageUnifierJPanel = 'ImageUnifierJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N73048) -> (erlang:get({Target_N73048, '$class'})):removeAll(Target_N73048) end)(erlang:get({This, jPanel1})),
            (fun(Target_N73071) -> (erlang:get({Target_N73071, '$class'})):add(Target_N73071, ImageUnifierJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N73105) -> (erlang:get({Target_N73105, '$class'})):updateUI(Target_N73105) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageUnifierJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73177) -> (erlang:get({Target_N73177, '$class'})):put(Target_N73177, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "createStripImageJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

okJButtonActionPerformed(This, Evt) ->
        try
            (fun(Target_N73330) -> (erlang:get({Target_N73330, '$class'})):putF(Target_N73330, "Starting", This, "okJButtonActionPerformed") end)(erlang:get({This, logUtil})),
            ImageAnalysisResultsArray = (fun(Target_N73382) -> (erlang:get({Target_N73382, '$class'})):process(Target_N73382, (fun(Target_N73407) -> (erlang:get({Target_N73407, '$class'})):getBufferedImageArray(Target_N73407) end)(erlang:get({This, imageProcessorInput})), (erlang:get({This, '$class'})):getColorRangeInterface(This)) end)('ImageAnalysis':getInstance()),
            (fun(Target_N73463) -> (erlang:get({Target_N73463, '$class'})):removeAll(Target_N73463) end)(erlang:get({This, jPanel1})),
            (fun(Target_N73486) -> (erlang:get({Target_N73486, '$class'})):add(Target_N73486, 'ImageAnalysisResultsJPanel':new(ImageAnalysisResultsArray)) end)(erlang:get({This, jPanel1})),
            (fun(Target_N73535) -> (erlang:get({Target_N73535, '$class'})):updateUI(Target_N73535) end)(erlang:get({This, jPanel1})),
            (fun(Target_N73558) -> (erlang:get({Target_N73558, '$class'})):setVisible(Target_N73558, false) end)(erlang:get({This, analysisActionJDialog})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), undefined)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73632) -> (erlang:get({Target_N73632, '$class'})):put(Target_N73632, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

processingJMenuActionPerformed(This, Evt) ->
        ok.

openImageJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N73844) -> (erlang:get({Target_N73844, '$class'})):putF(Target_N73844, "Starting", This, "openImageJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N73881) -> (erlang:get({Target_N73881, '$class'})):setVisible(Target_N73881, true) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N73927) -> (erlang:get({Target_N73927, '$class'})):put(Target_N73927, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "openImageJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

onFiles(This, Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
            (fun(Target_N74080) -> (erlang:get({Target_N74080, '$class'})):putF(Target_N74080, allbinary_java:string_concat([allbinary_java:string_concat(["Reading ", array:size(Files)]), " files."]), This, "onFiles") end)(erlang:get({This, logUtil})),
            'Arrays':sort(Files, 'ImageToolJFrame_Anon_onFiles_1':new()),
            erlang:put({local, ?MODULE, 'N74061', bufferedImageArray}, array:new(array:size(Files), {default, undefined})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N74061', bufferedImageArray}, array:set(Index, 'ImageIO':read(array:get(Index, Files)), erlang:get({local, ?MODULE, 'N74061', bufferedImageArray}))),
                case (array:get(Index, erlang:get({local, ?MODULE, 'N74061', bufferedImageArray})) =:= undefined) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Unable to read file: ", (fun(Target_N74397) -> (erlang:get({Target_N74397, '$class'})):getPath(Target_N74397) end)(array:get(Index, Files))])});
                    false -> ok
                end
            end, lists:seq(0, array:size(Files) - 1)),
            erlang:put({This, imageProcessorInput}, 'ImageProcessorInput':new(Files, erlang:get({local, ?MODULE, 'N74061', bufferedImageArray}))),
            (fun(Target_N74560) -> (erlang:get({Target_N74560, '$class'})):setVisible(Target_N74560, false) end)(erlang:get({This, fileJDialog})),
            case (erlang:get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)) =/= undefined) of
                true ->
                (fun(Target_N74622) -> (erlang:get({Target_N74622, '$class'})):setImageProcessorInput(Target_N74622, erlang:get({This, imageProcessorInput})) end)(erlang:get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74679) -> (erlang:get({Target_N74679, '$class'})):put(Target_N74679, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onFiles", E) end)(erlang:get({This, logUtil}))
        end;
onFiles(This, Argument1) ->
    'JFrame':onFiles(This, Argument1).

fileJMenuActionPerformed(This, Evt) ->
        ok.

analyzeJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N74878) -> (erlang:get({Target_N74878, '$class'})):putF(Target_N74878, "Starting", This, "analyzeJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N74915) -> (erlang:get({Target_N74915, '$class'})):setVisible(Target_N74915, true) end)(erlang:get({This, analysisActionJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74961) -> (erlang:get({Target_N74961, '$class'})):put(Target_N74961, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "analyzeJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateRotationSpriteJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75114) -> (erlang:get({Target_N75114, '$class'})):putF(Target_N75114, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            SpriteImageJPanel = 'RotationSpriteImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N75204) -> (erlang:get({Target_N75204, '$class'})):removeAll(Target_N75204) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75227) -> (erlang:get({Target_N75227, '$class'})):add(Target_N75227, SpriteImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75261) -> (erlang:get({Target_N75261, '$class'})):updateUI(Target_N75261) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75333) -> (erlang:get({Target_N75333, '$class'})):put(Target_N75333, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationSpriteJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateSpriteSplitterMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75486) -> (erlang:get({Target_N75486, '$class'})):putF(Target_N75486, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ImageJPanel = 'SpriteSplitterImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N75576) -> (erlang:get({Target_N75576, '$class'})):removeAll(Target_N75576) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75599) -> (erlang:get({Target_N75599, '$class'})):add(Target_N75599, ImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75633) -> (erlang:get({Target_N75633, '$class'})):updateUI(Target_N75633) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75705) -> (erlang:get({Target_N75705, '$class'})):put(Target_N75705, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateRotationMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75858) -> (erlang:get({Target_N75858, '$class'})):putF(Target_N75858, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            RotationImageJPanel = 'RotationImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N75948) -> (erlang:get({Target_N75948, '$class'})):removeAll(Target_N75948) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75971) -> (erlang:get({Target_N75971, '$class'})):add(Target_N75971, RotationImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N76005) -> (erlang:get({Target_N76005, '$class'})):updateUI(Target_N76005) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), RotationImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76077) -> (erlang:get({Target_N76077, '$class'})):put(Target_N76077, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

scaleImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N76230) -> (erlang:get({Target_N76230, '$class'})):putF(Target_N76230, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "scaleImagesJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ResizeImageJPanel = 'ResizeImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N76342) -> (erlang:get({Target_N76342, '$class'})):removeAll(Target_N76342) end)(erlang:get({This, jPanel1})),
            (fun(Target_N76365) -> (erlang:get({Target_N76365, '$class'})):add(Target_N76365, ResizeImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N76399) -> (erlang:get({Target_N76399, '$class'})):updateUI(Target_N76399) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76471) -> (erlang:get({Target_N76471, '$class'})):put(Target_N76471, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

createIconsJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N76610) -> (erlang:get({Target_N76610, '$class'})):putF(Target_N76610, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "createIconsJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            CreateIconImagesJPanel = 'CreateIconImagesJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N76722) -> (erlang:get({Target_N76722, '$class'})):removeAll(Target_N76722) end)(erlang:get({This, jPanel1})),
            (fun(Target_N76745) -> (erlang:get({Target_N76745, '$class'})):add(Target_N76745, CreateIconImagesJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N76779) -> (erlang:get({Target_N76779, '$class'})):updateUI(Target_N76779) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), CreateIconImagesJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N76851) -> (erlang:get({Target_N76851, '$class'})):put(Target_N76851, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

canvasImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N76990) -> (erlang:get({Target_N76990, '$class'})):putF(Target_N76990, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "canvasImagesJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ResizeImageJPanel = 'CanvasImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N77102) -> (erlang:get({Target_N77102, '$class'})):removeAll(Target_N77102) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77125) -> (erlang:get({Target_N77125, '$class'})):add(Target_N77125, ResizeImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77159) -> (erlang:get({Target_N77159, '$class'})):updateUI(Target_N77159) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77231) -> (erlang:get({Target_N77231, '$class'})):put(Target_N77231, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateMirrorSpriteMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N77370) -> (erlang:get({Target_N77370, '$class'})):putF(Target_N77370, "Starting", This, "generateMirrorSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            SpriteImageJPanel = 'MirrorSpriteImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N77460) -> (erlang:get({Target_N77460, '$class'})):removeAll(Target_N77460) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77483) -> (erlang:get({Target_N77483, '$class'})):add(Target_N77483, SpriteImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77517) -> (erlang:get({Target_N77517, '$class'})):updateUI(Target_N77517) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77589) -> (erlang:get({Target_N77589, '$class'})):put(Target_N77589, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorSpriteJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

mirrorJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N77724) -> (erlang:get({Target_N77724, '$class'})):putF(Target_N77724, "Starting", This, "generateMirrorJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            MirrorImageJPanel = 'MirrorImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N77814) -> (erlang:get({Target_N77814, '$class'})):removeAll(Target_N77814) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77837) -> (erlang:get({Target_N77837, '$class'})):add(Target_N77837, MirrorImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77871) -> (erlang:get({Target_N77871, '$class'})):updateUI(Target_N77871) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), MirrorImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77943) -> (erlang:get({Target_N77943, '$class'})):put(Target_N77943, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

getColorRangeInterface(This) ->
        ColorRangeInterface = 'ColorRange':new(),
        (erlang:get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N78142) -> (erlang:get({Target_N78142, '$class'})):intValue(Target_N78142) end)((fun(Target_N78162) -> (erlang:get({Target_N78162, '$class'})):getText(Target_N78162) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N78207) -> (erlang:get({Target_N78207, '$class'})):intValue(Target_N78207) end)((fun(Target_N78227) -> (erlang:get({Target_N78227, '$class'})):getText(Target_N78227) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N78272) -> (erlang:get({Target_N78272, '$class'})):intValue(Target_N78272) end)((fun(Target_N78292) -> (erlang:get({Target_N78292, '$class'})):getText(Target_N78292) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N78337) -> (erlang:get({Target_N78337, '$class'})):intValue(Target_N78337) end)((fun(Target_N78357) -> (erlang:get({Target_N78357, '$class'})):getText(Target_N78357) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N78402) -> (erlang:get({Target_N78402, '$class'})):intValue(Target_N78402) end)((fun(Target_N78422) -> (erlang:get({Target_N78422, '$class'})):getText(Target_N78422) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N78467) -> (erlang:get({Target_N78467, '$class'})):intValue(Target_N78467) end)((fun(Target_N78487) -> (erlang:get({Target_N78487, '$class'})):getText(Target_N78487) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)))),
        ColorRangeInterface.

getMaxBlueJTextField(This) ->
        erlang:get({This, maxBlueJTextField}).

setMaxBlueJTextField(This, MaxBlueJTextField) ->
        erlang:put({This, maxBlueJTextField}, erlang:get({This, maxBlueJTextField})).

getMaxGreenJTextField(This) ->
        erlang:get({This, maxGreenJTextField}).

setMaxGreenJTextField(This, MaxGreenJTextField) ->
        erlang:put({This, maxGreenJTextField}, erlang:get({This, maxGreenJTextField})).

getMaxRedJTextField(This) ->
        erlang:get({This, maxRedJTextField}).

setMaxRedJTextField(This, MaxRedJTextField) ->
        erlang:put({This, maxRedJTextField}, erlang:get({This, maxRedJTextField})).

getMinBlueJTextField(This) ->
        erlang:get({This, minBlueJTextField}).

setMinBlueJTextField(This, MinBlueJTextField) ->
        erlang:put({This, minBlueJTextField}, erlang:get({This, minBlueJTextField})).

getMinGreenJTextField(This) ->
        erlang:get({This, minGreenJTextField}).

setMinGreenJTextField(This, MinGreenJTextField) ->
        erlang:put({This, minGreenJTextField}, erlang:get({This, minGreenJTextField})).

getMinRedJTextField(This) ->
        erlang:get({This, minRedJTextField}).

setMinRedJTextField(This, MinRedJTextField) ->
        erlang:put({This, minRedJTextField}, erlang:get({This, minRedJTextField})).

