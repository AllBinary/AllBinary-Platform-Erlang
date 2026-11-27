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
% package org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog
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
% import org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog

-module('NewWorkAreaJDialog_Anon_init_1').
-allbinary_package('org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ActionListener
-allbinary_implements(['ActionListener']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    ok.


new(Jouter) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter),
    This.

'$init'(This, Jouter) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter).

actionPerformed(This, Evt) ->
        try
            (fun(Target_N66052) -> (erlang:get({Target_N66052, '$class'})):disposeNewDialog(Target_N66052) end)(erlang:get({This, jouter}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

