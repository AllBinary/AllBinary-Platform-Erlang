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
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('AbeNoLicense').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AbeLicenseInterface
-allbinary_implements(['AbeLicenseInterface']).

static_init() ->
    erlang:put({?MODULE, abeNoLicense}, 'AbeNoLicense':new()),
    ok.

init_fields(This) ->
    erlang:put({This, serverVector}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('AbeNoLicense', abeNoLicense)).

hasKey(This) ->
        false.

getKey(This, KeyName) when (is_list(KeyName) orelse KeyName =:= undefined) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getLicenseId(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getSpecial(This) ->
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

getServers(This) ->
        erlang:get({This, serverVector}).

isValid(This) ->
        false.

getLicenseType(This) ->
        erlang:get({'LicenseTypeFactory':getInstance(), 'UNKNOWN'}).

