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
    put({?MODULE, imageProcessorInputCompositeInterface}, undefined),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JFrame':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        (get({This, '$class'})):setSize(This, 640, 480),
        (fun(Target_N66645) -> (get({Target_N66645, '$class'})):setText(Target_N66645, "255") end)((get({This, '$class'})):getMaxRedJTextField(This)),
        (fun(Target_N66675) -> (get({Target_N66675, '$class'})):setText(Target_N66675, "255") end)((get({This, '$class'})):getMaxGreenJTextField(This)),
        (fun(Target_N66705) -> (get({Target_N66705, '$class'})):setText(Target_N66705, "255") end)((get({This, '$class'})):getMaxBlueJTextField(This)),
        (fun(Target_N66735) -> (get({Target_N66735, '$class'})):setText(Target_N66735, get({CommonPhoneStrings, 'ZERO'})) end)((get({This, '$class'})):getMinRedJTextField(This)),
        (fun(Target_N66777) -> (get({Target_N66777, '$class'})):setText(Target_N66777, get({CommonPhoneStrings, 'ZERO'})) end)((get({This, '$class'})):getMinGreenJTextField(This)),
        (fun(Target_N66819) -> (get({Target_N66819, '$class'})):setText(Target_N66819, get({CommonPhoneStrings, 'ZERO'})) end)((get({This, '$class'})):getMinBlueJTextField(This)),
        put({This, fileJDialog}, 'FileJDialog':new()),
        (get({get({This, fileJDialog}), '$class'})):addFinishedListener(get({This, fileJDialog}), This).

