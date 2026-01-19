use utf8;
package CD::Schema::Result::Track;

# Created by DBIx::Class::Schema::Loader
# DO NOT MODIFY THE FIRST PART OF THIS FILE

=head1 NAME

CD::Schema::Result::Track

=cut

use strict;
use warnings;

use base 'DBIx::Class::Core';

=head1 TABLE: C<track>

=cut

__PACKAGE__->table("track");

=head1 ACCESSORS

=head2 id

  data_type: 'integer'
  is_auto_increment: 1
  is_nullable: 0

=head2 cd_id

  data_type: 'integer'
  is_foreign_key: 1
  is_nullable: 0

=head2 title

  data_type: 'text'
  is_nullable: 0

=head2 track_no

  data_type: 'integer'
  is_nullable: 0

=cut

__PACKAGE__->add_columns(
  "id",
  { data_type => "integer", is_auto_increment => 1, is_nullable => 0 },
  "cd_id",
  { data_type => "integer", is_foreign_key => 1, is_nullable => 0 },
  "title",
  { data_type => "text", is_nullable => 0 },
  "track_no",
  { data_type => "integer", is_nullable => 0 },
);

=head1 PRIMARY KEY

=over 4

=item * L</id>

=back

=cut

__PACKAGE__->set_primary_key("id");

=head1 UNIQUE CONSTRAINTS

=head2 C<cd_id_track_no_unique>

=over 4

=item * L</cd_id>

=item * L</track_no>

=back

=cut

__PACKAGE__->add_unique_constraint("cd_id_track_no_unique", ["cd_id", "track_no"]);

=head1 RELATIONS

=head2 cd

Type: belongs_to

Related object: L<CD::Schema::Result::Cd>

=cut

__PACKAGE__->belongs_to(
  "cd",
  "CD::Schema::Result::Cd",
  { id => "cd_id" },
  { is_deferrable => 0, on_delete => "CASCADE", on_update => "CASCADE" },
);


# Created by DBIx::Class::Schema::Loader v0.07053 @ 2026-01-19 18:31:03
# DO NOT MODIFY THIS OR ANYTHING ABOVE! md5sum:EJ03DDPYCGn4q2kwmMCeGQ


# You can replace this text with custom code or comments, and it will be preserved on regeneration
1;
