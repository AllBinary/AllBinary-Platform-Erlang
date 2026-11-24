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

-module('FileJDialog').
-allbinary_package('org.allbinary.gui.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, finishedListenerInterface, undefined),
    allbinary_java:init_field(This, jFileChooser1, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'JDialog':'$init'(This),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (fun(Target_N65958) -> (get({Target_N65958, '$class'})):setMultiSelectionEnabled(Target_N65958, true) end)((get({This, '$class'})):getJFileChooser1(This)).

new(Parent, Modal) when is_boolean(Modal) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal),
    This.

'$init'(This, Parent, Modal) when is_boolean(Modal) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        (get({This, '$class'})):initComponents(This),
        (fun(Target_N66053) -> (get({Target_N66053, '$class'})):setMultiSelectionEnabled(Target_N66053, true) end)((get({This, '$class'})):getJFileChooser1(This)).

addFinishedListener(This, FinishedListenerInterface) ->
        put({This, finishedListenerInterface}, FinishedListenerInterface).

initComponents(This) ->
        put({This, jFileChooser1}, 'JFileChooser':new()),
        (get({This, '$class'})):setDefaultCloseOperation(This, get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (get({get({This, jFileChooser1}), '$class'})):addActionListener(get({This, jFileChooser1}), 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
),
        Layout = 'GroupLayout':new((get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66481) -> (get({Target_N66481, '$class'})):setLayout(Target_N66481, Layout) end)((get({This, '$class'})):getContentPane(This)),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66529) -> (get({Target_N66529, '$class'})):add(Target_N66529, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N66637) -> (get({Target_N66637, '$class'})):addContainerGap(Target_N66637) end)((fun(Target_N66644) -> (get({Target_N66644, '$class'})):add(Target_N66644, get({This, jFileChooser1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N66651) -> (get({Target_N66651, '$class'})):addContainerGap(Target_N66651, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66892) -> (get({Target_N66892, '$class'})):add(Target_N66892, (fun(Target_N66960) -> (get({Target_N66960, '$class'})):addContainerGap(Target_N66960, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N66967) -> (get({Target_N66967, '$class'})):add(Target_N66967, get({This, jFileChooser1}), get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 357, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N66974) -> (get({Target_N66974, '$class'})):addContainerGap(Target_N66974) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get({get({get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (get({This, '$class'})):pack(This).

jFileChooser1ActionPerformed(This, Evt) ->
        (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Starting Action Command: ", (get({Evt, '$class'})):getActionCommand(Evt)]), This, "ActionPerformed"),
        Files = (fun(Target_N67273) -> (get({Target_N67273, '$class'})):getSelectedFiles(Target_N67273) end)((get({This, '$class'})):getJFileChooser1(This)),
        case ((get({Evt, '$class'})):getActionCommand(Evt) =:= get({(get({This, '$class'})):getJFileChooser1(This), 'CANCEL_SELECTION'})) of
            true ->
            (get({This, '$class'})):setVisible(This, false);
            false -> ok
        end,
        case ((get({Evt, '$class'})):getActionCommand(Evt) =:= get({(get({This, '$class'})):getJFileChooser1(This), 'APPROVE_SELECTION'})) of
            true ->
            case ((Files =/= undefined) andalso (array:size(Files) > 0)) of
                true ->
                (get({get({This, finishedListenerInterface}), '$class'})):onFiles(get({This, finishedListenerInterface}), Files);
                false -> ok
            end;
            false -> ok
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'EventQueue':invokeLater('ARunnable':new() % Java anonymous class body: implement it as a module
%             ok % run
);
main(Argument1) ->
    'JDialog':main(Argument1).

getJFileChooser1(This) ->
        get({This, jFileChooser1}).

setJFileChooser1(This, JFileChooser1) ->
        put({This, jFileChooser1}, JFileChooser1).

