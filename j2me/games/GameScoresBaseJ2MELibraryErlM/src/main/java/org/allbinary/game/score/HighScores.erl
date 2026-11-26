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
% package org.allbinary.game.score
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('HighScores').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements HighScoresInterface
-allbinary_implements(['HighScoresInterface']).

init_fields(This) ->
    erlang:put({This, orderedHighScoresList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, heading, undefined),
    erlang:put({This, columnOneHeading}, "Name"),
    allbinary_java:init_field(This, columnTwoHeading, undefined),
    ok.


new(Name, Heading, ColumnTwoHeading) when (is_list(Name) orelse Name =:= undefined), (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Heading, ColumnTwoHeading),
    This.

'$init'(This, Name, Heading, ColumnTwoHeading) when (is_list(Name) orelse Name =:= undefined), (is_list(Heading) orelse Heading =:= undefined), (is_list(ColumnTwoHeading) orelse ColumnTwoHeading =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, heading}, Heading),
        erlang:put({This, columnTwoHeading}, ColumnTwoHeading).

setList(This, OrderedHighScoresList) ->
        erlang:put({This, orderedHighScoresList}, OrderedHighScoresList).

getList(This) ->
        erlang:get({This, orderedHighScoresList}).

getName(This) ->
        erlang:get({This, name}).

getTotal(This) ->
        (fun(Target_N66255) -> (erlang:get({Target_N66255, '$class'})):size(Target_N66255) end)((erlang:get({This, '$class'})):getList(This)).

addHighScore(This, NewHighScore) ->
        (fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):add(Target_N66315, NewHighScore) end)(erlang:get({This, orderedHighScoresList})).

getHeading(This) ->
        erlang:get({This, heading}).

getColumnOneHeading(This) ->
        erlang:get({This, columnOneHeading}).

getColumnTwoHeading(This) ->
        erlang:get({This, columnTwoHeading}).

% throws Exception
isBestScore(This, NewHighScore) ->
        false.

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "HighScores: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, heading})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonLabels':getInstance(), 'TOTAL_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):size(Target_N66842) end)(erlang:get({This, orderedHighScoresList}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

