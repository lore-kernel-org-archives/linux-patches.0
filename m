Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875364;
	b=OWN9XgxX6X6JTtM5kgJKyuqS2ugflAfyHcu5TI+kLRA+/QVTGeB2KEa7X4swNy9fB3Dx
	 oMtTpr2vZ7NJ1IA3JLhWCiVajtmNDfyl3jXxyqIOCzb4f8wZWrN5221VUK7sz+355mdGB
	 ItVu3qKxN9NNF8x7mGnZDnRX1v5rX7YlCSsS3LkeJRA8mL9frHeT4Tn2WjuLuommVoh8O
	 YGR2kwew7alKu1IC4dcEh/C8S/YiV8Dc+IqXHHuSYcrpaJWz+pXVj03s8GBJYfMx/cn3l
	 ATOCozE2BIXov8b19Yb2vecBD5yb/L9WbBStBf5wixuVmO0e2aMHge4qW7Q1BOCUhvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Zqe7Et0snn6RZbPAFn1mo28XueKiiCVhwRL1C28U12k=;
	b=CS5Kl8oV8b1mBlhZIiXYWer6+8CH3Eoupu8OH5gdqL4PJmWHDQEboontuR393mUjG70D
	 NOfuKTt3uI9uHla0HmMku5mJdh5gM5NRIzrEd3Q9pfgs2nCty8hE4hVzKwl1Hogc0vx1V
	 aFqoEdZNuJsMtMicKBZUfDGzS69VQDz4jMz6ZdXj0nQJlp4we9LJ1XA3nKUD3xZIKtUlr
	 IuzyITmnni/rkttRj4soei2W8gkpj/72RG8xgD/cZwDL8THmDTa2cV8nim3wTHDN+v2VW
	 IPeZybglrID217cKwHojYpkpT0X3c2nBlHljFZQIL7dSJg38Cy5ZDB+L7fMURdnCTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiC3fDE3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0238D61A812D;
	Mon, 21 Dec 2026 17:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiC3fDE3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB8621F000D9;
	Mon, 21 Dec 2026 17:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875363;
	bh=Zqe7Et0snn6RZbPAFn1mo28XueKiiCVhwRL1C28U12k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QiC3fDE3Bo+sn6d5Cv8Qlskn9WsdbFNJlnOhGKFZ61R4AMn1eeTOiLY6iNHYR9EF1
	 NjpFVSRNOaqsuRi2KEOXcpAPbDB2pNRCSYOvK0MeBSkWmF03Jf55WdW4PKX8cDY+Bu
	 +u/NrhHu0ad6VDpID2oSopPnEUG+YBljB1oeh9iGRfIha552Xdah7LEH/fjveYduR+
	 ouYfhJ/K3rrCaLBGOdyMtwon+QY/EuNrOnPCVxp8/ROYezUw03Rq0kQbi2dlmarGqh
	 YGD10631FOl9r9E/QTqeFzzuFrmD+9te8TWOHZRyGdbphgfvnu117X4iEkD+8wKSEw
	 qN7MVkF3XJwGQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daniel Golle <daniel@makrotopia.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	matthias.bgg@gmail.com,
	sean.wang@mediatek.com,
	Landen.Chao@mediatek.com,
	dqfext@gmail.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: dsa: mt7530: move MDIO bus locking into regmap
Date: Mon, 21 Dec 2026 12:08:15 -0500
Message-ID: <20261221171316.1184659-1180-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Daniel Golle <daniel@makrotopia.org>

[ Upstream commit fbf5096f540dd9257a3eb372f8c9daac7e3a375b ]

The switch register regmap was created with .disable_locking = true,
relying on callers to manually lock the MDIO bus. Move the locking
into the regmap using .lock/.unlock callbacks, matching the PCS
regmaps that already do this. This allows any code path reaching the
regmap to be automatically protected.

With regmap handling bus locking, the manual mt7530_mutex_lock/unlock
calls in mt7530_write(), _mt7530_read(), mt7530_rmw() and
mt7530_port_change_mtu() become redundant and are removed, as is the
bus lock held across the ATC/VTCR command poll sequences.

