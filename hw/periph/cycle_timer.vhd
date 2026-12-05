-- =============================================================================
-- cycle_timer.vhd -- Periferal penghitung siklus clock 32-bit (25 MHz)
-- =============================================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity cycle_timer is
  port (
    clk   : in  std_logic;
    rst   : in  std_logic;
    en    : in  std_logic;
    clr   : in  std_logic;
    count : out std_logic_vector(31 downto 0)
  );
end entity cycle_timer;

architecture rtl of cycle_timer is
  signal cnt_reg : unsigned(31 downto 0) := (others => '0');
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' or clr = '1' then
        cnt_reg <= (others => '0');
      elsif en = '1' then
        cnt_reg <= cnt_reg + 1;
      end if;
    end if;
  end process;

  count <= std_logic_vector(cnt_reg);
end architecture rtl;