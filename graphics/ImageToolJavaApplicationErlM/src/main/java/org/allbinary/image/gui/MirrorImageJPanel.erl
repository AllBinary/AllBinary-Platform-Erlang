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
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.MirrorImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.ButtonGroup
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JLayeredPane
% import javax.swing.JPanel
% import javax.swing.JRadioButton

-module('MirrorImageJPanel').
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
    allbinary_java:init_field(This, buttonGroup, undefined),
    allbinary_java:init_field(This, generateJButton, undefined),
    allbinary_java:init_field(This, horizontalJCheckBox, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLayeredPane1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, jPanel3, undefined),
    allbinary_java:init_field(This, renameJRadioButton, undefined),
    allbinary_java:init_field(This, verticleJCheckBox, undefined),
    allbinary_java:init_field(This, writeOverOriginalJRadioButton, undefined),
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
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66454) -> (get({Target_N66454, '$class'})):start(Target_N66454) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, jLayeredPane1}, 'JLayeredPane':new()),
        put({This, buttonGroup}, 'ButtonGroup':new()),
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        put({This, verticleJCheckBox}, 'JCheckBox':new()),
        put({This, generateJButton}, 'JButton':new()),
        put({This, renameJRadioButton}, 'JRadioButton':new()),
        put({This, writeOverOriginalJRadioButton}, 'JRadioButton':new()),
        put({This, jPanel3}, 'JPanel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68300) -> (get({Target_N68300, '$class'})):add(Target_N68300, 0, 522, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68417) -> (get({Target_N68417, '$class'})):add(Target_N68417, 0, 230, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, horizontalJCheckBox}), '$class'})):setSelected(get({This, horizontalJCheckBox}), true),
        (get({get({This, horizontalJCheckBox}), '$class'})):setText(get({This, horizontalJCheckBox}), "Horizontal"),
        (get({get({This, horizontalJCheckBox}), '$class'})):setEnabled(get({This, horizontalJCheckBox}), false),
        (get({get({This, verticleJCheckBox}), '$class'})):setText(get({This, verticleJCheckBox}), "Verticle"),
        (get({get({This, verticleJCheckBox}), '$class'})):setEnabled(get({This, verticleJCheckBox}), false),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, renameJRadioButton}), '$class'})):setText(get({This, renameJRadioButton}), "Save As filename_mirror"),
        (get({get({This, renameJRadioButton}), '$class'})):addActionListener(get({This, renameJRadioButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, writeOverOriginalJRadioButton}), '$class'})):setText(get({This, writeOverOriginalJRadioButton}), "Write Over Original"),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69127) -> (get({Target_N69127, '$class'})):add(Target_N69127, (fun(Target_N69195) -> (get({Target_N69195, '$class'})):add(Target_N69195, 37, 37, 37) end)((fun(Target_N69202) -> (get({Target_N69202, '$class'})):add(Target_N69202, get({This, generateJButton})) end)((fun(Target_N69209) -> (get({Target_N69209, '$class'})):addPreferredGap(Target_N69209, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69216) -> (get({Target_N69216, '$class'})):add(Target_N69216, get({This, renameJRadioButton})) end)((fun(Target_N69223) -> (get({Target_N69223, '$class'})):addPreferredGap(Target_N69223, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69230) -> (get({Target_N69230, '$class'})):add(Target_N69230, get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N69237) -> (get({Target_N69237, '$class'})):addPreferredGap(Target_N69237, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69244) -> (get({Target_N69244, '$class'})):add(Target_N69244, get({This, horizontalJCheckBox})) end)((fun(Target_N69251) -> (get({Target_N69251, '$class'})):addPreferredGap(Target_N69251, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69258) -> (get({Target_N69258, '$class'})):add(Target_N69258, get({This, verticleJCheckBox})) end)((fun(Target_N69265) -> (get({Target_N69265, '$class'})):addContainerGap(Target_N69265, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N69625) -> (get({Target_N69625, '$class'})):add(Target_N69625, (fun(Target_N69693) -> (get({Target_N69693, '$class'})):addContainerGap(Target_N69693) end)((fun(Target_N69700) -> (get({Target_N69700, '$class'})):add(Target_N69700, (fun(Target_N69725) -> (get({Target_N69725, '$class'})):add(Target_N69725, get({This, generateJButton})) end)((fun(Target_N69732) -> (get({Target_N69732, '$class'})):add(Target_N69732, get({This, renameJRadioButton})) end)((fun(Target_N69739) -> (get({Target_N69739, '$class'})):add(Target_N69739, get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N69746) -> (get({Target_N69746, '$class'})):add(Target_N69746, get({This, verticleJCheckBox})) end)((fun(Target_N69753) -> (get({Target_N69753, '$class'})):add(Target_N69753, get({This, horizontalJCheckBox})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Results:"),
        JPanel3Layout = 'GroupLayout':new(get({This, jPanel3})),
        (get({get({This, jPanel3}), '$class'})):setLayout(get({This, jPanel3}), JPanel3Layout),
        (get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70072) -> (get({Target_N70072, '$class'})):add(Target_N70072, (fun(Target_N70140) -> (get({Target_N70140, '$class'})):addContainerGap(Target_N70140, 433, 'Short':'MAX_VALUE'()) end)((fun(Target_N70147) -> (get({Target_N70147, '$class'})):add(Target_N70147, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N70231) -> (get({Target_N70231, '$class'})):add(Target_N70231, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70451) -> (get({Target_N70451, '$class'})):add(Target_N70451, (fun(Target_N70832) -> (get({Target_N70832, '$class'})):addContainerGap(Target_N70832, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70839) -> (get({Target_N70839, '$class'})):add(Target_N70839, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70458) -> (get({Target_N70458, '$class'})):add(Target_N70458, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70465) -> (get({Target_N70465, '$class'})):add(Target_N70465, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70573) -> (get({Target_N70573, '$class'})):addContainerGap(Target_N70573) end)((fun(Target_N70580) -> (get({Target_N70580, '$class'})):add(Target_N70580, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70587) -> (get({Target_N70587, '$class'})):addContainerGap(Target_N70587) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71055) -> (get({Target_N71055, '$class'})):add(Target_N71055, (fun(Target_N71123) -> (get({Target_N71123, '$class'})):add(Target_N71123, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71130) -> (get({Target_N71130, '$class'})):addPreferredGap(Target_N71130, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71137) -> (get({Target_N71137, '$class'})):add(Target_N71137, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71144) -> (get({Target_N71144, '$class'})):addPreferredGap(Target_N71144, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71151) -> (get({Target_N71151, '$class'})):add(Target_N71151, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

renameJRadioButtonActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

