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
% package org.allbinary.logic.system.security.licensing.registration
% import org.allbinary.logic.string.StringMaker

-module('RegistrationConfiguration').
-allbinary_package('org.allbinary.logic.system.security.licensing.registration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'RegistrationConfiguration':new()),
    ok.

init_fields(This) ->
    erlang:put({This, registrationCode}, "No Registration Code"),
    erlang:put({This, 'NAME'}, "registrationid"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('RegistrationConfiguration', 'SINGLETON')).

% throws Exception
read(This) ->
        ok.

% throws Exception
write(This) ->
        ok.

toString(This) ->
        (fun(Target_N65897) -> (erlang:get({Target_N65897, '$class'})):toString(Target_N65897) end)((fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):append(Target_N65904, (erlang:get({This, '$class'})):getRegistrationCode(This)) end)((fun(Target_N65911) -> (erlang:get({Target_N65911, '$class'})):append(Target_N65911, "Registration Code: ") end)('StringMaker':new()))).

setRegistrationCode(This, RegistrationCode) when (is_list(RegistrationCode) orelse RegistrationCode =:= undefined) ->
        erlang:put({This, registrationCode}, RegistrationCode).

getRegistrationCode(This) ->
        erlang:get({This, registrationCode}).

