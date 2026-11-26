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
% package org.allbinary.business.user.role
% import java.io.Serializable
% import org.allbinary.business.user.UserFactoryInterface

-module('UserRole').
-allbinary_package('org.allbinary.business.user.role').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Serializable
-allbinary_implements(['Serializable']).

init_fields(This) ->
    allbinary_java:init_field(This, basicUserRole, undefined),
    allbinary_java:init_field(This, userFactoryInterface, undefined),
    ok.


new(ABasicUserRole, AUserFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ABasicUserRole, AUserFactoryInterface),
    This.

'$init'(This, ABasicUserRole, AUserFactoryInterface) ->
    init_fields(This),
        erlang:put({This, basicUserRole}, ABasicUserRole),
        erlang:put({This, userFactoryInterface}, AUserFactoryInterface).

toString(This) ->
        (fun(Target_N65835) -> (erlang:get({Target_N65835, '$class'})):toString(Target_N65835) end)(erlang:get({This, basicUserRole})).

getBasicUserRole(This) ->
        erlang:get({This, basicUserRole}).

% throws Exception
getUserFactory(This) ->
        erlang:get({This, userFactoryInterface}).

getSessionTimeout(This) ->
        (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):getSessionTimeout(Target_N65989) end)(erlang:get({This, basicUserRole})).

getSessionInactivityTimeout(This) ->
        (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):getSessionInactivityTimeout(Target_N66038) end)(erlang:get({This, basicUserRole})).

