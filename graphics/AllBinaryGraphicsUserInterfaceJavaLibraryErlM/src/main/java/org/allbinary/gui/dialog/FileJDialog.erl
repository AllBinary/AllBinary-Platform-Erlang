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
        (fun(Target_N65958) -> (erlang:get({Target_N65958, '$class'})):setMultiSelectionEnabled(Target_N65958, true) end)((erlang:get({This, '$class'})):getJFileChooser1(This)).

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
        (fun(Target_N66053) -> (erlang:get({Target_N66053, '$class'})):setMultiSelectionEnabled(Target_N66053, true) end)((erlang:get({This, '$class'})):getJFileChooser1(This)).

addFinishedListener(This, FinishedListenerInterface) ->
        erlang:put({This, finishedListenerInterface}, FinishedListenerInterface).

initComponents(This) ->
        erlang:put({This, jFileChooser1}, 'JFileChooser':new()),
        (erlang:get({This, '$class'})):setDefaultCloseOperation(This, erlang:get(allbinary_java:static_key('WindowConstants', 'DISPOSE_ON_CLOSE'))),
        (fun(Target_N66274) -> (erlang:get({Target_N66274, '$class'})):addActionListener(Target_N66274, 'ActionListener':new() % Java anonymous class body: implement it as a module
%             ok % actionPerformed
) end)(erlang:get({This, jFileChooser1})),
        Layout = 'GroupLayout':new((erlang:get({This, '$class'})):getContentPane(This)),
        (fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):setLayout(Target_N66481, Layout) end)((erlang:get({This, '$class'})):getContentPane(This)),
        (erlang:get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):add(Target_N66529, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'TRAILING'}), (fun(Target_N66637) -> (erlang:get({Target_N66637, '$class'})):addContainerGap(Target_N66637) end)((fun(Target_N66644) -> (erlang:get({Target_N66644, '$class'})):add(Target_N66644, erlang:get({This, jFileChooser1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N66651) -> (erlang:get({Target_N66651, '$class'})):addContainerGap(Target_N66651, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):add(Target_N66892, (fun(Target_N66960) -> (erlang:get({Target_N66960, '$class'})):addContainerGap(Target_N66960, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'DEFAULT_SIZE'}), 'Short':'MAX_VALUE'()) end)((fun(Target_N66967) -> (erlang:get({Target_N66967, '$class'})):add(Target_N66967, erlang:get({This, jFileChooser1}), erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'}), 357, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'PREFERRED_SIZE'})) end)((fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):addContainerGap(Target_N66974) end)((erlang:get({Layout, '$class'})):createSequentialGroup(Layout))))) end)((erlang:get({Layout, '$class'})):createParallelGroup(Layout, erlang:get({erlang:get({erlang:get({erlang:get(allbinary_java:static_key('org', jdesktop)), layout}), 'GroupLayout'}), 'LEADING'})))),
        (erlang:get({This, '$class'})):pack(This).

jFileChooser1ActionPerformed(This, Evt) ->
        (fun(Target_N67203) -> (erlang:get({Target_N67203, '$class'})):putF(Target_N67203, allbinary_java:string_concat(["Starting Action Command: ", (erlang:get({Evt, '$class'})):getActionCommand(Evt)]), This, "ActionPerformed") end)(erlang:get({This, logUtil})),
        Files = (fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):getSelectedFiles(Target_N67273) end)((erlang:get({This, '$class'})):getJFileChooser1(This)),
        case ((erlang:get({Evt, '$class'})):getActionCommand(Evt) =:= erlang:get({(erlang:get({This, '$class'})):getJFileChooser1(This), 'CANCEL_SELECTION'})) of
            true ->
            (erlang:get({This, '$class'})):setVisible(This, false);
            false -> ok
        end,
        case ((erlang:get({Evt, '$class'})):getActionCommand(Evt) =:= erlang:get({(erlang:get({This, '$class'})):getJFileChooser1(This), 'APPROVE_SELECTION'})) of
            true ->
            case ((Files =/= undefined) andalso (array:size(Files) > 0)) of
                true ->
                (fun(Target_N67491) -> (erlang:get({Target_N67491, '$class'})):onFiles(Target_N67491, Files) end)(erlang:get({This, finishedListenerInterface}));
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
        erlang:get({This, jFileChooser1}).

setJFileChooser1(This, JFileChooser1) ->
        erlang:put({This, jFileChooser1}, JFileChooser1).

