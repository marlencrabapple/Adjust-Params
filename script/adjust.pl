#!/usr/bin/env perl
use Object::Pad ':experimental(:all)';

package adjust;

class adjust : does(Adjust::Params);

use v5.44;
use IO::Handle::Common;

field $field;

ADJUST : params (%param) {
    $self->adjust_param( \$field, \%param );
    $self
};

package adjust::cli;

use v5.44;
use IO::Handle::Common;

my $adjust = adjust->new( field => 'value' );
dmsg $adjust;
