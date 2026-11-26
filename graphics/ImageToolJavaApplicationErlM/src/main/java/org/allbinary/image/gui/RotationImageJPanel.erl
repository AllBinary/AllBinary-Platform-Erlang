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
        (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):start(Target_N66457) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

initComponents(This) ->
        erlang:put({This, jPanel1}, 'JPanel':new() % Java anonymous class body: implement it as a module
%             ok % paint
),
        erlang:put({This, jPanel2}, 'JPanel':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, generateJButton}, 'JButton':new()),
        erlang:put({This, totalAngleJComboBox}, 'JComboBox':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, writeOverOriginalJCheckBox}, 'JCheckBox':new()),
        erlang:put({This, jPanel3}, 'JPanel':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):setLayout(Target_N67407, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N67458) -> (erlang:get({Target_N67458, '$class'})):add(Target_N67458, 0, 436, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):add(Target_N67575, 0, 227, 'Short':'MAX_VALUE'()) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N67675) -> (erlang:get({Target_N67675, '$class'})):setText(Target_N67675, "Generate") end)(erlang:get({This, generateJButton})),
        (fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):addActionListener(Target_N67705, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, generateJButton})),
        (fun(Target_N67814) -> (erlang:get({Target_N67814, '$class'})):setModel(Target_N67814, 'DefaultComboBoxModel':new(array:from_list([erlang:get({erlang:get({This, commonStrings}), 'UP'}), erlang:get({erlang:get({This, commonStrings}), 'DOWN'}), "-90", "90"]))) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N67926) -> (erlang:get({Target_N67926, '$class'})):addActionListener(Target_N67926, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, totalAngleJComboBox})),
        (fun(Target_N68035) -> (erlang:get({Target_N68035, '$class'})):setText(Target_N68035, "Total Angle:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N68065) -> (erlang:get({Target_N68065, '$class'})):setText(Target_N68065, "Write Over Original") end)(erlang:get({This, writeOverOriginalJCheckBox})),
        JPanel2Layout = 'GroupLayout':new(erlang:get({This, jPanel2})),
        (fun(Target_N68200) -> (erlang:get({Target_N68200, '$class'})):setLayout(Target_N68200, JPanel2Layout) end)(erlang:get({This, jPanel2})),
        (erlang:get({JPanel2Layout, '$class'})):setHorizontalGroup(JPanel2Layout, (fun(Target_N68251) -> (erlang:get({Target_N68251, '$class'})):add(Target_N68251, (fun(Target_N68319) -> (erlang:get({Target_N68319, '$class'})):addContainerGap(Target_N68319, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N68326) -> (erlang:get({Target_N68326, '$class'})):add(Target_N68326, erlang:get({This, generateJButton})) end)((fun(Target_N68333) -> (erlang:get({Target_N68333, '$class'})):addPreferredGap(Target_N68333, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68340) -> (erlang:get({Target_N68340, '$class'})):add(Target_N68340, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):addPreferredGap(Target_N68347, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):add(Target_N68354, erlang:get({This, totalAngleJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N68361) -> (erlang:get({Target_N68361, '$class'})):addPreferredGap(Target_N68361, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68368) -> (erlang:get({Target_N68368, '$class'})):add(Target_N68368, erlang:get({This, jLabel3})) end)((fun(Target_N68375) -> (erlang:get({Target_N68375, '$class'})):addPreferredGap(Target_N68375, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):add(Target_N68382, erlang:get({This, jLabel1})) end)((fun(Target_N68389) -> (erlang:get({Target_N68389, '$class'})):add(Target_N68389, 8, 8, 8) end)((erlang:get({JPanel2Layout, '$class'})):createSequentialGroup(JPanel2Layout))))))))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel2Layout, '$class'})):setVerticalGroup(JPanel2Layout, (fun(Target_N68869) -> (erlang:get({Target_N68869, '$class'})):add(Target_N68869, (fun(Target_N68937) -> (erlang:get({Target_N68937, '$class'})):add(Target_N68937, erlang:get({This, writeOverOriginalJCheckBox})) end)((fun(Target_N68944) -> (erlang:get({Target_N68944, '$class'})):add(Target_N68944, erlang:get({This, jLabel3})) end)((fun(Target_N68951) -> (erlang:get({Target_N68951, '$class'})):add(Target_N68951, erlang:get({This, totalAngleJComboBox}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):add(Target_N68958, erlang:get({This, generateJButton})) end)((fun(Target_N68965) -> (erlang:get({Target_N68965, '$class'})):add(Target_N68965, erlang:get({This, jLabel1})) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'BASELINE'})))))))) end)((erlang:get({JPanel2Layout, '$class'})):createParallelGroup(JPanel2Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (fun(Target_N69219) -> (erlang:get({Target_N69219, '$class'})):setText(Target_N69219, "Results:") end)(erlang:get({This, jLabel2})),
        JPanel3Layout = 'GroupLayout':new(erlang:get({This, jPanel3})),
        (fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):setLayout(Target_N69350, JPanel3Layout) end)(erlang:get({This, jPanel3})),
        (erlang:get({JPanel3Layout, '$class'})):setHorizontalGroup(JPanel3Layout, (fun(Target_N69401) -> (erlang:get({Target_N69401, '$class'})):add(Target_N69401, (fun(Target_N69469) -> (erlang:get({Target_N69469, '$class'})):addContainerGap(Target_N69469, 377, 'Short':'MAX_VALUE'()) end)((fun(Target_N69476) -> (erlang:get({Target_N69476, '$class'})):add(Target_N69476, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createSequentialGroup(JPanel3Layout)))) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({JPanel3Layout, '$class'})):setVerticalGroup(JPanel3Layout, (fun(Target_N69560) -> (erlang:get({Target_N69560, '$class'})):add(Target_N69560, erlang:get({This, jLabel2})) end)((erlang:get({JPanel3Layout, '$class'})):createParallelGroup(JPanel3Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N69780) -> (erlang:get({Target_N69780, '$class'})):add(Target_N69780, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N69787) -> (erlang:get({Target_N69787, '$class'})):add(Target_N69787, (fun(Target_N70010) -> (erlang:get({Target_N70010, '$class'})):addContainerGap(Target_N70010) end)((fun(Target_N70017) -> (erlang:get({Target_N70017, '$class'})):add(Target_N70017, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70024) -> (erlang:get({Target_N70024, '$class'})):addContainerGap(Target_N70024) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((fun(Target_N69794) -> (erlang:get({Target_N69794, '$class'})):add(Target_N69794, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N70290) -> (erlang:get({Target_N70290, '$class'})):add(Target_N70290, (fun(Target_N70358) -> (erlang:get({Target_N70358, '$class'})):add(Target_N70358, erlang:get({This, jPanel1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N70365) -> (erlang:get({Target_N70365, '$class'})):addPreferredGap(Target_N70365, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'RELATED'})) end)((fun(Target_N70372) -> (erlang:get({Target_N70372, '$class'})):add(Target_N70372, erlang:get({This, jPanel3}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N70379) -> (erlang:get({Target_N70379, '$class'})):addPreferredGap(Target_N70379, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'LayoutStyle'}), 'UNRELATED'})) end)((fun(Target_N70386) -> (erlang:get({Target_N70386, '$class'})):add(Target_N70386, erlang:get({This, jPanel2}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))).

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
        (fun(Target_N71443) -> (erlang:get({Target_N71443, '$class'})):repaint(Target_N71443) end)((erlang:get({This, '$class'})):getParent(This)),
        erlang:put({local, ?MODULE, 'N71404', file}, array:get(Index, (fun(Target_N71489) -> (erlang:get({Target_N71489, '$class'})):getFiles(Target_N71489) end)(erlang:get({This, imageProcessorInput})))),
        case (not (fun(Target_N71532) -> (erlang:get({Target_N71532, '$class'})):isSelected(Target_N71532) end)(erlang:get({This, writeOverOriginalJCheckBox}))) of
            true ->
            erlang:put({local, ?MODULE, 'N71404', filePath}, (fun(Target_N71568) -> (erlang:get({Target_N71568, '$class'})):getAbsolutePath(Target_N71568) end)(erlang:get({local, ?MODULE, 'N71404', file}))),
            ExtensionIndex = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71404', filePath}), erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})),
            erlang:put({local, ?MODULE, 'N71404', filePath}, (fun(Target_N71676) -> (erlang:get({Target_N71676, '$class'})):toString(Target_N71676) end)((fun(Target_N71683) -> (erlang:get({Target_N71683, '$class'})):append(Target_N71683, erlang:get({erlang:get({This, imageStrings}), 'PNG_EXTENSION'})) end)((fun(Target_N71690) -> (erlang:get({Target_N71690, '$class'})):append(Target_N71690, Name) end)((fun(Target_N71697) -> (erlang:get({Target_N71697, '$class'})):append(Target_N71697, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((fun(Target_N71704) -> (erlang:get({Target_N71704, '$class'})):append(Target_N71704, string:slice(erlang:get({local, ?MODULE, 'N71404', filePath}), 0, (ExtensionIndex) - (0))) end)('StringMaker':new())))))),
            erlang:put({local, ?MODULE, 'N71404', file}, 'JavaFile':new(erlang:get({local, ?MODULE, 'N71404', filePath})));
            false -> ok
        end,
        IsWritten = 'ImageIO':write(erlang:get({This, result}), erlang:get({erlang:get({This, imageStrings}), 'PNG'}), erlang:get({local, ?MODULE, 'N71404', file})),
        (fun(Target_N71971) -> (erlang:get({Target_N71971, '$class'})):putF(Target_N71971, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["File: ", erlang:get({local, ?MODULE, 'N71404', file})]), " Wrote: "]), IsWritten]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
visit(This, Argument1, Argument2, Argument3) ->
    'JPanel':visit(This, Argument1, Argument2, Argument3).

