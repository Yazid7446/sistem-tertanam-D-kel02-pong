-- =============================================================================
-- tb_timer.vhd -- Testbench verifikasi periferal cycle_timer 32-bit
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_timer is
end entity tb_timer;

architecture sim of tb_timer is
  constant TCLK : time := 40 ns; -- 25 MHz
  signal clk   : std_logic := '0';
  signal rst   : std_logic := '1';
  signal en    : std_logic := '1';
  signal clr   : std_logic := '0';
  signal count : std_logic_vector(31 downto 0);
  signal done  : boolean := false;
begin

  clk <= not clk after TCLK / 2 when not done;

  dut : entity work.cycle_timer
    port map (
      clk   => clk,
      rst   => rst,
      en    => en,
      clr   => clr,
      count => count
    );

  process
  begin
    -- 1. Uji kondisi reset
    rst <= '1';
    en  <= '1';
    clr <= '0';
    wait for 5 * TCLK;
    wait until rising_edge(clk);
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 0
      report "GAGAL: count tidak 0 saat reset" severity failure;

    -- 2. Lepas reset dan hitung selama 100 siklus clock (4.000 ns)
    rst <= '0';
    for i in 1 to 100 loop
      wait until rising_edge(clk);
    end loop;
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 100
      report "GAGAL: ekspektasi 100 siklus, terbaca " &
             integer'image(to_integer(unsigned(count))) severity failure;

    -- 3. Uji jeda (en = '0') selama 25 siklus clock
    en <= '0';
    for i in 1 to 25 loop
      wait until rising_edge(clk);
    end loop;
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 100
      report "GAGAL: counter tetap naik saat en = 0" severity failure;

    -- 4. Lanjutkan hitung (en = '1') selama 50 siklus clock
    en <= '1';
    for i in 1 to 50 loop
      wait until rising_edge(clk);
    end loop;
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 150
      report "GAGAL: ekspektasi 150 siklus, terbaca " &
             integer'image(to_integer(unsigned(count))) severity failure;

    -- 5. Uji sinyal clear sinkron (clr = '1')
    clr <= '1';
    wait until rising_edge(clk);
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 0
      report "GAGAL: count tidak kembali ke 0 saat clr = 1" severity failure;

    clr <= '0';
    for i in 1 to 10 loop
      wait until rising_edge(clk);
    end loop;
    wait for 1 ns;
    assert to_integer(unsigned(count)) = 10
      report "GAGAL: ekspektasi 10 siklus setelah clear" severity failure;

    report "tb_timer: SEMUA PENGUJIAN TIMER 32-BIT LULUS (100 -> 150 -> CLEAR -> 10)" severity note;
    done <= true;
    wait;
  end process;

end architecture sim;