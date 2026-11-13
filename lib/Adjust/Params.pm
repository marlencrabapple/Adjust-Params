use Object::Pad ':experimental(:all)';

package Adjust::Params;
role Adjust::Params;

use utf8;
use v5.44;

use builtin;
use PadWalker 'var_name';
use List::Util qw'first none';
use IO::Handle::Common;
use Const::Fast;
use B::Showlex;
use lexicals;

our $VERSION = "0.01_06";

use subs 'adjust';

sub refstr ($var) {
    reftype($var) // $var;
}

sub varname ( $varref, $up //= 1, %opt ) {
    my $name = var_name( $up, $varref );
    const my $sigil => qr/^[\$\@\%\&\*]/;
    ( $name, ( $name =~ s/$sigil//rg ) );
}

my method getcb ($opt) {
    my $cb = false;

    if (
        my $k =
        first {
                 defined $$opt{$_}
              && $$opt{$_}
              && refstr( $$opt{$_} ) eq 'CODE'
        } qw'adjust cb code'
      )
    {
        $cb = $$opt{$k};
    }

    $cb;
}

method adjust_param( $fieldref, $param_href //= {}, %opt ) {
    my ( $name, $key ) = varname( $fieldref, ( $opt{up} // 1 ) + 1 );

    if ( my $cb = getcb( $self, \%opt ) ) {
        $$fieldref = $cb->( $$param_href{$key} // $$fieldref ) // $$fieldref;
    }
    else {
        $$fieldref = $$param_href{$key} // $$fieldref;
    }
}

method adjust_params ( $fieldref, $param, %opt ) {
    if ( refstr($fieldref) eq 'HASH' ) {    # Run a separate callback per field
        foreach my ( $fieldref, $cb ) (%$fieldref) {
            $self->adjust_param(
                $fieldref, $param,
                adjust => $cb,
                up     => 2,
                %opt
            );
        }
    }
    elsif ( refstr($fieldref) eq 'ARRAY' )
    {    # Run the same callback on every field
        foreach my $field (@$fieldref) {
            $self->adjust_param( $field, $param, up => 2, %opt );
        }
    }
}

method adjust {

    my $classmop = Object::Pad::MOP::Class->for_caller;

    my $lex     = lexicals;
    my @showlex = B::Showlex::compile( -newlex )->();
    dmsg \@showlex, $classmop, $lex;
}

# sub adjust ( $self, $param, : $opt, @fields ) {
#     my $classmop = Object::Pad::MOP::Class->for_caller;
#     # my
#       foreach my ( $k, $v ) (@fields) {
#         my ($name, $key) = varname($v);
#         if ( my $fieldmop = $classmop->get_field($name) ) {
#             if $fieldmop->
#         }
#     }
# }

#     my %opt;

#     # if ( scalar @var % 2 == 0 ) {
#     foreach my ( $v, $k ) ( reverse @arg )
#     {    # reversed as option list is @var tail
#         state $i //= scalar @arg - 1;
#         next if none { $v && $k eq $_ } qw'up param field';
#         $opt{$k} = $v;
#         delete $arg[$_] for $i, $i--;
#     }

#     # }
# }

# *adjust = \&adjust_params;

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

