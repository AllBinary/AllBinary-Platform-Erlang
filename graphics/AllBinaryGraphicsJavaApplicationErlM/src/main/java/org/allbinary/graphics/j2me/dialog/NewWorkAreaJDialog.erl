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
% import java.awt.Dimension
% import java.awt.GridLayout
% import java.awt.event.ActionEvent
% import java.awt.event.ActionListener
% import javax.swing.JTextField
% import javax.swing.JButton
% import javax.swing.JLabel
% import org.allbinary.graphics.j2me.GraphicsException
% import org.allbinary.graphics.j2me.MyFrame
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface
% import java.awt.Frame
% import java.awt.event.WindowAdapter
% import java.awt.event.WindowEvent
% import javax.swing.JDialog

-module('NewWorkAreaJDialog').
-allbinary_package('org.allbinary.graphics.j2me.dialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JDialog']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JDialog', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, parent, undefined),
    allbinary_java:init_field(This, dimension, undefined),
    allbinary_java:init_field(This, xSizeJTextField, undefined),
    allbinary_java:init_field(This, ySizeJTextField, undefined),
    allbinary_java:init_field(This, nameJTextField, undefined),
    ok.


new(Parent, Modal, Dimension, NewName) when is_boolean(Modal), (is_list(NewName) orelse NewName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Parent, Modal, Dimension, NewName),
    This.

'$init'(This, Parent, Modal, Dimension, NewName) when is_boolean(Modal), (is_list(NewName) orelse NewName =:= undefined) ->
        'JDialog':'$init'(This, Parent, Modal),
        init_fields(This),
        try
            (get({This, '$class'})):initComponents(This),
            put({This, parent}, Parent),
            put({This, xSizeJTextField}, 'JTextField':new("12")),
            put({This, ySizeJTextField}, 'JTextField':new("12")),
            put({This, nameJTextField}, 'JTextField':new(NewName)),
            put({This, dimension}, Dimension),
            SubmitButton = 'JButton':new("Ok"),
            (get({SubmitButton, '$class'})):addActionListener(SubmitButton, 'ActionListener':new() % Java anonymous class body: implement it as a module
%                 ok % actionPerformed
),
            (get({This, '$class'})):setSize(This, 150, 100),
            (fun(Target_N66548) -> (get({Target_N66548, '$class'})):setLayout(Target_N66548, 'GridLayout':new(5, 2)) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66597) -> (get({Target_N66597, '$class'})):add(Target_N66597, 'JLabel':new("Please enter")) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66642) -> (get({Target_N66642, '$class'})):add(Target_N66642, 'JLabel':new(" the size.")) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66687) -> (get({Target_N66687, '$class'})):add(Target_N66687, 'JLabel':new("Name:")) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66732) -> (get({Target_N66732, '$class'})):add(Target_N66732, get({This, nameJTextField})) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66769) -> (get({Target_N66769, '$class'})):add(Target_N66769, 'JLabel':new("X: ")) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66814) -> (get({Target_N66814, '$class'})):add(Target_N66814, get({This, xSizeJTextField})) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66851) -> (get({Target_N66851, '$class'})):add(Target_N66851, 'JLabel':new("Y: ")) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66896) -> (get({Target_N66896, '$class'})):add(Target_N66896, get({This, ySizeJTextField})) end)((get({This, '$class'})):getContentPane(This)),
            (fun(Target_N66933) -> (get({Target_N66933, '$class'})):add(Target_N66933, SubmitButton) end)((get({This, '$class'})):getContentPane(This)),
            (get({This, '$class'})):show(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

% throws Exception
disposeNewDialog(This) ->
        try
            CanvasWidth = (get({get({This, xSizeJTextField}), '$class'})):getText(get({This, xSizeJTextField})),
            CanvasHeight = (get({get({This, ySizeJTextField}), '$class'})):getText(get({This, ySizeJTextField})),
            NewName = (get({get({This, nameJTextField}), '$class'})):getText(get({This, nameJTextField})),
            case (NewName =:= undefined) of
                true ->
                erlang:error({'GraphicsException', "No Name", This, "disposeNewDialog"});
                false -> ok
            end,
            WorkAreaJPanel = 'WorkAreaJPanel':new(NewName, get({This, dimension}), (get({CanvasWidth, '$class'})):intValue(CanvasWidth), (get({CanvasHeight, '$class'})):intValue(CanvasHeight)),
            (get({WorkAreaJPanel, '$class'})):setLayout(WorkAreaJPanel, 'GridLayout':new(1, 1)),
            (get({get({This, parent}), '$class'})):add(get({This, parent}), WorkAreaJPanel),
            (get({This, '$class'})):dispose(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

initComponents(This) ->
        (get({This, '$class'})):addWindowListener(This, 'WindowAdapter':new() % Java anonymous class body: implement it as a module
%             ok % windowClosing
),
        (get({This, '$class'})):pack(This).

closeDialog(This, Evt) ->
        (get({This, '$class'})):setVisible(This, false),
        (get({This, '$class'})):dispose(This).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            (fun(Target_N67873) -> (get({Target_N67873, '$class'})):show(Target_N67873) end)('NewWorkAreaJDialog':new('MyFrame':new(), true, 'Dimension':new(100, 100), "testing"))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end;
main(Argument1) ->
    'JDialog':main(Argument1).

