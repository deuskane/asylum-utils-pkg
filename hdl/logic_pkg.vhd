-------------------------------------------------------------------------------
-- Title      : logic_pkg
-- Project    : 
-------------------------------------------------------------------------------
-- Description: Collection of logical function
-------------------------------------------------------------------------------
-- Copyright (c) 2025 
-------------------------------------------------------------------------------
-- Revisions  :
-- Date        Version  Author  Description
-- 2025-03-19  1.0      mrosiere Created
-- 2025-11-29  1.1      mrosiere Add mux2 and reverse_bits
-- 2026-06-17  1.2      mrosiere Add count_ones
-- 2026-10-05  1.3      mrosiere Fix reduce_and (accumulator starts at '1')
-- 2026-12-17  1.4      mrosiere Add active_high and active_low (from PicoSoC_pkg)
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package logic_pkg is

  type sls_t  is array (natural range <>) of std_logic;
  type slvs_t is array (natural range <>) of std_logic_vector;

  
  function reduce_xor  (x       : std_logic_vector) return std_logic;
  function reduce_and  (x       : std_logic_vector) return std_logic;
  function reduce_or   (x       : std_logic_vector) return std_logic;
  function count_ones  (x       : std_logic_vector) return natural;
  function mux2        (sel     : boolean;
                        d_true  : std_logic_vector;
                        d_false : std_logic_vector) return std_logic_vector;
  function mux2        (sel     : boolean;
                        d_true  : natural;
                        d_false : natural) return natural;
  
  function reverse_bits(v       : std_logic_vector) return std_logic_vector ;

  -----------------------------------------------------------------------------
  -- Signal x of a given polarity ("high" / "low"), seen ...
  -- ... active high ("low"  : inverted, "high" : unchanged)
  -- ... active low  ("high" : inverted, "low"  : unchanged)
  -----------------------------------------------------------------------------
  function active_high (x : std_logic       ; polarity : string) return std_logic;
  function active_high (x : std_logic_vector; polarity : string) return std_logic_vector;
  function active_low  (x : std_logic       ; polarity : string) return std_logic;
  function active_low  (x : std_logic_vector; polarity : string) return std_logic_vector;

end logic_pkg;

package body logic_pkg is
  
  function reduce_xor(x : std_logic_vector) return std_logic is
    variable z : std_logic := '0';
  begin
    for i in x'range loop
      z := z xor x(i);
    end loop;
    return z;
  end reduce_xor;

  function reduce_and(x : std_logic_vector) return std_logic is
    variable z : std_logic := '1'; -- neutral element of "and"
  begin
    for i in x'range loop
      z := z and x(i);
    end loop;
    return z;
  end reduce_and;

  function reduce_or(x : std_logic_vector) return std_logic is
    variable z : std_logic := '0';
  begin
    for i in x'range loop
      z := z or x(i);
    end loop;
    return z;
  end reduce_or;
    
  function count_ones(x : std_logic_vector) return natural is
    variable count : natural := 0;
  begin
    for i in x'range loop
      if x(i) = '1' then
        count := count + 1;
      end if;
    end loop;
    return count;
  end count_ones;

  function mux2(sel     : boolean;
                d_true  : std_logic_vector;
                d_false : std_logic_vector) return std_logic_vector is
  begin
    if sel
    then
      return d_true;
    else
      return d_false;
    end if;
  end function;

  function mux2(sel     : boolean;
                d_true  : natural;
                d_false : natural) return natural is
  begin
    if sel
    then
      return d_true;
    else
      return d_false;
    end if;
  end function;
  
  -- Function to reverse bits in a vector (any range and direction)
  function reverse_bits(v : std_logic_vector) return std_logic_vector is
    variable res : std_logic_vector(v'range);
  begin
    for i in v'range loop
      res(i) := v(v'left + v'right - i);
    end loop;
    return res;
  end function;

  function active_high (x : std_logic; polarity : string) return std_logic is
  begin
    if polarity = "low"
    then
      return not x;
    else
      return x;
    end if;
  end function active_high;

  function active_high (x : std_logic_vector; polarity : string) return std_logic_vector is
  begin
    if polarity = "low"
    then
      return not x;
    else
      return x;
    end if;
  end function active_high;

  function active_low (x : std_logic; polarity : string) return std_logic is
  begin
    if polarity = "high"
    then
      return not x;
    else
      return x;
    end if;
  end function active_low;

  function active_low (x : std_logic_vector; polarity : string) return std_logic_vector is
  begin
    if polarity = "high"
    then
      return not x;
    else
      return x;
    end if;
  end function active_low;

end logic_pkg;
