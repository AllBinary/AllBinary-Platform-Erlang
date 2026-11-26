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
% package org.allbinary.logic.communication.log
% import org.allbinary.logic.io.path.AbPathData

-module('LogData').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'MAX'}, 5000000),
    erlang:put({This, extension}, "log"),
    erlang:put({This, backupFileExt}, allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'}), "bak"]), erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})]), "txt"])),
    erlang:put({This, 'ALLBINARY'}, "allbinary"),
    erlang:put({This, 'NAME'}, "LOG_NAME"),
    erlang:put({This, 'DESCRIPTION'}, "LOG_DESCRIPTION"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


