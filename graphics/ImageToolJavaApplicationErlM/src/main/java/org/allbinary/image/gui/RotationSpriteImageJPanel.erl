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
        (fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):start(Target_N66462) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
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
        (fun(Target_N68481) -> (erlang:get({Target_N68481, '$class'})):setLayout(Target_N68481, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68532) -> (erlang:get({Target_N68532, '$class'})):add(Target_N68532, 0, 436, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68649) -> (erlang:get({Target_N68649, '$class'})):add(Target_N68649, 0, 227, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N68749) -> (erlang:get({Target_N68749, '$class'})):setModel(Target_N68749, 'DefaultComboBoxModel':new(array:from_list([erlang:get({'CommonPhoneStrings':getInstance(), 'FOUR'}), erlang:get({'CommonPhoneStrings':getInstance(), 'NINE'}), "18", "20", "36"]))) end)(erlang:get({This, totalFramesJComboBox})),
        (fun(Target_N68875) -> (erlang:get({Target_N68875, '$class'})):setText(Target_N68875, "Total Frames:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N68905) -> (erlang:get({Target_N68905, '$class'})):setText(Target_N68905, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N68935) -> (erlang:get({Target_N68935, '$class'})):addActionListener(Target_N68935, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        (fun(Target_N69044) -> (erlang:get({Target_N69044, '$class'})):setModel(Target_N69044, 'DefaultComboBoxModel':new(array:from_list(["360", "90"]))) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N69118) -> (erlang:get({Target_N69118, '$class'})):addActionListener(Target_N69118, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N69227) -> (erlang:get({Target_N69227, '$class'})):setText(Target_N69227, "Total Angle:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N69257) -> (erlang:get({Target_N69257, '$class'})):setText(Target_N69257, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N69392) -> (erlang:get({Target_N69392, '$class'})):setLayout(Target_N69392, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69443) -> (erlang:get({Target_N69443, '$class'})):add(Target_N69443, (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):addContainerGap(Target_N69511, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N69518) -> (erlang:get({Target_N69518, '$class'})):add(Target_N69518, erlang:get({This, generateJButton})) end)((fun(Target_N69525) -> (erlang:get({Target_N69525, '$class'})):addPreferredGap(Target_N69525, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69532) -> (erlang:get({Target_N69532, '$class'})):add(Target_N69532, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69539) -> (erlang:get({Target_N69539, '$class'})):addPreferredGap(Target_N69539, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69546) -> (erlang:get({Target_N69546, '$class'})):add(Target_N69546, erlang:get({This, totalAngleJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69553) -> (erlang:get({Target_N69553, '$class'})):addPreferredGap(Target_N69553, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69560) -> (erlang:get({Target_N69560, '$class'})):add(Target_N69560, erlang:get({This, jLabel3})) end)((fun(Target_N69567) -> (erlang:get({Target_N69567, '$class'})):addPreferredGap(Target_N69567, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69574) -> (erlang:get({Target_N69574, '$class'})):add(Target_N69574, erlang:get({This, totalFramesJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69581) -> (erlang:get({Target_N69581, '$class'})):addPreferredGap(Target_N69581, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69588) -> (erlang:get({Target_N69588, '$class'})):add(Target_N69588, erlang:get({This, jLabel1})) end)((fun(Target_N69595) -> (erlang:get({Target_N69595, '$class'})):add(Target_N69595, 8, 8, 8) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N70251) -> (erlang:get({Target_N70251, '$class'})):add(Target_N70251, (fun(Target_N70319) -> (erlang:get({Target_N70319, '$class'})):add(Target_N70319, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N70326) -> (erlang:get({Target_N70326, '$class'})):add(Target_N70326, erlang:get({This, jLabel3})) end)((fun(Target_N70333) -> (erlang:get({Target_N70333, '$class'})):add(Target_N70333, erlang:get({This, totalAngleJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70340) -> (erlang:get({Target_N70340, '$class'})):add(Target_N70340, erlang:get({This, generateJButton})) end)((fun(Target_N70347) -> (erlang:get({Target_N70347, '$class'})):add(Target_N70347, erlang:get({This, totalFramesJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70354) -> (erlang:get({Target_N70354, '$class'})):add(Target_N70354, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N70740) -> (erlang:get({Target_N70740, '$class'})):setText(Target_N70740, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N70871) -> (erlang:get({Target_N70871, '$class'})):setLayout(Target_N70871, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70922) -> (erlang:get({Target_N70922, '$class'})):add(Target_N70922, (fun(Target_N70990) -> (erlang:get({Target_N70990, '$class'})):addContainerGap(Target_N70990, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N70997) -> (erlang:get({Target_N70997, '$class'})):add(Target_N70997, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N71081) -> (erlang:get({Target_N71081, '$class'})):add(Target_N71081, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71301) -> (erlang:get({Target_N71301, '$class'})):add(Target_N71301, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71308) -> (erlang:get({Target_N71308, '$class'})):add(Target_N71308, (fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):addContainerGap(Target_N71531) end)((fun(Target_N71538) -> (erlang:get({Target_N71538, '$class'})):add(Target_N71538, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71545) -> (erlang:get({Target_N71545, '$class'})):addContainerGap(Target_N71545) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71315) -> (erlang:get({Target_N71315, '$class'})):add(Target_N71315, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71811) -> (erlang:get({Target_N71811, '$class'})):add(Target_N71811, (fun(Target_N71879) -> (erlang:get({Target_N71879, '$class'})):add(Target_N71879, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71886) -> (erlang:get({Target_N71886, '$class'})):addPreferredGap(Target_N71886, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71893) -> (erlang:get({Target_N71893, '$class'})):add(Target_N71893, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71900) -> (erlang:get({Target_N71900, '$class'})):addPreferredGap(Target_N71900, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N71907) -> (erlang:get({Target_N71907, '$class'})):add(Target_N71907, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

totalAngleJComboBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

