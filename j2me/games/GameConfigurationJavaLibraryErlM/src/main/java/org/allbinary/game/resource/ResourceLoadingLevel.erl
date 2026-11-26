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
% package org.allbinary.game.resource

-module('ResourceLoadingLevel').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, level, 0),
    ok.


new(Name, Level) when (is_list(Name) orelse Name =:= undefined), is_integer(Level) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Level),
    This.

'$init'(This, Name, Level) when (is_list(Name) orelse Name =:= undefined), is_integer(Level) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, level}, Level).

getLevel(This) ->
        erlang:get({This, level}).

getName(This) ->
        erlang:get({This, name}).

