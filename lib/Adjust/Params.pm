use Object::Pad ':experimental(:all)';

package Adjust::Params;
role Adjust::Params;

use utf8;
use v5.44;

use PadWalker 'var_name';
use IO::Handle::Common;

our $VERSION = "0.01";

method adjust ( $fieldref, $paramref ) {
    my $fieldname = var_name( 1, $fieldref );
    $$fieldref = $$paramref{ ( $fieldname =~ s/\$//gr ) };
    dmsg $$fieldref, $fieldref, $fieldname, $paramref;
    $$fieldref;
}

__END__

=encoding utf-8

=head1 NAME

Adjust::Params - Attempt at syntactic sugar for Object::Pad's ADJUST :param

=head1 SYNOPSIS

    class Foo :does(Adjust::Params);

    field $name;
    ...
    field $name_x100;

    ADJUST (%params) {
      $self->adjust([\$name ...], \%params) # $field = 'value'
    }

=head1 DESCRIPTION

Adjust::Params is ...

=head1 LICENSE

Copyright (C) Ian P Bradley.

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself.

=head1 AUTHOR

Ian P Bradley E<lt>ian.bradley@studiocrabapple.comE<gt>

=cut

