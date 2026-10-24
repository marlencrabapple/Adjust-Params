[![Actions Status](https://github.com/marlencrabapple/Adjust-Params/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/marlencrabapple/Adjust-Params/actions?workflow=test)
# NAME

Adjust::Params - Attempt at syntactic sugar for Object::Pad's ADJUST :param

# SYNOPSIS

    class Foo :does(Adjust::Params);

    field $name;
    ...
    field $name_x100;

    ADJUST (%params) {
      $self->adjust([\$name ...], \%params) # $field = 'value'
    }

# DESCRIPTION

Adjust::Params is ...

# LICENSE

Copyright (C) Ian P Bradley.

This library is free software; you can redistribute it and/or modify
it under the same terms as Perl itself.

# AUTHOR

Ian P Bradley <ian.bradley@studiocrabapple.com>
