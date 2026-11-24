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
% import org.allbinary.media.image.BufferedImageUtil2
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.media.image.MirrorImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JLayeredPane
% import javax.swing.JPanel

-module('MirrorSpriteImageJPanel').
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
    allbinary_java:init_field(This, horizontalJCheckBox, undefined),
    allbinary_java:init_field(This, imageHeightIsFrameSizeJCheckBox, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLayeredPane1, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, jPanel3, undefined),
    allbinary_java:init_field(This, verticleJCheckBox, undefined),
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
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), "Starting", This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66444) -> (get({Target_N66444, '$class'})):start(Target_N66444) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, jLayeredPane1}, 'JLayeredPane':new()),
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, imageHeightIsFrameSizeJCheckBox}, 'JCheckBox':new()),
        put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        put({This, verticleJCheckBox}, 'JCheckBox':new()),
        put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        put({This, generateJButton}, 'JButton':new()),
        put({This, jPanel3}, 'JPanel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68308) -> (get({Target_N68308, '$class'})):add(Target_N68308, 0, 507, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68425) -> (get({Target_N68425, '$class'})):add(Target_N68425, 0, 230, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, imageHeightIsFrameSizeJCheckBox}), '$class'})):setSelected(get({This, imageHeightIsFrameSizeJCheckBox}), true),
        (get({get({This, imageHeightIsFrameSizeJCheckBox}), '$class'})):setText(get({This, imageHeightIsFrameSizeJCheckBox}), "Image Height Is Frame Size"),
        (get({get({This, imageHeightIsFrameSizeJCheckBox}), '$class'})):setEnabled(get({This, imageHeightIsFrameSizeJCheckBox}), false),
        (get({get({This, imageHeightIsFrameSizeJCheckBox}), '$class'})):addActionListener(get({This, imageHeightIsFrameSizeJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, horizontalJCheckBox}), '$class'})):setSelected(get({This, horizontalJCheckBox}), true),
        (get({get({This, horizontalJCheckBox}), '$class'})):setText(get({This, horizontalJCheckBox}), "Horizontal"),
        (get({get({This, horizontalJCheckBox}), '$class'})):setEnabled(get({This, horizontalJCheckBox}), false),
        (get({get({This, verticleJCheckBox}), '$class'})):setText(get({This, verticleJCheckBox}), "Verticle"),
        (get({get({This, verticleJCheckBox}), '$class'})):setEnabled(get({This, verticleJCheckBox}), false),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setText(get({This, writeOverOriginalJCheckBox}), "Write Over Original"),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69199) -> (get({Target_N69199, '$class'})):add(Target_N69199, (fun(Target_N69267) -> (get({Target_N69267, '$class'})):add(Target_N69267, get({This, generateJButton})) end)((fun(Target_N69274) -> (get({Target_N69274, '$class'})):addPreferredGap(Target_N69274, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69281) -> (get({Target_N69281, '$class'})):add(Target_N69281, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69288) -> (get({Target_N69288, '$class'})):addPreferredGap(Target_N69288, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69295) -> (get({Target_N69295, '$class'})):add(Target_N69295, get({This, imageHeightIsFrameSizeJCheckBox})) end)((fun(Target_N69302) -> (get({Target_N69302, '$class'})):addPreferredGap(Target_N69302, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69309) -> (get({Target_N69309, '$class'})):add(Target_N69309, get({This, horizontalJCheckBox})) end)((fun(Target_N69316) -> (get({Target_N69316, '$class'})):addPreferredGap(Target_N69316, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69323) -> (get({Target_N69323, '$class'})):add(Target_N69323, get({This, verticleJCheckBox})) end)((fun(Target_N69330) -> (get({Target_N69330, '$class'})):addContainerGap(Target_N69330, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N69674) -> (get({Target_N69674, '$class'})):add(Target_N69674, (fun(Target_N69742) -> (get({Target_N69742, '$class'})):addContainerGap(Target_N69742) end)((fun(Target_N69749) -> (get({Target_N69749, '$class'})):add(Target_N69749, (fun(Target_N69774) -> (get({Target_N69774, '$class'})):add(Target_N69774, get({This, generateJButton}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69781) -> (get({Target_N69781, '$class'})):add(Target_N69781, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69788) -> (get({Target_N69788, '$class'})):add(Target_N69788, get({This, verticleJCheckBox})) end)((fun(Target_N69795) -> (get({Target_N69795, '$class'})):add(Target_N69795, get({This, horizontalJCheckBox})) end)((fun(Target_N69802) -> (get({Target_N69802, '$class'})):add(Target_N69802, get({This, imageHeightIsFrameSizeJCheckBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Results:"),
        JPanel3Layout = 'GroupLayout':new(get({This, jPanel3})),
        (get({get({This, jPanel3}), '$class'})):setLayout(get({This, jPanel3}), JPanel3Layout),
        (get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70301) -> (get({Target_N70301, '$class'})):add(Target_N70301, (fun(Target_N70369) -> (get({Target_N70369, '$class'})):addContainerGap(Target_N70369, 448, 'Short':'MAX_VALUE'()) end)((fun(Target_N70376) -> (get({Target_N70376, '$class'})):add(Target_N70376, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N70460) -> (get({Target_N70460, '$class'})):add(Target_N70460, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70680) -> (get({Target_N70680, '$class'})):add(Target_N70680, (fun(Target_N71061) -> (get({Target_N71061, '$class'})):addContainerGap(Target_N71061, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71068) -> (get({Target_N71068, '$class'})):add(Target_N71068, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70687) -> (get({Target_N70687, '$class'})):add(Target_N70687, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70694) -> (get({Target_N70694, '$class'})):add(Target_N70694, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70802) -> (get({Target_N70802, '$class'})):addContainerGap(Target_N70802) end)((fun(Target_N70809) -> (get({Target_N70809, '$class'})):add(Target_N70809, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70816) -> (get({Target_N70816, '$class'})):addContainerGap(Target_N70816) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71308) -> (get({Target_N71308, '$class'})):add(Target_N71308, (fun(Target_N71376) -> (get({Target_N71376, '$class'})):add(Target_N71376, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71383) -> (get({Target_N71383, '$class'})):addPreferredGap(Target_N71383, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71390) -> (get({Target_N71390, '$class'})):add(Target_N71390, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71397) -> (get({Target_N71397, '$class'})):addPreferredGap(Target_N71397, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71404) -> (get({Target_N71404, '$class'})):add(Target_N71404, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

imageHeightIsFrameSizeJCheckBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

