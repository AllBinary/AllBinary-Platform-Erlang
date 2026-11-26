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
% package org.allbinary.graphics.color

-module('ColorTemperatureUtil').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ColorTemperatureUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, basicColorFactory}, 'BasicColorFactory':getInstance()),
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
        erlang:get(allbinary_java:static_key('ColorTemperatureUtil', instance)).

getBasicColor(This, ThirdTemp) when is_integer(ThirdTemp) ->
        erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'RED'})),
        case (ThirdTemp > 3700) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'PURPLE'}));
            false ->
            case (ThirdTemp > 3200) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'BLUE'}));
            false ->
            case (ThirdTemp > 2700) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'PUCE'}));
            false ->
            case (ThirdTemp > 2200) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'WHITE'}));
            false ->
            case (ThirdTemp > 1700) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'GREEN'}));
            false ->
            case (ThirdTemp > 1200) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'YELLOW'}));
            false ->
            case (ThirdTemp > 700) of
            true ->
            erlang:put({local, ?MODULE, 'N65734', basicColor}, erlang:get({erlang:get({This, basicColorFactory}), 'ORANGE'}));
            false -> ok
        end
        end
        end
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N65734', basicColor}).

