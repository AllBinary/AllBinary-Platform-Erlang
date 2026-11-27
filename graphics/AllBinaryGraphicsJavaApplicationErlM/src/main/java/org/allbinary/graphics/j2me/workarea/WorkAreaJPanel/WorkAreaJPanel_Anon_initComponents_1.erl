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
% package org.allbinary.graphics.j2me.workarea.WorkAreaJPanel
% import java.awt.Component
% import java.awt.Dimension
% import java.awt.GridBagLayout
% import java.util.EventListener
% import java.util.HashMap
% import java.util.LinkedList
% import javax.swing
% import javax.swing.tree.MutableTreeNode
% import org.allbinary.dom.DomHelper
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom
% import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener
% import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService
% import org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel
% import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel
% import org.allbinary.log.LOGGING
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import java.awt.GridBagConstraints
% import java.awt.GridLayout
% import java.awt.event.KeyAdapter
% import java.awt.event.KeyEvent
% import javax.swing.JPanel
% import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel

-module('WorkAreaJPanel_Anon_initComponents_1').
-allbinary_package('org.allbinary.graphics.j2me.workarea.WorkAreaJPanel').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['KeyAdapter']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('KeyAdapter', Function, Arguments).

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
        'KeyAdapter':'$init'(This),
        init_fields(This),
        erlang:put({This, jouter}, Jouter).

keyTyped(This, Evt) ->
        (fun(Target_N66467) -> (erlang:get({Target_N66467, '$class'})):innerJPanelKeyTyped(Target_N66467, Evt) end)(erlang:get({This, jouter})).

keyPressed(This, Evt) ->
        (fun(Target_N66539) -> (erlang:get({Target_N66539, '$class'})):innerJPanelKeyPressed(Target_N66539, Evt) end)(erlang:get({This, jouter})).

keyReleased(This, Evt) ->
        (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):innerJPanelKeyReleased(Target_N66611, Evt) end)(erlang:get({This, jouter})).

