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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, imageStrings}, 'ImageStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66462) -> (get({Target_N66462, '$class'})):start(Target_N66462) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, totalFramesJComboBox}, 'JComboBox':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, generateJButton}, 'JButton':new()),
        put({This, totalAngleJComboBox}, 'JComboBox':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        put({This, jPanel3}, 'JPanel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68532) -> (get({Target_N68532, '$class'})):add(Target_N68532, 0, 436, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68649) -> (get({Target_N68649, '$class'})):add(Target_N68649, 0, 227, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, totalFramesJComboBox}), '$class'})):setModel(get({This, totalFramesJComboBox}), 'DefaultComboBoxModel':new(array:from_list([get({'CommonPhoneStrings':getInstance(), 'FOUR'}), get({'CommonPhoneStrings':getInstance(), 'NINE'}), "18", "20", "36"]))),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Total Frames:"),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, totalAngleJComboBox}), '$class'})):setModel(get({This, totalAngleJComboBox}), 'DefaultComboBoxModel':new(array:from_list(["360", "90"]))),
        (get({get({This, totalAngleJComboBox}), '$class'})):addActionListener(get({This, totalAngleJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Total Angle:"),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setText(get({This, writeOverOriginalJCheckBox}), "Write Over Original"),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69443) -> (get({Target_N69443, '$class'})):add(Target_N69443, (fun(Target_N69511) -> (get({Target_N69511, '$class'})):addContainerGap(Target_N69511, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N69518) -> (get({Target_N69518, '$class'})):add(Target_N69518, get({This, generateJButton})) end)((fun(Target_N69525) -> (get({Target_N69525, '$class'})):addPreferredGap(Target_N69525, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69532) -> (get({Target_N69532, '$class'})):add(Target_N69532, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69539) -> (get({Target_N69539, '$class'})):addPreferredGap(Target_N69539, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69546) -> (get({Target_N69546, '$class'})):add(Target_N69546, get({This, totalAngleJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69553) -> (get({Target_N69553, '$class'})):addPreferredGap(Target_N69553, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69560) -> (get({Target_N69560, '$class'})):add(Target_N69560, get({This, jLabel3})) end)((fun(Target_N69567) -> (get({Target_N69567, '$class'})):addPreferredGap(Target_N69567, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69574) -> (get({Target_N69574, '$class'})):add(Target_N69574, get({This, totalFramesJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69581) -> (get({Target_N69581, '$class'})):addPreferredGap(Target_N69581, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69588) -> (get({Target_N69588, '$class'})):add(Target_N69588, get({This, jLabel1})) end)((fun(Target_N69595) -> (get({Target_N69595, '$class'})):add(Target_N69595, 8, 8, 8) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N70251) -> (get({Target_N70251, '$class'})):add(Target_N70251, (fun(Target_N70319) -> (get({Target_N70319, '$class'})):add(Target_N70319, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N70326) -> (get({Target_N70326, '$class'})):add(Target_N70326, get({This, jLabel3})) end)((fun(Target_N70333) -> (get({Target_N70333, '$class'})):add(Target_N70333, get({This, totalAngleJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70340) -> (get({Target_N70340, '$class'})):add(Target_N70340, get({This, generateJButton})) end)((fun(Target_N70347) -> (get({Target_N70347, '$class'})):add(Target_N70347, get({This, totalFramesJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70354) -> (get({Target_N70354, '$class'})):add(Target_N70354, get({This, jLabel1})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'}))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Results:"),
        JPanel3Layout = 'GroupLayout':new(get({This, jPanel3})),
        (get({get({This, jPanel3}), '$class'})):setLayout(get({This, jPanel3}), JPanel3Layout),
        (get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70922) -> (get({Target_N70922, '$class'})):add(Target_N70922, (fun(Target_N70990) -> (get({Target_N70990, '$class'})):addContainerGap(Target_N70990, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N70997) -> (get({Target_N70997, '$class'})):add(Target_N70997, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N71081) -> (get({Target_N71081, '$class'})):add(Target_N71081, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71301) -> (get({Target_N71301, '$class'})):add(Target_N71301, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71308) -> (get({Target_N71308, '$class'})):add(Target_N71308, (fun(Target_N71531) -> (get({Target_N71531, '$class'})):addContainerGap(Target_N71531) end)((fun(Target_N71538) -> (get({Target_N71538, '$class'})):add(Target_N71538, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71545) -> (get({Target_N71545, '$class'})):addContainerGap(Target_N71545) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71315) -> (get({Target_N71315, '$class'})):add(Target_N71315, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71811) -> (get({Target_N71811, '$class'})):add(Target_N71811, (fun(Target_N71879) -> (get({Target_N71879, '$class'})):add(Target_N71879, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71886) -> (get({Target_N71886, '$class'})):addPreferredGap(Target_N71886, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71893) -> (get({Target_N71893, '$class'})):add(Target_N71893, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71900) -> (get({Target_N71900, '$class'})):addPreferredGap(Target_N71900, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N71907) -> (get({Target_N71907, '$class'})):add(Target_N71907, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

totalAngleJComboBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

