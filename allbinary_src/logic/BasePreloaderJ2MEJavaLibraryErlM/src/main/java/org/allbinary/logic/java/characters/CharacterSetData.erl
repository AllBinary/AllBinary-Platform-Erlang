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
% package org.allbinary.logic.java.characters

-module('CharacterSetData').
-allbinary_package('org.allbinary.logic.java.characters').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CharacterSetData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'US_ASCII'}, "US-ASCII"),
    erlang:put({This, 'ISO_8859_1'}, "ISO-8859-1"),
    erlang:put({This, 'UTF_8'}, "UTF-8"),
    erlang:put({This, 'UTF_16'}, "UTF-16"),
    erlang:put({This, 'UTF_16BE'}, "UTF-16BE"),
    erlang:put({This, 'UTF_16LE'}, "UTF-16LE"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CharacterSetData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

