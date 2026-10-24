#!/usr/bin/env perl
use Object::Pad ':experimental(:all)';

package adjust;

class adjust : does(Adjust::Params);

use v5.44;

field $field;

ADJUST : params (%param) { $self->adjust_param( \$field, \%param ) };

package adjust::cli;

use v5.44;

my $adjust = adjust->new( field => 'value' );
