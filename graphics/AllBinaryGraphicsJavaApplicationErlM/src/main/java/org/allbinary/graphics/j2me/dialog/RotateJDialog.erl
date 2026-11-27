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
% package org.allbinary.graphics.j2me.dialog
% import org.allbinary.thread.ARunnable
% import java.util.HashMap
% import org.allbinary.gui.dialog.HashMapJDialogListenerInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.EventQueue
% import java.awt.Frame
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import java.awt.event.WindowAdapter
% import java.awt.event.WindowEvent
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle
% import javax.swing.WindowConstants
% import org.allbinary.graphics.j2me.dialog.RotateJDialog.RotateJDialog_Anon_initComponents_1
% import org.allbinary.graphics.j2me.dialog.RotateJDialog.RotateJDialog_Anon_main_1

-module('RotateJDialog').
-allbinary_package('org.allbinary.graphics.j2me.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, hashMap}, (fun(Target_N66198) -> (erlang:get({Target_N66198, '$class'})):createHashMap(Target_N66198) end)('StdUtil':getInstance())),
    allbinary_java:init_field(This, angleIncrementJTextField, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jPanel1, undefined),
    allbinary_java:init_field(This, totalRotationJTextField, undefined),
    ok.


new(Parent, Modal) when is_boolean(Modal) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal),
    This.

'$init'(This, Parent, Modal) when is_boolean(Modal) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

initComponents(This) ->
        erlang:put({This, angleIncrementJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel1}, 'JLabel':new()),
        erlang:put({This, totalRotationJTextField}, 'JTextField':new()),
        erlang:put({This, jLabel2}, 'JLabel':new()),
        erlang:put({This, jPanel1}, 'JPanel':new()),
        erlang:put({This, jButton1}, 'JButton':new()),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (fun(Target_N66566) -> (erlang:get({Target_N66566, '$class'})):setText(Target_N66566, "36") end)(erlang:get({This, angleIncrementJTextField})),
        (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):setText(Target_N66596, "Angle Increment:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N66626) -> (erlang:get({Target_N66626, '$class'})):setText(Target_N66626, "360") end)(erlang:get({This, totalRotationJTextField})),
        (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):setText(Target_N66656, "Total Angular Rotation:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):setText(Target_N66686, "OK") end)(erlang:get({This, jButton1})),
        (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):addActionListener(Target_N66716, 'RotateJDialog_Anon_initComponents_1':new(This)) end)(erlang:get({This, jButton1})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):setLayout(Target_N66810, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N66861) -> (erlang:get({Target_N66861, '$class'})):addGroup(Target_N66861, (fun(Target_N66913) -> (erlang:get({Target_N66913, '$class'})):addContainerGap(Target_N66913, 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):addComponent(Target_N66920, erlang:get({This, jButton1})) end)((fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):addGap(Target_N66927, 62, 62, 62) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67027) -> (erlang:get({Target_N67027, '$class'})):addComponent(Target_N67027, erlang:get({This, jButton1})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):setLayout(Target_N67145, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67193) -> (erlang:get({Target_N67193, '$class'})):addComponent(Target_N67193, erlang:get({This, jPanel1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67200) -> (erlang:get({Target_N67200, '$class'})):addGroup(Target_N67200, (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):addContainerGap(Target_N67252) end)((fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):addGroup(Target_N67259, (fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):addComponent(Target_N67419, erlang:get({This, angleIncrementJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 31, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):addComponent(Target_N67426, erlang:get({This, totalRotationJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67266) -> (erlang:get({Target_N67266, '$class'})):addPreferredGap(Target_N67266, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):addGroup(Target_N67273, (fun(Target_N67306) -> (erlang:get({Target_N67306, '$class'})):addComponent(Target_N67306, erlang:get({This, jLabel2})) end)((fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):addComponent(Target_N67313, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):addContainerGap(Target_N67280) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67732) -> (erlang:get({Target_N67732, '$class'})):addGroup(Target_N67732, (fun(Target_N67784) -> (erlang:get({Target_N67784, '$class'})):addContainerGap(Target_N67784) end)((fun(Target_N67791) -> (erlang:get({Target_N67791, '$class'})):addComponent(Target_N67791, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67798) -> (erlang:get({Target_N67798, '$class'})):addPreferredGap(Target_N67798, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 16, 'Short':'MAX_VALUE'()) end)((fun(Target_N67805) -> (erlang:get({Target_N67805, '$class'})):addGroup(Target_N67805, (fun(Target_N68013) -> (erlang:get({Target_N68013, '$class'})):addComponent(Target_N68013, erlang:get({This, jLabel2})) end)((fun(Target_N68020) -> (erlang:get({Target_N68020, '$class'})):addComponent(Target_N68020, erlang:get({This, totalRotationJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67812) -> (erlang:get({Target_N67812, '$class'})):addPreferredGap(Target_N67812, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67819) -> (erlang:get({Target_N67819, '$class'})):addGroup(Target_N67819, (fun(Target_N67852) -> (erlang:get({Target_N67852, '$class'})):addComponent(Target_N67852, erlang:get({This, jLabel1})) end)((fun(Target_N67859) -> (erlang:get({Target_N67859, '$class'})):addComponent(Target_N67859, erlang:get({This, angleIncrementJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67826) -> (erlang:get({Target_N67826, '$class'})):addContainerGap(Target_N67826) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        try
            (fun(Target_N68310) -> (erlang:get({Target_N68310, '$class'})):put(Target_N68310, allbinary_java:to_string(0), allbinary_java:to_string((fun(Target_N68370) -> (erlang:get({Target_N68370, '$class'})):getText(Target_N68370) end)(erlang:get({This, angleIncrementJTextField})))) end)(erlang:get({This, hashMap})),
            (fun(Target_N68397) -> (erlang:get({Target_N68397, '$class'})):put(Target_N68397, allbinary_java:to_string(1), allbinary_java:to_string((fun(Target_N68457) -> (erlang:get({Target_N68457, '$class'})):getText(Target_N68457) end)(erlang:get({This, totalRotationJTextField})))) end)(erlang:get({This, hashMap})),
            (fun(Target_N68484) -> (erlang:get({Target_N68484, '$class'})):onHashMap(Target_N68484, erlang:get({This, hashMap})) end)(((erlang:get({This, '$class'})):getParent(This))),
            (erlang:get({This, '$class'})):setVisible(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68625) -> (erlang:get({Target_N68625, '$class'})):putF(Target_N68625, erlang:get({CommonStrings, 'EXCEPTION'}), This, "jButton1ActionPerformed") end)(erlang:get({This, logUtil}))
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('RotateJDialog_Anon_main_1':new());
main(Argument1) ->
    'JDialog':main(Argument1).

