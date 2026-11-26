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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicLayerProcessor').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_LAYER_PROCESSOR'}, 'BasicLayerProcessor':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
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

add(This, LayerInterface) ->
        case (not (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):contains(Target_N65867, LayerInterface) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N65906) -> (erlang:get({Target_N65906, '$class'})):add(Target_N65906, LayerInterface) end)(erlang:get({This, list}));
            false -> ok
        end.

% throws Exception
process(This, AllBinaryLayerManager) ->
        erlang:error({'Exception', erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'})}).

getList(This) ->
        erlang:get({This, list}).

