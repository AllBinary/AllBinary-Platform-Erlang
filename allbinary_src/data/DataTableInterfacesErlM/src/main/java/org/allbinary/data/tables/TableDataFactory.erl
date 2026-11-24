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
% package org.allbinary.data.tables
% import org.allbinary.string.CommonPhoneStrings

-module('TableDataFactory').
-allbinary_package('org.allbinary.data.tables').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'TableDataFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'INTEGER_MAX_VALUE_STRING'}, allbinary_java:to_string('Integer':'MAX_VALUE'())),
    put({This, 'ZERO_STRING'}, get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        get(allbinary_java:static_key('TableDataFactory', instance)).

