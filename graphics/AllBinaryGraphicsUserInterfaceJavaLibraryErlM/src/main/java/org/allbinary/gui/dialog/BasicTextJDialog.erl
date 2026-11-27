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
% import org.allbinary.gui.dialog.CloseJDialogListenerInterface
% import org.allbinary.gui.dialog.BasicTextJDialog.BasicTextJDialog_Anon_initComponents_1
% import org.allbinary.gui.dialog.BasicTextJDialog.BasicTextJDialog_Anon_main_1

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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal, Text),
    This.

'$init'(This, Parent, Modal, Text) when is_boolean(Modal), (is_list(Text) orelse Text =:= undefined) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setText(This, Text).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (fun(Target_N66078) -> (erlang:get({Target_N66078, '$class'})):setText(Target_N66078, Text) end)(erlang:get({This, textJLabel}));
setText(This, Argument1) ->
    'JDialog':setText(This, Argument1).

addCloseListener(This, CloseListenerInterface) ->
        erlang:put({This, closeListenerInterface}, CloseListenerInterface).

new(Text) when (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text),
    This.

'$init'(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
    'JDialog':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):setText(Target_N66245, Text) end)(erlang:get({This, textJLabel})).

initComponents(This) ->
        erlang:put({This, jButton1}, 'JButton':new()),
        erlang:put({This, textJLabel}, 'JLabel':new()),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (fun(Target_N66416) -> (erlang:get({Target_N66416, '$class'})):setText(Target_N66416, "OK") end)(erlang:get({This, jButton1})),
        (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):addActionListener(Target_N66446, 'BasicTextJDialog_Anon_initComponents_1':new(This)) end)(erlang:get({This, jButton1})),
        (fun(Target_N66484) -> (erlang:get({Target_N66484, '$class'})):setText(Target_N66484, "No Text Set") end)(erlang:get({This, textJLabel})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66564) -> (erlang:get({Target_N66564, '$class'})):setLayout(Target_N66564, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):addGroup(Target_N66612, (fun(Target_N66664) -> (erlang:get({Target_N66664, '$class'})):addContainerGap(Target_N66664) end)((fun(Target_N66671) -> (erlang:get({Target_N66671, '$class'})):addGroup(Target_N66671, (fun(Target_N66696) -> (erlang:get({Target_N66696, '$class'})):addGroup(Target_N66696, (fun(Target_N66817) -> (erlang:get({Target_N66817, '$class'})):addComponent(Target_N66817, erlang:get({This, textJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):addContainerGap(Target_N66824) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N66703) -> (erlang:get({Target_N66703, '$class'})):addGroup(Target_N66703, (fun(Target_N66755) -> (erlang:get({Target_N66755, '$class'})):addComponent(Target_N66755, erlang:get({This, jButton1})) end)((fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):addGap(Target_N66762, 80, 80, 80) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):addGroup(Target_N66926, (fun(Target_N66978) -> (erlang:get({Target_N66978, '$class'})):addComponent(Target_N66978, erlang:get({This, jButton1})) end)((fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):addGap(Target_N66985, 30, 30, 30) end)((fun(Target_N66992) -> (erlang:get({Target_N66992, '$class'})):addComponent(Target_N66992, erlang:get({This, textJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 20, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66999) -> (erlang:get({Target_N66999, '$class'})):addGap(Target_N66999, 20, 20, 20) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):setVisible(This, false),
        case (erlang:get({This, closeListenerInterface}) =/= undefined) of
            true ->
            (fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):onClose(Target_N67216) end)(erlang:get({This, closeListenerInterface}));
            false -> ok
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('BasicTextJDialog_Anon_main_1':new());
main(Argument1) ->
    'JDialog':main(Argument1).

