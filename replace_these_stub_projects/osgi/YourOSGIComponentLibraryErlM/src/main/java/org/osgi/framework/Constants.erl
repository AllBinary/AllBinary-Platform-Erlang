% Generated Code Do Not Modify
% package org.osgi.framework
% import org.allbinary.logic.string.StringUtil

-module('Constants').
-allbinary_package('org.osgi.framework').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% Java interface

static_init() ->
    erlang:put({?MODULE, 'BUNDLE_SYMBOLICNAME'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


