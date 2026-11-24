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

-module('RotateJDialog').
-allbinary_package('org.allbinary.graphics.j2me.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, hashMap}, (fun(Target_N66148) -> (get({Target_N66148, '$class'})):createHashMap(Target_N66148) end)('StdUtil':getInstance())),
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
    put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal),
    This.

'$init'(This, Parent, Modal) when is_boolean(Modal) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (get({This, '$class'})):initComponents(This).

initComponents(This) ->
        put({This, angleIncrementJTextField}, 'JTextField':new()),
        put({This, jLabel1}, 'JLabel':new()),
        put({This, totalRotationJTextField}, 'JTextField':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, jPanel1}, 'JPanel':new()),
        put({This, jButton1}, 'JButton':new()),
        (get({This, '$class'})):setDefaultCloseOperation(This, get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (get({get({This, angleIncrementJTextField}), '$class'})):setText(get({This, angleIncrementJTextField}), "36"),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Angle Increment:"),
        (get({get({This, totalRotationJTextField}), '$class'})):setText(get({This, totalRotationJTextField}), "360"),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Total Angular Rotation:"),
        (get({get({This, jButton1}), '$class'})):setText(get({This, jButton1}), "OK"),
        (get({get({This, jButton1}), '$class'})):addActionListener(get({This, jButton1}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        JPanel1Layout = 'GroupLayout':new(get({This, jPanel1})),
        (get({get({This, jPanel1}), '$class'})):setLayout(get({This, jPanel1}), JPanel1Layout),
        (get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N66879) -> (get({Target_N66879, '$class'})):addGroup(Target_N66879, (fun(Target_N66931) -> (get({Target_N66931, '$class'})):addContainerGap(Target_N66931, 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N66938) -> (get({Target_N66938, '$class'})):addComponent(Target_N66938, get({This, jButton1})) end)((fun(Target_N66945) -> (get({Target_N66945, '$class'})):addGap(Target_N66945, 62, 62, 62) end)((get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67045) -> (get({Target_N67045, '$class'})):addComponent(Target_N67045, get({This, jButton1})) end)((get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new((get({This, '$class'})):getContentPane(This)),
        (fun(Target_N67163) -> (get({Target_N67163, '$class'})):setLayout(Target_N67163, Layout) end)((get({This, '$class'})):getContentPane(This)),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67211) -> (get({Target_N67211, '$class'})):addComponent(Target_N67211, get({This, jPanel1}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67218) -> (get({Target_N67218, '$class'})):addGroup(Target_N67218, (fun(Target_N67270) -> (get({Target_N67270, '$class'})):addContainerGap(Target_N67270) end)((fun(Target_N67277) -> (get({Target_N67277, '$class'})):addGroup(Target_N67277, (fun(Target_N67437) -> (get({Target_N67437, '$class'})):addComponent(Target_N67437, get({This, angleIncrementJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 31, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67444) -> (get({Target_N67444, '$class'})):addComponent(Target_N67444, get({This, totalRotationJTextField}), get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67284) -> (get({Target_N67284, '$class'})):addPreferredGap(Target_N67284, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N67291) -> (get({Target_N67291, '$class'})):addGroup(Target_N67291, (fun(Target_N67324) -> (get({Target_N67324, '$class'})):addComponent(Target_N67324, get({This, jLabel2})) end)((fun(Target_N67331) -> (get({Target_N67331, '$class'})):addComponent(Target_N67331, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((fun(Target_N67298) -> (get({Target_N67298, '$class'})):addContainerGap(Target_N67298) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67750) -> (get({Target_N67750, '$class'})):addGroup(Target_N67750, (fun(Target_N67802) -> (get({Target_N67802, '$class'})):addContainerGap(Target_N67802) end)((fun(Target_N67809) -> (get({Target_N67809, '$class'})):addComponent(Target_N67809, get({This, jPanel1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67816) -> (get({Target_N67816, '$class'})):addPreferredGap(Target_N67816, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 16, 'Short':'MAX_VALUE'()) end)((fun(Target_N67823) -> (get({Target_N67823, '$class'})):addGroup(Target_N67823, (fun(Target_N68031) -> (get({Target_N68031, '$class'})):addComponent(Target_N68031, get({This, jLabel2})) end)((fun(Target_N68038) -> (get({Target_N68038, '$class'})):addComponent(Target_N68038, get({This, totalRotationJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67830) -> (get({Target_N67830, '$class'})):addPreferredGap(Target_N67830, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67837) -> (get({Target_N67837, '$class'})):addGroup(Target_N67837, (fun(Target_N67870) -> (get({Target_N67870, '$class'})):addComponent(Target_N67870, get({This, jLabel1})) end)((fun(Target_N67877) -> (get({Target_N67877, '$class'})):addComponent(Target_N67877, get({This, angleIncrementJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67844) -> (get({Target_N67844, '$class'})):addContainerGap(Target_N67844) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        try
            (get({get({This, hashMap}), '$class'})):put(get({This, hashMap}), allbinary_java:to_string(0), allbinary_java:to_string((get({get({This, angleIncrementJTextField}), '$class'})):getText(get({This, angleIncrementJTextField})))),
            (get({get({This, hashMap}), '$class'})):put(get({This, hashMap}), allbinary_java:to_string(1), allbinary_java:to_string((get({get({This, totalRotationJTextField}), '$class'})):getText(get({This, totalRotationJTextField})))),
            (fun(Target_N68502) -> (get({Target_N68502, '$class'})):onHashMap(Target_N68502, get({This, hashMap})) end)(((get({This, '$class'})):getParent(This))),
            (get({This, '$class'})):setVisible(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, "jButton1ActionPerformed")
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
);
main(Argument1) ->
    'JDialog':main(Argument1).

