library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity digital_lock is
  port (
    clk          : in  std_logic;
    reset        : in  std_logic;
    master_reset : in  std_logic;
    key_valid    : in  std_logic;
    key_in       : in  std_logic_vector(3 downto 0);
    unlock       : out std_logic;
    alarm        : out std_logic
  );
end digital_lock;

architecture rtl of digital_lock is
  type state_t is (IDLE, D1, D2, D3, UNLOCKED, ALARM_ST);
  signal state : state_t := IDLE;
  signal wrong : integer range 0 to 3 := 0;
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if reset = '1' or master_reset = '1' then
        state <= IDLE;
        wrong <= 0;
      elsif key_valid = '1' then
        case state is
          when IDLE =>
            if key_in = "0001" then state <= D1;
            else
              if wrong = 2 then state <= ALARM_ST; wrong <= 3;
              else wrong <= wrong + 1; end if;
            end if;
          when D1 =>
            if key_in = "0010" then state <= D2;
            else
              state <= IDLE;
              if wrong = 2 then state <= ALARM_ST; wrong <= 3;
              else wrong <= wrong + 1; end if;
            end if;
          when D2 =>
            if key_in = "0011" then state <= D3;
            else
              state <= IDLE;
              if wrong = 2 then state <= ALARM_ST; wrong <= 3;
              else wrong <= wrong + 1; end if;
            end if;
          when D3 =>
            if key_in = "0100" then state <= UNLOCKED; wrong <= 0;
            else
              state <= IDLE;
              if wrong = 2 then state <= ALARM_ST; wrong <= 3;
              else wrong <= wrong + 1; end if;
            end if;
          when UNLOCKED => null;
          when ALARM_ST => null;
        end case;
      end if;
    end if;
  end process;

  unlock <= '1' when state = UNLOCKED else '0';
  alarm  <= '1' when state = ALARM_ST else '0';
end rtl;
