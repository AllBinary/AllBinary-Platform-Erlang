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
% package org.allbinary.data.generator
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.string.StringMaker

-module('PaymentGatewayIdGenerator').
-allbinary_package('org.allbinary.data.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['UniqueIdGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('UniqueIdGenerator', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'IDFILE'}, "paymentgatewayId"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'UniqueIdGenerator':'$init'(This),
    init_fields(This),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'IDFILE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('UniqueIdGenerator', 'EXT'))),
        'UniqueIdGenerator':setFile(This, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), erlang:get({This, 'IDFILE'})).

