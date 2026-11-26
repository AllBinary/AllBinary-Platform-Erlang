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
% package org.allbinary.media.audio
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('PlayerQueue').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'TOTAL'}, "Sounds In Queue: "),
    ok.

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, max, 0),
    ok.


new(Max) when is_integer(Max) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Max),
    This.

'$init'(This, Max) when is_integer(Max) ->
    init_fields(This),
        erlang:put({This, max}, Max).

add(This, Sound) ->
        try
            case (not (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):contains(Target_N66003, Sound) end)(erlang:get({This, list}))) of
                true ->
                (fun(Target_N66042) -> (erlang:get({Target_N66042, '$class'})):add(Target_N66042, Sound) end)(erlang:get({This, list}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'ADD'}))
        end.

process(This) ->
        try
        erlang:put({local, ?MODULE, 'N66215', sound}, 'NoSound':getInstance()),
        try
            erlang:put({local, ?MODULE, 'N66215', played}, false),
            case ((fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):size(Target_N66308) end)(erlang:get({This, list})) > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N66215', sound}, (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):removeAt(Target_N66355, 0) end)(erlang:get({This, list}))),
                case (erlang:get({local, ?MODULE, 'N66215', sound}) =/= undefined) of
                    true ->
                    (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):start(Target_N66419) end)((fun(Target_N66426) -> (erlang:get({Target_N66426, '$class'})):getPlayerP(Target_N66426) end)(erlang:get({local, ?MODULE, 'N66215', sound})));
                    false -> ok
                end,
                (fun Loop() -> case ((fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):size(Target_N66499) end)(erlang:get({This, list})) > erlang:get({This, max})) of true ->
                    (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):removeAt(Target_N66466, 0) end)(erlang:get({This, list})),
                    Loop();
                false -> ok end end)(),
                erlang:put({local, ?MODULE, 'N66215', played}, true);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66215', played})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66215', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({local, ?MODULE, 'N66215', sound}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66215', resource}, (fun(Target_N66669) -> (erlang:get({Target_N66669, '$class'})):getResource(Target_N66669) end)(erlang:get({local, ?MODULE, 'N66215', sound})));
                false -> ok
            end,
            'PreLogUtil':put((fun(Target_N66710) -> (erlang:get({Target_N66710, '$class'})):toString(Target_N66710) end)((fun(Target_N66717) -> (erlang:get({Target_N66717, '$class'})):append(Target_N66717, erlang:get({local, ?MODULE, 'N66215', resource})) end)((fun(Target_N66724) -> (erlang:get({Target_N66724, '$class'})):append(Target_N66724, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

clear(This) ->
        (fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):clear(Target_N66867) end)(erlang:get({This, list})).

toString(This) ->
        (fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):toString(Target_N66915) end)((fun(Target_N66922) -> (erlang:get({Target_N66922, '$class'})):appendint(Target_N66922, (fun(Target_N66970) -> (erlang:get({Target_N66970, '$class'})):size(Target_N66970) end)(erlang:get({This, list}))) end)((fun(Target_N66929) -> (erlang:get({Target_N66929, '$class'})):append(Target_N66929, erlang:get(allbinary_java:static_key('PlayerQueue', 'TOTAL'))) end)('StringMaker':new()))).

