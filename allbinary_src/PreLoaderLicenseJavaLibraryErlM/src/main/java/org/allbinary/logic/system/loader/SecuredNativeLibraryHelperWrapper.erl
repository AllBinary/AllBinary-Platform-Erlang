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
% package org.allbinary.logic.system.loader
% import org.allbinary.logic.system.security.AbKeys
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException

-module('SecuredNativeLibraryHelperWrapper').
-allbinary_package('org.allbinary.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NativeLibraryHelperWrapper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('NativeLibraryHelperWrapper', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, securedNativeLibraryInterface, undefined),
    ok.


new(SecuredNativeLibraryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SecuredNativeLibraryInterface),
    This.

'$init'(This, SecuredNativeLibraryInterface) ->
        'NativeLibraryHelperWrapper':'$init'(This, (erlang:get({SecuredNativeLibraryInterface, '$class'})):getLibraryName(SecuredNativeLibraryInterface)),
        init_fields(This),
        erlang:put({This, securedNativeLibraryInterface}, SecuredNativeLibraryInterface).

% throws LicensingException
unlock(This, AbeClientInformation) ->
        (fun(Target_N65856) -> (erlang:get({Target_N65856, '$class'})):unlock(Target_N65856, (fun(Target_N65876) -> (erlang:get({Target_N65876, '$class'})):getKey(Target_N65876, AbeClientInformation, (fun(Target_N65909) -> (erlang:get({Target_N65909, '$class'})):getName(Target_N65909) end)(erlang:get({This, securedNativeLibraryInterface}))) end)('AbKeys':getInstance())) end)(erlang:get({This, securedNativeLibraryInterface})).

