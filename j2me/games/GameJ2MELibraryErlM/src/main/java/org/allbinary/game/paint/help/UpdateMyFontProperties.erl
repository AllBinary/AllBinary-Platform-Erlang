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
% package org.allbinary.game.paint.help
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil

-module('UpdateMyFontProperties').
-allbinary_package('org.allbinary.game.paint.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, actionStringArray}, (fun(Target_N65651) -> (erlang:get({Target_N65651, '$class'})):getArrayInstance(Target_N65651) end)('StringUtil':getInstance())),
    erlang:put({This, keymappingBeginWidthArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    erlang:put({This, actionStringDeltaXArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
    erlang:put({This, inputDeltaXArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY'})),
    erlang:put({This, sepArray}, erlang:get({'StringUtil':getInstance(), 'ONE_EMPTY_STRING_ARRAY_OF_ARRAYS'})),
    erlang:put({This, sepWidthArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY'})),
    allbinary_java:init_field(This, charHeight, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


