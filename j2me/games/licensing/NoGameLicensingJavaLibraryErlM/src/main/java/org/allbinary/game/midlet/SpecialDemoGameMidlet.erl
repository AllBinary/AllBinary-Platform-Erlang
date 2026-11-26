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
% package org.allbinary.game.midlet
% import org.allbinary.logic.system.security.licensing.ClientInformationFactory
% import org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil

-module('SpecialDemoGameMidlet').
-allbinary_package('org.allbinary.game.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DemoGameMidlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DemoGameMidlet', Function, Arguments).

init_fields(This) ->
    ok.


new(ClientInformationFactory, LicenseLoadingType, DemoSetupFactory, LicenseCheckRunnableFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInformationFactory, LicenseLoadingType, DemoSetupFactory, LicenseCheckRunnableFactory),
    This.

'$init'(This, ClientInformationFactory, LicenseLoadingType, DemoSetupFactory, LicenseCheckRunnableFactory) ->
        'DemoGameMidlet':'$init'(This, ClientInformationFactory),
        init_fields(This).

initView(This) ->
        ok.

preInit(This) ->
        (fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):init(Target_N65843) end)('LicenseServerInitFileUtil':new()).

