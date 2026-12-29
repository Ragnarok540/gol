class Conway is rw {
    has $.h;
    has $.w;

    method new_grid() {
        my @grid = ();
        loop (my $i = 0; $i < $!h; $i = $i + 1) {
            loop (my $j = 0; $j < $!w; $j = $j + 1) {
                @grid[$i][$j] = 0;
            }
        }
        @grid;
    }

    method assign(@grid, $x, $y, $state) {
        @grid[$x % $!h; $y % $!w] := $state;
    }

    method query(@grid, $x, $y) {
        @grid[$x % $!h; $y % $!w];
    }

    method count_neighbors(@grid, $x, $y) {
        my $n  = self.query(@grid, $x + 1, $y    );
        my $ne = self.query(@grid, $x + 1, $y + 1);
        my $e  = self.query(@grid, $x,     $y + 1);
        my $se = self.query(@grid, $x - 1, $y + 1);
        my $s  = self.query(@grid, $x - 1, $y    );
        my $sw = self.query(@grid, $x - 1, $y - 1);
        my $w  = self.query(@grid, $x,     $y - 1);
        my $nw = self.query(@grid, $x + 1, $y - 1);
        $n + $ne + $e + $se + $s + $sw + $w + $nw;
    }

    sub game_logic($state, $neighbors) {
        if ($state == 1) {
            if ($neighbors < 2 or $neighbors > 3) {
                return 0;
            }
            $state;
        } else {
            if ($neighbors == 3) {
                return 1;
            }
            $state;
        }
    }

    method step_cell(@grid, $x, $y) {
        my $state = self.query(@grid, $x, $y);
        my $neighbors = self.count_neighbors(@grid, $x, $y);
        game_logic($state, $neighbors);
    }

    method print_grid(@grid) {
        for @grid -> $row {
            for @$row -> $col {
                print $col == 0 ?? "." !! "#";
            }
            print "\n";
        }
    }

    method simulate(@grid) {
        my @new_g = self.new_grid;
        loop (my $i = 0; $i < $!h; $i = $i + 1) {
            loop (my $j = 0; $j < $!w; $j = $j + 1) {
                @new_g[$i][$j] = self.step_cell(@grid, $i, $j);
            }
        }
        @new_g;
    }

    method clear_screen {
        print "\x1B[2J";
    }

}

our $h = 10;
our $w = 20;
our $c = Conway.new(h => $h, w => $w);
our @g = $c.new_grid;

$c.assign(@g, 0, 3, 1);
$c.assign(@g, 1, 4, 1);
$c.assign(@g, 2, 2, 1);
$c.assign(@g, 2, 3, 1);
$c.assign(@g, 2, 4, 1);

$c.print_grid(@g);

while (True) {
    $c.clear_screen;
    @g := $c.simulate(@g);
    $c.print_grid(@g);
    sleep(0.1);
}

# raku conway.raku
