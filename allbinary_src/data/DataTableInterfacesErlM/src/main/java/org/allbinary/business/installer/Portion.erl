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
% package org.allbinary.business.installer
% import java.util.HashMap

-module('Portion').
-allbinary_package('org.allbinary.business.installer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, current, undefined),
    allbinary_java:init_field(This, total, undefined),
    ok.


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, current}, (erlang:get({HashMap, '$class'})):get(HashMap, "current")),
        erlang:put({This, total}, (erlang:get({HashMap, '$class'})):get(HashMap, "total")).

getCurrent(This) ->
        erlang:get({This, current}).

getTotal(This) ->
        erlang:get({This, total}).

