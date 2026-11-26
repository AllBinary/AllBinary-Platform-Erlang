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
% package org.allbinary.graphics.j2me
% import org.allbinary.logic.communication.log.GuiLog
% import org.allbinary.logic.communication.log.LogUtil

-module('GraphicsException').
-allbinary_package('org.allbinary.graphics.j2me').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Exception']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Exception', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, guiLog}, 'GuiLog':getInstance()),
    ok.


new(Msg, ClassName, Method) when (is_list(Msg) orelse Msg =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(Method) orelse Method =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Msg, ClassName, Method),
    This;
new(Msg, Obj, Method) when (is_list(Msg) orelse Msg =:= undefined), (is_list(Method) orelse Method =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Msg, Obj, Method),
    This.

'$init'(This, Msg, ClassName, Method) when (is_list(Msg) orelse Msg =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined), (is_list(Method) orelse Method =:= undefined) ->
        'Exception':'$init'(This, Msg),
        init_fields(This),
        try
            (fun(Target_N66016) -> (erlang:get({Target_N66016, '$class'})):showDialog(Target_N66016, Msg) end)(erlang:get({This, guiLog})),
            (fun(Target_N66050) -> (erlang:get({Target_N66050, '$class'})):put(Target_N66050, Msg, ClassName, Method, This) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end;
'$init'(This, Msg, Obj, Method) when (is_list(Msg) orelse Msg =:= undefined), (is_list(Method) orelse Method =:= undefined) ->
        'Exception':'$init'(This, Msg),
        init_fields(This),
        try
            (fun(Target_N65799) -> (erlang:get({Target_N65799, '$class'})):showDialog(Target_N65799, Msg) end)(erlang:get({This, guiLog})),
            (fun(Target_N65833) -> (erlang:get({Target_N65833, '$class'})):put(Target_N65833, Msg, Obj, Method, This) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.


