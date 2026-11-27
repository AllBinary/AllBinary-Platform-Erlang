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
% import java.io.InputStream
% import java.io.InputStreamReader
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('PartnerIdentifierFileUtil').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PartnerIdentifierFileUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'FILE_NAME'}, "partner.txt"),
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
        erlang:get(allbinary_java:static_key('PartnerIdentifierFileUtil', instance)).

get(This) ->
        try
        try
            ResourceUtil = 'ResourceUtil':getInstance(),
            InputStream = (erlang:get({ResourceUtil, '$class'})):getResourceAsStream(ResourceUtil, erlang:get({This, 'FILE_NAME'})),
            InputStreamReader = 'InputStreamReader':new(InputStream),
            erlang:put({local, ?MODULE, 'N65945', chars}, array:new(30, {default, 0})),
            Size = (erlang:get({InputStreamReader, '$class'})):read(InputStreamReader, erlang:get({local, ?MODULE, 'N65945', chars})),
            erlang:put({local, ?MODULE, 'N65945', partnerString}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (Size > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N65945', partnerString}, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N65945', chars}), 0, Size));
                false -> ok
            end,
            (erlang:get({InputStreamReader, '$class'})):close(InputStreamReader),
            throw({'$return', erlang:get({local, ?MODULE, 'N65945', partnerString})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):put(Target_N66479, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'GET'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'NULL_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

