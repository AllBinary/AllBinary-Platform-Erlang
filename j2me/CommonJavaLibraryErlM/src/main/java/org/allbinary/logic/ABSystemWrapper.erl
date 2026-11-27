% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.logic
% import jsinterop.annotations.JsType

-module('ABSystemWrapper').
-allbinary_package('org.allbinary.logic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ABSystemWrapper':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ABSystemWrapper', instance)).

arraycopy(This, Src, SrcPos, Dest, DestPos, Length) when is_integer(SrcPos), is_integer(DestPos), is_integer(Length) ->
        erlang:put({local, ?MODULE, 'N65710', dest}, Dest),
        try
        erlang:put({local, ?MODULE, 'N65710', dest}, allbinary_java:array_copy(Src, SrcPos, erlang:get({local, ?MODULE, 'N65710', dest}), DestPos, Length))
        after
            allbinary_java:publish_array_update(Dest, erlang:get({local, ?MODULE, 'N65710', dest})),
            ok end.

currentTimeMillis(This) ->
        erlang:system_time(millisecond).

