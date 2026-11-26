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
% package org.allbinary.business.entry

-module('EntryData').
-allbinary_package('org.allbinary.business.entry').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'EntryData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ID'}, "ENTRY_ID"),
    erlang:put({This, 'ENCRYPTION'}, "ENTRY_ENCRYPTION"),
    erlang:put({This, 'TIMECREATED'}, "ENTRY_TIMECREATED"),
    erlang:put({This, 'LASTMODIFIED'}, "ENTRY_LASTMODIFIED"),
    erlang:put({This, 'DEFAULT'}, "ENTRY_DEFAULT"),
    erlang:put({This, 'SPECIAL'}, "ENTRY_SPECIAL"),
    erlang:put({This, 'ENABLE'}, "ENTRY_ENABLE"),
    erlang:put({This, 'YES'}, "Yes"),
    erlang:put({This, 'NO'}, "No"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('EntryData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

