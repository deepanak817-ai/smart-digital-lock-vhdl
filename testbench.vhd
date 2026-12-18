library ieee;
use ieee.std_logic_1164.all;

entity tb is
end tb;

architecture sim of tb is
  signal clk, reset, master_reset, key_valid : std_logic := '0';
  signal key_in : std_logic_vector(3 downto 0) := "0000";
  signal unlock, alarm : std_logic;

  procedure press(signal k : out std_logic_vector(3 downto 0);
                  signal v : out std_logic;
                  val : std_logic_vector(3 downto 0)) is
  begin
    k <= val; v <= '1';
    wait for 20 ns;
    v <= '0';
    wait for 20 ns;
  end procedure;
begin
  dut: entity work.digital_lock
    port map (clk, reset, master_reset, key_valid, key_in, unlock, alarm);

  clk <= not clk after 10 ns when now < 600 ns else clk;

  process
  begin
    reset <= '1'; wait for 40 ns; reset <= '0';

    -- Test 1: correct password 1-2-3-4 -> unlock
    press(key_in, key_valid, "0001");
    press(key_in, key_valid, "0010");
    press(key_in, key_valid, "0011");
    press(key_in, key_valid, "0100");
    wait for 60 ns;

    -- Master reset
    master_reset <= '1'; wait for 40 ns; master_reset <= '0';

    -- Test 2: 3 wrong attempts -> alarm
    press(key_in, key_valid, "1001");
    press(key_in, key_valid, "1001");
    press(key_in, key_valid, "1001");
    wait for 60 ns;

    wait;
  end process;
end sim;
