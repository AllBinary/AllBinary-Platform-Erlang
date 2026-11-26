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
% package org.allbinary.media.image

-module('ImageUnifierProperties').
-allbinary_package('org.allbinary.media.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, rows, undefined),
    allbinary_java:init_field(This, columns, undefined),
    allbinary_java:init_field(This, imageUnifierCell, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getWidth(This) ->
        ((fun(Target_N65703) -> (erlang:get({Target_N65703, '$class'})):intValue(Target_N65703) end)((erlang:get({This, '$class'})):getColumns(This)) * (fun(Target_N65722) -> (erlang:get({Target_N65722, '$class'})):intValue(Target_N65722) end)((fun(Target_N65729) -> (erlang:get({Target_N65729, '$class'})):getWidth(Target_N65729) end)((erlang:get({This, '$class'})):getImageUnifierCell(This)))).

getHeight(This) ->
        ((fun(Target_N65784) -> (erlang:get({Target_N65784, '$class'})):intValue(Target_N65784) end)((erlang:get({This, '$class'})):getRows(This)) * (fun(Target_N65803) -> (erlang:get({Target_N65803, '$class'})):intValue(Target_N65803) end)((fun(Target_N65810) -> (erlang:get({Target_N65810, '$class'})):getHeight(Target_N65810) end)((erlang:get({This, '$class'})):getImageUnifierCell(This)))).

getRows(This) ->
        erlang:get({This, rows}).

setRows(This, Rows) ->
        erlang:put({This, rows}, Rows).

getColumns(This) ->
        erlang:get({This, columns}).

setColumns(This, Columns) ->
        erlang:put({This, columns}, Columns).

getImageUnifierCell(This) ->
        erlang:get({This, imageUnifierCell}).

setImageUnifierCell(This, ImageUnifierCell) ->
        erlang:put({This, imageUnifierCell}, ImageUnifierCell).

