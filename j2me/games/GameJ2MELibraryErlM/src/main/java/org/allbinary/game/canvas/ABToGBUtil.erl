% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.NullCanvas
% import org.allbinary.game.layer.AllBinaryGameLayerManager

-module('ABToGBUtil').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ABToGBUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, abCanvas}, erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))),
    erlang:put({This, allBinaryGameLayerManager}, 'AllBinaryGameLayerManager':getNullInstance()),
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
        erlang:get(allbinary_java:static_key('ABToGBUtil', instance)).

