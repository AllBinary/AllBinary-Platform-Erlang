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
% import org.allbinary.globals.Globals
% import org.allbinary.string.CommonStrings

-module('TestRemoteLogUtil').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'PATH'}, "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\"),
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
        (fun(Target_N65699) -> (erlang:get({Target_N65699, '$class'})):init(Target_N65699, (fun(Target_N65724) -> (erlang:get({Target_N65724, '$class'})):getClassLoader(Target_N65724) end)(erlang:get({This, '$class'})), erlang:get(allbinary_java:static_key('TestRemoteLogUtil', 'PATH'))) end)('Globals':getInstance()),
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), "Test", "TestClass", {'Exception', "Pretend Exception"}).

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        'TestRemoteLogUtil':new().

