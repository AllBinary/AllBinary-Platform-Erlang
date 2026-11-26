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
% package org.allbinary.input.automation.module.generic

-module('GenericConfigData').
-allbinary_package('org.allbinary.input.automation.module.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'RELATIVE_PATH'}, "./"),
    erlang:put({?MODULE, 'CONFIG_PATH'}, "modules/configs/"),
    erlang:put({?MODULE, 'MODULE_RELATIVE_PATH'}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericConfigData', 'RELATIVE_PATH')), erlang:get(allbinary_java:static_key('GenericConfigData', 'CONFIG_PATH'))]), "allbinary/input/automation/module/"])),
    erlang:put({?MODULE, 'GAME_MODULE_RELATIVE_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericConfigData', 'MODULE_RELATIVE_PATH')), "game/"])),
    erlang:put({?MODULE, 'MMO_GAME_MODULE_RELATIVE_PATH'}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GenericConfigData', 'GAME_MODULE_RELATIVE_PATH')), "mmog/"])),
    erlang:put({?MODULE, 'FREE_MMO_GAME_MODULE_RELATIVE_PATH'}, "free/"),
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
    init_fields(This),
        ok.