The handle_mask_sync callback added by commit dd52b3df25ed ("net: dsa:
mt7530: serialize the regmap IRQ chip like every other user") to hold
mt7530_mutex_lock() around the regmap-irq mask register write is
likewise removed. With the regmap now self-locking, regmap-irq's
default unmask_base sync is serialized on its own, and so are the
status read, ack write and init_ack_masked write that had no hook,
closing the gaps that commit left open. The per-device copy of the irq
chip it needed goes away too.

The MT7531 indirect PHY access functions need serialization of their
multi-step register sequences, but no longer need to hold bus->mdio_lock
across the whole operation. Switch them to reg_mutex.

core_write()/core_rmw() are the only remaining callers of
mt7530_mutex_lock(). They access TRGMII core PHY registers via the
clause 22 MMD indirect protocol -- a separate register space that
bypasses regmap and needs manual bus->mdio_lock protection.

The lock removals are generated using the following semantic patch:

// Collapse mt7530_write() now that regmap serialises bus access.
@@
expression priv, reg, val;
identifier ret;
@@
 {
-	int ret;
-
-	mt7530_mutex_lock(priv);
-
-	ret = mt7530_mii_write(priv, reg, val);
-
-	mt7530_mutex_unlock(priv);
-
-	return ret;
+	return mt7530_mii_write(priv, reg, val);
 }

// Remove mt7530_mutex_lock/unlock around single regmap-based calls.
@@
expression priv, reg, mask, set;
@@
 {
-	mt7530_mutex_lock(priv);
-
 	regmap_update_bits(priv->regmap, reg, mask, set);
-
-	mt7530_mutex_unlock(priv);
 }

@@
expression p;
identifier val;
@@
 {
-	u32 val;
-	mt7530_mutex_lock(p->priv);
-	val = mt7530_mii_read(p->priv, p->reg);
-	mt7530_mutex_unlock(p->priv);
-	return val;
+	return mt7530_mii_read(p->priv, p->reg);
 }

@@
expression priv;
identifier val;
@@
-	mt7530_mutex_lock(priv);
 	val = mt7530_mii_read(priv, MT7530_GMACCR);
 	...
 	mt7530_mii_write(priv, MT7530_GMACCR, val);
-	mt7530_mutex_unlock(priv);

// The ATC/VTCR command polls no longer need the bus lock held across
// the poll and the status read-back.
@@
expression priv, reg, cond;
identifier ret, val;
@@
-	mt7530_mutex_lock(priv);
-
 	ret = regmap_read_poll_timeout(priv->regmap, reg, val, cond, 20, 20000);
 	if (!ret)
 		ret = regmap_read(priv->regmap, reg, &val);
-
-	mt7530_mutex_unlock(priv);

// The MT7531 indirect PHY sequences keep serialising themselves, but
// against reg_mutex rather than the MDIO bus lock.
@@
expression priv;
identifier ret, val;
@@
-	mt7530_mutex_lock(priv);
+	mutex_lock(&priv->reg_mutex);
 	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val, ...);

@@
expression priv;
@@
 out:
-	mt7530_mutex_unlock(priv);
+	mutex_unlock(&priv->reg_mutex);

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/6927a774b87238800de5d6c0c717b0afd02d320b.1788190568.git.daniel@makrotopia.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The MDIO switch regmap in this 7.3.6 tree still runs with locking
disabled, so the threaded IRQ status read and ack write can interleave
with other paged MDIO transactions and corrupt the page register. This
commit closes that gap and should be backported here on its own.

## Phase 1: Commit message forensics

**Record [1.1]:** `[net: dsa: mt7530]` `[move]` `MDIO bus locking into
the switch regmap`. The subject is a locking move. The body is the bug
fix: IRQ register access that never took the bus lock.

**Record [1.2]:**
- Reviewed-by: Andrew Lunn `<andrew@lunn.ch>` (DSA maintainer)
- Link: `https://patch.msgid.link/6927a774b87238800de5d6c0c717b0afd02d32
  0b.1788190568.git.daniel@makrotopia.org`
- Signed-off-by: Daniel Golle, Jakub Kicinski
- No Fixes:, Reported-by:, Tested-by:, or Cc: stable. Absence of those
  tags is expected for this review.
- Upstream id, present in this repo but not in HEAD: `fbf5096f540d`
  (2026-09-02). Original posting is `[PATCH net-next v5 1/9]`.

**Record [1.3]:** The switch regmap is created with `.disable_locking =
true`. Callers were supposed to take `bus->mdio_lock` themselves.
`mt7530_regmap_read()` / `write()` are a three-step page protocol (write
page `0x1f`, then the low half, then the high half). `dd52b3df25ed`
wrapped only the regmap-irq mask update. The threaded handler's status
read, ack write, and `init_ack_masked` write stayed unlocked. Those can
interleave with any other paged access and select the wrong page.
Symptom is a corrupted switch register read or write, not a clean oops.

**Record [1.4]:** Yes, this is a real fix described as a move. The same
author, in `dd52b3df25ed` (already in this tree), wrote that the
status/ack/`init_ack_masked` paths "stay unprotected" and "will be
closed once the switch regmap moves to regmap's own locking."

