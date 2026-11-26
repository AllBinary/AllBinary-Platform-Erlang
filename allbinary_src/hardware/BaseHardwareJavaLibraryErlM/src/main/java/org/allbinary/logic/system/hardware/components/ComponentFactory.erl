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
% package org.allbinary.logic.system.hardware.components
% import org.allbinary.string.CommonStrings

-module('ComponentFactory').
-allbinary_package('org.allbinary.logic.system.hardware.components').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ComponentFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'VGA'}, 'Component':new("VGA")),
    erlang:put({This, 'IDE'}, 'Component':new("IDE")),
    erlang:put({This, 'SCSI'}, 'Component':new("SCSI")),
    erlang:put({This, 'BRIDGE'}, 'Component':new("bridge")),
    erlang:put({This, 'ETHERNET'}, 'Component':new("Ethernet")),
    erlang:put({This, 'USB'}, 'Component':new("USB")),
    erlang:put({This, 'MULTIMEDIA'}, 'Component':new("Multimedia")),
    erlang:put({This, 'PCI'}, 'Component':new("PCI")),
    erlang:put({This, 'RAID'}, 'Component':new("RAID")),
    erlang:put({This, 'SMBUS'}, 'Component':new("SMBus")),
    erlang:put({This, 'PIC'}, 'Component':new("PIC")),
    erlang:put({This, 'Class'}, 'Component':new("Class")),
    erlang:put({This, 'UNKNOWN'}, 'Component':new(erlang:get({'CommonStrings':getInstance(), 'UNKNOWN'}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ComponentFactory', instance)).

