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
% package org.allbinary.logic.control.contraints.display.browser
% import org.w3c.dom.Node

-module('DisplayInBrowserContraints').
-allbinary_package('org.allbinary.logic.control.contraints.display.browser').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DisplayInBrowserContraintsInterface
-allbinary_implements(['DisplayInBrowserContraintsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, frameable, false),
    allbinary_java:init_field(This, mountable, false),
    allbinary_java:init_field(This, quickFrameable, false),
    allbinary_java:init_field(This, mountedLink, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    init_fields(This),
        ok.

isMountable(This) ->
        erlang:get({This, mountable}).

setMountable(This, Mountable) when is_boolean(Mountable) ->
        erlang:put({This, mountable}, Mountable).

isFrameable(This) ->
        erlang:get({This, frameable}).

setFrameable(This, Frameable) when is_boolean(Frameable) ->
        erlang:put({This, frameable}, Frameable).

isQuickFrameable(This) ->
        erlang:get({This, quickFrameable}).

setQuickFrameable(This, QuickFrameable) when is_boolean(QuickFrameable) ->
        erlang:put({This, quickFrameable}, QuickFrameable).

getMountedLink(This) ->
        erlang:get({This, mountedLink}).

setMountedLink(This, MountedLink) when (is_list(MountedLink) orelse MountedLink =:= undefined) ->
        erlang:put({This, mountedLink}, MountedLink).