## Phase 2: Diff analysis

**Record [2.1]:** Two files, one driver. `drivers/net/dsa/mt7530-mdio.c`
and `drivers/net/dsa/mt7530.c`. Functions touched: `regmap_config` /
`mt7530_probe`, `mt7530_write`, `_mt7530_read`, `mt7530_rmw`,
`mt7530_fdb_cmd`, the four `mt7531_ind_*` PHY helpers,
`mt7530_port_change_mtu`, `mt7530_vlan_cmd`, `mt7530_irq_mask_sync`
(deleted), `mt7530_setup_irq`. Scope is a mechanical lock move inside
this driver, on the order of a few dozen lines, not a new subsystem.

**Record [2.2]:**
- MDIO regmap: `.disable_locking = true` becomes `.lock` / `.unlock` =
  `mt7530_mdio_regmap_lock` / `unlock`, with `lock_arg =
  &priv->bus->mdio_lock`. Those callbacks already exist and are what the
  PCS regmaps use. Probe copies the config onto the stack only to set
  `lock_arg`. `regmap` copies `lock`, `unlock`, and `lock_arg` into the
  map before returning (`drivers/base/regmap/regmap.c` around the
  `config->lock` branch), so the stack copy does not outlive probe.
- `mt7530_write`, `_mt7530_read`, `mt7530_rmw`: drop the outer
  `mt7530_mutex_lock()`. Each `regmap_*` call now takes `mdio_lock`
  itself. Leaving the outer lock in place would lock the same mutex
  twice.
- `mt7530_fdb_cmd` and `mt7530_vlan_cmd`: drop the bus lock held across
  `regmap_read_poll_timeout`. Each poll read is locked inside regmap.
  Callers of the runtime FDB/VLAN paths already hold `priv->reg_mutex`
  around the whole command.
- MT7531 indirect PHY: `mt7530_mutex_lock()` (the MDIO bus lock) becomes
  `mutex_lock(&priv->reg_mutex)` for the multi-step `PHY_IAC` sequence.
  Per-access bus locking moves inside regmap. A second mutex is required
  because the sequence must stay ordered and the bus lock cannot be held
  across a regmap call that takes it again.
- `mt7530_port_change_mtu`: the bus lock around the `GMACCR` read-
  modify-write is removed. Each half is locked separately. `GMACCR` is
  only written here, and DSA calls `port_change_mtu` under RTNL.
- IRQ: `mt7530_irq_mask_sync` and the per-device `kmemdup` of the irq
  chip go away. Mask sync, status read, ack write, and `init_ack_masked`
  all go through the same self-locking regmap. `core_write()` /
  `core_rmw()` still take `mt7530_mutex_lock()` and still use raw
  `bus->read` / `bus->write`, not regmap.

**Record [2.3]:** Race on the MDIO page protocol. Category:
synchronization. The IRQ thread in `regmap_irq_thread()` calls
`regmap_read()` on `MT7530_SYS_INT_STS` and `regmap_write()` on the ack
register with no driver hook (`read_irq_data()` / the ack loop in
`drivers/base/regmap/regmap-irq.c`). `handle_mask_sync` does not cover
those. With `.disable_locking = true`, nothing serializes them against
`mt7530_read()` / `mt7530_write()`.

**Record [2.4]:** The transformation matches the PCS regmaps already in
`mt7530-mdio.c`. Every remaining `mt7530_mutex_lock()` site in
`mt7530.c` is either removed or left only in `core_write` / `core_rmw`,
which do not enter regmap, so the new callbacks do not double-lock.
`handle_pre_irq` / `handle_post_irq` were already rejected in
`dd52b3df25ed` because they held `mdio_lock` across
`handle_nested_irq()` → `phy_interrupt()` → `phydev->lock`, inverting
`phydev->lock` then `mdio_lock`. This patch locks only around each
regmap access and drops it before the nested handler, so that cycle
stays closed. Residual risk: the `GMACCR` update and the ATC/VTCR poll
are no longer one bus-lock critical section. Both stay safe for the
reasons above. Indirect PHY now nests `reg_mutex` then `mdio_lock`. No
path takes `mdio_lock` and then `reg_mutex`.

## Phase 3: Git history

**Record [3.1]:** `disable_locking = true` on the MDIO regmap comes from
the regmap conversion (`a08c045580e0`, file split in `cb675afcddbb`; the
const form is `9eb73f92a0b0`). The IRQ chip was added in `254f6b272e3b`
("Utilize REGMAP_IRQ"). The partial lock is `dd52b3df25ed` (2026-08-04),
which is an ancestor of HEAD.