initComponents(This) ->
        put({This, analysisActionJDialog}, 'JDialog':new()),
        put({This, titleJLabel}, 'JLabel':new()),
        put({This, colorRangeJLabel}, 'JLabel':new()),
        put({This, redJLabel}, 'JLabel':new()),
        put({This, minJLabel}, 'JLabel':new()),
        put({This, maxJLabel}, 'JLabel':new()),
        put({This, greenJLabel}, 'JLabel':new()),
        put({This, blueJLabel}, 'JLabel':new()),
        put({This, minRedJTextField}, 'JTextField':new()),
        put({This, maxRedJTextField}, 'JTextField':new()),
        put({This, maxGreenJTextField}, 'JTextField':new()),
        put({This, minBlueJTextField}, 'JTextField':new()),
        put({This, maxBlueJTextField}, 'JTextField':new()),
        put({This, okJButton}, 'JButton':new()),
        put({This, minGreenJTextField}, 'JTextField':new()),
        put({This, jPanel1}, 'JPanel':new()),
        put({This, mainJMenuBar}, 'JMenuBar':new()),
        put({This, fileJMenu}, 'JMenu':new()),
        put({This, openImageJMenuItem}, 'JMenuItem':new()),
        put({This, processingJMenu}, 'JMenu':new()),
        put({This, analyzeJMenuItem}, 'JMenuItem':new()),
        put({This, generateSpriteSplitterMenuItem}, 'JMenuItem':new()),
        put({This, generateRotationMenuItem}, 'JMenuItem':new()),
        put({This, generateMirrorSpriteMenuItem}, 'JMenuItem':new()),
        put({This, generateRotationSpriteJMenuItem}, 'JMenuItem':new()),
        put({This, createStripImageJMenuItem}, 'JMenuItem':new()),
        put({This, mirrorJMenuItem}, 'JMenuItem':new()),
        put({This, scaleImagesJMenuItem}, 'JMenuItem':new()),
        put({This, canvasImagesJMenuItem}, 'JMenuItem':new()),
        put({This, createIconImagesJMenuItem}, 'JMenuItem':new()),
        (get({get({This, analysisActionJDialog}), '$class'})):setMinimumSize(get({This, analysisActionJDialog}), 'Dimension':new(350, 250)),
        (get({get({This, titleJLabel}), '$class'})):setText(get({This, titleJLabel}), "              Color At Action Options            "),
        (get({get({This, colorRangeJLabel}), '$class'})):setText(get({This, colorRangeJLabel}), "Color Range"),
        (get({get({This, redJLabel}), '$class'})):setText(get({This, redJLabel}), "Red:"),
        (get({get({This, minJLabel}), '$class'})):setText(get({This, minJLabel}), "Minimum"),
        (get({get({This, maxJLabel}), '$class'})):setText(get({This, maxJLabel}), "Maximum"),
        (get({get({This, greenJLabel}), '$class'})):setText(get({This, greenJLabel}), "Green:"),
        (get({get({This, blueJLabel}), '$class'})):setText(get({This, blueJLabel}), "Blue:"),
        (get({get({This, okJButton}), '$class'})):setText(get({This, okJButton}), "OK"),
        (get({get({This, okJButton}), '$class'})):addActionListener(get({This, okJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        AnalysisActionJDialogLayout = 'GroupLayout':new((get({get({This, analysisActionJDialog}), '$class'})):getContentPane(get({This, analysisActionJDialog}))),
        (fun(Target_N68419) -> (get({Target_N68419, '$class'})):setLayout(Target_N68419, AnalysisActionJDialogLayout) end)((get({get({This, analysisActionJDialog}), '$class'})):getContentPane(get({This, analysisActionJDialog}))),
        (get({AnalysisActionJDialogLayout, '$class'})):setHorizontalGroup(AnalysisActionJDialogLayout, (fun(Target_N68478) -> (get({Target_N68478, '$class'})):add(Target_N68478, (fun(Target_N68546) -> (get({Target_N68546, '$class'})):add(Target_N68546, (fun(Target_N68579) -> (get({Target_N68579, '$class'})):add(Target_N68579, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70243) -> (get({Target_N70243, '$class'})):add(Target_N70243, 25, 25, 25) end)((fun(Target_N70250) -> (get({Target_N70250, '$class'})):add(Target_N70250, get({This, titleJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N68586) -> (get({Target_N68586, '$class'})):add(Target_N68586, (fun(Target_N68654) -> (get({Target_N68654, '$class'})):addContainerGap(Target_N68654) end)((fun(Target_N68661) -> (get({Target_N68661, '$class'})):add(Target_N68661, (fun(Target_N69465) -> (get({Target_N69465, '$class'})):add(Target_N69465, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, maxJLabel}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 61, 'Short':'MAX_VALUE'()) end)((fun(Target_N69472) -> (get({Target_N69472, '$class'})):add(Target_N69472, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), (fun(Target_N69580) -> (get({Target_N69580, '$class'})):addPreferredGap(Target_N69580, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'}), 17, 'Short':'MAX_VALUE'()) end)((fun(Target_N69587) -> (get({Target_N69587, '$class'})):add(Target_N69587, (fun(Target_N69612) -> (get({Target_N69612, '$class'})):add(Target_N69612, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), (fun(Target_N69783) -> (get({Target_N69783, '$class'})):add(Target_N69783, (fun(Target_N69831) -> (get({Target_N69831, '$class'})):add(Target_N69831, get({This, maxGreenJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 43, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69838) -> (get({Target_N69838, '$class'})):add(Target_N69838, get({This, maxBlueJTextField})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N69790) -> (get({Target_N69790, '$class'})):add(Target_N69790, 1, 1, 1) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((fun(Target_N69619) -> (get({Target_N69619, '$class'})):add(Target_N69619, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, maxRedJTextField})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), false)))) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N68668) -> (get({Target_N68668, '$class'})):addPreferredGap(Target_N68668, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68675) -> (get({Target_N68675, '$class'})):add(Target_N68675, (fun(Target_N68869) -> (get({Target_N68869, '$class'})):add(Target_N68869, (fun(Target_N69056) -> (get({Target_N69056, '$class'})):add(Target_N69056, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, okJButton})) end)((fun(Target_N69063) -> (get({Target_N69063, '$class'})):add(Target_N69063, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, minRedJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 42, 'Short':'MAX_VALUE'()) end)((fun(Target_N69070) -> (get({Target_N69070, '$class'})):add(Target_N69070, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, minGreenJTextField})) end)((fun(Target_N69077) -> (get({Target_N69077, '$class'})):add(Target_N69077, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}), get({This, minBlueJTextField})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), false)))))) end)((fun(Target_N68876) -> (get({Target_N68876, '$class'})):add(Target_N68876, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), get({This, minJLabel}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 58, 'Short':'MAX_VALUE'()) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N68682) -> (get({Target_N68682, '$class'})):add(Target_N68682, 29, 29, 29) end)((fun(Target_N68689) -> (get({Target_N68689, '$class'})):add(Target_N68689, (fun(Target_N68714) -> (get({Target_N68714, '$class'})):add(Target_N68714, get({This, colorRangeJLabel})) end)((fun(Target_N68721) -> (get({Target_N68721, '$class'})):add(Target_N68721, get({This, redJLabel})) end)((fun(Target_N68728) -> (get({Target_N68728, '$class'})):add(Target_N68728, get({This, greenJLabel})) end)((fun(Target_N68735) -> (get({Target_N68735, '$class'})):add(Target_N68735, get({This, blueJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))))) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'}))))) end)((fun(Target_N68553) -> (get({Target_N68553, '$class'})):addContainerGap(Target_N68553) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({AnalysisActionJDialogLayout, '$class'})):setVerticalGroup(AnalysisActionJDialogLayout, (fun(Target_N70330) -> (get({Target_N70330, '$class'})):add(Target_N70330, (fun(Target_N70398) -> (get({Target_N70398, '$class'})):addContainerGap(Target_N70398, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70405) -> (get({Target_N70405, '$class'})):add(Target_N70405, get({This, okJButton})) end)((fun(Target_N70412) -> (get({Target_N70412, '$class'})):add(Target_N70412, 16, 16, 16) end)((fun(Target_N70419) -> (get({Target_N70419, '$class'})):add(Target_N70419, (fun(Target_N71668) -> (get({Target_N71668, '$class'})):add(Target_N71668, (fun(Target_N71755) -> (get({Target_N71755, '$class'})):add(Target_N71755, get({This, maxBlueJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71762) -> (get({Target_N71762, '$class'})):add(Target_N71762, get({This, minBlueJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N71675) -> (get({Target_N71675, '$class'})):add(Target_N71675, get({This, blueJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70426) -> (get({Target_N70426, '$class'})):addPreferredGap(Target_N70426, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70433) -> (get({Target_N70433, '$class'})):add(Target_N70433, (fun(Target_N71194) -> (get({Target_N71194, '$class'})):add(Target_N71194, (fun(Target_N71281) -> (get({Target_N71281, '$class'})):add(Target_N71281, get({This, maxGreenJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71288) -> (get({Target_N71288, '$class'})):add(Target_N71288, get({This, minGreenJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N71201) -> (get({Target_N71201, '$class'})):add(Target_N71201, get({This, greenJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70440) -> (get({Target_N70440, '$class'})):addPreferredGap(Target_N70440, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70447) -> (get({Target_N70447, '$class'})):add(Target_N70447, (fun(Target_N70720) -> (get({Target_N70720, '$class'})):add(Target_N70720, (fun(Target_N70807) -> (get({Target_N70807, '$class'})):add(Target_N70807, get({This, maxRedJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70814) -> (get({Target_N70814, '$class'})):add(Target_N70814, get({This, minRedJTextField}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))) end)((fun(Target_N70727) -> (get({Target_N70727, '$class'})):add(Target_N70727, get({This, redJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}))))) end)((fun(Target_N70454) -> (get({Target_N70454, '$class'})):addPreferredGap(Target_N70454, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70461) -> (get({Target_N70461, '$class'})):add(Target_N70461, (fun(Target_N70556) -> (get({Target_N70556, '$class'})):add(Target_N70556, get({This, maxJLabel})) end)((fun(Target_N70563) -> (get({Target_N70563, '$class'})):add(Target_N70563, get({This, colorRangeJLabel})) end)((fun(Target_N70570) -> (get({Target_N70570, '$class'})):add(Target_N70570, get({This, minJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))) end)((fun(Target_N70468) -> (get({Target_N70468, '$class'})):addPreferredGap(Target_N70468, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70475) -> (get({Target_N70475, '$class'})):add(Target_N70475, get({This, titleJLabel})) end)((get({AnalysisActionJDialogLayout, '$class'})):createSequentialGroup(AnalysisActionJDialogLayout)))))))))))))) end)((get({AnalysisActionJDialogLayout, '$class'})):createParallelGroup(AnalysisActionJDialogLayout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({This, '$class'})):setDefaultCloseOperation(This, get(allbinary_java:static_key('WindowConstants', 'EXIT_ON_CLOSE'))),
        (fun(Target_N72223) -> (get({Target_N72223, '$class'})):setLayout(Target_N72223, 'GridLayout':new(1, 0)) end)((get({This, '$class'})):getContentPane(This)),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), 'GridLayout':new(1, 0)),
        (fun(Target_N72318) -> (get({Target_N72318, '$class'})):add(Target_N72318, get({This, jPanel1})) end)((get({This, '$class'})):getContentPane(This)),
        (get({get({This, fileJMenu}), '$class'})):setText(get({This, fileJMenu}), "File"),
        (get({get({This, fileJMenu}), '$class'})):addActionListener(get({This, fileJMenu}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, openImageJMenuItem}), '$class'})):setText(get({This, openImageJMenuItem}), "Open"),
        (get({get({This, openImageJMenuItem}), '$class'})):addActionListener(get({This, openImageJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, fileJMenu}), '$class'})):add(get({This, fileJMenu}), get({This, openImageJMenuItem})),
        (get({get({This, mainJMenuBar}), '$class'})):add(get({This, mainJMenuBar}), get({This, fileJMenu})),
        (get({get({This, processingJMenu}), '$class'})):setText(get({This, processingJMenu}), "Processing"),
        (get({get({This, processingJMenu}), '$class'})):addActionListener(get({This, processingJMenu}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, analyzeJMenuItem}), '$class'})):setText(get({This, analyzeJMenuItem}), "Image Analyze"),
        (get({get({This, analyzeJMenuItem}), '$class'})):addActionListener(get({This, analyzeJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, analyzeJMenuItem})),
        (get({get({This, generateMirrorSpriteMenuItem}), '$class'})):setText(get({This, generateMirrorSpriteMenuItem}), "Mirror Sprite Generator"),
        (get({get({This, generateMirrorSpriteMenuItem}), '$class'})):addActionListener(get({This, generateMirrorSpriteMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, generateMirrorSpriteMenuItem})),
        (get({get({This, generateRotationSpriteJMenuItem}), '$class'})):setText(get({This, generateRotationSpriteJMenuItem}), "Rotation Sprite Generator"),
        (get({get({This, generateRotationSpriteJMenuItem}), '$class'})):addActionListener(get({This, generateRotationSpriteJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, generateRotationSpriteJMenuItem})),
        (get({get({This, generateSpriteSplitterMenuItem}), '$class'})):setText(get({This, generateSpriteSplitterMenuItem}), "Sprite Splitter Generator"),
        (get({get({This, generateSpriteSplitterMenuItem}), '$class'})):addActionListener(get({This, generateSpriteSplitterMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, generateSpriteSplitterMenuItem})),
        (get({get({This, generateRotationMenuItem}), '$class'})):setText(get({This, generateRotationMenuItem}), "Rotate Image Generator"),
        (get({get({This, generateRotationMenuItem}), '$class'})):addActionListener(get({This, generateRotationMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, generateRotationMenuItem})),
        (get({get({This, createStripImageJMenuItem}), '$class'})):setText(get({This, createStripImageJMenuItem}), "Multi Image Unifier"),
        (get({get({This, createStripImageJMenuItem}), '$class'})):addActionListener(get({This, createStripImageJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, createStripImageJMenuItem})),
        (get({get({This, mirrorJMenuItem}), '$class'})):setText(get({This, mirrorJMenuItem}), "Mirror Image(s)"),
        (get({get({This, mirrorJMenuItem}), '$class'})):addActionListener(get({This, mirrorJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, mirrorJMenuItem})),
        (get({get({This, scaleImagesJMenuItem}), '$class'})):setText(get({This, scaleImagesJMenuItem}), "Scale Image(s)"),
        (get({get({This, scaleImagesJMenuItem}), '$class'})):addActionListener(get({This, scaleImagesJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, scaleImagesJMenuItem})),
        (get({get({This, canvasImagesJMenuItem}), '$class'})):setText(get({This, canvasImagesJMenuItem}), "Canvas Image(s)"),
        (get({get({This, canvasImagesJMenuItem}), '$class'})):addActionListener(get({This, canvasImagesJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, canvasImagesJMenuItem})),
        (get({get({This, createIconImagesJMenuItem}), '$class'})):setText(get({This, createIconImagesJMenuItem}), "Create Icon Image(s)"),
        (get({get({This, createIconImagesJMenuItem}), '$class'})):addActionListener(get({This, createIconImagesJMenuItem}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, processingJMenu}), '$class'})):add(get({This, processingJMenu}), get({This, createIconImagesJMenuItem})),
        (get({get({This, mainJMenuBar}), '$class'})):add(get({This, mainJMenuBar}), get({This, processingJMenu})),
        (get({This, '$class'})):setJMenuBar(This, get({This, mainJMenuBar})),
        (get({This, '$class'})):pack(This).

createStripImageJMenuItemActionPerformed(This, Evt) ->
        try
            ImageUnifierJPanel = 'ImageUnifierJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), ImageUnifierJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageUnifierJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "createStripImageJMenuItemActionPerformed", E)
        end.

okJButtonActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "okJButtonActionPerformed"),
            ImageAnalysisResultsArray = (fun(Target_N75102) -> (get({Target_N75102, '$class'})):process(Target_N75102, (get({get({This, imageProcessorInput}), '$class'})):getBufferedImageArray(get({This, imageProcessorInput})), (get({This, '$class'})):getColorRangeInterface(This)) end)('ImageAnalysis':getInstance()),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), 'ImageAnalysisResultsJPanel':new(ImageAnalysisResultsArray)),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            (get({get({This, analysisActionJDialog}), '$class'})):setVisible(get({This, analysisActionJDialog}), false),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), undefined)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "okJButtonActionPerformed", E)
        end.

processingJMenuActionPerformed(This, Evt) ->
        ok.

openImageJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "openImageJMenuItemActionPerformed"),
            (get({get({This, fileJDialog}), '$class'})):setVisible(get({This, fileJDialog}), true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "openImageJMenuItemActionPerformed", E)
        end.

onFiles(This, Files) when (is_tuple(Files) orelse Files =:= undefined) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat(["Reading ", array:size(Files)]), " files."]), This, "onFiles"),
            'Arrays':sort(Files, 'Comparator':new() % Java anonymous class body: implement it as a module
%                 ok % compare
%                 ok % extractIndexNumberIfAnyFromFileName
),
            BufferedImageArray = array:new(array:size(Files), {default, undefined}),
            lists:foreach(fun(Index) ->
                array:set(Index, 'ImageIO':read(array:get(Index, Files)), BufferedImageArray),
                case (array:get(Index, BufferedImageArray) =:= undefined) of
                    true ->
                    erlang:error({'Exception', allbinary_java:string_concat(["Unable to read file: ", (fun(Target_N76741) -> (get({Target_N76741, '$class'})):getPath(Target_N76741) end)(array:get(Index, Files))])});
                    false -> ok
                end
            end, lists:seq(0, array:size(Files) - 1)),
            put({This, imageProcessorInput}, 'ImageProcessorInput':new(Files, BufferedImageArray)),
            (get({get({This, fileJDialog}), '$class'})):setVisible(get({This, fileJDialog}), false),
            case (get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)) =/= undefined) of
                true ->
                (fun(Target_N76966) -> (get({Target_N76966, '$class'})):setImageProcessorInput(Target_N76966, get({This, imageProcessorInput})) end)(get(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface)));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "onFiles", E)
        end;
onFiles(This, Argument1) ->
    'JFrame':onFiles(This, Argument1).

fileJMenuActionPerformed(This, Evt) ->
        ok.

analyzeJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "analyzeJMenuItemActionPerformed"),
            (get({get({This, analysisActionJDialog}), '$class'})):setVisible(get({This, analysisActionJDialog}), true)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "analyzeJMenuItemActionPerformed", E)
        end.

generateRotationSpriteJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "generateRotationSpriteJMenuItemActionPerformed"),
            SpriteImageJPanel = 'RotationSpriteImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), SpriteImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationSpriteJMenuItemActionPerformed", E)
        end.

generateSpriteSplitterMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "generateRotationSpriteJMenuItemActionPerformed"),
            ImageJPanel = 'SpriteSplitterImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), ImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E)
        end.

generateRotationMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "generateRotationSpriteJMenuItemActionPerformed"),
            RotationImageJPanel = 'RotationImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), RotationImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), RotationImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateRotationMenuItemActionPerformed", E)
        end.

scaleImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "scaleImagesJMenuItemActionPerformed"),
            ResizeImageJPanel = 'ResizeImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), ResizeImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E)
        end.

createIconsJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "createIconsJMenuItemActionPerformed"),
            CreateIconImagesJPanel = 'CreateIconImagesJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), CreateIconImagesJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), CreateIconImagesJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E)
        end.

canvasImagesJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "canvasImagesJMenuItemActionPerformed"),
            ResizeImageJPanel = 'CanvasImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), ResizeImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), ResizeImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "scaleImagesJMenuItemActionPerformed", E)
        end.

generateMirrorSpriteMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "generateMirrorSpriteJMenuItemActionPerformed"),
            SpriteImageJPanel = 'MirrorSpriteImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), SpriteImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), SpriteImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorSpriteJMenuItemActionPerformed", E)
        end.

mirrorJMenuItemActionPerformed(This, Evt) ->
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, "generateMirrorJMenuItemActionPerformed"),
            MirrorImageJPanel = 'MirrorImageJPanel':new(get({This, imageProcessorInput})),
            (get({get({This, jPanel1}), '$class'})):removeAll(get({This, jPanel1})),
            (get({get({This, jPanel1}), '$class'})):add(get({This, jPanel1}), MirrorImageJPanel),
            (get({get({This, jPanel1}), '$class'})):updateUI(get({This, jPanel1})),
            put(allbinary_java:static_key('ImageToolJFrame', imageProcessorInputCompositeInterface), MirrorImageJPanel)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "generateMirrorJMenuItemActionPerformed", E)
        end.

getColorRangeInterface(This) ->
        ColorRangeInterface = 'ColorRange':new(),
        (get({ColorRangeInterface, '$class'})):setMinRed(ColorRangeInterface, (fun(Target_N80486) -> (get({Target_N80486, '$class'})):intValue(Target_N80486) end)((fun(Target_N80506) -> (get({Target_N80506, '$class'})):getText(Target_N80506) end)((get({This, '$class'})):getMinRedJTextField(This)))),
        (get({ColorRangeInterface, '$class'})):setMaxRed(ColorRangeInterface, (fun(Target_N80551) -> (get({Target_N80551, '$class'})):intValue(Target_N80551) end)((fun(Target_N80571) -> (get({Target_N80571, '$class'})):getText(Target_N80571) end)((get({This, '$class'})):getMaxRedJTextField(This)))),
        (get({ColorRangeInterface, '$class'})):setMinGreen(ColorRangeInterface, (fun(Target_N80616) -> (get({Target_N80616, '$class'})):intValue(Target_N80616) end)((fun(Target_N80636) -> (get({Target_N80636, '$class'})):getText(Target_N80636) end)((get({This, '$class'})):getMinGreenJTextField(This)))),
        (get({ColorRangeInterface, '$class'})):setMaxGreen(ColorRangeInterface, (fun(Target_N80681) -> (get({Target_N80681, '$class'})):intValue(Target_N80681) end)((fun(Target_N80701) -> (get({Target_N80701, '$class'})):getText(Target_N80701) end)((get({This, '$class'})):getMaxGreenJTextField(This)))),
        (get({ColorRangeInterface, '$class'})):setMinBlue(ColorRangeInterface, (fun(Target_N80746) -> (get({Target_N80746, '$class'})):intValue(Target_N80746) end)((fun(Target_N80766) -> (get({Target_N80766, '$class'})):getText(Target_N80766) end)((get({This, '$class'})):getMinBlueJTextField(This)))),
        (get({ColorRangeInterface, '$class'})):setMaxBlue(ColorRangeInterface, (fun(Target_N80811) -> (get({Target_N80811, '$class'})):intValue(Target_N80811) end)((fun(Target_N80831) -> (get({Target_N80831, '$class'})):getText(Target_N80831) end)((get({This, '$class'})):getMaxBlueJTextField(This)))),
        ColorRangeInterface.

