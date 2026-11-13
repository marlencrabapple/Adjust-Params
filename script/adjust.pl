#!/usr/bin/env perl
use Object::Pad ':experimental(:all)';

package adjust;

class adjust : does(Adjust::Params);

use v5.44;
use IO::Handle::Common;

field $field;

ADJUST : params (%param) {
    dmsg \%adjust::;3
    $self - $self->adjust( \$field, \%param );
    $self->adjust_param( \$field, \%param,
        cb => sub ($value) { $value . ' adjusted' } );
    $self
};

package adjust::cli;

use v5.44;
use IO::Handle::Common;

my $adjust = adjust->new( field => 'value', argv => \@ARGV );
dmsg $adjust;
