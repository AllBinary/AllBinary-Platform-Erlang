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
% import java.awt.image.BufferedImage
% import java.awt.image.Raster
% import java.io.File
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.file.FileWrapperUtil
% import org.allbinary.media.image.ImagePersistanceUtil
% import org.allbinary.media.image.ImageProcessorInput
% import org.allbinary.media.image.ImageProcessorInputCompositeInterface
% import org.allbinary.media.image.ImageUtil
% import org.allbinary.string.CommonStrings
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('ResizeImageJPanel').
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
    allbinary_java:init_field(This, imageProcessorInput, undefined),
    allbinary_java:init_field(This, aboveJButton, undefined),
    allbinary_java:init_field(This, adjustFor16AboveJButton, undefined),
    allbinary_java:init_field(This, adjustFor16BelowJButton, undefined),
    allbinary_java:init_field(This, floatPercentJTextField, undefined),
    allbinary_java:init_field(This, jComboBox1, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jTextField1, undefined),
    allbinary_java:init_field(This, jTextField2, undefined),
    allbinary_java:init_field(This, updateJButton, undefined),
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
        erlang:put({This, imageProcessorInput}, ImageProcessorInput),
        erlang:put({local, ?MODULE, 'N66254', numberStringArray}, array:new(101, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66254', numberStringArray}, array:set(0, allbinary_java:to_string((-1)), erlang:get({local, ?MODULE, 'N66254', numberStringArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66254', numberStringArray}, array:set(Index, allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N66254', numberStringArray})))
        end, lists:seq(1, 100 - 1)),
        (fun(Target_N66543) -> (erlang:get({Target_N66543, '$class'})):setModel(Target_N66543, 'DefaultComboBoxModel':new(erlang:get({local, ?MODULE, 'N66254', numberStringArray}))) end)(erlang:get({This, jComboBox1})),
        Araster = (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):getAlphaRaster(Target_N66609) end)(array:get(0, (fun(Target_N66623) -> (erlang:get({Target_N66623, '$class'})):getBufferedImageArray(Target_N66623) end)(erlang:get({This, imageProcessorInput})))),
        case (Araster =:= undefined) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string("there is no Alpha channel!!!!!!!!!")]);
            false ->
            io:format("~ts~n", [allbinary_java:to_string("Alpha channel found !")])
        end.

