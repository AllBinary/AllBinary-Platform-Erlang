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
% package org.allbinary.game.ag.ai
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('NumberInSameGroupSequence').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ONE', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_TWO', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_THREE', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SIX', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_NINE', undefined),
    allbinary_java:init_field(This, 'NUMBER_ON_SAME_TEAM_SEQUENCE', undefined),
    ok.


getInstance() ->
        'NumberInSameGroupSequence':new().

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 100)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ONE'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 101)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_TWO'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 102)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_THREE'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 103)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 104)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 105)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SIX'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 106)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 107)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 108)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_NINE'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 109)),
        erlang:put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE'}, array:from_list([erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ONE'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_THREE'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SIX'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT'}), erlang:get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_NINE'})])).

