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
% package org.allbinary.graphics.j2me.workarea.tools.event
% import javax.swing.tree.MutableTreeNode
% import java.util.EventObject

-module('MyGraphicItemEvent').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['EventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('EventObject', Function, Arguments).

init_fields(This) ->
    ok.


new(Source) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Source),
    This.

'$init'(This, Source) ->
        'EventObject':'$init'(This, Source),
        init_fields(This).

getSource(This) ->
        'EventObject':getSource(This).

toString(This) ->
        'EventObject':toString(This).

getCommand(This) ->
        MyEventSource = (erlang:get({This, '$class'})):getSource(This),
        (erlang:get({MyEventSource, '$class'})):getCommand(MyEventSource).

getTreeNode(This) ->
        MyEventSource = (erlang:get({This, '$class'})):getSource(This),
        (erlang:get({MyEventSource, '$class'})):getTreeNode(MyEventSource).

getAngle(This) ->
        MyEventSource = (erlang:get({This, '$class'})):getSource(This),
        (erlang:get({MyEventSource, '$class'})):getAngle(MyEventSource).