**Record [3.2]:** No Fixes: tag. The commit the message names,
`dd52b3df25ed`, is in this tree. It documents the remaining hole and the
lockdep cycle that blocked the narrower hook.

**Record [3.3]:** Recent history on these files in this tree is bug
fixes (MDIO error checks, VLAN, FDB ageing, stats-in-atomic, EEE, unbind
NULL deref), then `dd52b3df25ed`. This commit is not among them. On
`origin/master` it is `fbf5096f540d`, followed by the rest of the
9-patch series and no later revert or deadlock fix in
`drivers/net/dsa/mt7530*.c`.

**Record [3.4]:** Daniel Golle maintains this driver (author of the MMIO
driver, the IRQ conversion, and `dd52b3df25ed`). Andrew Lunn reviewed
the series.

**Record [3.5]:** Standalone. It needs `mt7530_mdio_regmap_lock` /
`unlock`, `priv->reg_mutex`, and `priv->bus->mdio_lock`, all present. It
does not need patches 2/9–9/9. Those are accessor removal, field-macro
conversion, and two new DSA ops (`.port_fast_age`,
`.port_change_conduit`).

## Phase 4: Mailing list

**Record [4.1]:** Cover letter
`cover.1788190568.git.daniel@makrotopia.org`, `[PATCH net-next v5 0/9]
net: dsa: mt7530: modernise register access`, 2026-08-31. v5, rebased
onto the MDIO error-handling fixes. Andrew Lunn replied to the cover: "I
only had a quick look at the series, but it seems O.K. to me," plus
Reviewed-by. No NAKs. Patchwork applied the series to `netdev/net-
next.git` on 2026-09-03. The cover says the accessor cleanup is not
meant to change behavior; patch 1/9's own text is the part that closes
the unlocked IRQ accesses.

**Record [4.2]:** To/Cc includes Andrew Lunn, Vladimir Oltean, Russell
King, the netdev maintainers, and the MediaTek platform lists.

**Record [4.3]:** No separate bugzilla or syzbot report. The bug write-
up is the in-tree commit `dd52b3df25ed`: an interrupt during a paged
access "can interleave with the IRQ handler's own paged access and
corrupt page selection on either side."

**Record [4.4]:** Series of 9. Only 1/9 is this fix. 2/9–7/9 are
mechanical replacements. 8/9 and 9/9 add DSA operations. Those must not
be pulled in with this backport.

**Record [4.5]:** No stable-list discussion of this patch. `b4 dig` was
not usable: the commit is not on HEAD. The lore thread was fetched by
message-id instead.

## Phase 5: Call chains

**Record [5.1]:** Functions listed in 2.1, plus the existing
`mt7530_mdio_regmap_lock` / `unlock` and `regmap_irq_thread` /
`read_irq_data`.

**Record [5.2]:**
- `mt7530_read` / `mt7530_write` / `mt7530_rmw` are the driver's
  register API (setup, bridge, VLAN, FDB, MIB, GPIO, MAC config).
- `mt7530_stats_poll` is a delayed work (`MT7530_STATS_POLL_INTERVAL` is
  1 Hz) started from `mt7530_get_stats64` when `priv->bus` is set. It
  calls `mt7530_read_port_stats()` → `mt7530_read()` in a loop.
- `mt7531_ind_c22/c45_*` are the internal MDIO bus `->read` / `->write`
  for MT7531 and the MMIO variants, and are also called directly from
  `mt7531_setup()`.
- `regmap_irq_thread` runs as a threaded IRQ (`IRQF_ONESHOT`, nested
  thread). A mutex is legal there. The existing mask sync already takes
  one.

**Record [5.3]:** Regmap read/write ends in `bus->read` / `bus->write`
(the unlocked controller ops). The MDIO core's lock normally lives in
`mdiobus_read()`, which these helpers bypass. That is why the driver has
to lock `mdio_lock` itself. PCS regmaps already do.

**Record [5.4]:** Reachable from userspace and from normal device
operation. `ip` / bridge / ethtool stats, phylib on the internal PHYs,
and the 1 Hz stats work all issue paged MDIO. With `interrupt-
controller` in the DT node, link-change IRQs run the unlocked status
read at the same time. An unprivileged user who can read interface stats
or change bridge state can widen the window. The IRQ itself does not
require extra privilege.

