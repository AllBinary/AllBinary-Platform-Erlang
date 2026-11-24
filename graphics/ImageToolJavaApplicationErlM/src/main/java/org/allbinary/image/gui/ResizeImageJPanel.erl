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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageProcessorInput),
    This.

'$init'(This, ImageProcessorInput) ->
        'JPanel':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        put({This, imageProcessorInput}, ImageProcessorInput),
        NumberStringArray = array:new(101, {default, undefined}),
        array:set(0, allbinary_java:to_string((-1)), NumberStringArray),
        lists:foreach(fun(Index) ->
            array:set(Index, allbinary_java:to_string(Index), NumberStringArray)
        end, lists:seq(1, 100 - 1)),
        (get({get({This, jComboBox1}), '$class'})):setModel(get({This, jComboBox1}), 'DefaultComboBoxModel':new(NumberStringArray)),
        Araster = (fun(Target_N66609) -> (get({Target_N66609, '$class'})):getAlphaRaster(Target_N66609) end)(array:get(0, (get({get({This, imageProcessorInput}), '$class'})):getBufferedImageArray(get({This, imageProcessorInput})))),
        case (Araster =:= undefined) of
            true ->
            io:format("~ts~n", [allbinary_java:to_string("there is no Alpha channel!!!!!!!!!")]);
            false ->
            io:format("~ts~n", [allbinary_java:to_string("Alpha channel found !")])
        end.

