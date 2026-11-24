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

-module('RotationImageJPanel').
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
        (fun(Target_N66457) -> (get({Target_N66457, '$class'})):start(Target_N66457) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        put({This, jPanel2}, 'JPanel':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, generateJButton}, 'JButton':new()),
        put({This, totalAngleJComboBox}, 'JComboBox':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        put({This, jPanel3}, 'JPanel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67458) -> (get({Target_N67458, '$class'})):add(Target_N67458, 0, 436, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67575) -> (get({Target_N67575, '$class'})):add(Target_N67575, 0, 227, 'Short':'MAX_VALUE'()) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, generateJButton}), '$class'})):setText(get({This, generateJButton}), "Generate"),
        (get({get({This, generateJButton}), '$class'})):addActionListener(get({This, generateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, totalAngleJComboBox}), '$class'})):setModel(get({This, totalAngleJComboBox}), 'DefaultComboBoxModel':new(array:from_list([get({get({This, commonStrings}), 'UP'}), get({get({This, commonStrings}), 'DOWN'}), "-90", "90"]))),
        (get({get({This, totalAngleJComboBox}), '$class'})):addActionListener(get({This, totalAngleJComboBox}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Total Angle:"),
        (get({get({This, writeOverOriginalJCheckBox}), '$class'})):setText(get({This, writeOverOriginalJCheckBox}), "Write Over Original"),
        JPanel2Layout = 'GroupLayout':new(get({This, jPanel2})),
        (get({get({This, jPanel2}), '$class'})):setLayout(get({This, jPanel2}), JPanel2Layout),
        (get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N68251) -> (get({Target_N68251, '$class'})):add(Target_N68251, (fun(Target_N68319) -> (get({Target_N68319, '$class'})):addContainerGap(Target_N68319, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N68326) -> (get({Target_N68326, '$class'})):add(Target_N68326, get({This, generateJButton})) end)((fun(Target_N68333) -> (get({Target_N68333, '$class'})):addPreferredGap(Target_N68333, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68340) -> (get({Target_N68340, '$class'})):add(Target_N68340, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68347) -> (get({Target_N68347, '$class'})):addPreferredGap(Target_N68347, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68354) -> (get({Target_N68354, '$class'})):add(Target_N68354, get({This, totalAngleJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N68361) -> (get({Target_N68361, '$class'})):addPreferredGap(Target_N68361, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68368) -> (get({Target_N68368, '$class'})):add(Target_N68368, get({This, jLabel3})) end)((fun(Target_N68375) -> (get({Target_N68375, '$class'})):addPreferredGap(Target_N68375, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68382) -> (get({Target_N68382, '$class'})):add(Target_N68382, get({This, jLabel1})) end)((fun(Target_N68389) -> (get({Target_N68389, '$class'})):add(Target_N68389, 8, 8, 8) end)((get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68869) -> (get({Target_N68869, '$class'})):add(Target_N68869, (fun(Target_N68937) -> (get({Target_N68937, '$class'})):add(Target_N68937, get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68944) -> (get({Target_N68944, '$class'})):add(Target_N68944, get({This, jLabel3})) end)((fun(Target_N68951) -> (get({Target_N68951, '$class'})):add(Target_N68951, get({This, totalAngleJComboBox}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N68958) -> (get({Target_N68958, '$class'})):add(Target_N68958, get({This, generateJButton})) end)((fun(Target_N68965) -> (get({Target_N68965, '$class'})):add(Target_N68965, get({This, jLabel1})) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Results:"),
        JPanel3Layout = 'GroupLayout':new(get({This, jPanel3})),
        (get({get({This, jPanel3}), '$class'})):setLayout(get({This, jPanel3}), JPanel3Layout),
        (get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N69401) -> (get({Target_N69401, '$class'})):add(Target_N69401, (fun(Target_N69469) -> (get({Target_N69469, '$class'})):addContainerGap(Target_N69469, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N69476) -> (get({Target_N69476, '$class'})):add(Target_N69476, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N69560) -> (get({Target_N69560, '$class'})):add(Target_N69560, get({This, jLabel2})) end)((get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69780) -> (get({Target_N69780, '$class'})):add(Target_N69780, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N69787) -> (get({Target_N69787, '$class'})):add(Target_N69787, (fun(Target_N70010) -> (get({Target_N70010, '$class'})):addContainerGap(Target_N70010) end)((fun(Target_N70017) -> (get({Target_N70017, '$class'})):add(Target_N70017, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70024) -> (get({Target_N70024, '$class'})):addContainerGap(Target_N70024) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N69794) -> (get({Target_N69794, '$class'})):add(Target_N69794, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70290) -> (get({Target_N70290, '$class'})):add(Target_N70290, (fun(Target_N70358) -> (get({Target_N70358, '$class'})):add(Target_N70358, get({This, jPanel1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70365) -> (get({Target_N70365, '$class'})):addPreferredGap(Target_N70365, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70372) -> (get({Target_N70372, '$class'})):add(Target_N70372, get({This, jPanel3}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70379) -> (get({Target_N70379, '$class'})):addPreferredGap(Target_N70379, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N70386) -> (get({Target_N70386, '$class'})):add(Target_N70386, get({This, jPanel2}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

generateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

totalAngleJComboBoxActionPerformed(This, Evt) ->
        ok.

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

% throws IOException
visit(This, GeneratedBufferedImage, Name, Index) when (is_list(Name) orelse Name =:= undefined), is_integer(Index) ->
        put({This, result}, GeneratedBufferedImage),
        (fun(Target_N71443) -> (get({Target_N71443, '$class'})):repaint(Target_N71443) end)((get({This, '$class'})):getParent(This)),
        put({local, file}, array:get(Index, (get({get({This, imageProcessorInput}), '$class'})):getFiles(get({This, imageProcessorInput})))),
        case (not (get({get({This, writeOverOriginalJCheckBox}), '$class'})):isSelected(get({This, writeOverOriginalJCheckBox}))) of
            true ->
            put({local, filePath}, (get({get({local, file}), '$class'})):getAbsolutePath(get({local, file}))),
            ExtensionIndex = allbinary_java:index_of(get({local, filePath}), get({get({This, imageStrings}), 'PNG_EXTENSION'})),
            put({local, filePath}, (fun(Target_N71676) -> (get({Target_N71676, '$class'})):toString(Target_N71676) end)((fun(Target_N71683) -> (get({Target_N71683, '$class'})):append(Target_N71683, get({get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N71690) -> (get({Target_N71690, '$class'})):append(Target_N71690, Name) end)((fun(Target_N71697) -> (get({Target_N71697, '$class'})):append(Target_N71697, get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N71704) -> (get({Target_N71704, '$class'})):append(Target_N71704, string:slice(get({local, filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            put({local, file}, 'JavaFile':new(get({local, filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(get({This, result}), get({get({This, imageStrings}), 'PNG'}), get({local, file})),
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", get({local, file})]), " Wrote: "]), IsWritten]), This, get({get({This, commonStrings}), 'RUN'}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

