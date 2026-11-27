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
% import java.io.File
% import org.allbinary.logic.communication.log.LogUtil
% import java.awt.EventQueue
% import java.awt.Frame
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JDialog
% import javax.swing.JFileChooser
% import javax.swing.JFrame
% import javax.swing.WindowConstants
% import org.allbinary.gui.dialog.FileJDialogListenerInterface
% import org.allbinary.gui.dialog.FileJDialog.FileJDialog_Anon_initComponents_1
% import org.allbinary.gui.dialog.FileJDialog.FileJDialog_Anon_main_1

-module('FileJDialog').
-allbinary_package('org.allbinary.gui.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, finishedListenerInterface, undefined),
    allbinary_java:init_field(This, jFileChooser1, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'JDialog':'$init'(This),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (fun(Target_N66021) -> (erlang:get({Target_N66021, '$class'})):setMultiSelectionEnabled(Target_N66021, true) end)((erlang:get({This, '$class'})):getJFileChooser1(This)).

new(Parent, Modal) when is_boolean(Modal) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal),
    This.

'$init'(This, Parent, Modal) when is_boolean(Modal) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This),
        (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):setMultiSelectionEnabled(Target_N66116, true) end)((erlang:get({This, '$class'})):getJFileChooser1(This)).

addFinishedListener(This, FinishedListenerInterface) ->
        erlang:put({This, finishedListenerInterface}, FinishedListenerInterface).

initComponents(This) ->
        erlang:put({This, jFileChooser1}, 'JFileChooser':new()),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (fun(Target_N66337) -> (erlang:get({Target_N66337, '$class'})):addActionListener(Target_N66337, 'FileJDialog_Anon_initComponents_1':new(This)) end)(erlang:get({This, jFileChooser1})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66476) -> (erlang:get({Target_N66476, '$class'})):setLayout(Target_N66476, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66524) -> (erlang:get({Target_N66524, '$class'})):add(Target_N66524, erlang:get(allbinary_java:static_key('GroupLayout', 'TRAILING')), (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):addContainerGap(Target_N66586) end)((fun(Target_N66593) -> (erlang:get({Target_N66593, '$class'})):add(Target_N66593, erlang:get({This, jFileChooser1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66600) -> (erlang:get({Target_N66600, '$class'})):addContainerGap(Target_N66600, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):add(Target_N66749, (fun(Target_N66794) -> (erlang:get({Target_N66794, '$class'})):addContainerGap(Target_N66794, erlang:get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 'Short':'MAX_VALUE'()) end)((fun(Target_N66801) -> (erlang:get({Target_N66801, '$class'})):add(Target_N66801, erlang:get({This, jFileChooser1}), erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 357, erlang:get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):addContainerGap(Target_N66808) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get(allbinary_java:static_key('GroupLayout', 'LEADING'))))),
        (erlang:get({This, '$class'})):pack(This).

jFileChooser1ActionPerformed(This, Evt) ->
        (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):putF(Target_N66968, allbinary_java:string_concat(["Starting Action Command: ", (erlang:get({Evt, '$class'})):getActionCommand(Evt)]), This, "ActionPerformed") end)(erlang:get({This, logUtil})),
        Files = (fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):getSelectedFiles(Target_N67038) end)((erlang:get({This, '$class'})):getJFileChooser1(This)),
        case ((erlang:get({Evt, '$class'})):getActionCommand(Evt) =:= erlang:get({(erlang:get({This, '$class'})):getJFileChooser1(This), 'CANCEL_SELECTION'})) of
            true ->
            (erlang:get({This, '$class'})):setVisible(This, false);
            false -> ok
        end,
        case ((erlang:get({Evt, '$class'})):getActionCommand(Evt) =:= erlang:get({(erlang:get({This, '$class'})):getJFileChooser1(This), 'APPROVE_SELECTION'})) of
            true ->
            case ((Files =/= undefined) andalso (array:size(Files) > 0)) of
                true ->
                (fun(Target_N67256) -> (erlang:get({Target_N67256, '$class'})):onFiles(Target_N67256, Files) end)(erlang:get({This, finishedListenerInterface}));
                false -> ok
            end;
            false -> ok
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('FileJDialog_Anon_main_1':new());
main(Argument1) ->
    'JDialog':main(Argument1).

getJFileChooser1(This) ->
        erlang:get({This, jFileChooser1}).

setJFileChooser1(This, JFileChooser1) ->
        erlang:put({This, jFileChooser1}, JFileChooser1).

