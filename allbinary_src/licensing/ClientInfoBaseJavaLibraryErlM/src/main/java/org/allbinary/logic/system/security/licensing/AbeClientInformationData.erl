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
% package org.allbinary.logic.system.security.licensing

-module('AbeClientInformationData').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbeClientInformationData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'KEY'}, "KEY"),
    erlang:put({This, 'NAME'}, "NAME"),
    erlang:put({This, 'VERSION'}, "VERSION"),
    erlang:put({This, 'SPECIALNAME'}, "SPECIALNAME"),
    erlang:put({This, 'LICENSEID'}, "LICENSEID"),
    erlang:put({This, 'LICENSE_TYPE'}, "LICENSETYPE"),
    erlang:put({This, 'PREVIOUSLICENSEID'}, "PREVIOUSLICENSEID"),
    erlang:put({This, 'OSNAME'}, "OSNAME"),
    erlang:put({This, 'OSARCH'}, "OSARCH"),
    erlang:put({This, 'OSVERSION'}, "OSVERSION"),
    erlang:put({This, 'OS'}, "OS"),
    erlang:put({This, 'HARDWARE'}, "HARDWARE"),
    erlang:put({This, 'LICENSESERVERS'}, "LICENSESERVERS"),
    erlang:put({This, 'NEWLICENSE'}, "NEWLICENSE"),
    erlang:put({This, 'ISNEW'}, "ISNEW"),
    erlang:put({This, 'SPECIAL'}, "SPECIAL"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AbeClientInformationData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

