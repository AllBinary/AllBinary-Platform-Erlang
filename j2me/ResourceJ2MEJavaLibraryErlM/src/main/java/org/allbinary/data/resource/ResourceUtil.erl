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
% package org.allbinary.data.resource
% import java.io.InputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('ResourceUtil').
-allbinary_package('org.allbinary.data.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResourceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ResourceUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

setLoadingPaths(This, Path, Ext) when (is_list(Path) orelse Path =:= undefined), (is_list(Ext) orelse Ext =:= undefined) ->
        (fun(Target_N65901) -> (erlang:get({Target_N65901, '$class'})):putF(Target_N65901, erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'}), This, "setLoadingPaths") end)(erlang:get({This, logUtil})).

% throws Exception
getResourceAsStream(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N66028) -> (erlang:get({Target_N66028, '$class'})):getResourceAsStream(Target_N66028, Resource) end)(erlang:get({Resource, '$class'}))),
        case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66009', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 2)),
            case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66009', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 1)),
                case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                    true ->
                    StringMaker = 'StringMaker':new(),
                    Index = allbinary_java:last_index_of(Resource, $/),
                    erlang:put({local, ?MODULE, 'N66009', resourcePath}, string:slice(Resource, (Index + 1))),
                    erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N66414) -> (erlang:get({Target_N66414, '$class'})):getResourceAsStream(Target_N66414, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                    case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66009', resourcePath}, string:slice(Resource, Index)),
                        erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N66538) -> (erlang:get({Target_N66538, '$class'})):getResourceAsStream(Target_N66538, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                        case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                            true ->
                            RES = "res",
                            erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):toString(Target_N66656) end)((fun(Target_N66663) -> (erlang:get({Target_N66663, '$class'})):append(Target_N66663, string:slice(Resource, Index)) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, RES)))),
                            erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N66746) -> (erlang:get({Target_N66746, '$class'})):getResourceAsStream(Target_N66746, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                            case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                true ->
                                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):toString(Target_N66869) end)((fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):append(Target_N66876, string:slice(Resource, Index)) end)((fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):append(Target_N66883, RES) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "/"))))),
                                erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):getResourceAsStream(Target_N66974, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                                COLON = erlang:get({'CommonSeps':getInstance(), 'COLON'}),
                                case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                    true ->
                                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                    erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):toString(Target_N67155) end)((fun(Target_N67162) -> (erlang:get({Target_N67162, '$class'})):append(Target_N67162, string:slice(Resource, Index)) end)((fun(Target_N67169) -> (erlang:get({Target_N67169, '$class'})):append(Target_N67169, COLON) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, RES))))),
                                    erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N67264) -> (erlang:get({Target_N67264, '$class'})):getResourceAsStream(Target_N67264, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                                    case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                        true ->
                                        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                        erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N67387) -> (erlang:get({Target_N67387, '$class'})):toString(Target_N67387) end)((fun(Target_N67394) -> (erlang:get({Target_N67394, '$class'})):append(Target_N67394, string:slice(Resource, (Index + 1))) end)((fun(Target_N67401) -> (erlang:get({Target_N67401, '$class'})):append(Target_N67401, COLON) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, RES))))),
                                        erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):getResourceAsStream(Target_N67505, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                                        case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                            true ->
                                            RESOURCE_STRING = "resource",
                                            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                            erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N67666) -> (erlang:get({Target_N67666, '$class'})):toString(Target_N67666) end)((fun(Target_N67673) -> (erlang:get({Target_N67673, '$class'})):append(Target_N67673, string:slice(Resource, Index)) end)((fun(Target_N67680) -> (erlang:get({Target_N67680, '$class'})):append(Target_N67680, COLON) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, RESOURCE_STRING))))),
                                            erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N67775) -> (erlang:get({Target_N67775, '$class'})):getResourceAsStream(Target_N67775, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                                            case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                                true ->
                                                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                                erlang:put({local, ?MODULE, 'N66009', resourcePath}, (fun(Target_N67898) -> (erlang:get({Target_N67898, '$class'})):toString(Target_N67898) end)((fun(Target_N67905) -> (erlang:get({Target_N67905, '$class'})):append(Target_N67905, string:slice(Resource, (Index + 1))) end)((fun(Target_N67912) -> (erlang:get({Target_N67912, '$class'})):append(Target_N67912, COLON) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, RESOURCE_STRING))))),
                                                erlang:put({local, ?MODULE, 'N66009', inputStream}, (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):getResourceAsStream(Target_N68016, erlang:get({local, ?MODULE, 'N66009', resourcePath})) end)(erlang:get({Resource, '$class'}))),
                                                case (erlang:get({local, ?MODULE, 'N66009', inputStream}) =:= undefined) of
                                                    true ->
                                                    (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                                                    erlang:error({'Exception', (fun(Target_N68140) -> (erlang:get({Target_N68140, '$class'})):toString(Target_N68140) end)((fun(Target_N68147) -> (erlang:get({Target_N68147, '$class'})):append(Target_N68147, Resource) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "Unable to obtain: ")))});
                                                    false -> ok
                                                end;
                                                false -> ok
                                            end;
                                            false -> ok
                                        end;
                                        false -> ok
                                    end;
                                    false -> ok
                                end;
                                false -> ok
                            end;
                            false -> ok
                        end;
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66009', inputStream}).

% throws Exception
getResourceAsStreamAtStart(This, Resource, StartIndex) when (is_list(Resource) orelse Resource =:= undefined), is_integer(StartIndex) ->
        try
        StringMaker = 'StringMaker':new(),
        Index = allbinary_java:index_of(Resource, erlang:get({'CommonSeps':getInstance(), 'COLON'})),
        ResourcePath = string:slice(Resource, (Index + StartIndex)),
        InputStream = (fun(Target_N68515) -> (erlang:get({Target_N68515, '$class'})):getResourceAsStream(Target_N68515, ResourcePath) end)(erlang:get({Resource, '$class'})),
        case (InputStream =/= undefined) of
            true ->
            throw({'$return', InputStream});
            false -> ok
        end,
        InputStream
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addResource(This, Resource, Value) when (is_list(Resource) orelse Resource =:= undefined) ->
        ok.

