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
% package org.allbinary.logic.visual.transform.info
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.loader.AbeFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoObjectFactory').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformInfoObjectFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformInfoObjectFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, AbeClientInformation, TransformInfoInterface) ->
        try
        try
            case (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):contains(Target_N66114, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66095', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):putF(Target_N66223, allbinary_java:string_concat(["Creating View: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({local, ?MODULE, 'N66095', commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66095', params}, array:new(1, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66095', classes}, array:new(1, {default, undefined})),
            erlang:put({local, ?MODULE, 'N66095', classes}, array:set(0, 'TransformInfoInterface', erlang:get({local, ?MODULE, 'N66095', classes}))),
            erlang:put({local, ?MODULE, 'N66095', params}, array:set(0, TransformInfoInterface, erlang:get({local, ?MODULE, 'N66095', params}))),
            AnyType = (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):getInstance(Target_N66518, AbeClientInformation, (erlang:get({TransformInfoInterface, '$class'})):getObjectFile(TransformInfoInterface), erlang:get({local, ?MODULE, 'N66095', classes}), erlang:get({local, ?MODULE, 'N66095', params})) end)('AbeFactory':getInstance()),
            case (AnyType =:= undefined) of
                true ->
                case (TransformInfoInterface =/= undefined) of
                    true ->
                    StringBuffer = 'StringMaker':new(),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNo Such View Name: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nNo Such View Object: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({TransformInfoInterface, '$class'})):getObjectFile(TransformInfoInterface)),
                    erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
                    false ->
                    erlang:error({'Exception', "No Such View Object since transformInfo is null"})
                end;
                false -> ok
            end,
            throw({'$return', AnyType})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66095', error}, "Failed To Get Instance: "),
            case (TransformInfoInterface =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66095', error}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66095', error}), (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]));
                false -> ok
            end,
            case (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):contains(Target_N67031, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                erlang:put({local, ?MODULE, 'N66095', commonStrings}, 'CommonStrings':getInstance()),
                (fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):put(Target_N67140, erlang:get({local, ?MODULE, 'N66095', error}), This, erlang:get({erlang:get({local, ?MODULE, 'N66095', commonStrings}), 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

