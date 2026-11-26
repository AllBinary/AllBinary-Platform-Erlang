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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):putF(Target_N66306, "Starting", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):start(Target_N66454) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, jLayeredPane1}, 'JLayeredPane':new()),
        erlang:put({This, buttonGroup}, 'ButtonGroup':new()),
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, verticleJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, renameJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, writeOverOriginalJRadioButton}, 'JRadioButton':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N68249) -> (erlang:get({Target_N68249, '$class'})):setLayout(Target_N68249, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):add(Target_N68300, 0, 522, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68417) -> (erlang:get({Target_N68417, '$class'})):add(Target_N68417, 0, 230, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N68517) -> (erlang:get({Target_N68517, '$class'})):setSelected(Target_N68517, true) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68547) -> (erlang:get({Target_N68547, '$class'})):setText(Target_N68547, "Horizontal") end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68577) -> (erlang:get({Target_N68577, '$class'})):setEnabled(Target_N68577, false) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68607) -> (erlang:get({Target_N68607, '$class'})):setText(Target_N68607, "Verticle") end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):setEnabled(Target_N68637, false) end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N68667) -> (erlang:get({Target_N68667, '$class'})):setText(Target_N68667, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N68697) -> (erlang:get({Target_N68697, '$class'})):addActionListener(Target_N68697, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        (fun(Target_N68806) -> (erlang:get({Target_N68806, '$class'})):setText(Target_N68806, "Save As filename_mirror") end)(erlang:get({This, renameJRadioButton})),
        (fun(Target_N68836) -> (erlang:get({Target_N68836, '$class'})):addActionListener(Target_N68836, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, renameJRadioButton})),
        (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):setText(Target_N68945, "Write Over Original") end)(erlang:get({This, writeOverOriginalJRadioButton})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):setLayout(Target_N69076, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69127) -> (erlang:get({Target_N69127, '$class'})):add(Target_N69127, (fun(Target_N69195) -> (erlang:get({Target_N69195, '$class'})):add(Target_N69195, 37, 37, 37) end)((fun(Target_N69202) -> (erlang:get({Target_N69202, '$class'})):add(Target_N69202, erlang:get({This, generateJButton})) end)((fun(Target_N69209) -> (erlang:get({Target_N69209, '$class'})):addPreferredGap(Target_N69209, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69216) -> (erlang:get({Target_N69216, '$class'})):add(Target_N69216, erlang:get({This, renameJRadioButton})) end)((fun(Target_N69223) -> (erlang:get({Target_N69223, '$class'})):addPreferredGap(Target_N69223, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69230) -> (erlang:get({Target_N69230, '$class'})):add(Target_N69230, erlang:get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N69237) -> (erlang:get({Target_N69237, '$class'})):addPreferredGap(Target_N69237, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69244) -> (erlang:get({Target_N69244, '$class'})):add(Target_N69244, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N69251) -> (erlang:get({Target_N69251, '$class'})):addPreferredGap(Target_N69251, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69258) -> (erlang:get({Target_N69258, '$class'})):add(Target_N69258, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N69265) -> (erlang:get({Target_N69265, '$class'})):addContainerGap(Target_N69265, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N69625) -> (erlang:get({Target_N69625, '$class'})):add(Target_N69625, (fun(Target_N69693) -> (erlang:get({Target_N69693, '$class'})):addContainerGap(Target_N69693) end)((fun(Target_N69700) -> (erlang:get({Target_N69700, '$class'})):add(Target_N69700, (fun(Target_N69725) -> (erlang:get({Target_N69725, '$class'})):add(Target_N69725, erlang:get({This, generateJButton})) end)((fun(Target_N69732) -> (erlang:get({Target_N69732, '$class'})):add(Target_N69732, erlang:get({This, renameJRadioButton})) end)((fun(Target_N69739) -> (erlang:get({Target_N69739, '$class'})):add(Target_N69739, erlang:get({This, writeOverOriginalJRadioButton})) end)((fun(Target_N69746) -> (erlang:get({Target_N69746, '$class'})):add(Target_N69746, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N69753) -> (erlang:get({Target_N69753, '$class'})):add(Target_N69753, erlang:get({This, horizontalJCheckBox})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N69890) -> (erlang:get({Target_N69890, '$class'})):setText(Target_N69890, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N70021) -> (erlang:get({Target_N70021, '$class'})):setLayout(Target_N70021, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70072) -> (erlang:get({Target_N70072, '$class'})):add(Target_N70072, (fun(Target_N70140) -> (erlang:get({Target_N70140, '$class'})):addContainerGap(Target_N70140, 433, 'Short':'MAX_VALUE'()) end)((fun(Target_N70147) -> (erlang:get({Target_N70147, '$class'})):add(Target_N70147, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N70231) -> (erlang:get({Target_N70231, '$class'})):add(Target_N70231, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70451) -> (erlang:get({Target_N70451, '$class'})):add(Target_N70451, (fun(Target_N70832) -> (erlang:get({Target_N70832, '$class'})):addContainerGap(Target_N70832, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70839) -> (erlang:get({Target_N70839, '$class'})):add(Target_N70839, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70458) -> (erlang:get({Target_N70458, '$class'})):add(Target_N70458, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70465) -> (erlang:get({Target_N70465, '$class'})):add(Target_N70465, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70573) -> (erlang:get({Target_N70573, '$class'})):addContainerGap(Target_N70573) end)((fun(Target_N70580) -> (erlang:get({Target_N70580, '$class'})):add(Target_N70580, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70587) -> (erlang:get({Target_N70587, '$class'})):addContainerGap(Target_N70587) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71055) -> (erlang:get({Target_N71055, '$class'})):add(Target_N71055, (fun(Target_N71123) -> (erlang:get({Target_N71123, '$class'})):add(Target_N71123, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71130) -> (erlang:get({Target_N71130, '$class'})):addPreferredGap(Target_N71130, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71137) -> (erlang:get({Target_N71137, '$class'})):add(Target_N71137, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71144) -> (erlang:get({Target_N71144, '$class'})):addPreferredGap(Target_N71144, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71151) -> (erlang:get({Target_N71151, '$class'})):add(Target_N71151, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

renameJRadioButtonActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

