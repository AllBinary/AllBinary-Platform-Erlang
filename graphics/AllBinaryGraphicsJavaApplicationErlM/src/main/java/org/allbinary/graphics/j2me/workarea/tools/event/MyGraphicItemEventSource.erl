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

-module('MyGraphicItemEventSource').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, command, undefined),
    allbinary_java:init_field(This, treeNode, undefined),
    erlang:put({This, angle}, 0.0),
    ok.


new(Command, TreeNode) when (is_list(Command) orelse Command =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Command, TreeNode),
    This.

'$init'(This, Command, TreeNode) when (is_list(Command) orelse Command =:= undefined) ->
    init_fields(This),
        erlang:put({This, command}, Command),
        erlang:put({This, treeNode}, TreeNode).

new(Command, Angle, TreeNode) when (is_list(Command) orelse Command =:= undefined), is_number(Angle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Command, Angle, TreeNode),
    This.

'$init'(This, Command, Angle, TreeNode) when (is_list(Command) orelse Command =:= undefined), is_number(Angle) ->
    init_fields(This),
        erlang:put({This, command}, Command),
        erlang:put({This, treeNode}, TreeNode),
        (erlang:get({This, '$class'})):setAngle(This, Angle).

getCommand(This) ->
        erlang:get({This, command}).

getTreeNode(This) ->
        erlang:get({This, treeNode}).

getAngle(This) ->
        erlang:get({This, angle}).

setAngle(This, Angle) when is_number(Angle) ->
        erlang:put({This, angle}, Angle).

