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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal, Text),
    This.

'$init'(This, Parent, Modal, Text) when is_boolean(Modal), (is_list(Text) orelse Text =:= undefined) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (erlang:get({This, '$class'})):setText(This, Text).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (fun(Target_N66015) -> (erlang:get({Target_N66015, '$class'})):setText(Target_N66015, Text) end)(erlang:get({This, textJLabel}));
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
        (fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):setText(Target_N66182, Text) end)(erlang:get({This, textJLabel})).

initComponents(This) ->
        erlang:put({This, jButton1}, 'JButton':new()),
        erlang:put({This, textJLabel}, 'JLabel':new()),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (fun(Target_N66353) -> (erlang:get({Target_N66353, '$class'})):setText(Target_N66353, "OK") end)(erlang:get({This, jButton1})),
        (fun(Target_N66383) -> (erlang:get({Target_N66383, '$class'})):addActionListener(Target_N66383, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jButton1})),
        (fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):setText(Target_N66489, "No Text Set") end)(erlang:get({This, textJLabel})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66569) -> (erlang:get({Target_N66569, '$class'})):setLayout(Target_N66569, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66617) -> (erlang:get({Target_N66617, '$class'})):addGroup(Target_N66617, (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):addContainerGap(Target_N66669) end)((fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):addGroup(Target_N66676, (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):addGroup(Target_N66701, (fun(Target_N66822) -> (erlang:get({Target_N66822, '$class'})):addComponent(Target_N66822, erlang:get({This, textJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 184, 'Short':'MAX_VALUE'()) end)((fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):addContainerGap(Target_N66829) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):addGroup(Target_N66708, (fun(Target_N66760) -> (erlang:get({Target_N66760, '$class'})):addComponent(Target_N66760, erlang:get({This, jButton1})) end)((fun(Target_N66767) -> (erlang:get({Target_N66767, '$class'})):addGap(Target_N66767, 80, 80, 80) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66931) -> (erlang:get({Target_N66931, '$class'})):addGroup(Target_N66931, (fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):addComponent(Target_N66983, erlang:get({This, jButton1})) end)((fun(Target_N66990) -> (erlang:get({Target_N66990, '$class'})):addGap(Target_N66990, 30, 30, 30) end)((fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):addComponent(Target_N66997, erlang:get({This, textJLabel}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 20, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N67004) -> (erlang:get({Target_N67004, '$class'})):addGap(Target_N67004, 20, 20, 20) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout)))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

jButton1ActionPerformed(This, Evt) ->
        (erlang:get({This, '$class'})):setVisible(This, false),
        case (erlang:get({This, closeListenerInterface}) =/= undefined) of
            true ->
            (fun(Target_N67221) -> (erlang:get({Target_N67221, '$class'})):onClose(Target_N67221) end)(erlang:get({This, closeListenerInterface}));
            false -> ok
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
);
main(Argument1) ->
    'JDialog':main(Argument1).