process(This) ->
        (fun(Target_N66827) -> (erlang:get({Target_N66827, '$class'})):start(Target_N66827) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

update(This) ->
        (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):start(Target_N68300) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

updateFor16Above(This) ->
        (fun(Target_N68999) -> (erlang:get({Target_N68999, '$class'})):start(Target_N68999) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

updateFor16Below(This) ->
        (fun(Target_N69734) -> (erlang:get({Target_N69734, '$class'})):start(Target_N69734) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

getImageProcessorInput(This) ->
        erlang:get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        erlang:put({This, imageProcessorInput}, ImageProcessorInput).

initComponents(This) ->
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, jComboBox1}, 'JComboBox':new()),
        erlang:put({This, aboveJButton}, 'JButton':new()),
        erlang:put({This, jTextField1}, 'JTextField':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, jLabel3}, 'JLabel':new()),
        erlang:put({This, jTextField2}, 'JTextField':new()),
        erlang:put({This, updateJButton}, 'JButton':new()),
        erlang:put({This, floatPercentJTextField}, 'JTextField':new()),
        erlang:put({This, adjustFor16AboveJButton}, 'JButton':new()),
        erlang:put({This, adjustFor16BelowJButton}, 'JButton':new()),
        (fun(Target_N70975) -> (erlang:get({Target_N70975, '$class'})):setText(Target_N70975, "Percent:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N71005) -> (erlang:get({Target_N71005, '$class'})):setModel(Target_N71005, 'DefaultComboBoxModel':new(array:from_list(["Item 1", "Item 2", "Item 3", "Item 4"]))) end)(erlang:get({This, jComboBox1})),
        (fun(Target_N71089) -> (erlang:get({Target_N71089, '$class'})):setText(Target_N71089, "Process") end)(erlang:get({This, aboveJButton})),
        (fun(Target_N71119) -> (erlang:get({Target_N71119, '$class'})):addActionListener(Target_N71119, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, aboveJButton})),
        (fun(Target_N71228) -> (erlang:get({Target_N71228, '$class'})):setText(Target_N71228, "Width:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N71258) -> (erlang:get({Target_N71258, '$class'})):setText(Target_N71258, "Height:") end)(erlang:get({This, jLabel3})),
        (fun(Target_N71288) -> (erlang:get({Target_N71288, '$class'})):setText(Target_N71288, "Update") end)(erlang:get({This, updateJButton})),
        (fun(Target_N71318) -> (erlang:get({Target_N71318, '$class'})):addActionListener(Target_N71318, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, updateJButton})),
        (fun(Target_N71427) -> (erlang:get({Target_N71427, '$class'})):setText(Target_N71427, "-1.000000") end)(erlang:get({This, floatPercentJTextField})),
        (fun(Target_N71457) -> (erlang:get({Target_N71457, '$class'})):setMinimumSize(Target_N71457, 'Dimension':new(120, 22)) end)(erlang:get({This, floatPercentJTextField})),
        (fun(Target_N71506) -> (erlang:get({Target_N71506, '$class'})):setText(Target_N71506, "Adjust for 16 Above") end)(erlang:get({This, adjustFor16AboveJButton})),
        (fun(Target_N71536) -> (erlang:get({Target_N71536, '$class'})):addActionListener(Target_N71536, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, adjustFor16AboveJButton})),
        (fun(Target_N71645) -> (erlang:get({Target_N71645, '$class'})):setText(Target_N71645, "Adjust for 16 Below") end)(erlang:get({This, adjustFor16BelowJButton})),
        (fun(Target_N71675) -> (erlang:get({Target_N71675, '$class'})):addActionListener(Target_N71675, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, adjustFor16BelowJButton})),
        Layout = 'GroupLayout':new(This),
        (erlang:get({This, '$class'})):setLayout(This, Layout),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71872) -> (erlang:get({Target_N71872, '$class'})):addGroup(Target_N71872, (fun(Target_N72493) -> (erlang:get({Target_N72493, '$class'})):addGap(Target_N72493, 0, 250, 'Short':'MAX_VALUE'()) end)((fun(Target_N72500) -> (erlang:get({Target_N72500, '$class'})):addComponent(Target_N72500, erlang:get({This, aboveJButton})) end)((fun(Target_N72507) -> (erlang:get({Target_N72507, '$class'})):addPreferredGap(Target_N72507, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72514) -> (erlang:get({Target_N72514, '$class'})):addComponent(Target_N72514, erlang:get({This, updateJButton})) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((fun(Target_N71879) -> (erlang:get({Target_N71879, '$class'})):addGroup(Target_N71879, (fun(Target_N71931) -> (erlang:get({Target_N71931, '$class'})):addContainerGap(Target_N71931, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71938) -> (erlang:get({Target_N71938, '$class'})):addGroup(Target_N71938, (fun(Target_N72303) -> (erlang:get({Target_N72303, '$class'})):addComponent(Target_N72303, erlang:get({This, adjustFor16BelowJButton})) end)((fun(Target_N72310) -> (erlang:get({Target_N72310, '$class'})):addComponent(Target_N72310, erlang:get({This, adjustFor16AboveJButton})) end)((fun(Target_N72317) -> (erlang:get({Target_N72317, '$class'})):addComponent(Target_N72317, erlang:get({This, floatPercentJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N71945) -> (erlang:get({Target_N71945, '$class'})):addPreferredGap(Target_N71945, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N71952) -> (erlang:get({Target_N71952, '$class'})):addGroup(Target_N71952, (fun(Target_N72131) -> (erlang:get({Target_N72131, '$class'})):addComponent(Target_N72131, erlang:get({This, jTextField2})) end)((fun(Target_N72138) -> (erlang:get({Target_N72138, '$class'})):addComponent(Target_N72138, erlang:get({This, jTextField1})) end)((fun(Target_N72145) -> (erlang:get({Target_N72145, '$class'})):addComponent(Target_N72145, erlang:get({This, jComboBox1}), 0, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N71959) -> (erlang:get({Target_N71959, '$class'})):addPreferredGap(Target_N71959, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71966) -> (erlang:get({Target_N71966, '$class'})):addGroup(Target_N71966, (fun(Target_N71999) -> (erlang:get({Target_N71999, '$class'})):addComponent(Target_N71999, erlang:get({This, jLabel3})) end)((fun(Target_N72006) -> (erlang:get({Target_N72006, '$class'})):addComponent(Target_N72006, erlang:get({This, jLabel2})) end)((fun(Target_N72013) -> (erlang:get({Target_N72013, '$class'})):addComponent(Target_N72013, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N71973) -> (erlang:get({Target_N71973, '$class'})):addContainerGap(Target_N71973) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N72642) -> (erlang:get({Target_N72642, '$class'})):addGroup(Target_N72642, (fun(Target_N72694) -> (erlang:get({Target_N72694, '$class'})):addContainerGap(Target_N72694, 175, 'Short':'MAX_VALUE'()) end)((fun(Target_N72701) -> (erlang:get({Target_N72701, '$class'})):addGroup(Target_N72701, (fun(Target_N73352) -> (erlang:get({Target_N73352, '$class'})):addComponent(Target_N73352, erlang:get({This, updateJButton})) end)((fun(Target_N73359) -> (erlang:get({Target_N73359, '$class'})):addComponent(Target_N73359, erlang:get({This, aboveJButton})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72708) -> (erlang:get({Target_N72708, '$class'})):addGap(Target_N72708, 18, 18, 18) end)((fun(Target_N72715) -> (erlang:get({Target_N72715, '$class'})):addGroup(Target_N72715, (fun(Target_N73184) -> (erlang:get({Target_N73184, '$class'})):addComponent(Target_N73184, erlang:get({This, adjustFor16BelowJButton})) end)((fun(Target_N73191) -> (erlang:get({Target_N73191, '$class'})):addComponent(Target_N73191, erlang:get({This, jTextField2}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73198) -> (erlang:get({Target_N73198, '$class'})):addComponent(Target_N73198, erlang:get({This, jLabel3})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72722) -> (erlang:get({Target_N72722, '$class'})):addPreferredGap(Target_N72722, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72729) -> (erlang:get({Target_N72729, '$class'})):addGroup(Target_N72729, (fun(Target_N73004) -> (erlang:get({Target_N73004, '$class'})):addComponent(Target_N73004, erlang:get({This, adjustFor16AboveJButton})) end)((fun(Target_N73011) -> (erlang:get({Target_N73011, '$class'})):addComponent(Target_N73011, erlang:get({This, jLabel2})) end)((fun(Target_N73018) -> (erlang:get({Target_N73018, '$class'})):addComponent(Target_N73018, erlang:get({This, jTextField1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72736) -> (erlang:get({Target_N72736, '$class'})):addPreferredGap(Target_N72736, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72743) -> (erlang:get({Target_N72743, '$class'})):addGroup(Target_N72743, (fun(Target_N72776) -> (erlang:get({Target_N72776, '$class'})):addComponent(Target_N72776, erlang:get({This, floatPercentJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72783) -> (erlang:get({Target_N72783, '$class'})):addComponent(Target_N72783, erlang:get({This, jComboBox1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72790) -> (erlang:get({Target_N72790, '$class'})):addComponent(Target_N72790, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72750) -> (erlang:get({Target_N72750, '$class'})):addContainerGap(Target_N72750) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

aboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):process(This).

updateJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):update(This).

adjustFor16AboveJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateFor16Above(This).

adjustFor16BelowJButtonActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):updateFor16Below(This).

