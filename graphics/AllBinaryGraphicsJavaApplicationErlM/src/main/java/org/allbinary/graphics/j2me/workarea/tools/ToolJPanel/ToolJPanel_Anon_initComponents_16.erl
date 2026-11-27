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
% package org.allbinary.graphics.j2me.workarea.tools.ToolJPanel
% import java.awt.Font
% import java.awt.GridLayout
% import java.awt.event.MouseAdapter
% import java.awt.event.MouseEvent
% import javax.swing.JButton
% import javax.swing.JList
% import javax.swing.JPanel
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel

-module('ToolJPanel_Anon_initComponents_16').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools.ToolJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MouseAdapter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MouseAdapter', Function, Arguments).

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
        'MouseAdapter':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

mousePressed(This, Evt) ->
        (fun(Target_N65857) -> (erlang:get({Target_N65857, '$class'})):dottedFillRountRectJButtonMousePressed(Target_N65857, Evt) end)(erlang:get({This, jouter})).