getMaxBlueJTextField(This) ->
        get({This, maxBlueJTextField}).

setMaxBlueJTextField(This, MaxBlueJTextField) ->
        put({This, maxBlueJTextField}, get({This, maxBlueJTextField})).

getMaxGreenJTextField(This) ->
        get({This, maxGreenJTextField}).

setMaxGreenJTextField(This, MaxGreenJTextField) ->
        put({This, maxGreenJTextField}, get({This, maxGreenJTextField})).

getMaxRedJTextField(This) ->
        get({This, maxRedJTextField}).

setMaxRedJTextField(This, MaxRedJTextField) ->
        put({This, maxRedJTextField}, get({This, maxRedJTextField})).

getMinBlueJTextField(This) ->
        get({This, minBlueJTextField}).

setMinBlueJTextField(This, MinBlueJTextField) ->
        put({This, minBlueJTextField}, get({This, minBlueJTextField})).

getMinGreenJTextField(This) ->
        get({This, minGreenJTextField}).

setMinGreenJTextField(This, MinGreenJTextField) ->
        put({This, minGreenJTextField}, get({This, minGreenJTextField})).

getMinRedJTextField(This) ->
        get({This, minRedJTextField}).

setMinRedJTextField(This, MinRedJTextField) ->
        put({This, minRedJTextField}, get({This, minRedJTextField})).

