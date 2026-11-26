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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (fun(Target_N66296) -> (erlang:get({Target_N66296, '$class'})):putF(Target_N66296, "Starting", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):initComponents(This),
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66444) -> (erlang:get({Target_N66444, '$class'})):start(Target_N66444) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, jLayeredPane1}, 'JLayeredPane':new()),
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, imageHeightIsFrameSizeJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, horizontalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, verticleJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N68257) -> (erlang:get({Target_N68257, '$class'})):setLayout(Target_N68257, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68308) -> (erlang:get({Target_N68308, '$class'})):add(Target_N68308, 0, 507, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68425) -> (erlang:get({Target_N68425, '$class'})):add(Target_N68425, 0, 230, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):setSelected(Target_N68525, true) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N68555) -> (erlang:get({Target_N68555, '$class'})):setText(Target_N68555, "Image Height Is Frame Size") end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N68585) -> (erlang:get({Target_N68585, '$class'})):setEnabled(Target_N68585, false) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N68615) -> (erlang:get({Target_N68615, '$class'})):addActionListener(Target_N68615, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, imageHeightIsFrameSizeJCheckBox})),
        (fun(Target_N68724) -> (erlang:get({Target_N68724, '$class'})):setSelected(Target_N68724, true) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):setText(Target_N68754, "Horizontal") end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68784) -> (erlang:get({Target_N68784, '$class'})):setEnabled(Target_N68784, false) end)(erlang:get({This, horizontalJCheckBox})),
        (fun(Target_N68814) -> (erlang:get({Target_N68814, '$class'})):setText(Target_N68814, "Verticle") end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N68844) -> (erlang:get({Target_N68844, '$class'})):setEnabled(Target_N68844, false) end)(erlang:get({This, verticleJCheckBox})),
        (fun(Target_N68874) -> (erlang:get({Target_N68874, '$class'})):setText(Target_N68874, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N68908) -> (erlang:get({Target_N68908, '$class'})):setText(Target_N68908, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N68938) -> (erlang:get({Target_N68938, '$class'})):addActionListener(Target_N68938, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N69148) -> (erlang:get({Target_N69148, '$class'})):setLayout(Target_N69148, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):add(Target_N69199, (fun(Target_N69267) -> (erlang:get({Target_N69267, '$class'})):add(Target_N69267, erlang:get({This, generateJButton})) end)((fun(Target_N69274) -> (erlang:get({Target_N69274, '$class'})):addPreferredGap(Target_N69274, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69281) -> (erlang:get({Target_N69281, '$class'})):add(Target_N69281, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):addPreferredGap(Target_N69288, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69295) -> (erlang:get({Target_N69295, '$class'})):add(Target_N69295, erlang:get({This, imageHeightIsFrameSizeJCheckBox})) end)((fun(Target_N69302) -> (erlang:get({Target_N69302, '$class'})):addPreferredGap(Target_N69302, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N69309) -> (erlang:get({Target_N69309, '$class'})):add(Target_N69309, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N69316) -> (erlang:get({Target_N69316, '$class'})):addPreferredGap(Target_N69316, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N69323) -> (erlang:get({Target_N69323, '$class'})):add(Target_N69323, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N69330) -> (erlang:get({Target_N69330, '$class'})):addContainerGap(Target_N69330, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N69674) -> (erlang:get({Target_N69674, '$class'})):add(Target_N69674, (fun(Target_N69742) -> (erlang:get({Target_N69742, '$class'})):addContainerGap(Target_N69742) end)((fun(Target_N69749) -> (erlang:get({Target_N69749, '$class'})):add(Target_N69749, (fun(Target_N69774) -> (erlang:get({Target_N69774, '$class'})):add(Target_N69774, erlang:get({This, generateJButton}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N69781) -> (erlang:get({Target_N69781, '$class'})):add(Target_N69781, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N69788) -> (erlang:get({Target_N69788, '$class'})):add(Target_N69788, erlang:get({This, verticleJCheckBox})) end)((fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):add(Target_N69795, erlang:get({This, horizontalJCheckBox})) end)((fun(Target_N69802) -> (erlang:get({Target_N69802, '$class'})):add(Target_N69802, erlang:get({This, imageHeightIsFrameSizeJCheckBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N70119) -> (erlang:get({Target_N70119, '$class'})):setText(Target_N70119, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N70250) -> (erlang:get({Target_N70250, '$class'})):setLayout(Target_N70250, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N70301) -> (erlang:get({Target_N70301, '$class'})):add(Target_N70301, (fun(Target_N70369) -> (erlang:get({Target_N70369, '$class'})):addContainerGap(Target_N70369, 448, 'Short':'MAX_VALUE'()) end)((fun(Target_N70376) -> (erlang:get({Target_N70376, '$class'})):add(Target_N70376, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N70460) -> (erlang:get({Target_N70460, '$class'})):add(Target_N70460, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70680) -> (erlang:get({Target_N70680, '$class'})):add(Target_N70680, (fun(Target_N71061) -> (erlang:get({Target_N71061, '$class'})):addContainerGap(Target_N71061, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71068) -> (erlang:get({Target_N71068, '$class'})):add(Target_N71068, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70687) -> (erlang:get({Target_N70687, '$class'})):add(Target_N70687, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70694) -> (erlang:get({Target_N70694, '$class'})):add(Target_N70694, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N70802) -> (erlang:get({Target_N70802, '$class'})):addContainerGap(Target_N70802) end)((fun(Target_N70809) -> (erlang:get({Target_N70809, '$class'})):add(Target_N70809, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70816) -> (erlang:get({Target_N70816, '$class'})):addContainerGap(Target_N70816) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71308) -> (erlang:get({Target_N71308, '$class'})):add(Target_N71308, (fun(Target_N71376) -> (erlang:get({Target_N71376, '$class'})):add(Target_N71376, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N71383) -> (erlang:get({Target_N71383, '$class'})):addPreferredGap(Target_N71383, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71390) -> (erlang:get({Target_N71390, '$class'})):add(Target_N71390, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N71397) -> (erlang:get({Target_N71397, '$class'})):addPreferredGap(Target_N71397, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N71404) -> (erlang:get({Target_N71404, '$class'})):add(Target_N71404, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 25, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

imageHeightIsFrameSizeJCheckBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

