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
% package org.allbinary.thirdparty.store
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('NoThirdPartyStore').
-allbinary_package('org.allbinary.thirdparty.store').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ThirdPartyStore']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ThirdPartyStore', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ThirdPartyStore':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This).

authorize(This, ClientInformationInterface) ->
        (erlang:get({This, '$class'})):setAuthorized(This, true).

