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
        (fun(Target_N66645) -> (erlang:get({Target_N66645, '$class'})):setText(Target_N66645, "255") end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N66675) -> (erlang:get({Target_N66675, '$class'})):setText(Target_N66675, "255") end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):setText(Target_N66705, "255") end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N66735) -> (erlang:get({Target_N66735, '$class'})):setText(Target_N66735, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):setText(Target_N66777, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N66819) -> (erlang:get({Target_N66819, '$class'})):setText(Target_N66819, erlang:get({CommonPhoneStrings, 'ZERO'})) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)),
        erlang:put({This, fileJDialog}, 'FileJDialog':new()),
        (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):addFinishedListener(Target_N66893, This) end)(erlang:get({This, fileJDialog})).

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
        (fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):setMinimumSize(Target_N67912, 'Dimension':new(350, 250)) end)(erlang:get({This, analysisActionJDialog})),
        (fun(Target_N67961) -> (erlang:get({Target_N67961, '$class'})):setText(Target_N67961, "              Color At Action Options            ") end)(erlang:get({This, titleJLabel})),
        (fun(Target_N67991) -> (erlang:get({Target_N67991, '$class'})):setText(Target_N67991, "Color Range") end)(erlang:get({This, colorRangeJLabel})),
        (fun(Target_N68021) -> (erlang:get({Target_N68021, '$class'})):setText(Target_N68021, "Red:") end)(erlang:get({This, redJLabel})),
        (fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):setText(Target_N68051, "Minimum") end)(erlang:get({This, minJLabel})),
        (fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):setText(Target_N68081, "Maximum") end)(erlang:get({This, maxJLabel})),
        (fun(Target_N68111) -> (erlang:get({Target_N68111, '$class'})):setText(Target_N68111, "Green:") end)(erlang:get({This, greenJLabel})),
        (fun(Target_N68141) -> (erlang:get({Target_N68141, '$class'})):setText(Target_N68141, "Blue:") end)(erlang:get({This, blueJLabel})),
        (fun(Target_N68171) -> (erlang:get({Target_N68171, '$class'})):setText(Target_N68171, "OK") end)(erlang:get({This, okJButton})),
        (fun(Target_N68201) -> (erlang:get({Target_N68201, '$class'})):addActionListener(Target_N68201, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, okJButton})),
        AnalysisActionJDialogLayout = 'GroupLayout':new((fun(Target_N68355) -> (erlang:get({Target_N68355, '$class'})):getContentPane(Target_N68355) end)(erlang:get({This, analysisActionJDialog}))),
        (fun(Target_N68419) -> (erlang:get({Target_N68419, '$class'})):setLayout(Target_N68419, AnalysisActionJDialogLayout) end)((fun(Target_N68426) -> (erlang:get({Target_N68426, '$class'})):getContentPane(Target_N68426) end)(erlang:get({This, analysisActionJDialog}))),
        (erlang:get({AnalysisActionJDialogLayout, '$class'})):setHorizontalGroup(AnalysisActionJDialogLayout, (fun(Target_N68478) -> (erlang:get({Target_N68478, '$class'})):add(Target_N68478, (fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):add(Target_N68546, (fun(Target_N68579) -> (erlang:get({Target_N68579, '$class'})):add(Target_N68579, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70243) -> (erlang:get({Target_N70243, '$class'})):add(Target_N70243, 25, 25, 25) end)((fun(Target_N70250) -> (erlang:get({Target_N70250, '$class'})):add(Target_N70250, erlang:get({This, titleJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N68586) -> (erlang:get({Target_N68586, '$class'})):add(Target_N68586, (fun(Target_N68654) -> (erlang:get({Target_N68654, '$class'})):addContainerGap(Target_N68654) end)((fun(Target_N68661) -> (erlang:get({Target_N68661, '$class'})):add(Target_N68661, (fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):add(Target_N69465, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, maxJLabel}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N69472) -> (erlang:get({Target_N69472, '$class'})):add(Target_N69472, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), (fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):addPreferredGap(Target_N69580, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'}), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N69587) -> (erlang:get({Target_N69587, '$class'})):add(Target_N69587, (fun(Target_N69612) -> (erlang:get({Target_N69612, '$class'})):add(Target_N69612, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), (fun(Target_N69783) -> (erlang:get({Target_N69783, '$class'})):add(Target_N69783, (fun(Target_N69831) -> (erlang:get({Target_N69831, '$class'})):add(Target_N69831, erlang:get({This, maxGreenJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 43, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69838) -> (erlang:get({Target_N69838, '$class'})):add(Target_N69838, erlang:get({This, maxBlueJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N69790) -> (erlang:get({Target_N69790, '$class'})):add(Target_N69790, 1, 1, 1) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N69619) -> (erlang:get({Target_N69619, '$class'})):add(Target_N69619, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, maxRedJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), false)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N68668) -> (erlang:get({Target_N68668, '$class'})):addPreferredGap(Target_N68668, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68675) -> (erlang:get({Target_N68675, '$class'})):add(Target_N68675, (fun(Target_N68869) -> (erlang:get({Target_N68869, '$class'})):add(Target_N68869, (fun(Target_N69056) -> (erlang:get({Target_N69056, '$class'})):add(Target_N69056, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, okJButton})) end)((fun(Target_N69063) -> (erlang:get({Target_N69063, '$class'})):add(Target_N69063, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, minRedJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 42, 'Short':'MAX_VALUE'()) end)((fun(Target_N69070) -> (erlang:get({Target_N69070, '$class'})):add(Target_N69070, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, minGreenJTextField})) end)((fun(Target_N69077) -> (erlang:get({Target_N69077, '$class'})):add(Target_N69077, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), erlang:get({This, minBlueJTextField})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), false)))))) end)((fun(Target_N68876) -> (erlang:get({Target_N68876, '$class'})):add(Target_N68876, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), erlang:get({This, minJLabel}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 58, 'Short':'MAX_VALUE'()) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N68682) -> (erlang:get({Target_N68682, '$class'})):add(Target_N68682, 29, 29, 29) end)((fun(Target_N68689) -> (erlang:get({Target_N68689, '$class'})):add(Target_N68689, (fun(Target_N68714) -> (erlang:get({Target_N68714, '$class'})):add(Target_N68714, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):add(Target_N68721, erlang:get({This, redJLabel})) end)((fun(Target_N68728) -> (erlang:get({Target_N68728, '$class'})):add(Target_N68728, erlang:get({This, greenJLabel})) end)((fun(Target_N68735) -> (erlang:get({Target_N68735, '$class'})):add(Target_N68735, erlang:get({This, blueJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N68553) -> (erlang:get({Target_N68553, '$class'})):addContainerGap(Target_N68553) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({AnalysisActionJDialogLayout, '$class'})):setVerticalGroup(AnalysisActionJDialogLayout, (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):add(Target_N70330, (fun(Target_N70398) -> (erlang:get({Target_N70398, '$class'})):addContainerGap(Target_N70398, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70405) -> (erlang:get({Target_N70405, '$class'})):add(Target_N70405, erlang:get({This, okJButton})) end)((fun(Target_N70412) -> (erlang:get({Target_N70412, '$class'})):add(Target_N70412, 16, 16, 16) end)((fun(Target_N70419) -> (erlang:get({Target_N70419, '$class'})):add(Target_N70419, (fun(Target_N71668) -> (erlang:get({Target_N71668, '$class'})):add(Target_N71668, (fun(Target_N71755) -> (erlang:get({Target_N71755, '$class'})):add(Target_N71755, erlang:get({This, maxBlueJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71762) -> (erlang:get({Target_N71762, '$class'})):add(Target_N71762, erlang:get({This, minBlueJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N71675) -> (erlang:get({Target_N71675, '$class'})):add(Target_N71675, erlang:get({This, blueJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70426) -> (erlang:get({Target_N70426, '$class'})):addPreferredGap(Target_N70426, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70433) -> (erlang:get({Target_N70433, '$class'})):add(Target_N70433, (fun(Target_N71194) -> (erlang:get({Target_N71194, '$class'})):add(Target_N71194, (fun(Target_N71281) -> (erlang:get({Target_N71281, '$class'})):add(Target_N71281, erlang:get({This, maxGreenJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71288) -> (erlang:get({Target_N71288, '$class'})):add(Target_N71288, erlang:get({This, minGreenJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N71201) -> (erlang:get({Target_N71201, '$class'})):add(Target_N71201, erlang:get({This, greenJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70440) -> (erlang:get({Target_N70440, '$class'})):addPreferredGap(Target_N70440, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70447) -> (erlang:get({Target_N70447, '$class'})):add(Target_N70447, (fun(Target_N70720) -> (erlang:get({Target_N70720, '$class'})):add(Target_N70720, (fun(Target_N70807) -> (erlang:get({Target_N70807, '$class'})):add(Target_N70807, erlang:get({This, maxRedJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70814) -> (erlang:get({Target_N70814, '$class'})):add(Target_N70814, erlang:get({This, minRedJTextField}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N70727) -> (erlang:get({Target_N70727, '$class'})):add(Target_N70727, erlang:get({This, redJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70454) -> (erlang:get({Target_N70454, '$class'})):addPreferredGap(Target_N70454, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70461) -> (erlang:get({Target_N70461, '$class'})):add(Target_N70461, (fun(Target_N70556) -> (erlang:get({Target_N70556, '$class'})):add(Target_N70556, erlang:get({This, maxJLabel})) end)((fun(Target_N70563) -> (erlang:get({Target_N70563, '$class'})):add(Target_N70563, erlang:get({This, colorRangeJLabel})) end)((fun(Target_N70570) -> (erlang:get({Target_N70570, '$class'})):add(Target_N70570, erlang:get({This, minJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))) end)((fun(Target_N70468) -> (erlang:get({Target_N70468, '$class'})):addPreferredGap(Target_N70468, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70475) -> (erlang:get({Target_N70475, '$class'})):add(Target_N70475, erlang:get({This, titleJLabel})) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))))))))) end)((erlang:get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (fun(Target_N72223) -> (erlang:get({Target_N72223, '$class'})):setLayout(Target_N72223, 'GridLayout':new(1, 0)) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N72269) -> (erlang:get({Target_N72269, '$class'})):setLayout(Target_N72269, 'GridLayout':new(1, 0)) end)(erlang:get({This, jPanel1})),
        (fun(Target_N72318) -> (erlang:get({Target_N72318, '$class'})):add(Target_N72318, erlang:get({This, jPanel1})) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N72352) -> (erlang:get({Target_N72352, '$class'})):setText(Target_N72352, "File") end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72382) -> (erlang:get({Target_N72382, '$class'})):addActionListener(Target_N72382, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72491) -> (erlang:get({Target_N72491, '$class'})):setText(Target_N72491, "Open") end)(erlang:get({This, openImageJMenuItem})),
        (fun(Target_N72521) -> (erlang:get({Target_N72521, '$class'})):addActionListener(Target_N72521, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, openImageJMenuItem})),
        (fun(Target_N72630) -> (erlang:get({Target_N72630, '$class'})):add(Target_N72630, erlang:get({This, openImageJMenuItem})) end)(erlang:get({This, fileJMenu})),
        (fun(Target_N72667) -> (erlang:get({Target_N72667, '$class'})):add(Target_N72667, erlang:get({This, fileJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (fun(Target_N72704) -> (erlang:get({Target_N72704, '$class'})):setText(Target_N72704, "Processing") end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72734) -> (erlang:get({Target_N72734, '$class'})):addActionListener(Target_N72734, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N72843) -> (erlang:get({Target_N72843, '$class'})):setText(Target_N72843, "Image Analyze") end)(erlang:get({This, analyzeJMenuItem})),
        (fun(Target_N72873) -> (erlang:get({Target_N72873, '$class'})):addActionListener(Target_N72873, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, analyzeJMenuItem})),
        (fun(Target_N72982) -> (erlang:get({Target_N72982, '$class'})):add(Target_N72982, erlang:get({This, analyzeJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73019) -> (erlang:get({Target_N73019, '$class'})):setText(Target_N73019, "Mirror Sprite Generator") end)(erlang:get({This, generateMirrorSpriteMenuItem})),
        (fun(Target_N73049) -> (erlang:get({Target_N73049, '$class'})):addActionListener(Target_N73049, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateMirrorSpriteMenuItem})),
        (fun(Target_N73158) -> (erlang:get({Target_N73158, '$class'})):add(Target_N73158, erlang:get({This, generateMirrorSpriteMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73195) -> (erlang:get({Target_N73195, '$class'})):setText(Target_N73195, "Rotation Sprite Generator") end)(erlang:get({This, generateRotationSpriteJMenuItem})),
        (fun(Target_N73225) -> (erlang:get({Target_N73225, '$class'})):addActionListener(Target_N73225, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateRotationSpriteJMenuItem})),
        (fun(Target_N73334) -> (erlang:get({Target_N73334, '$class'})):add(Target_N73334, erlang:get({This, generateRotationSpriteJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73371) -> (erlang:get({Target_N73371, '$class'})):setText(Target_N73371, "Sprite Splitter Generator") end)(erlang:get({This, generateSpriteSplitterMenuItem})),
        (fun(Target_N73401) -> (erlang:get({Target_N73401, '$class'})):addActionListener(Target_N73401, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateSpriteSplitterMenuItem})),
        (fun(Target_N73510) -> (erlang:get({Target_N73510, '$class'})):add(Target_N73510, erlang:get({This, generateSpriteSplitterMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73547) -> (erlang:get({Target_N73547, '$class'})):setText(Target_N73547, "Rotate Image Generator") end)(erlang:get({This, generateRotationMenuItem})),
        (fun(Target_N73577) -> (erlang:get({Target_N73577, '$class'})):addActionListener(Target_N73577, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateRotationMenuItem})),
        (fun(Target_N73686) -> (erlang:get({Target_N73686, '$class'})):add(Target_N73686, erlang:get({This, generateRotationMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73723) -> (erlang:get({Target_N73723, '$class'})):setText(Target_N73723, "Multi Image Unifier") end)(erlang:get({This, createStripImageJMenuItem})),
        (fun(Target_N73753) -> (erlang:get({Target_N73753, '$class'})):addActionListener(Target_N73753, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, createStripImageJMenuItem})),
        (fun(Target_N73862) -> (erlang:get({Target_N73862, '$class'})):add(Target_N73862, erlang:get({This, createStripImageJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N73899) -> (erlang:get({Target_N73899, '$class'})):setText(Target_N73899, "Mirror Image(s)") end)(erlang:get({This, mirrorJMenuItem})),
        (fun(Target_N73929) -> (erlang:get({Target_N73929, '$class'})):addActionListener(Target_N73929, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, mirrorJMenuItem})),
        (fun(Target_N74038) -> (erlang:get({Target_N74038, '$class'})):add(Target_N74038, erlang:get({This, mirrorJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N74075) -> (erlang:get({Target_N74075, '$class'})):setText(Target_N74075, "Scale Image(s)") end)(erlang:get({This, scaleImagesJMenuItem})),
        (fun(Target_N74105) -> (erlang:get({Target_N74105, '$class'})):addActionListener(Target_N74105, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, scaleImagesJMenuItem})),
        (fun(Target_N74214) -> (erlang:get({Target_N74214, '$class'})):add(Target_N74214, erlang:get({This, scaleImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N74251) -> (erlang:get({Target_N74251, '$class'})):setText(Target_N74251, "Canvas Image(s)") end)(erlang:get({This, canvasImagesJMenuItem})),
        (fun(Target_N74281) -> (erlang:get({Target_N74281, '$class'})):addActionListener(Target_N74281, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, canvasImagesJMenuItem})),
        (fun(Target_N74390) -> (erlang:get({Target_N74390, '$class'})):add(Target_N74390, erlang:get({This, canvasImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N74427) -> (erlang:get({Target_N74427, '$class'})):setText(Target_N74427, "Create Icon Image(s)") end)(erlang:get({This, createIconImagesJMenuItem})),
        (fun(Target_N74457) -> (erlang:get({Target_N74457, '$class'})):addActionListener(Target_N74457, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, createIconImagesJMenuItem})),
        (fun(Target_N74566) -> (erlang:get({Target_N74566, '$class'})):add(Target_N74566, erlang:get({This, createIconImagesJMenuItem})) end)(erlang:get({This, processingJMenu})),
        (fun(Target_N74603) -> (erlang:get({Target_N74603, '$class'})):add(Target_N74603, erlang:get({This, processingJMenu})) end)(erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):setJMenuBar(This, erlang:get({This, mainJMenuBar})),
        (erlang:get({This, '$class'})):pack(This).

createStripImageJMenuItemActionPerformed(This, Evt) ->
        try
            ImageUnifierJPanel = 'ImageUnifierJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N74768) -> (erlang:get({Target_N74768, '$class'})):removeAll(Target_N74768) end)(erlang:get({This, jPanel1})),
            (fun(Target_N74791) -> (erlang:get({Target_N74791, '$class'})):add(Target_N74791, ImageUnifierJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N74825) -> (erlang:get({Target_N74825, '$class'})):updateUI(Target_N74825) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageUnifierJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N74897) -> (erlang:get({Target_N74897, '$class'})):put(Target_N74897, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "createStripImageJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

okJButtonActionPerformed(This, Evt) ->
        try
            (fun(Target_N75050) -> (erlang:get({Target_N75050, '$class'})):putF(Target_N75050, "Starting", This, "okJButtonActionPerformed") end)(erlang:get({This, logUtil})),
            ImageAnalysisResultsArray = (fun(Target_N75102) -> (erlang:get({Target_N75102, '$class'})):process(Target_N75102, (fun(Target_N75127) -> (erlang:get({Target_N75127, '$class'})):getBufferedImageArray(Target_N75127) end)(erlang:get({This, imageProcessorInput})), (erlang:get({This, '$class'})):getColorRangeInterface(This)) end)('ImageAnalysis':getInstance()),
            (fun(Target_N75183) -> (erlang:get({Target_N75183, '$class'})):removeAll(Target_N75183) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75206) -> (erlang:get({Target_N75206, '$class'})):add(Target_N75206, 'ImageAnalysisResultsJPanel':new(ImageAnalysisResultsArray)) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75255) -> (erlang:get({Target_N75255, '$class'})):updateUI(Target_N75255) end)(erlang:get({This, jPanel1})),
            (fun(Target_N75278) -> (erlang:get({Target_N75278, '$class'})):setVisible(Target_N75278, false) end)(erlang:get({This, analysisActionJDialog})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), undefined)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75352) -> (erlang:get({Target_N75352, '$class'})):put(Target_N75352, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "okJButtonActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

processingJMenuActionPerformed(This, Evt) ->
        ok.

openImageJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N75564) -> (erlang:get({Target_N75564, '$class'})):putF(Target_N75564, "Starting", This, "openImageJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N75601) -> (erlang:get({Target_N75601, '$class'})):setVisible(Target_N75601, true) end)(erlang:get({This, fileJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N75647) -> (erlang:get({Target_N75647, '$class'})):put(Target_N75647, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "openImageJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

onFiles(This, Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
            (fun(Target_N75800) -> (erlang:get({Target_N75800, '$class'})):putF(Target_N75800, allbinary_java:string_concat([allbinary_java:string_concat(["Reading ", array:size(Files)]), " files."]), This, "onFiles") end)(erlang:get({This, logUtil})),
            'Arrays':sort(Files, 'Comparator':new() % Java anonymous class body: implement it as a module
%                 ok % compare
%                 ok % extractIndexNumberIfAnyFromFileName
),
            erlang:put({local, ?MODULE, 'N75781', bufferedImageArray}, array:new(array:size(Files), {default, undefined})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N75781', bufferedImageArray}, array:set(Index, 'ImageIO':read(array:get(Index, Files)), erlang:get({local, ?MODULE, 'N75781', bufferedImageArray}))),
                case (array:get(Index, erlang:get({local, ?MODULE, 'N75781', bufferedImageArray})) =:= undefined) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Unable to read file: ", (fun(Target_N76741) -> (erlang:get({Target_N76741, '$class'})):getPath(Target_N76741) end)(array:get(Index, Files))])});
                    false -> ok
                end
            end, lists:seq(0, array:size(Files) - 1)),
            erlang:put({This, imageProcessorInput}, 'ImageProcessorInput':new(Files, erlang:get({local, ?MODULE, 'N75781', bufferedImageArray}))),
            (fun(Target_N76904) -> (erlang:get({Target_N76904, '$class'})):setVisible(Target_N76904, false) end)(erlang:get({This, fileJDialog})),
            case (erlang:get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)) =/= undefined) of
                true ->
                (fun(Target_N76966) -> (erlang:get({Target_N76966, '$class'})):setImageProcessorInput(Target_N76966, erlang:get({This, imageProcessorInput})) end)(erlang:get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77023) -> (erlang:get({Target_N77023, '$class'})):put(Target_N77023, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "onFiles", E) end)(erlang:get({This, logUtil}))
        end;
onFiles(This, Argument1) ->
    'JFrame':onFiles(This, Argument1).

fileJMenuActionPerformed(This, Evt) ->
        ok.

analyzeJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N77222) -> (erlang:get({Target_N77222, '$class'})):putF(Target_N77222, "Starting", This, "analyzeJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            (fun(Target_N77259) -> (erlang:get({Target_N77259, '$class'})):setVisible(Target_N77259, true) end)(erlang:get({This, analysisActionJDialog}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77305) -> (erlang:get({Target_N77305, '$class'})):put(Target_N77305, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "analyzeJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateRotationSpriteJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N77458) -> (erlang:get({Target_N77458, '$class'})):putF(Target_N77458, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            SpriteImageJPanel = 'RotationSpriteImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N77548) -> (erlang:get({Target_N77548, '$class'})):removeAll(Target_N77548) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77571) -> (erlang:get({Target_N77571, '$class'})):add(Target_N77571, SpriteImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77605) -> (erlang:get({Target_N77605, '$class'})):updateUI(Target_N77605) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N77677) -> (erlang:get({Target_N77677, '$class'})):put(Target_N77677, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationSpriteJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateSpriteSplitterMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N77830) -> (erlang:get({Target_N77830, '$class'})):putF(Target_N77830, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ImageJPanel = 'SpriteSplitterImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N77920) -> (erlang:get({Target_N77920, '$class'})):removeAll(Target_N77920) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77943) -> (erlang:get({Target_N77943, '$class'})):add(Target_N77943, ImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N77977) -> (erlang:get({Target_N77977, '$class'})):updateUI(Target_N77977) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78049) -> (erlang:get({Target_N78049, '$class'})):put(Target_N78049, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateRotationMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N78202) -> (erlang:get({Target_N78202, '$class'})):putF(Target_N78202, "Starting", This, "generateRotationSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            RotationImageJPanel = 'RotationImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N78292) -> (erlang:get({Target_N78292, '$class'})):removeAll(Target_N78292) end)(erlang:get({This, jPanel1})),
            (fun(Target_N78315) -> (erlang:get({Target_N78315, '$class'})):add(Target_N78315, RotationImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N78349) -> (erlang:get({Target_N78349, '$class'})):updateUI(Target_N78349) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), RotationImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78421) -> (erlang:get({Target_N78421, '$class'})):put(Target_N78421, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

scaleImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N78574) -> (erlang:get({Target_N78574, '$class'})):putF(Target_N78574, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "scaleImagesJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ResizeImageJPanel = 'ResizeImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N78686) -> (erlang:get({Target_N78686, '$class'})):removeAll(Target_N78686) end)(erlang:get({This, jPanel1})),
            (fun(Target_N78709) -> (erlang:get({Target_N78709, '$class'})):add(Target_N78709, ResizeImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N78743) -> (erlang:get({Target_N78743, '$class'})):updateUI(Target_N78743) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N78815) -> (erlang:get({Target_N78815, '$class'})):put(Target_N78815, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

createIconsJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N78954) -> (erlang:get({Target_N78954, '$class'})):putF(Target_N78954, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "createIconsJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            CreateIconImagesJPanel = 'CreateIconImagesJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N79066) -> (erlang:get({Target_N79066, '$class'})):removeAll(Target_N79066) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79089) -> (erlang:get({Target_N79089, '$class'})):add(Target_N79089, CreateIconImagesJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79123) -> (erlang:get({Target_N79123, '$class'})):updateUI(Target_N79123) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), CreateIconImagesJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N79195) -> (erlang:get({Target_N79195, '$class'})):put(Target_N79195, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

canvasImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N79334) -> (erlang:get({Target_N79334, '$class'})):putF(Target_N79334, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "canvasImagesJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            ResizeImageJPanel = 'CanvasImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N79446) -> (erlang:get({Target_N79446, '$class'})):removeAll(Target_N79446) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79469) -> (erlang:get({Target_N79469, '$class'})):add(Target_N79469, ResizeImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79503) -> (erlang:get({Target_N79503, '$class'})):updateUI(Target_N79503) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N79575) -> (erlang:get({Target_N79575, '$class'})):put(Target_N79575, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

generateMirrorSpriteMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N79714) -> (erlang:get({Target_N79714, '$class'})):putF(Target_N79714, "Starting", This, "generateMirrorSpriteJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            SpriteImageJPanel = 'MirrorSpriteImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N79804) -> (erlang:get({Target_N79804, '$class'})):removeAll(Target_N79804) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79827) -> (erlang:get({Target_N79827, '$class'})):add(Target_N79827, SpriteImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N79861) -> (erlang:get({Target_N79861, '$class'})):updateUI(Target_N79861) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N79933) -> (erlang:get({Target_N79933, '$class'})):put(Target_N79933, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorSpriteJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

mirrorJMenuItemActionPerformed(This, Evt) ->
        try
            (fun(Target_N80068) -> (erlang:get({Target_N80068, '$class'})):putF(Target_N80068, "Starting", This, "generateMirrorJMenuItemActionPerformed") end)(erlang:get({This, logUtil})),
            MirrorImageJPanel = 'MirrorImageJPanel':new(erlang:get({This, imageProcessorInput})),
            (fun(Target_N80158) -> (erlang:get({Target_N80158, '$class'})):removeAll(Target_N80158) end)(erlang:get({This, jPanel1})),
            (fun(Target_N80181) -> (erlang:get({Target_N80181, '$class'})):add(Target_N80181, MirrorImageJPanel) end)(erlang:get({This, jPanel1})),
            (fun(Target_N80215) -> (erlang:get({Target_N80215, '$class'})):updateUI(Target_N80215) end)(erlang:get({This, jPanel1})),
            erlang:put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), MirrorImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N80287) -> (erlang:get({Target_N80287, '$class'})):put(Target_N80287, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorJMenuItemActionPerformed", E) end)(erlang:get({This, logUtil}))
        end.

getColorRangeInterface(This) ->
        ColorRangeInterface = 'ColorRange':new(),
        (erlang:get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N80486) -> (erlang:get({Target_N80486, '$class'})):intValue(Target_N80486) end)((fun(Target_N80506) -> (erlang:get({Target_N80506, '$class'})):getText(Target_N80506) end)((erlang:get({This, '$class'})):getMinRedJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N80551) -> (erlang:get({Target_N80551, '$class'})):intValue(Target_N80551) end)((fun(Target_N80571) -> (erlang:get({Target_N80571, '$class'})):getText(Target_N80571) end)((erlang:get({This, '$class'})):getMaxRedJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N80616) -> (erlang:get({Target_N80616, '$class'})):intValue(Target_N80616) end)((fun(Target_N80636) -> (erlang:get({Target_N80636, '$class'})):getText(Target_N80636) end)((erlang:get({This, '$class'})):getMinGreenJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N80681) -> (erlang:get({Target_N80681, '$class'})):intValue(Target_N80681) end)((fun(Target_N80701) -> (erlang:get({Target_N80701, '$class'})):getText(Target_N80701) end)((erlang:get({This, '$class'})):getMaxGreenJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N80746) -> (erlang:get({Target_N80746, '$class'})):intValue(Target_N80746) end)((fun(Target_N80766) -> (erlang:get({Target_N80766, '$class'})):getText(Target_N80766) end)((erlang:get({This, '$class'})):getMinBlueJTextField(This)))),
        (erlang:get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N80811) -> (erlang:get({Target_N80811, '$class'})):intValue(Target_N80811) end)((fun(Target_N80831) -> (erlang:get({Target_N80831, '$class'})):getText(Target_N80831) end)((erlang:get({This, '$class'})):getMaxBlueJTextField(This)))),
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

