% 
% AllBinary Open License Version 1 
% Copyright (c) 2007 AllBinary 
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
% package org.allbinary.logic.util.cache
% import org.allbinary.logic.string.StringMaker

-module('CacheType').
-allbinary_package('org.allbinary.logic.util.cache').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, vendor, undefined),
    allbinary_java:init_field(This, type, undefined),
    ok.


new(Vendor, Type) when (is_list(Vendor) orelse Vendor =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Vendor, Type),
    This.

'$init'(This, Vendor, Type) when (is_list(Vendor) orelse Vendor =:= undefined), (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        erlang:put({This, vendor}, Vendor),
        erlang:put({This, type}, Type).

getVendor(This) ->
        erlang:get({This, vendor}).

getType(This) ->
        erlang:get({This, type}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "CacheType: Vendor: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getVendor(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " Type: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getType(This)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

