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
% package org.allbinary.business.init.db

-module('StaticPagesDbInitInfo').
-allbinary_package('org.allbinary.business.init.db').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DbInitInfo']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DbInitInfo', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'INITFILE'}, "staticpagesbinitdata.dat"),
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
        'DbInitInfo':'$init'(This, erlang:get(allbinary_java:static_key('StaticPagesDbInitInfo', 'INITFILE')), true),
        init_fields(This).

new(Read) when is_boolean(Read) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Read),
    This.

'$init'(This, Read) when is_boolean(Read) ->
        'DbInitInfo':'$init'(This, erlang:get(allbinary_java:static_key('StaticPagesDbInitInfo', 'INITFILE')), Read),
        init_fields(This).

