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
% package org.allbinary.layer
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.view.ViewPosition

-module('AllBinaryLayerFactory').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinaryLayerFactoryInterface
-allbinary_implements(['AllBinaryLayerFactoryInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, rectangle, undefined),
    ok.


new(Rectangle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Rectangle),
    This.

'$init'(This, Rectangle) ->
    init_fields(This),
        erlang:put({This, rectangle}, Rectangle).

getInstance(This) ->
        'AllBinaryLayer':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({This, rectangle}), 'ViewPosition':getInstanceD()).

