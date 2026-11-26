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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, hashMap}, (fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):createHashMap(Target_N66148) end)('StdUtil':getInstance())),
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
        (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):setText(Target_N66516, "36") end)(erlang:get({This, angleIncrementJTextField})),
        (fun(Target_N66546) -> (erlang:get({Target_N66546, '$class'})):setText(Target_N66546, "Angle Increment:") end)(erlang:get({This, jLabel1})),
        (fun(Target_N66576) -> (erlang:get({Target_N66576, '$class'})):setText(Target_N66576, "360") end)(erlang:get({This, totalRotationJTextField})),
        (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):setText(Target_N66606, "Total Angular Rotation:") end)(erlang:get({This, jLabel2})),
        (fun(Target_N66636) -> (erlang:get({Target_N66636, '$class'})):setText(Target_N66636, "OK") end)(erlang:get({This, jButton1})),
        (fun(Target_N66666) -> (erlang:get({Target_N66666, '$class'})):addActionListener(Target_N66666, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton1})),
        JPanel1Layout = 'GroupLayout':new(erlang:get({This, jPanel1})),
        (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):setLayout(Target_N66828, JPanel1Layout) end)(erlang:get({This, jPanel1})),
        (erlang:get({JPanel1Layout, '$class'})):setHorizontalGroup(JPanel1Layout, (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):addGroup(Target_N66879, (fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):addContainerGap(Target_N66931, 62, 'Short':'MAX_VALUE'()) end)((fun(Target_N66938) -> (erlang:get({Target_N66938, '$class'})):addComponent(Target_N66938, erlang:get({This, jButton1})) end)((fun(Target_N66945) -> (erlang:get({Target_N66945, '$class'})):addGap(Target_N66945, 62, 62, 62) end)((erlang:get({JPanel1Layout, '$class'})):createSequentialGroup(JPanel1Layout))))) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({JPanel1Layout, '$class'})):setVerticalGroup(JPanel1Layout, (fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):addComponent(Target_N67045, erlang:get({This, jButton1})) end)((erlang:get({JPanel1Layout, '$class'})):createParallelGroup(JPanel1Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):setLayout(Target_N67163, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67211) -> (erlang:get({Target_N67211, '$class'})):addComponent(Target_N67211, erlang:get({This, jPanel1}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N67218) -> (erlang:get({Target_N67218, '$class'})):addGroup(Target_N67218, (fun(Target_N67270) -> (erlang:get({Target_N67270, '$class'})):addContainerGap(Target_N67270) end)((fun(Target_N67277) -> (erlang:get({Target_N67277, '$class'})):addGroup(Target_N67277, (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):addComponent(Target_N67437, erlang:get({This, angleIncrementJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 31, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67444) -> (erlang:get({Target_N67444, '$class'})):addComponent(Target_N67444, erlang:get({This, totalRotationJTextField}), erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 31, 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):addPreferredGap(Target_N67284, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'UNRELATED'})) end)((fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):addGroup(Target_N67291, (fun(Target_N67324) -> (erlang:get({Target_N67324, '$class'})):addComponent(Target_N67324, erlang:get({This, jLabel2})) end)((fun(Target_N67331) -> (erlang:get({Target_N67331, '$class'})):addComponent(Target_N67331, erlang:get({This, jLabel1})) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'TRAILING'}))))) end)((fun(Target_N67298) -> (erlang:get({Target_N67298, '$class'})):addContainerGap(Target_N67298) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N67750) -> (erlang:get({Target_N67750, '$class'})):addGroup(Target_N67750, (fun(Target_N67802) -> (erlang:get({Target_N67802, '$class'})):addContainerGap(Target_N67802) end)((fun(Target_N67809) -> (erlang:get({Target_N67809, '$class'})):addComponent(Target_N67809, erlang:get({This, jPanel1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67816) -> (erlang:get({Target_N67816, '$class'})):addPreferredGap(Target_N67816, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'}), 16, 'Short':'MAX_VALUE'()) end)((fun(Target_N67823) -> (erlang:get({Target_N67823, '$class'})):addGroup(Target_N67823, (fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):addComponent(Target_N68031, erlang:get({This, jLabel2})) end)((fun(Target_N68038) -> (erlang:get({Target_N68038, '$class'})):addComponent(Target_N68038, erlang:get({This, totalRotationJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67830) -> (erlang:get({Target_N67830, '$class'})):addPreferredGap(Target_N67830, erlang:get({erlang:get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67837) -> (erlang:get({Target_N67837, '$class'})):addGroup(Target_N67837, (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):addComponent(Target_N67870, erlang:get({This, jLabel1})) end)((fun(Target_N67877) -> (erlang:get({Target_N67877, '$class'})):addComponent(Target_N67877, erlang:get({This, angleIncrementJTextField}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((fun(Target_N67844) -> (erlang:get({Target_N67844, '$class'})):addContainerGap(Target_N67844) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        try
            (fun(Target_N68328) -> (erlang:get({Target_N68328, '$class'})):put(Target_N68328, allbinary_java:to_string(0), allbinary_java:to_string((fun(Target_N68388) -> (erlang:get({Target_N68388, '$class'})):getText(Target_N68388) end)(erlang:get({This, angleIncrementJTextField})))) end)(erlang:get({This, hashMap})),
            (fun(Target_N68415) -> (erlang:get({Target_N68415, '$class'})):put(Target_N68415, allbinary_java:to_string(1), allbinary_java:to_string((fun(Target_N68475) -> (erlang:get({Target_N68475, '$class'})):getText(Target_N68475) end)(erlang:get({This, totalRotationJTextField})))) end)(erlang:get({This, hashMap})),
            (fun(Target_N68502) -> (erlang:get({Target_N68502, '$class'})):onHashMap(Target_N68502, erlang:get({This, hashMap})) end)(((erlang:get({This, '$class'})):getParent(This))),
            (erlang:get({This, '$class'})):setVisible(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N68643) -> (erlang:get({Target_N68643, '$class'})):putF(Target_N68643, erlang:get({CommonStrings, 'EXCEPTION'}), This, "jButton1ActionPerformed") end)(erlang:get({This, logUtil}))
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
);
main(Argument1) ->
    'JDialog':main(Argument1).

