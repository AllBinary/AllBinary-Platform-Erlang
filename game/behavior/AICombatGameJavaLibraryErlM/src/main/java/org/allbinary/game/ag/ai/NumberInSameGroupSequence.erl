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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 100)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ONE'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 101)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_TWO'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 102)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_THREE'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 103)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 104)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 105)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SIX'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 106)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 107)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 108)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_NINE'}, (get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, 109)),
        put({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE'}, array:from_list([get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_ONE'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_THREE'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SIX'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT'}), get({This, 'NUMBER_ON_SAME_TEAM_SEQUENCE_NINE'})])).

