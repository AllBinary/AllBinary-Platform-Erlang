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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    put({This, commonSeps}, 'CommonSeps':getInstance()),
    put({This, imageStrings}, 'ImageStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput).

process(This) ->
        (fun(Target_N66620) -> (get({Target_N66620, '$class'})):start(Target_N66620) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, generateJButton}, 'JButton':new()),
        put({This, jLabel4}, 'JLabel':new()),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, jLabel5}, 'JLabel':new()),
        put({This, widthReductionTextField}, 'JTextField':new()),
        put({This, jLabel6}, 'JLabel':new()),
        put({This, heightReductionTextField}, 'JTextField':new()),
        put({This, widthReductionTextField1}, 'JTextField':new()),
        put({This, jLabel7}, 'JLabel':new()),
        put({This, jLabel8}, 'JLabel':new()),
        put({This, heightReductionTextField1}, 'JTextField':new()),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setSelected(get({This, writeOverOriginalJCheckBox}), true),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setText(get({This, writeOverOriginalJCheckBox}), "Write Over Original"),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):addActionListener(get({This, writeOverOriginalJCheckBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N68360) -> (get({Target_N68360, '$class'})):addGap(Target_N68360, 0, 0, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N68461) -> (get({Target_N68461, '$class'})):addGap(Target_N68461, 0, 196, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel4}), '$class'})):setText(get({This, jLabel4}), "Results:"),
        (get({get({This, jLabel5}), '$class'})):setText(get({This, jLabel5}), "Right:"),
        (get({get({This, widthReductionTextField}), '$class'})):setText(get({This, widthReductionTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, widthReductionTextField}), '$class'})):addActionListener(get({This, widthReductionTextField}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel6}), '$class'})):setText(get({This, jLabel6}), "Bottom"),
        (get({get({This, heightReductionTextField}), '$class'})):setText(get({This, heightReductionTextField}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, widthReductionTextField1}), '$class'})):setText(get({This, widthReductionTextField1}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (get({get({This, widthReductionTextField1}), '$class'})):addActionListener(get({This, widthReductionTextField1}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel7}), '$class'})):setText(get({This, jLabel7}), "Top"),
        (get({get({This, jLabel8}), '$class'})):setText(get({This, jLabel8}), "Left:"),
        (get({get({This, heightReductionTextField1}), '$class'})):setText(get({This, heightReductionTextField1}), get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N69356) -> (get({Target_N69356, '$class'})):addGroup(Target_N69356, (fun(Target_N69408) -> (get({Target_N69408, '$class'})):addContainerGap(Target_N69408, 140, 'Short':'MAX_VALUE'()) end)((fun(Target_N69415) -> (get({Target_N69415, '$class'})):addComponent(Target_N69415, get({This, heightReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69422) -> (get({Target_N69422, '$class'})):addPreferredGap(Target_N69422, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69429) -> (get({Target_N69429, '$class'})):addComponent(Target_N69429, get({This, jLabel6})) end)((fun(Target_N69436) -> (get({Target_N69436, '$class'})):addPreferredGap(Target_N69436, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69443) -> (get({Target_N69443, '$class'})):addComponent(Target_N69443, get({This, heightReductionTextField1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 46, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69450) -> (get({Target_N69450, '$class'})):addPreferredGap(Target_N69450, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69457) -> (get({Target_N69457, '$class'})):addComponent(Target_N69457, get({This, jLabel7})) end)((fun(Target_N69464) -> (get({Target_N69464, '$class'})):addPreferredGap(Target_N69464, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69471) -> (get({Target_N69471, '$class'})):addComponent(Target_N69471, get({This, widthReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69478) -> (get({Target_N69478, '$class'})):addPreferredGap(Target_N69478, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69485) -> (get({Target_N69485, '$class'})):addComponent(Target_N69485, get({This, jLabel5})) end)((fun(Target_N69492) -> (get({Target_N69492, '$class'})):addPreferredGap(Target_N69492, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69499) -> (get({Target_N69499, '$class'})):addComponent(Target_N69499, get({This, widthReductionTextField1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 41, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69506) -> (get({Target_N69506, '$class'})):addPreferredGap(Target_N69506, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69513) -> (get({Target_N69513, '$class'})):addComponent(Target_N69513, get({This, jLabel8})) end)((fun(Target_N69520) -> (get({Target_N69520, '$class'})):addContainerGap(Target_N69520) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N70029) -> (get({Target_N70029, '$class'})):addGroup(Target_N70029, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), (fun(Target_N70105) -> (get({Target_N70105, '$class'})):addGroup(Target_N70105, (fun(Target_N70165) -> (get({Target_N70165, '$class'})):addGroup(Target_N70165, (fun(Target_N70571) -> (get({Target_N70571, '$class'})):addComponent(Target_N70571, get({This, widthReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70578) -> (get({Target_N70578, '$class'})):addComponent(Target_N70578, get({This, jLabel5})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N70172) -> (get({Target_N70172, '$class'})):addGroup(Target_N70172, (fun(Target_N70364) -> (get({Target_N70364, '$class'})):addComponent(Target_N70364, get({This, heightReductionTextField1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70371) -> (get({Target_N70371, '$class'})):addComponent(Target_N70371, get({This, jLabel7})) end)((fun(Target_N70378) -> (get({Target_N70378, '$class'})):addComponent(Target_N70378, get({This, widthReductionTextField1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 22, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70385) -> (get({Target_N70385, '$class'})):addComponent(Target_N70385, get({This, jLabel8})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N70179) -> (get({Target_N70179, '$class'})):addGroup(Target_N70179, (fun(Target_N70231) -> (get({Target_N70231, '$class'})):addComponent(Target_N70231, get({This, heightReductionTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70238) -> (get({Target_N70238, '$class'})):addComponent(Target_N70238, get({This, jLabel6})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N70112) -> (get({Target_N70112, '$class'})):addGap(Target_N70112, 0, 16, 'Short':'MAX_VALUE'()) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout)))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N70788) -> (get({Target_N70788, '$class'})):addGroup(Target_N70788, (fun(Target_N70957) -> (get({Target_N70957, '$class'})):addContainerGap(Target_N70957) end)((fun(Target_N70964) -> (get({Target_N70964, '$class'})):addGroup(Target_N70964, (fun(Target_N70989) -> (get({Target_N70989, '$class'})):addGroup(Target_N70989, (fun(Target_N71143) -> (get({Target_N71143, '$class'})):addGap(Target_N71143, 0, 0, 'Short':'MAX_VALUE'()) end)((fun(Target_N71150) -> (get({Target_N71150, '$class'})):addGroup(Target_N71150, (fun(Target_N71175) -> (get({Target_N71175, '$class'})):addGroup(Target_N71175, (fun(Target_N71246) -> (get({Target_N71246, '$class'})):addComponent(Target_N71246, get({This, generateJButton})) end)((fun(Target_N71253) -> (get({Target_N71253, '$class'})):addPreferredGap(Target_N71253, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71260) -> (get({Target_N71260, '$class'})):addComponent(Target_N71260, get({This, writeOverOriginalJCheckBox})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N71182) -> (get({Target_N71182, '$class'})):addComponent(Target_N71182, get({This, jLabel4})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70996) -> (get({Target_N70996, '$class'})):addGroup(Target_N70996, (fun(Target_N71048) -> (get({Target_N71048, '$class'})):addComponent(Target_N71048, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71055) -> (get({Target_N71055, '$class'})):addContainerGap(Target_N71055) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N70795) -> (get({Target_N70795, '$class'})):addGroup(Target_N70795, (fun(Target_N70847) -> (get({Target_N70847, '$class'})):addGap(Target_N70847, 78, 78, 78) end)((fun(Target_N70854) -> (get({Target_N70854, '$class'})):addComponent(Target_N70854, get({This, jPanel2}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N71397) -> (get({Target_N71397, '$class'})):addGroup(Target_N71397, (fun(Target_N71449) -> (get({Target_N71449, '$class'})):addComponent(Target_N71449, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71456) -> (get({Target_N71456, '$class'})):addPreferredGap(Target_N71456, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71463) -> (get({Target_N71463, '$class'})):addComponent(Target_N71463, get({This, jLabel4})) end)((fun(Target_N71470) -> (get({Target_N71470, '$class'})):addPreferredGap(Target_N71470, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71477) -> (get({Target_N71477, '$class'})):addGroup(Target_N71477, (fun(Target_N71604) -> (get({Target_N71604, '$class'})):addComponent(Target_N71604, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N71611) -> (get({Target_N71611, '$class'})):addComponent(Target_N71611, get({This, generateJButton})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N71484) -> (get({Target_N71484, '$class'})):addPreferredGap(Target_N71484, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71491) -> (get({Target_N71491, '$class'})):addComponent(Target_N71491, get({This, jPanel2}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

writeOverOriginalJCheckBoxActionPerformed(This, Evt) ->
        ok.

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

widthReductionTextFieldActionPerformed(This, Evt) ->
        ok.

widthReductionTextField1ActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'VISIT'}), This, get({get({This, commonStrings}), 'VISIT'})),
        put({This, result}, GeneratedBufferedImage),
        (fun(Target_N72686) -> (get({Target_N72686, '$class'})):repaint(Target_N72686) end)((get({This, '$class'})):getParent(This)),
        put({local, file}, array:get(Index, (get({get({This, imageProcessorInput}), '$class'})):getFiles(get({This, imageProcessorInput})))),
        case (not (get({get({This, writeOverOriginalJCheckBox}), '$class'})):isSelected(get({This, writeOverOriginalJCheckBox}))) of
            true ->
            put({local, filePath}, (get({get({local, file}), '$class'})):getAbsolutePath(get({local, file}))),
            ExtensionIndex = allbinary_java:index_of(get({local, filePath}), get({get({This, imageStrings}), 'PNG_EXTENSION'})),
            put({local, filePath}, (fun(Target_N72926) -> (get({Target_N72926, '$class'})):toString(Target_N72926) end)((fun(Target_N72933) -> (get({Target_N72933, '$class'})):append(Target_N72933, get({get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N72940) -> (get({Target_N72940, '$class'})):append(Target_N72940, Name) end)((fun(Target_N72947) -> (get({Target_N72947, '$class'})):append(Target_N72947, get({get({This, commonSeps}), 'UNDERSCORE'})) end)((fun(Target_N72954) -> (get({Target_N72954, '$class'})):append(Target_N72954, string:slice(get({local, filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            put({local, file}, 'JavaFile':new(get({local, filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(get({This, result}), get({get({This, imageStrings}), 'PNG'}), get({local, file})),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), (fun(Target_N73236) -> (get({Target_N73236, '$class'})):toString(Target_N73236) end)((fun(Target_N73243) -> (get({Target_N73243, '$class'})):appendboolean(Target_N73243, IsWritten) end)((fun(Target_N73250) -> (get({Target_N73250, '$class'})):append(Target_N73250, " Wrote: ") end)((fun(Target_N73257) -> (get({Target_N73257, '$class'})):append(Target_N73257, (fun(Target_N73293) -> (get({Target_N73293, '$class'})):toString(Target_N73293, get({local, file})) end)('StringUtil':getInstance())) end)((fun(Target_N73264) -> (get({Target_N73264, '$class'})):append(Target_N73264, "File: ") end)('StringMaker':new()))))), This, get({get({This, commonStrings}), 'RUN'}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

