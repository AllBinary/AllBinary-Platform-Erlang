% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.image.CanvasExpandUtil
% import org.allbinary.media.image.CanvasTrimUtil
% import org.allbinary.media.image.ImageProcessedVisitor
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageStrings
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JCheckBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('CanvasImageJPanel').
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
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, imageStrings}, 'ImageStrings':getInstance()),
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, result, undefined),
    allbinary_java:init_field(This, generateJButton, undefined),
    allbinary_java:init_field(This, heightReductionTextField, undefined),
    allbinary_java:init_field(This, heightReductionTextField1, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jLabel7, undefined),
    allbinary_java:init_field(This, jLabel8, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, jPanel2, undefined),
    allbinary_java:init_field(This, widthReductionTextField, undefined),
    allbinary_java:init_field(This, widthReductionTextField1, undefined),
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
        (fun(Target_N66620) -> (erlang:get({Target_N66620, '$class'})):start(Target_N66620) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, jLabel4}, 'JLabel':new()),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel5}, 'JLabel':new()),
        erlang:put({This, widthReductionTextField}, 'JTextField':new()),
        erlang:put({This, jLabel6}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField}, 'JTextField':new()),
        erlang:put({This, widthReductionTextField1}, 'JTextField':new()),
        erlang:put({This, jLabel7}, 'JLabel':new()),
        erlang:put({This, jLabel8}, 'JLabel':new()),
        erlang:put({This, heightReductionTextField1}, 'JTextField':new()),
        (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):setSelected(Target_N68087, true) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N68117) -> (erlang:get({Target_N68117, '$class'})):setText(Target_N68117, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        (fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):addActionListener(Target_N68147, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N68309) -> (erlang:get({Target_N68309, '$class'})):setLayout(Target_N68309, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68360) -> (erlang:get({Target_N68360, '$class'})):addGap(Target_N68360, 0, 0, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68461) -> (erlang:get({Target_N68461, '$class'})):addGap(Target_N68461, 0, 196, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (fun(Target_N68545) -> (erlang:get({Target_N68545, '$class'})):setText(Target_N68545, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N68575) -> (erlang:get({Target_N68575, '$class'})):addActionListener(Target_N68575, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        (fun(Target_N68684) -> (erlang:get({Target_N68684, '$class'})):setText(Target_N68684, "Results:") end)(erlang:get({This, jLabel4})),
        (fun(Target_N68714) -> (erlang:get({Target_N68714, '$class'})):setText(Target_N68714, "Right:") end)(erlang:get({This, jLabel5})),
        (fun(Target_N68744) -> (erlang:get({Target_N68744, '$class'})):setText(Target_N68744, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N68794) -> (erlang:get({Target_N68794, '$class'})):addActionListener(Target_N68794, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, widthReductionTextField})),
        (fun(Target_N68903) -> (erlang:get({Target_N68903, '$class'})):setText(Target_N68903, "Bottom") end)(erlang:get({This, jLabel6})),
        (fun(Target_N68933) -> (erlang:get({Target_N68933, '$class'})):setText(Target_N68933, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField})),
        (fun(Target_N68983) -> (erlang:get({Target_N68983, '$class'})):setText(Target_N68983, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, widthReductionTextField1})),
        (fun(Target_N69033) -> (erlang:get({Target_N69033, '$class'})):addActionListener(Target_N69033, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, widthReductionTextField1})),
        (fun(Target_N69142) -> (erlang:get({Target_N69142, '$class'})):setText(Target_N69142, "Top") end)(erlang:get({This, jLabel7})),
        (fun(Target_N69172) -> (erlang:get({Target_N69172, '$class'})):setText(Target_N69172, "Left:") end)(erlang:get({This, jLabel8})),
        (fun(Target_N69202) -> (erlang:get({Target_N69202, '$class'})):setText(Target_N69202, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})) end)(erlang:get({This, heightReductionTextField1})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N69305) -> (erlang:get({Target_N69305, '$class'})):setLayout(Target_N69305, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69356) -> (erlang:get({Target_N69356, '$class'})):addGroup(Target_N69356, (fun(Target_N69408) -> (erlang:get({Target_N69408, '$class'})):addContainerGap(Target_N69408, 140, 'Short':'MAX_VALUE'()) end)((fun(Target_N69415) -> (erlang:get({Target_N69415, '$class'})):addComponent(Target_N69415, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69422) -> (erlang:get({Target_N69422, '$class'})):addPreferredGap(Target_N69422, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69429) -> (erlang:get({Target_N69429, '$class'})):addComponent(Target_N69429, erlang:get({This, jLabel6})) end)((fun(Target_N69436) -> (erlang:get({Target_N69436, '$class'})):addPreferredGap(Target_N69436, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69443) -> (erlang:get({Target_N69443, '$class'})):addComponent(Target_N69443, erlang:get({This, heightReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69450) -> (erlang:get({Target_N69450, '$class'})):addPreferredGap(Target_N69450, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69457) -> (erlang:get({Target_N69457, '$class'})):addComponent(Target_N69457, erlang:get({This, jLabel7})) end)((fun(Target_N69464) -> (erlang:get({Target_N69464, '$class'})):addPreferredGap(Target_N69464, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69471) -> (erlang:get({Target_N69471, '$class'})):addComponent(Target_N69471, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69478) -> (erlang:get({Target_N69478, '$class'})):addPreferredGap(Target_N69478, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69485) -> (erlang:get({Target_N69485, '$class'})):addComponent(Target_N69485, erlang:get({This, jLabel5})) end)((fun(Target_N69492) -> (erlang:get({Target_N69492, '$class'})):addPreferredGap(Target_N69492, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69499) -> (erlang:get({Target_N69499, '$class'})):addComponent(Target_N69499, erlang:get({This, widthReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69506) -> (erlang:get({Target_N69506, '$class'})):addPreferredGap(Target_N69506, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69513) -> (erlang:get({Target_N69513, '$class'})):addComponent(Target_N69513, erlang:get({This, jLabel8})) end)((fun(Target_N69520) -> (erlang:get({Target_N69520, '$class'})):addContainerGap(Target_N69520) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N70029) -> (erlang:get({Target_N70029, '$class'})):addGroup(Target_N70029, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70105) -> (erlang:get({Target_N70105, '$class'})):addGroup(Target_N70105, (fun(Target_N70165) -> (erlang:get({Target_N70165, '$class'})):addGroup(Target_N70165, (fun(Target_N70571) -> (erlang:get({Target_N70571, '$class'})):addComponent(Target_N70571, erlang:get({This, widthReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70578) -> (erlang:get({Target_N70578, '$class'})):addComponent(Target_N70578, erlang:get({This, jLabel5})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N70172) -> (erlang:get({Target_N70172, '$class'})):addGroup(Target_N70172, (fun(Target_N70364) -> (erlang:get({Target_N70364, '$class'})):addComponent(Target_N70364, erlang:get({This, heightReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70371) -> (erlang:get({Target_N70371, '$class'})):addComponent(Target_N70371, erlang:get({This, jLabel7})) end)((fun(Target_N70378) -> (erlang:get({Target_N70378, '$class'})):addComponent(Target_N70378, erlang:get({This, widthReductionTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70385) -> (erlang:get({Target_N70385, '$class'})):addComponent(Target_N70385, erlang:get({This, jLabel8})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N70179) -> (erlang:get({Target_N70179, '$class'})):addGroup(Target_N70179, (fun(Target_N70231) -> (erlang:get({Target_N70231, '$class'})):addComponent(Target_N70231, erlang:get({This, heightReductionTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70238) -> (erlang:get({Target_N70238, '$class'})):addComponent(Target_N70238, erlang:get({This, jLabel6})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N70112) -> (erlang:get({Target_N70112, '$class'})):addGap(Target_N70112, 0, 16, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70788) -> (erlang:get({Target_N70788, '$class'})):addGroup(Target_N70788, (fun(Target_N70957) -> (erlang:get({Target_N70957, '$class'})):addContainerGap(Target_N70957) end)((fun(Target_N70964) -> (erlang:get({Target_N70964, '$class'})):addGroup(Target_N70964, (fun(Target_N70989) -> (erlang:get({Target_N70989, '$class'})):addGroup(Target_N70989, (fun(Target_N71143) -> (erlang:get({Target_N71143, '$class'})):addGap(Target_N71143, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N71150) -> (erlang:get({Target_N71150, '$class'})):addGroup(Target_N71150, (fun(Target_N71175) -> (erlang:get({Target_N71175, '$class'})):addGroup(Target_N71175, (fun(Target_N71246) -> (erlang:get({Target_N71246, '$class'})):addComponent(Target_N71246, erlang:get({This, generateJButton})) end)((fun(Target_N71253) -> (erlang:get({Target_N71253, '$class'})):addPreferredGap(Target_N71253, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71260) -> (erlang:get({Target_N71260, '$class'})):addComponent(Target_N71260, erlang:get({This, writeOverOriginalJCheckBox})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71182) -> (erlang:get({Target_N71182, '$class'})):addComponent(Target_N71182, erlang:get({This, jLabel4})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70996) -> (erlang:get({Target_N70996, '$class'})):addGroup(Target_N70996, (fun(Target_N71048) -> (erlang:get({Target_N71048, '$class'})):addComponent(Target_N71048, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71055) -> (erlang:get({Target_N71055, '$class'})):addContainerGap(Target_N71055) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70795) -> (erlang:get({Target_N70795, '$class'})):addGroup(Target_N70795, (fun(Target_N70847) -> (erlang:get({Target_N70847, '$class'})):addGap(Target_N70847, 78, 78, 78) end)((fun(Target_N70854) -> (erlang:get({Target_N70854, '$class'})):addComponent(Target_N70854, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71397) -> (erlang:get({Target_N71397, '$class'})):addGroup(Target_N71397, (fun(Target_N71449) -> (erlang:get({Target_N71449, '$class'})):addComponent(Target_N71449, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71456) -> (erlang:get({Target_N71456, '$class'})):addPreferredGap(Target_N71456, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71463) -> (erlang:get({Target_N71463, '$class'})):addComponent(Target_N71463, erlang:get({This, jLabel4})) end)((fun(Target_N71470) -> (erlang:get({Target_N71470, '$class'})):addPreferredGap(Target_N71470, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71477) -> (erlang:get({Target_N71477, '$class'})):addGroup(Target_N71477, (fun(Target_N71604) -> (erlang:get({Target_N71604, '$class'})):addComponent(Target_N71604, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N71611) -> (erlang:get({Target_N71611, '$class'})):addComponent(Target_N71611, erlang:get({This, generateJButton})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N71484) -> (erlang:get({Target_N71484, '$class'})):addPreferredGap(Target_N71484, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71491) -> (erlang:get({Target_N71491, '$class'})):addComponent(Target_N71491, erlang:get({This, jPanel2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

widthReductionTextFieldActionPerformed(This, Evt) ->
        ok.

widthReductionTextField1ActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        (fun(Target_N72591) -> (erlang:get({Target_N72591, '$class'})):putF(Target_N72591, erlang:get({erlang:get({This, commonStrings}), 'VISIT'}), This, erlang:get({erlang:get({This, commonStrings}), 'VISIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, result}, GeneratedBufferedImage),
        (fun(Target_N72686) -> (erlang:get({Target_N72686, '$class'})):repaint(Target_N72686) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N72580', file}, array:get(Index, (fun(Target_N72732) -> (erlang:get({Target_N72732, '$class'})):getFiles(Target_N72732) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N72775) -> (erlang:get({Target_N72775, '$class'})):isSelected(Target_N72775) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N72580', filePath}, (fun(Target_N72811) -> (erlang:get({Target_N72811, '$class'})):getAbsolutePath(Target_N72811) end)(erlang:get({local, ?MODULE, 'N72580', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N72580', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N72580', filePath}, (fun(Target_N72926) -> (erlang:get({Target_N72926, '$class'})):toString(Target_N72926) end)((fun(Target_N72933) -> (erlang:get({Target_N72933, '$class'})):append(Target_N72933, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N72940) -> (erlang:get({Target_N72940, '$class'})):append(Target_N72940, Name) end)((fun(Target_N72947) -> (erlang:get({Target_N72947, '$class'})):append(Target_N72947, erlang:get({erlang:get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N72954) -> (erlang:get({Target_N72954, '$class'})):append(Target_N72954, string:slice(erlang:get({local, ?MODULE, 'N72580', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N72580', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N72580', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N72580', file})),
        (fun(Target_N73216) -> (erlang:get({Target_N73216, '$class'})):putF(Target_N73216, (fun(Target_N73236) -> (erlang:get({Target_N73236, '$class'})):toString(Target_N73236) end)((fun(Target_N73243) -> (erlang:get({Target_N73243, '$class'})):appendboolean(Target_N73243, IsWritten) end)((fun(Target_N73250) -> (erlang:get({Target_N73250, '$class'})):append(Target_N73250, " Wrote: ") end)((fun(Target_N73257) -> (erlang:get({Target_N73257, '$class'})):append(Target_N73257, (fun(Target_N73293) -> (erlang:get({Target_N73293, '$class'})):toString(Target_N73293, erlang:get({local, ?MODULE, 'N72580', file})) end)('StringUtil':getInstance())) end)((fun(Target_N73264) -> (erlang:get({Target_N73264, '$class'})):append(Target_N73264, "File: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

