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
% package org.allbinary.game.layer.resources
% import org.allbinary.game.configuration.GameConfigurationCentral
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings

-module('BasicGameResources').
-allbinary_package('org.allbinary.game.layer.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, stringBuffer}, 'StringMaker':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'RESOURCE'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'RESOURCE_DESTROY'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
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

init(This, ROOT, SIZE) when (is_list(ROOT) orelse ROOT =:= undefined), (is_tuple(SIZE) orelse SIZE =:= undefined) ->
        try
            Scale = (fun(Target_N65991) -> (erlang:get({Target_N65991, '$class'})):intValue(Target_N65991) end)((fun(Target_N65998) -> (erlang:get({Target_N65998, '$class'})):getValue(Target_N65998) end)(erlang:get({'GameConfigurationCentral':getInstance(), 'SCALE'}))),
            case ((Scale > 1) andalso ((Scale - 1) < array:size(SIZE))) of
                true ->
                (erlang:get({This, '$class'})):append(This, ROOT, array:get((Scale - 1), SIZE));
                false ->
                erlang:error({'Exception', (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):toString(Target_N66127) end)((fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):appendint(Target_N66134, Scale) end)((fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):append(Target_N66141, "Invalid Value: ") end)('StringMaker':new())))})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66314) -> (erlang:get({Target_N66314, '$class'})):put(Target_N66314, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
append(This, ROOT, SizeString) when (is_list(ROOT) orelse ROOT =:= undefined), (is_list(SizeString) orelse SizeString =:= undefined) ->
        DESTROY = "_destroy",
        String = (erlang:get({This, '$class'})):getString(This),
        (fun(Target_N66555) -> (erlang:get({Target_N66555, '$class'})):delete(Target_N66555, 0, (fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):length(Target_N66584) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66614) -> (erlang:get({Target_N66614, '$class'})):append(Target_N66614, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):append(Target_N66653, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66692) -> (erlang:get({Target_N66692, '$class'})):append(Target_N66692, SizeString) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE'}, (fun(Target_N66746) -> (erlang:get({Target_N66746, '$class'})):toString(Target_N66746) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))),
        (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):delete(Target_N66775, 0, (fun(Target_N66804) -> (erlang:get({Target_N66804, '$class'})):length(Target_N66804) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66834) -> (erlang:get({Target_N66834, '$class'})):append(Target_N66834, ROOT) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66873) -> (erlang:get({Target_N66873, '$class'})):append(Target_N66873, DESTROY) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66912) -> (erlang:get({Target_N66912, '$class'})):append(Target_N66912, String) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):append(Target_N66951, SizeString) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer))),
        erlang:put({This, 'RESOURCE_DESTROY'}, (fun(Target_N67005) -> (erlang:get({Target_N67005, '$class'})):toString(Target_N67005) end)(erlang:get(allbinary_java:static_key('BasicGameResources', stringBuffer)))).

% throws Exception
getString(This) ->
        (fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):getName(Target_N67107) end)('GameGraphicsResourceUtil':getInstance()).

