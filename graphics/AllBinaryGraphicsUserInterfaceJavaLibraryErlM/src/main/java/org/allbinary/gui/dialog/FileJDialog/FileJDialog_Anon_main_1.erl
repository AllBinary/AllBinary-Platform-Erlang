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
% package org.allbinary.gui.dialog.FileJDialog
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
% import org.allbinary.gui.dialog.FileJDialog

-module('FileJDialog_Anon_main_1').
-allbinary_package('org.allbinary.gui.dialog.FileJDialog').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ARunnable':'$init'(This),
        init_fields(This).

run(This) ->
        (fun(Target_N65878) -> (erlang:get({Target_N65878, '$class'})):setVisible(Target_N65878, true) end)('FileJDialog':new('JFrame':new(), true)).

