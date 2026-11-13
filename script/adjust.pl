#!/usr/bin/env perl
use Object::Pad ':experimental(:all)';

package Adjust::Me;

class Adjust::Me : does(Adjust::Params);

use v5.44;

use lexicals;
use IO::Handle::Common;

field $field;

ADJUST : params (:$field //= 'asdf', %params) {

    my $adjust = $self->adjust;
    dmsg $adjust;

};

package adjust::cli;

use v5.44;
use IO::Handle::Common;

my $adjust = Adjust::Me->new( field => 'value', argv => \@ARGV );
dmsg $adjust;