**Record [5.5]:** The PCS regmaps in `mt7531_create_sgmii()` are the
same lock callbacks and the same `lock_arg`. The MMIO regmap in
`mt7530-mmio.c` does not set `disable_locking`, so it already locks
inside regmap. `mt7530_mutex_lock()` is a no-op when `priv->bus` is
NULL, which is how MMIO is probed. Removing those calls does not change
MMIO single-register locking. Indirect PHY on MMIO gains `reg_mutex`
around the `PHY_IAC` sequence.

## Phase 6: This tree

**Record [6.1]:** HEAD is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`,
`SUBLEVEL = 6`). The buggy pattern is present: `disable_locking = true`
at `drivers/net/dsa/mt7530-mdio.c:151`, `mt7530_irq_mask_sync` at
`mt7530.c:2323`, and manual `mt7530_mutex_lock()` around regmap in
`mt7530_write`, `_mt7530_read`, `mt7530_rmw`, the FDB/VLAN polls,
indirect PHY, and `port_change_mtu`. `fbf5096f540d` is not an ancestor
of HEAD.

**Record [6.2]:** The pre-change source matches the diff context (probe,
accessors, irq chip, indirect PHY). Expected to apply cleanly.
`reg_mutex` is already initialized in `mt7530_probe_common()`.

**Record [6.3]:** `dd52b3df25ed` is the partial fix and is in this tree.
Nothing else here closes status/ack/`init_ack_masked`. No equivalent of
`fbf5096f540d` is in HEAD.

## Phase 7: Subsystem

**Record [7.1]:** DSA Ethernet switch driver, `drivers/net/dsa/mt7530*`.
Important for MediaTek and Airoha boards (MT7530, MT7531, MT7621,
MT7988, EN7581, AN7583, EN7528). Not core kernel, but it is the built-in
switch on a large set of routers.

**Record [7.2]:** Active. The file log on this tree is a run of real
fixes through 2026, including the partial IRQ serialization.

## Phase 8: Impact and risk

**Record [8.1]:** Driver-specific, and only the MDIO attachment
(`priv->bus` set). MMIO switches already lock in regmap. Config-specific
for the IRQ hole: the node must be an `interrupt-controller`. Stats
polling and other register IO race the same way whenever that IRQ is
live.

**Record [8.2]:** The trigger is ordinary. Periodic MIB reads, phylib,
and bridge updates run alongside the threaded IRQ. Link changes are
normal. The window is one three-transaction MDIO access. It is timing-
dependent and does not need a special error path.

**Record [8.3]:** Failure mode is page-register corruption, so a
concurrent read returns the wrong register and a concurrent write stores
into the wrong register. That is switch configuration corruption
(forwarding, VLAN, port MAC), severity HIGH. It is not, by itself, a
privilege escalation or a guaranteed panic.

**Record [8.4]:** Benefit is high for every MDIO MT753x board that uses
the IRQ controller: the hole is on every interrupt, and the 1 Hz stats
work is a standing partner to it. Risk is low to medium. The patch is
small and confined to this driver, it reuses a lock pattern already in
the file, and the outer locks that would deadlock are removed in the
same diff. The main regression surface is the shorter critical sections
around `GMACCR` and the ATC/VTCR poll, both still serialized at the
right level (`RTNL` or `reg_mutex`, plus per-access `mdio_lock`). Three
months on `origin/master` produced no follow-up revert in these files.

## Phase 9: Synthesis

**For:** Unlocked paged MDIO from the IRQ thread is a real race, already
described in an ancestor commit. It corrupts switch registers. The stats
work and phylib make the window routine. The fix is the approach that
commit said was required, and it avoids the `phydev->lock` cycle that
blocked `handle_pre_irq`. Lock helpers, `reg_mutex`, and the code being
edited are all in 7.3.6. Andrew Lunn gave Reviewed-by. The change adds
no API and no feature. Patches 2/9–9/9 are not dependencies.

**Against:** It is 1/9 of a net-next modernization, and the cover letter
says the series is not meant to change behavior. Review was a quick pass
over the whole series. `GMACCR` and the command polls lose a bus-wide
critical section. A locking mistake here would stall `mdio_lock` for
every device on that bus.

**Unresolved:** No hardware Tested-by on the posting. No stable-list
thread. Whether every downstream DTS marks the switch as an interrupt-
controller was not enumerated. The race does not depend on a particular
board once that property is set.

**Stable rules:**
1. Obviously correct and tested: PASS. The lock move matches existing
   PCS callbacks, every conflicting outer lock is removed, and the
   subsystem maintainer reviewed it. Testing is the maintainer review
   plus three months in mainline, not a Tested-by tag.
2. Fixes a real bug that affects users: PASS. Page corruption on
   concurrent MDIO, documented in-tree, reachable from stats, phylib,
   and the IRQ thread.
3. Important: PASS. Device-register corruption on a widely deployed
   switch. Severity HIGH.
4. Small and contained: PASS. Two files, lock add/remove only, no new
   data structures.
5. No new features or APIs: PASS. The new DSA ops are later patches in
   the series, not this commit.
6. Applies to this tree: PASS. The pre-image is the code in 7.3.6.
   `dd52b3df25ed` is already here, which is what this commit deletes.

**Exception category:** None. This is a concurrency fix, not a device
ID, quirk, DT, build, or documentation change.

Backport this commit alone. Leave the rest of the series out: 2/9–7/9
are refactoring, and 8/9–9/9 add behavior.

Verification:
- [Phase 1] Parsed tags from the supplied message and the lore raw
  patch: Reviewed-by Andrew Lunn, Link message-id, SOB Daniel Golle and
  Jakub Kicinski. No Fixes, Reported-by, Tested-by, or Cc: stable.
- [Phase 1] Original subject on lore is `[PATCH net-next v5 1/9]`. Cover
  letter retrieved from `cover.1788190568.git.daniel@makrotopia.org`.
- [Phase 2] Read `mt7530-mdio.c` regmap config (`disable_locking =
  true`, line 151) and the existing PCS lock callbacks (lines 73–115).
  Read every `mt7530_mutex_lock` site in `mt7530.c`. After the patch,
  only `core_write` and `core_rmw` keep it, and both use raw
  `bus->read`/`write`.
- [Phase 2] Read `regmap_irq_thread` and `read_irq_data`: status
  `regmap_read` and ack `regmap_write` do not go through
  `handle_mask_sync`. `init_ack_masked` does its own
  `regmap_read`/`regmap_write` in `regmap_add_irq_chip`.
- [Phase 2] Read `regmap.c` lines 704–711: custom lock callbacks and
  `lock_arg` are copied into the map at init.
- [Phase 3] `git merge-base --is-ancestor dd52b3df25ed HEAD` succeeded.
  `git show` of that commit describes the unprotected status/ack path
  and the lockdep cycle. `git blame` on the irq hook and
  `disable_locking` matches those commits.
- [Phase 3] `git log --oneline -25 -- drivers/net/dsa/mt7530.c
  drivers/net/dsa/mt7530-mdio.c` on this tree does not contain this
  change. `fbf5096f540d` exists as an object, dated 2026-09-02, and is
  not an ancestor of HEAD. `git log fbf5096f540d..origin/master --
  drivers/net/dsa/mt7530.c` shows the rest of the series and no revert.
- [Phase 4] Lore thread `t.mbox` for the message-id: 9 patches, Andrew's
  Reviewed-by, patchwork "applied to netdev/net-next.git". No NAK. `b4
  dig` not run because the commit is not on HEAD.
- [Phase 5] Grep of `mt7530_mutex_lock`, `phy_read_c22`, `reg_mutex`,
  and stats: `mt7530_stats_poll` → `mt7530_read_port_stats` →
  `mt7530_read` every 1s when `priv->bus` is set. Indirect PHY is the
  user MDIO bus ops and `mt7531_setup` (line 2816), which does not hold
  `reg_mutex`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Buggy code present as cited.
  MMIO config in `mt7530-mmio.c` has no `disable_locking`; probe sets
  `priv->bus = NULL`.
- [Phase 8] Failure mode taken from `dd52b3df25ed`'s description of
  page-selection corruption, confirmed against `mt7530_regmap_read`
  (page write, then two data reads) and the unlocked IRQ path.
- UNVERIFIED: No on-hardware run of this patch in this tree, and no
  count of in-tree DTS nodes that set `interrupt-controller` on this
  switch. Neither changes the race, which is in the driver whenever that
  property is set.

**YES**

 drivers/net/dsa/mt7530-mdio.c |  9 ++--
 drivers/net/dsa/mt7530.c      | 78 +++++------------------------------
 2 files changed, 17 insertions(+), 70 deletions(-)

diff --git a/drivers/net/dsa/mt7530-mdio.c b/drivers/net/dsa/mt7530-mdio.c
index de42f70afcfa1..4dfa28fa09aab 100644
--- a/drivers/net/dsa/mt7530-mdio.c
+++ b/drivers/net/dsa/mt7530-mdio.c
@@ -148,12 +148,14 @@ static const struct regmap_config regmap_config = {
 	.val_bits = 32,
 	.reg_stride = 4,
 	.max_register = MT7530_CREV,
-	.disable_locking = true,
+	.lock = mt7530_mdio_regmap_lock,
+	.unlock = mt7530_mdio_regmap_unlock,
 };
 
 static int
 mt7530_probe(struct mdio_device *mdiodev)
 {
+	struct regmap_config rc = regmap_config;
 	struct mt7530_priv *priv;
 	struct device_node *dn;
 	int ret;
@@ -207,8 +209,9 @@ mt7530_probe(struct mdio_device *mdiodev)
 			return PTR_ERR(priv->io_pwr);
 	}
 
-	priv->regmap = devm_regmap_init(priv->dev, &mt7530_regmap_bus, priv,
-					&regmap_config);
+	rc.lock_arg = &priv->bus->mdio_lock;
+	priv->regmap = devm_regmap_init(priv->dev, &mt7530_regmap_bus,
+					priv, &rc);
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
index 5dbcea38209f7..5dc8396fc309e 100644
--- a/drivers/net/dsa/mt7530.c
+++ b/drivers/net/dsa/mt7530.c
@@ -188,29 +188,13 @@ mt7530_mii_read(struct mt7530_priv *priv, u32 reg)
 static int
 mt7530_write(struct mt7530_priv *priv, u32 reg, u32 val)
 {
-	int ret;
-
-	mt7530_mutex_lock(priv);
-
-	ret = mt7530_mii_write(priv, reg, val);
-
-	mt7530_mutex_unlock(priv);
-
-	return ret;
+	return mt7530_mii_write(priv, reg, val);
 }
 
 static u32
 _mt7530_read(struct mt7530_dummy_poll *p)
 {
-	u32 val;
-
-	mt7530_mutex_lock(p->priv);
-
-	val = mt7530_mii_read(p->priv, p->reg);
-
-	mt7530_mutex_unlock(p->priv);
-
-	return val;
+	return mt7530_mii_read(p->priv, p->reg);
 }
 
 static u32
@@ -226,11 +210,7 @@ static void
 mt7530_rmw(struct mt7530_priv *priv, u32 reg,
 	   u32 mask, u32 set)
 {
-	mt7530_mutex_lock(priv);
-
 	regmap_update_bits(priv->regmap, reg, mask, set);
-
-	mt7530_mutex_unlock(priv);
 }
 
 static void
@@ -257,15 +237,11 @@ mt7530_fdb_cmd(struct mt7530_priv *priv, enum mt7530_fdb_cmd cmd, u32 *rsp)
 	if (ret)
 		return ret;
 
-	mt7530_mutex_lock(priv);
-
 	ret = regmap_read_poll_timeout(priv->regmap, MT7530_ATC, val,
 				       !(val & ATC_BUSY), 20, 20000);
 	if (!ret)
 		ret = regmap_read(priv->regmap, MT7530_ATC, &val);
 
-	mt7530_mutex_unlock(priv);
-
 	if (ret < 0) {
 		dev_err(priv->dev, "reset timeout\n");
 		return ret;
@@ -560,7 +536,7 @@ mt7531_ind_c45_phy_read(struct mt7530_priv *priv, int port, int devad,
 	u32 reg, val;
 	int ret;
 
-	mt7530_mutex_lock(priv);
+	mutex_lock(&priv->reg_mutex);
 
 	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
@@ -597,7 +573,7 @@ mt7531_ind_c45_phy_read(struct mt7530_priv *priv, int port, int devad,
 
 	ret = val & MT7531_MDIO_RW_DATA_MASK;
 out:
-	mt7530_mutex_unlock(priv);
+	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
 }
@@ -609,7 +585,7 @@ mt7531_ind_c45_phy_write(struct mt7530_priv *priv, int port, int devad,
 	u32 val, reg;
 	int ret;
 
-	mt7530_mutex_lock(priv);
+	mutex_lock(&priv->reg_mutex);
 
 	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
@@ -645,7 +621,7 @@ mt7531_ind_c45_phy_write(struct mt7530_priv *priv, int port, int devad,
 	}
 
 out:
-	mt7530_mutex_unlock(priv);
+	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
 }
@@ -656,7 +632,7 @@ mt7531_ind_c22_phy_read(struct mt7530_priv *priv, int port, int regnum)
 	int ret;
 	u32 val;
 
-	mt7530_mutex_lock(priv);
+	mutex_lock(&priv->reg_mutex);
 
 	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, val,
 				       !(val & MT7531_PHY_ACS_ST), 20, 100000);
@@ -681,7 +657,7 @@ mt7531_ind_c22_phy_read(struct mt7530_priv *priv, int port, int regnum)
 
 	ret = val & MT7531_MDIO_RW_DATA_MASK;
 out:
-	mt7530_mutex_unlock(priv);
+	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
 }
@@ -693,7 +669,7 @@ mt7531_ind_c22_phy_write(struct mt7530_priv *priv, int port, int regnum,
 	int ret;
 	u32 reg;
 
-	mt7530_mutex_lock(priv);
+	mutex_lock(&priv->reg_mutex);
 
 	ret = regmap_read_poll_timeout(priv->regmap, MT7531_PHY_IAC, reg,
 				       !(reg & MT7531_PHY_ACS_ST), 20, 100000);
@@ -717,7 +693,7 @@ mt7531_ind_c22_phy_write(struct mt7530_priv *priv, int port, int regnum,
 	}
 
 out:
-	mt7530_mutex_unlock(priv);
+	mutex_unlock(&priv->reg_mutex);
 
 	return ret;
 }
@@ -1452,8 +1428,6 @@ mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 	if (!dsa_is_cpu_port(ds, port))
 		return 0;
 
-	mt7530_mutex_lock(priv);
-
 	val = mt7530_mii_read(priv, MT7530_GMACCR);
 	val &= ~MAX_RX_PKT_LEN_MASK;
 
@@ -1473,8 +1447,6 @@ mt7530_port_change_mtu(struct dsa_switch *ds, int port, int new_mtu)
 
 	mt7530_mii_write(priv, MT7530_GMACCR, val);
 
-	mt7530_mutex_unlock(priv);
-
 	return 0;
 }
 
@@ -1642,15 +1614,11 @@ mt7530_vlan_cmd(struct mt7530_priv *priv, enum mt7530_vlan_cmd cmd, u16 vid)
 	if (ret)
 		return ret;
 
-	mt7530_mutex_lock(priv);
-
 	ret = regmap_read_poll_timeout(priv->regmap, MT7530_VTCR, val,
 				       !(val & VTCR_BUSY), 20, 20000);
 	if (!ret)
 		ret = regmap_read(priv->regmap, MT7530_VTCR, &val);
 
-	mt7530_mutex_unlock(priv);
-
 	if (ret < 0) {
 		dev_err(priv->dev, "poll timeout\n");
 		return ret;
@@ -2319,21 +2287,6 @@ static const struct regmap_irq mt7530_irqs[] = {
 	REGMAP_IRQ_REG_LINE(31, 32), /* ACL */
 };
 
-/* Serialize regmap-irq's mask sync like every other regmap user */
-static int mt7530_irq_mask_sync(int index, unsigned int mask_buf_def,
-				unsigned int mask_buf, void *irq_drv_data)
-{
-	struct mt7530_priv *priv = irq_drv_data;
-	int ret;
-
-	mt7530_mutex_lock(priv);
-	ret = regmap_update_bits(priv->regmap, MT7530_SYS_INT_EN,
-				 mask_buf_def, ~mask_buf);
-	mt7530_mutex_unlock(priv);
-
-	return ret;
-}
-
 static const struct regmap_irq_chip mt7530_regmap_irq_chip = {
 	.name = KBUILD_MODNAME,
 	.status_base = MT7530_SYS_INT_STS,
@@ -2343,14 +2296,12 @@ static const struct regmap_irq_chip mt7530_regmap_irq_chip = {
 	.irqs = mt7530_irqs,
 	.num_irqs = ARRAY_SIZE(mt7530_irqs),
 	.num_regs = 1,
-	.handle_mask_sync = mt7530_irq_mask_sync,
 };
 
 static int
 mt7530_setup_irq(struct mt7530_priv *priv)
 {
 	struct regmap_irq_chip_data *irq_data;
-	struct regmap_irq_chip *chip;
 	struct device *dev = priv->dev;
 	struct device_node *np = dev->of_node;
 	int irq, ret;
@@ -2370,17 +2321,10 @@ mt7530_setup_irq(struct mt7530_priv *priv)
 	if (priv->id == ID_MT7530 || priv->id == ID_MT7621)
 		mt7530_set(priv, MT7530_TOP_SIG_CTRL, TOP_SIG_CTRL_NORMAL);
 
-	chip = devm_kmemdup(dev, &mt7530_regmap_irq_chip, sizeof(*chip),
-			    GFP_KERNEL);
-	if (!chip)
-		return -ENOMEM;
-
-	chip->irq_drv_data = priv;
-
 	ret = devm_regmap_add_irq_chip_fwnode(dev, dev_fwnode(dev),
 					      priv->regmap, irq,
 					      IRQF_ONESHOT,
-					      0, chip,
+					      0, &mt7530_regmap_irq_chip,
 					      &irq_data);
 	if (ret)
 		return ret;
-- 
2.53.0