process(This) ->
        (fun(Target_N66827) -> (get({Target_N66827, '$class'})):start(Target_N66827) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

update(This) ->
        (fun(Target_N68300) -> (get({Target_N68300, '$class'})):start(Target_N68300) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

updateFor16Above(This) ->
        (fun(Target_N68999) -> (get({Target_N68999, '$class'})):start(Target_N68999) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

updateFor16Below(This) ->
        (fun(Target_N69734) -> (get({Target_N69734, '$class'})):start(Target_N69734) end)('Thread':new() % Java anonymous class body: implement it as a module
%             ok % run
).

getImageProcessorInput(This) ->
        get({This, imageProcessorInput}).

setImageProcessorInput(This, ImageProcessorInput) ->
        put({This, imageProcessorInput}, ImageProcessorInput).

initComponents(This) ->
        put({This, jLabel1}, 'JLabel':new()),
        put({This, jComboBox1}, 'JComboBox':new()),
        put({This, aboveJButton}, 'JButton':new()),
        put({This, jTextField1}, 'JTextField':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, jTextField2}, 'JTextField':new()),
        put({This, updateJButton}, 'JButton':new()),
        put({This, floatPercentJTextField}, 'JTextField':new()),
        put({This, adjustFor16AboveJButton}, 'JButton':new()),
        put({This, adjustFor16BelowJButton}, 'JButton':new()),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Percent:"),
        (get({get({This, jComboBox1}), '$class'})):setModel(get({This, jComboBox1}), 'DefaultComboBoxModel':new(array:from_list(["Item 1", "Item 2", "Item 3", "Item 4"]))),
        (get({get({This, aboveJButton}), '$class'})):setText(get({This, aboveJButton}), "Process"),
        (get({get({This, aboveJButton}), '$class'})):addActionListener(get({This, aboveJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Width:"),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Height:"),
        (get({get({This, updateJButton}), '$class'})):setText(get({This, updateJButton}), "Update"),
        (get({get({This, updateJButton}), '$class'})):addActionListener(get({This, updateJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, floatPercentJTextField}), '$class'})):setText(get({This, floatPercentJTextField}), "-1.000000"),
        (get({get({This, floatPercentJTextField}), '$class'})):setMinimumSize(get({This, floatPercentJTextField}), 'Dimension':new(120, 22)),
        (get({get({This, adjustFor16AboveJButton}), '$class'})):setText(get({This, adjustFor16AboveJButton}), "Adjust for 16 Above"),
        (get({get({This, adjustFor16AboveJButton}), '$class'})):addActionListener(get({This, adjustFor16AboveJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, adjustFor16BelowJButton}), '$class'})):setText(get({This, adjustFor16BelowJButton}), "Adjust for 16 Below"),
        (get({get({This, adjustFor16BelowJButton}), '$class'})):addActionListener(get({This, adjustFor16BelowJButton}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N71872) -> (get({Target_N71872, '$class'})):addGroup(Target_N71872, (fun(Target_N72493) -> (get({Target_N72493, '$class'})):addGap(Target_N72493, 0, 250, 'Short':'MAX_VALUE'()) end)((fun(Target_N72500) -> (get({Target_N72500, '$class'})):addComponent(Target_N72500, get({This, aboveJButton})) end)((fun(Target_N72507) -> (get({Target_N72507, '$class'})):addPreferredGap(Target_N72507, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72514) -> (get({Target_N72514, '$class'})):addComponent(Target_N72514, get({This, updateJButton})) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((fun(Target_N71879) -> (get({Target_N71879, '$class'})):addGroup(Target_N71879, (fun(Target_N71931) -> (get({Target_N71931, '$class'})):addContainerGap(Target_N71931, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N71938) -> (get({Target_N71938, '$class'})):addGroup(Target_N71938, (fun(Target_N72303) -> (get({Target_N72303, '$class'})):addComponent(Target_N72303, get({This, adjustFor16BelowJButton})) end)((fun(Target_N72310) -> (get({Target_N72310, '$class'})):addComponent(Target_N72310, get({This, adjustFor16AboveJButton})) end)((fun(Target_N72317) -> (get({Target_N72317, '$class'})):addComponent(Target_N72317, get({This, floatPercentJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N71945) -> (get({Target_N71945, '$class'})):addPreferredGap(Target_N71945, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N71952) -> (get({Target_N71952, '$class'})):addGroup(Target_N71952, (fun(Target_N72131) -> (get({Target_N72131, '$class'})):addComponent(Target_N72131, get({This, jTextField2})) end)((fun(Target_N72138) -> (get({Target_N72138, '$class'})):addComponent(Target_N72138, get({This, jTextField1})) end)((fun(Target_N72145) -> (get({Target_N72145, '$class'})):addComponent(Target_N72145, get({This, jComboBox1}), 0, get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}), false))))) end)((fun(Target_N71959) -> (get({Target_N71959, '$class'})):addPreferredGap(Target_N71959, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N71966) -> (get({Target_N71966, '$class'})):addGroup(Target_N71966, (fun(Target_N71999) -> (get({Target_N71999, '$class'})):addComponent(Target_N71999, get({This, jLabel3})) end)((fun(Target_N72006) -> (get({Target_N72006, '$class'})):addComponent(Target_N72006, get({This, jLabel2})) end)((fun(Target_N72013) -> (get({Target_N72013, '$class'})):addComponent(Target_N72013, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))) end)((fun(Target_N71973) -> (get({Target_N71973, '$class'})):addContainerGap(Target_N71973) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N72642) -> (get({Target_N72642, '$class'})):addGroup(Target_N72642, (fun(Target_N72694) -> (get({Target_N72694, '$class'})):addContainerGap(Target_N72694, 175, 'Short':'MAX_VALUE'()) end)((fun(Target_N72701) -> (get({Target_N72701, '$class'})):addGroup(Target_N72701, (fun(Target_N73352) -> (get({Target_N73352, '$class'})):addComponent(Target_N73352, get({This, updateJButton})) end)((fun(Target_N73359) -> (get({Target_N73359, '$class'})):addComponent(Target_N73359, get({This, aboveJButton})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N72708) -> (get({Target_N72708, '$class'})):addGap(Target_N72708, 18, 18, 18) end)((fun(Target_N72715) -> (get({Target_N72715, '$class'})):addGroup(Target_N72715, (fun(Target_N73184) -> (get({Target_N73184, '$class'})):addComponent(Target_N73184, get({This, adjustFor16BelowJButton})) end)((fun(Target_N73191) -> (get({Target_N73191, '$class'})):addComponent(Target_N73191, get({This, jTextField2}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N73198) -> (get({Target_N73198, '$class'})):addComponent(Target_N73198, get({This, jLabel3})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72722) -> (get({Target_N72722, '$class'})):addPreferredGap(Target_N72722, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72729) -> (get({Target_N72729, '$class'})):addGroup(Target_N72729, (fun(Target_N73004) -> (get({Target_N73004, '$class'})):addComponent(Target_N73004, get({This, adjustFor16AboveJButton})) end)((fun(Target_N73011) -> (get({Target_N73011, '$class'})):addComponent(Target_N73011, get({This, jLabel2})) end)((fun(Target_N73018) -> (get({Target_N73018, '$class'})):addComponent(Target_N73018, get({This, jTextField1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72736) -> (get({Target_N72736, '$class'})):addPreferredGap(Target_N72736, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N72743) -> (get({Target_N72743, '$class'})):addGroup(Target_N72743, (fun(Target_N72776) -> (get({Target_N72776, '$class'})):addComponent(Target_N72776, get({This, floatPercentJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72783) -> (get({Target_N72783, '$class'})):addComponent(Target_N72783, get({This, jComboBox1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N72790) -> (get({Target_N72790, '$class'})):addComponent(Target_N72790, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'})))))) end)((fun(Target_N72750) -> (get({Target_N72750, '$class'})):addContainerGap(Target_N72750) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

aboveJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):process(This).

updateJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):update(This).

adjustFor16AboveJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateFor16Above(This).

adjustFor16BelowJButtonActionPerformed(This, Evt) ->
        (get({This, '$class'})):updateFor16Below(This).

