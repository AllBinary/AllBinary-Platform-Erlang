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
% import java.io.IOException
% import javax.imageio.ImageIO
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.image.ImageArrayRotationUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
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
% import org.allbinary.image.gui.RotationImageJPanel.RotationImageJPanel_Anon_process_1
% import org.allbinary.image.gui.RotationImageJPanel.RotationImageJPanel_Anon_initComponents_1
% import org.allbinary.image.gui.RotationImageJPanel.RotationImageJPanel_Anon_initComponents_2
% import org.allbinary.image.gui.RotationImageJPanel.RotationImageJPanel_Anon_initComponents_3

-module('RotationImageJPanel').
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
        (fun(Target_N66545) -> (erlang:get({Target_N66545, '$class'})):start(Target_N66545) end)('RotationImageJPanel_Anon_process_1':new(This)).

initComponents(This) ->
        erlang:put({This, jPanel1}, 'RotationImageJPanel_Anon_initComponents_1':new(This)),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, totalAngleJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N66989) -> (erlang:get({Target_N66989, '$class'})):setLayout(Target_N66989, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67040) -> (erlang:get({Target_N67040, '$class'})):add(Target_N67040, 0, 436, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67134) -> (erlang:get({Target_N67134, '$class'})):add(Target_N67134, 0, 227, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):setText(Target_N67211, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):addActionListener(Target_N67241, 'RotationImageJPanel_Anon_initComponents_2':new(This)) end)(erlang:get({This, generateJButton})),
        (fun(Target_N67282) -> (erlang:get({Target_N67282, '$class'})):setModel(Target_N67282, 'DefaultComboBoxModel':new(array:from_list([erlang:get({erlang:get({This, commonStrings}), 'UP'}), erlang:get({erlang:get({This, commonStrings}), 'DOWN'}), "-90", "90"]))) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):addActionListener(Target_N67394, 'RotationImageJPanel_Anon_initComponents_3':new(This)) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N67435) -> (erlang:get({Target_N67435, '$class'})):setText(Target_N67435, "Total Angle:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N67465) -> (erlang:get({Target_N67465, '$class'})):setText(Target_N67465, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N67600) -> (erlang:get({Target_N67600, '$class'})):setLayout(Target_N67600, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N67651) -> (erlang:get({Target_N67651, '$class'})):add(Target_N67651, (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):addContainerGap(Target_N67696, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):add(Target_N67703, erlang:get({This, generateJButton})) end)((fun(Target_N67710) -> (erlang:get({Target_N67710, '$class'})):addPreferredGap(Target_N67710, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):add(Target_N67717, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N67724) -> (erlang:get({Target_N67724, '$class'})):addPreferredGap(Target_N67724, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):add(Target_N67731, erlang:get({This, totalAngleJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):addPreferredGap(Target_N67738, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):add(Target_N67745, erlang:get({This, jLabel3})) end)((fun(Target_N67752) -> (erlang:get({Target_N67752, '$class'})):addPreferredGap(Target_N67752, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N67759) -> (erlang:get({Target_N67759, '$class'})):add(Target_N67759, erlang:get({This, jLabel1})) end)((fun(Target_N67766) -> (erlang:get({Target_N67766, '$class'})):add(Target_N67766, 8, 8, 8) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):add(Target_N68062, (fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):add(Target_N68107, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68114) -> (erlang:get({Target_N68114, '$class'})):add(Target_N68114, erlang:get({This, jLabel3})) end)((fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):add(Target_N68121, erlang:get({This, totalAngleJComboBox}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68128) -> (erlang:get({Target_N68128, '$class'})):add(Target_N68128, erlang:get({This, generateJButton})) end)((fun(Target_N68135) -> (erlang:get({Target_N68135, '$class'})):add(Target_N68135, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'BASELINE'))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (fun(Target_N68297) -> (erlang:get({Target_N68297, '$class'})):setText(Target_N68297, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N68428) -> (erlang:get({Target_N68428, '$class'})):setLayout(Target_N68428, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N68479) -> (erlang:get({Target_N68479, '$class'})):add(Target_N68479, (fun(Target_N68524) -> (erlang:get({Target_N68524, '$class'})):addContainerGap(Target_N68524, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N68531) -> (erlang:get({Target_N68531, '$class'})):add(Target_N68531, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N68615) -> (erlang:get({Target_N68615, '$class'})):add(Target_N68615, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N68812) -> (erlang:get({Target_N68812, '$class'})):add(Target_N68812, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68819) -> (erlang:get({Target_N68819, '$class'})):add(Target_N68819, (fun(Target_N68950) -> (erlang:get({Target_N68950, '$class'})):addContainerGap(Target_N68950) end)((fun(Target_N68957) -> (erlang:get({Target_N68957, '$class'})):add(Target_N68957, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N68964) -> (erlang:get({Target_N68964, '$class'})):addContainerGap(Target_N68964) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N68826) -> (erlang:get({Target_N68826, '$class'})):add(Target_N68826, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69138) -> (erlang:get({Target_N69138, '$class'})):add(Target_N69138, (fun(Target_N69183) -> (erlang:get({Target_N69183, '$class'})):add(Target_N69183, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N69190) -> (erlang:get({Target_N69190, '$class'})):addPreferredGap(Target_N69190, erlang:get(allbinary_java:static_key('LayoutStyle', 'RELATED'))) end)((fun(Target_N69197) -> (erlang:get({Target_N69197, '$class'})):add(Target_N69197, erlang:get({This, jPanel3}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69204) -> (erlang:get({Target_N69204, '$class'})):addPreferredGap(Target_N69204, erlang:get(allbinary_java:static_key('LayoutStyle', 'UNRELATED'))) end)((fun(Target_N69211) -> (erlang:get({Target_N69211, '$class'})):add(Target_N69211, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

totalAngleJComboBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        erlang:put({This, result}, GeneratedBufferedImage),
        (fun(Target_N70038) -> (erlang:get({Target_N70038, '$class'})):repaint(Target_N70038) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N69999', file}, array:get(Index, (fun(Target_N70084) -> (erlang:get({Target_N70084, '$class'})):getFiles(Target_N70084) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N70127) -> (erlang:get({Target_N70127, '$class'})):isSelected(Target_N70127) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N69999', filePath}, (fun(Target_N70163) -> (erlang:get({Target_N70163, '$class'})):getAbsolutePath(Target_N70163) end)(erlang:get({local, ?MODULE, 'N69999', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N69999', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N69999', filePath}, (fun(Target_N70271) -> (erlang:get({Target_N70271, '$class'})):toString(Target_N70271) end)((fun(Target_N70278) -> (erlang:get({Target_N70278, '$class'})):append(Target_N70278, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N70285) -> (erlang:get({Target_N70285, '$class'})):append(Target_N70285, Name) end)((fun(Target_N70292) -> (erlang:get({Target_N70292, '$class'})):append(Target_N70292, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N70299) -> (erlang:get({Target_N70299, '$class'})):append(Target_N70299, string:slice(erlang:get({local, ?MODULE, 'N69999', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N69999', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N69999', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N69999', file})),
        (fun(Target_N70566) -> (erlang:get({Target_N70566, '$class'})):putF(Target_N70566, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", erlang:get({local, ?MODULE, 'N69999', file})]), " Wrote: "]), IsWritten]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

