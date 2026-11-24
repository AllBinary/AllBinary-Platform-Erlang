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
% package org.allbinary.gui.dialog
% import org.allbinary.thread.ARunnable
% import java.awt.EventQueue
% import java.awt.Frame
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.GroupLayout
% import javax.swing.JButton
% import javax.swing.JDialog
% import javax.swing.JFrame
% import javax.swing.JLabel
% import javax.swing.WindowConstants

-module('BasicTextJDialog').
-allbinary_package('org.allbinary.gui.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, closeListenerInterface, undefined),
    allbinary_java:init_field(This, jButton1, undefined),
    allbinary_java:init_field(This, textJLabel, undefined),
    ok.


new(Parent, Modal, Text) when is_boolean(Modal), (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal, Text),
    This.

'$init'(This, Parent, Modal, Text) when is_boolean(Modal), (is_list(Text) orelse Text =:= undefined) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (get({This, '$class'})):setText(This, Text).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (get({get({This, textJLabel}), '$class'})):setText(get({This, textJLabel}), Text);
setText(This, Argument1) ->
    'JDialog':setText(This, Argument1).

addCloseListener(This, CloseListenerInterface) ->
        put({This, closeListenerInterface}, CloseListenerInterface).

new(Text) when (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Text),
    This.

'$init'(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
    'JDialog':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (get({get({This, textJLabel}), '$class'})):setText(get({This, textJLabel}), Text).

initComponents(This) ->
        put({This, jButton1}, 'JButton':new()),
        put({This, textJLabel}, 'JLabel':new()),
        (get({This, '$class'})):setDefaultCloseOperation(This, get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (get({get({This, jButton1}), '$class'})):setText(get({This, jButton1}), "OK"),
        (get({get({This, jButton1}), '$class'})):addActionListener(get({This, jButton1}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        (get({get({This, textJLabel}), '$class'})):setText(get({This, textJLabel}), "No Text Set"),
        Layout = 'GroupLayout':new((get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66569) -> (get({Target_N66569, '$class'})):setLayout(Target_N66569, Layout) end)((get({This, '$class'})):getContentPane(This)),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66617) -> (get({Target_N66617, '$class'})):addGroup(Target_N66617, (fun(Target_N66669) -> (get({Target_N66669, '$class'})):addContainerGap(Target_N66669) end)((fun(Target_N66676) -> (get({Target_N66676, '$class'})):addGroup(Target_N66676, (fun(Target_N66701) -> (get({Target_N66701, '$class'})):addGroup(Target_N66701, (fun(Target_N66822) -> (get({Target_N66822, '$class'})):addComponent(Target_N66822, get({This, textJLabel}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N66829) -> (get({Target_N66829, '$class'})):addContainerGap(Target_N66829) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N66708) -> (get({Target_N66708, '$class'})):addGroup(Target_N66708, (fun(Target_N66760) -> (get({Target_N66760, '$class'})):addComponent(Target_N66760, get({This, jButton1})) end)((fun(Target_N66767) -> (get({Target_N66767, '$class'})):addGap(Target_N66767, 80, 80, 80) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66931) -> (get({Target_N66931, '$class'})):addGroup(Target_N66931, (fun(Target_N66983) -> (get({Target_N66983, '$class'})):addComponent(Target_N66983, get({This, jButton1})) end)((fun(Target_N66990) -> (get({Target_N66990, '$class'})):addGap(Target_N66990, 30, 30, 30) end)((fun(Target_N66997) -> (get({Target_N66997, '$class'})):addComponent(Target_N66997, get({This, textJLabel}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 20, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67004) -> (get({Target_N67004, '$class'})):addGap(Target_N67004, 20, 20, 20) end)((get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        (get({This, '$class'})):setVisible(This, false),
        case (get({This, closeListenerInterface}) =/= undefined) of
            true ->
            (get({get({This, closeListenerInterface}), '$class'})):onClose(get({This, closeListenerInterface}));
            false -> ok
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
);
main(Argument1) ->
    'JDialog':main(Argument1).

