Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874456;
	b=DDZJqU2qcXzPYZirlmSe1j3+MnGCKDx1qcblIP/dSAUU1NVzUoDJ6MgXNPftuVJsTWly
	 QrLIgj0+LqMWoldJ5PJB4cl/ldSfp9cbUPW/aSC8qXIDgKzIBxHRMB2y2laJVDg3QPIQa
	 R4+jU/cXm7FirlIxHQougPA0Fur76hAqMPhVWxmFEhe8k5CjnDBS+IM9Izns/DK5Ah7Ci
	 IeHSZ1wl3CqjpjnaxdEFHvpsKATvhEYcXQ9mV0VUmSZACmiYtmyYA4Ox7CTVp88igRNBy
	 MJrTF62+qQPe2TyVMCH6pmX2BgCTA+07Uti7V2qB/WvCMEQV/JuLnmptiFQbMdE7H8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XC9+EvUh0ybaskZQa8OMb3sfwYQwEDJ/Xs2bkMOck9I=;
	b=wgLScZGoS0P0ouZTs4idYPYt98+1+x2PA5Yn90B/0NY84KOkvGQNCs5PPEqMbjMBqbb0
	 MZywTE62XM49pvx/luYRw8RWxc+8Gjj2pga3G3zgshLF6w94p42PCjCFi666WWCoHbpBp
	 wTc98ol3vPGwUwl2olNhQ0BDVe1l6P+XbBzLxe2nJR71u0AW2HlyucjYX6WainJqWWnc5
	 Ejlo/FHnglpgCyGa9UGA/IZqpzRYZvgDmrw48FQ/Ja7QBbxIzWI5r2PfdLGEbhnSgjGlo
	 A+XfwN5mii68caZmcdBH6IJXX6wc59RpYkoxhpYNAlc1usQZ+YzWdYNAsf+YglvuHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndXE55Vm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C610606F16C;
	Mon, 21 Dec 2026 17:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndXE55Vm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9271F008B5;
	Mon, 21 Dec 2026 17:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874456;
	bh=XC9+EvUh0ybaskZQa8OMb3sfwYQwEDJ/Xs2bkMOck9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ndXE55VmePdAeH4zhQ4CY8A9/7yX6C3GfJZz3x0B+aEPrAvb1ndqbO0W6o8SfLE9e
	 PB+5fYvwBEYIM+702eN0Ct4ImWvYkGQ6luSGrPxXkAhk2kM8ws3u1T2hwxRbKJ8sEi
	 hIfawPsNCwHZQIQ0oMV3HT2MxB92NIXSKumlaVUA3OSXfBInZzPB03mBZkj4ZmWA1c
	 VcJ71Z9KbTkvkyzRIxuZ6fFXw2L6qYP2tJX5sgzScqXLxC2Y/tqzt5ahJ7C2XWM9K1
	 BsoNhXYncnD/IwepbSfmBGDMEJ8/cmIrvUbSBDznnZtL6bkKlP0rHmA3+f0sPaeddI
	 bimjW6sO2GAgw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fan Ye <fy15309206903@gmail.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	andreas.noever@gmail.com,
	michael.jamet@intel.com,
	YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] thunderbolt: Stop waiting on a path pending bit that never clears
Date: Mon, 21 Dec 2026 11:59:49 -0500
Message-ID: <20261221171316.1184659-674-sashal@kernel.org>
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

From: Fan Ye <fy15309206903@gmail.com>

[ Upstream commit ae35035da9dace0557ae61f4d4b8e7b720735954 ]

__tb_path_deactivate_hop() waits up to 500 ms for a hop's pending bit to
read back clear. On an ASMedia ASM4242 host router the host interface
adapter latches it once enough frames have gone through the DMA ring and
never clears it again: the teardown finds it already set, seconds after
the last frame and with the path still up. USB4 v2 table 8-23 has the
field read only and zero unless packets belonging to the path are waiting
to be dequeued, so the wait is right and this adapter is not.

Make the wait a per-adapter length and quirk those routers to zero, which
leaves the loop reading the bit exactly once. A hop that does drain still
says so on that read, and one that does not answers -ETIMEDOUT without
burning the timeout: bringing the interface down takes 6 ms where it took
506.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Fan Ye <fy15309206903@gmail.com>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The ASM4242 pending-bit stall is still present in this 7.3.6 tree, and
the patch is a small hardware quirk that removes a wait which cannot
succeed on that adapter.

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem `thunderbolt`, action "stop waiting". Intent: do
not poll a hop Pending Packets bit that an ASMedia ASM4242 host
interface adapter never clears.

**Step 1.2.** Tags present:
- `Assisted-by: Claude:claude-opus-5`
- `Signed-off-by: Fan Ye <fy15309206903@gmail.com>`
- `Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>`
  (Thunderbolt maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Cc: stable`,
or `Link:` on the committed message. That absence is expected for this
review. The maintainer sign-off is the notable tag.

**Step 1.3.** `__tb_path_deactivate_hop()` waits up to 500 ms for
`hop.pending` to read back clear. On ASM4242 the host interface adapter
latches that bit after enough DMA frames and never clears it, even
seconds after the last frame and while the path is still up. USB4 v2
table 8-23 defines the field as read-only and zero unless packets for
that path are waiting to be dequeued, so the wait is correct for
compliant adapters and wrong for this one. The fix makes the wait per
adapter and sets it to 0 on these routers, so the loop reads the bit
once. A hop that has drained is reported on that read; one that has not
returns `-ETIMEDOUT` without the 500 ms. Measured result: bringing the
interface down takes 6 ms instead of 506 ms.

**Step 1.4.** This is an explicit bug fix, not a cleanup. It is also a
hardware quirk for a non-compliant host router.

## Phase 2: Diff analysis

**Step 2.1.** Four files, about +26/−1:
- `drivers/thunderbolt/path.c` — one line in
  `__tb_path_deactivate_hop()`
- `drivers/thunderbolt/quirks.c` — `quirk_stuck_pending()` and one table
  entry
- `drivers/thunderbolt/switch.c` — `TB_PORT_PENDING_TIMEOUT` (500) and
  the port initializer
- `drivers/thunderbolt/tb.h` — `struct tb_port.pp_timeout_msec`

Scope: single-subsystem, surgical.

**Step 2.2.**
- `path.c`: the drain deadline changes from a hard-coded 500 ms to
  `port->pp_timeout_msec`. The do-while still reads at least once.
  Timeout 0 means one read, then `-ETIMEDOUT` if `pending` is set.
  `usleep_range(10, 20)` is microseconds, so the extra sleep is not
  another 500 ms wait.
- `switch.c`: every port starts at 500 ms, including the early return
  for the control adapter, which is set first.
- `quirks.c`: for router config vendor `0x174c` device `0x2428`, NHI
  ports (`tb_port_is_nhi()`) get timeout 0.
- `tb.h`: documents that 0 means a single read. The field is internal to
  the Thunderbolt driver.

**Step 2.3.** Hardware quirk plus a logic change. The hop is still
disabled before the wait. Flow-control clearing still happens only when
`pending` reads clear. On ASM4242 the stuck bit still yields
`-ETIMEDOUT`; the driver just stops blocking for a clear that will not
come. Every other adapter keeps 500 ms.

**Step 2.4.** Obviously equivalent for non-matching hardware: the
constant 500 moves into a field initialized to 500. On ASM4242, author
measurements (below) show that once the bit is set it does not clear in
30 s or across module reload, and when a hop will drain it is already
clear on the first read. Outcome of success versus timeout does not
change; only the failure latency does. No new API, no lock, no change to
the hop programming sequence. Regression risk is low and confined to
that router’s host interface adapter.

## Phase 3: Git history

**Step 3.1.** `git blame` of `drivers/thunderbolt/path.c` line 401: the
500 ms wait comes from `4944269305df09` (`thunderbolt: Properly disable
path`, 2019-04-18), which is an ancestor of `HEAD`. The pending check
itself is from `44242d6c9703` (2018). This tree still has the hard-coded
timeout. `pp_timeout_msec` and `quirk_stuck_pending` are absent.

**Step 3.2.** No `Fixes:` tag. The behavior being corrected is the 2019
drain wait, which is in this tree.

**Step 3.3.** Related commits already in this tree:
- `68bf02b6b4ad3` (`net: thunderbolt: Tear down DMA paths before
  stopping the rings`, 2026-08-06). Stops the rings only after path
  teardown. On ASM4242, stopping the rings first left in-flight frames
  with nowhere to drain, the pending bit never cleared, and repeated
  teardowns could take down the XDomain control channel until a power
  cycle. That ordering bug is already fixed here.
- `7e49bb89df860` and `1881f2efbf7f7` are also present. The author’s
  test base included all three and still saw the latch.
- `395e9f2967a7a` (Anker Prime TB5 CLx quirk, 2026-09-28) is in
  `quirks.c` and is not in the patch context.

This commit is standalone. It does not depend on the companion series
patch that propagated teardown errors; `tb_path_deactivate()` is still
`void` here, and the committed diff does not touch that.

**Step 3.4.** Mika Westerberg is the Thunderbolt maintainer and signed
off. Fan Ye is the author. A maintainer reply on the earlier draft
pointed at `68bf02b6b4ad3` as a possible existing fix; the landed quirk
was signed off two days later, after the author had already measured
with that commit applied.

**Step 3.5.** Symbols the diff uses all exist here: `tb_port_is_nhi()`,
`tb_switch_for_each_port()`, `tb_init_port()`, `tb_check_quirks()`,
`TB_TYPE_NHI`. Ports are allocated with `kzalloc_objs()`.
`tb_switch_add()` calls `tb_init_port()` and then `tb_check_quirks()`,
so the default 500 ms is installed before the quirk overrides NHI ports.
No missing prerequisite.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` was not usable: the commit is not in this
checkout. Lore search returned HTTP 403; OpenWall returned 504. The
thread was recovered from the lkml archive and a mirror.

Message `<20260809-b4-tb-teardown-v1-0-c88bbfe5c127@gmail.com>` (9 Aug
2026) was a two-patch series. Patch 2/2 was a different implementation:
a `no_drain_status` flag that, after one timeout on any NHI, skipped the
wait and returned success. The author called that patch the one they
were least sure of, and wrote that they could not show skipping the wait
is safe. Controllers sometimes stop answering config space (`-110`, cold
boot to recover); that happened on unmodified kernels at the same rate
and did not fall inside the link-cycle runs.

The committed patch is not that draft. It is a vendor quirk, still
returns `-ETIMEDOUT` when the bit is set, and does not disable the wait
for any other adapter that happens to time out once. Commit date 12 Aug
2026, maintainer `Signed-off-by`. No NAK of the landed form was found.
No later revert showed up in the current mainline copies of `quirks.c` /
`switch.c` / `tb.h`.

Measured on two ASM4242 hosts, `hw_vendor_id 0x174c`, `hw_device_id
0x2428`, NVM `200011.250708`, on a base that already contained
`68bf02b6b4ad`:
- Ring 128: 100 frames, 0/5 teardown failures; 120 frames, 5/5. Ring
  256: 240 frames 0/5, 260 frames 5/5. The bit read before the disable
  write matched the outcome.
- Bit still set after 30 s (237528 reads), after 60 s idle, and across
  module reload. The lane-adapter hop of the same tunnel drained on the
  first read (~125 µs).
- 200 up/down cycles: 213 and 206 timeouts without the change. Traffic
  still ran at full rate, so the stuck bit is not a queue of real
  packets.
- Wall clock dropped by about 110 s over those 200 cycles, matching a
  500 ms timeout per cycle. The committed message’s 506 ms to 6 ms is
  the same measurement on one interface down.

**Step 4.2.** Recipients were Andreas Noever, Mika Westerberg, Yehezkel
Bernat, `linux-usb`, `linux-kernel`. Mika replied.

**Step 4.3.** No separate bugzilla or syzbot report. The report is the
author’s two-host measurement, with device IDs that match the quirk
entry.

**Step 4.4.** The original 1/2 ("report DMA path teardown failures") is
not in this commit and is not required for it. Netdev patches 1 and 2
from that investigation (`2f1463554d056`, `3c8b26ebf525b`) are already
in this tree. The author said 3 and 4 wanted them only so that a warning
splat would not drown the test runs, not for correctness of the timeout
change.

**Step 4.5.** No stable-list discussion was retrieved (lore stable
search was not available). Not used as a negative signal.

## Phase 5: Call chain

**Step 5.1.** Functions touched: `__tb_path_deactivate_hop()`,
`tb_init_port()`, `quirk_stuck_pending()`, `tb_check_quirks()` table.

**Step 5.2.** `__tb_path_deactivate_hop()` callers in this tree:
- `tb_path_deactivate_hop()` → `tb_switch_reset_host()` (lane, USB3, DP,
  and PCIe adapters only; not NHI)
- `__tb_path_deactivate_hops()` → `tb_path_deactivate()` and the
  activation error path
- `tb_path_activate()`, which ignores the return value and only waits if
  the hop is still enabled

`tb_path_deactivate()` is reached from `tb_tunnel_deactivate()` /
`tb_deactivate_and_free_tunnel()`, used for DMA, USB3, DP, and PCIe
tunnels, including resume-from-hibernate teardown (`tb.c` around the
discovered-tunnel walk).

DMA TX paths use the NHI as `hops[0].in_port` (`tb_tunnel_match_dma()`).
That is the hop this quirk changes. Thunderbolt-net reaches it via
`tbnet_tear_down()` → `tb_xdomain_disable_paths()` →
`tb_disconnect_xdomain_paths()`, which holds `tb->lock` across the
deactivate.

**Step 5.3.** The function reads and writes hop config space
(`tb_port_read` / `tb_port_write`) and sleeps. It does not take its own
lock.

**Step 5.4.** Reachable from userspace by taking a Thunderbolt
networking interface down (`CAP_NET_ADMIN`), and from unplug, suspend,
and hibernate restore when a DMA tunnel is torn down. Ordinary dock
tunnels (PCIe, USB3, DP) do not ingress on the NHI, so they keep the 500
ms wait and are unaffected by the quirk.

**Step 5.5.** The same 500 ms pattern exists in `tunnel.c`, `nhi.c`, and
`stream.c`. Those are different waits. This patch only changes hop drain
in `path.c`. The lane adapter on the same router was measured to drain
on the first read, which is why the quirk is limited to NHI ports.

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6` (`VERSION 7`, `PATCHLEVEL
3`, `SUBLEVEL 6`). The buggy code is here: `path.c` line 401 is
`ktime_add_ms(ktime_get(), 500)`. `struct tb_port` ends with `redrive`,
the exact insertion point. ASMedia routers are already supported
(`nvm.c` vendor `0x174c`). The bug has been in-tree since 2019; the
ASM4242 latch shows up as soon as that router is used with the current
driver.

**Step 6.2.** `path.c`, `switch.c`, and `tb.h` match the patch context.
`quirks.c` does not: this tree has the Anker Prime TB5 entry
(`395e9f2967a7a`) between the Barlow Ridge bandwidth quirk and the
runtime-PM quirk, so that hunk will not apply cleanly. The change itself
is adding a function and one table row at the end of `tb_quirks[]`.
Backport difficulty: trivial context fix in `quirks.c` only.

**Step 6.3.** Nothing in this tree sets a per-port drain timeout or
matches `0x174c:0x2428`. `68bf02b6b4ad3` fixes a different, necessary
ordering bug and is already present. The author’s runs with that commit
still hit a full timeout on every later teardown. No equivalent fix is
here.

## Phase 7: Subsystem

**Step 7.1.** Thunderbolt / USB4 connection manager. Important, not
core: it affects hosts with that controller, and this particular failure
only the host-interface hop of DMA tunnels (Thunderbolt networking and
similar host-to-host DMA).

**Step 7.2.** Actively maintained. Recent history on these files
includes quirks, path-activation fixes, and the August 2026 teardown
reorder. The quirk table is the established place for this class of
workaround.

## Phase 8: Impact and risk

**Step 8.1.** Driver-specific and device-specific. ASM4242 host routers
(`config.vendor_id 0x174c`, `config.device_id 0x2428`) during DMA path
teardown. Other routers keep today’s behavior.

**Step 8.2.** After on the order of 100–260 frames (threshold moves with
ring size), every subsequent teardown of an enabled NHI hop waits the
full 500 ms. That includes `ip link set down` and any tunnel deactivate
that holds `tb->lock` (`tb_disconnect_xdomain_paths()`). Not an
unprivileged security bug. Trigger is normal use of Thunderbolt
networking on this controller, not a rare race.

**Step 8.3.** Failure mode is a 500 ms stall and a `hop deactivation
failed` warning. The hop enable bit is already cleared; callers of
`tb_path_deactivate()` ignore `-ETIMEDOUT` and still mark the path
inactive. `tb_xdomain_disable_paths()` still returns 0. Severity is
medium: it bothers users and blocks the domain lock for half a second,
and it is not an oops, hang, or corruption. The power-cycle failure mode
described in `68bf02b6b4ad3` is the ordering bug, already fixed in this
tree.

**Step 8.4.** Benefit: removes a wait that this adapter will not
complete, on every later teardown, under the connection-manager mutex.
About 500 ms per interface down, confirmed on two hosts. Risk: very low
for every other controller. On ASM4242 the success/failure result of the
poll stays the same, because a hop that drains is already clear on the
first read and a latched bit does not clear inside the old window. The
landed quirk does not have the v1 draft’s failure mode of permanently
disabling the wait on a healthy adapter after one spurious timeout.

## Phase 9: Synthesis

**For.** Real, measured hardware bug on a supported USB4 host
controller. Hardware quirks are explicitly in
`Documentation/process/stable-kernel-rules.rst` ("a hardware quirk") and
in the stable exception list. Fix is ~26 lines, keeps 500 ms for
everyone else, maintainer-signed, and the code it changes is in this
tree. The earlier teardown-order fix is present and is not sufficient.

**Against.** It does not stop the `-ETIMEDOUT` warning; it only stops
paying 500 ms for it. Impact is Thunderbolt networking / DMA on one
router, not dock tunnels. `quirks.c` needs a trivial context adjustment
because of the Anker quirk. The author’s safety caveat applied to the
broader dynamic-flag draft, not to this vendor-specific form, but it is
still the same wait being shortened.

**Unresolved.** Full lore thread HTML was not fetched (403/504). Follow-
up discussion between Mika’s "try the reorder commit" reply and the 12
Aug sign-off was not read in full. No evidence of a revert was found in
current mainline copies of these files.

**Stable checklist.**
1. Obviously correct and tested: PASS. Non-quirked path is the same 500
   ms. Author measured 506 ms to 6 ms and the 200-cycle runs; maintainer
   signed off the quirk form.
2. Fixes a real bug that affects users: PASS. Every DMA teardown on this
   host router stalls half a second for a bit that does not clear.
3. Important issue: PASS as a hardware quirk. Not a crash or corruption.
   The stall holds `tb->lock`.
4. Small and contained: PASS. About 26 lines, four files, one subsystem.
5. No new features or APIs: PASS. Internal field, no userspace change.
6. Applies to this tree: PASS with a trivial `quirks.c` context fix.
   `path.c`, `switch.c`, and `tb.h` match.

**Exception category.** Hardware quirk for a non-compliant device, in
the existing Thunderbolt quirk table.

This should be backported to 7.3.6. The controller latches a status bit
the driver is required to poll, the poll cannot succeed, and the
workaround does not change drain behavior for any other adapter.

Verification:
- [Phase 1] Parsed the committed message: no `Fixes:`/`Reported-
  by:`/`Cc: stable`; maintainer SOB Mika Westerberg; symptom is a 500 ms
  teardown wait on ASM4242, 506 ms down to 6 ms
- [Phase 2] Diff is +26/−1 across `path.c`, `quirks.c`, `switch.c`,
  `tb.h`; timeout becomes `port->pp_timeout_msec`, default 500, quirk
  sets NHI to 0 for `0x174c:0x2428`
- [Phase 2] Confirmed the do-while reads once when the deadline is
  already expired; `usleep_range(10, 20)` is microseconds
- [Phase 3] `git blame` path.c:401 → `4944269305df09` (2019), ancestor
  of HEAD; `pp_timeout_msec` absent
- [Phase 3] `68bf02b6b4ad3`, `7e49bb89df860`, `1881f2efbf7f7` are
  ancestors of HEAD; Anker quirk `395e9f2967a7a` is in `quirks.c` and
  breaks patch context
- [Phase 3] `tb_switch_add()` calls `tb_init_port()` then
  `tb_check_quirks()`; ports come from `kzalloc_objs()`
- [Phase 4] Archive of `<20260809-b4-tb-
  teardown-v1-2-c88bbfe5c127@gmail.com>`: v1 was a dynamic flag; Mika
  asked the author to try `68bf02b6b4ad3`; author’s base already
  included it and still timed out; landed commit is the vendor quirk
  dated 12 Aug 2026
- [Phase 4] Author measurements: device `0x174c:0x2428`, bit stuck for
  30 s and across reload, ring-size threshold, 213/206 timeouts over 200
  cycles
- [Phase 4] UNVERIFIED: full post-reply lore thread (WebFetch 403/504).
  No revert found in current mainline `quirks.c` text
- [Phase 5] Callers: `tbnet_tear_down` → `tb_xdomain_disable_paths` →
  `tb_disconnect_xdomain_paths` (holds `tb->lock`) →
  `tb_tunnel_deactivate` → `__tb_path_deactivate_hop`; NHI is the TX
  path ingress (`tunnel.c`)
- [Phase 5] `tb_switch_reset_host()` does not walk NHI ports
- [Phase 6] `git describe HEAD` = `v7.3.6`; hard-coded 500 ms still at
  `path.c:401`; `struct tb_port` ends at `redrive`
- [Phase 8] Failure mode is a 500 ms stall plus the existing warning,
  not an oops; ordering-induced controller death is the already-merged
  `68bf02b6b4ad3` fix

**YES**

 drivers/thunderbolt/path.c   |  2 +-
 drivers/thunderbolt/quirks.c | 18 ++++++++++++++++++
 drivers/thunderbolt/switch.c |  4 ++++
 drivers/thunderbolt/tb.h     |  3 +++
 4 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/thunderbolt/path.c b/drivers/thunderbolt/path.c
index b2c322e76b8ad..05249eed3f644 100644
--- a/drivers/thunderbolt/path.c
+++ b/drivers/thunderbolt/path.c
@@ -398,7 +398,7 @@ static int __tb_path_deactivate_hop(struct tb_port *port, int hop_index,
 		return ret;
 
 	/* Wait until it is drained */
-	timeout = ktime_add_ms(ktime_get(), 500);
+	timeout = ktime_add_ms(ktime_get(), port->pp_timeout_msec);
 	do {
 		ret = tb_port_read(port, &hop, TB_CFG_HOPS, 2 * hop_index, 2);
 		if (ret)
diff --git a/drivers/thunderbolt/quirks.c b/drivers/thunderbolt/quirks.c
index 96b7fe0386e38..2722918e0e095 100644
--- a/drivers/thunderbolt/quirks.c
+++ b/drivers/thunderbolt/quirks.c
@@ -52,6 +52,19 @@ static void quirk_block_rpm_in_redrive(struct tb_switch *sw)
 	tb_sw_dbg(sw, "preventing runtime PM in DP redrive mode\n");
 }
 
+static void quirk_stuck_pending(struct tb_switch *sw)
+{
+	struct tb_port *port;
+
+	tb_switch_for_each_port(sw, port) {
+		if (!tb_port_is_nhi(port))
+			continue;
+
+		port->pp_timeout_msec = 0;
+		tb_port_dbg(port, "pending bit does not clear, reading it once\n");
+	}
+}
+
 struct tb_quirk {
 	u16 hw_vendor_id;
 	u16 hw_device_id;
@@ -117,6 +130,11 @@ static const struct tb_quirk tb_quirks[] = {
 	{ 0x0438, 0x0209, 0x0000, 0x0000, quirk_clx_disable },
 	{ 0x0438, 0x020a, 0x0000, 0x0000, quirk_clx_disable },
 	{ 0x0438, 0x020b, 0x0000, 0x0000, quirk_clx_disable },
+	/*
+	 * ASMedia ASM4242 never clears the Pending Packets bit of its host
+	 * interface adapter.
+	 */
+	{ 0x174c, 0x2428, 0x0000, 0x0000, quirk_stuck_pending },
 };
 
 /**
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index cf571a7c98d09..d22d8db8f8906 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -19,6 +19,9 @@
 
 #include "tb.h"
 
+/* How long a hop is given to drain when a path is deactivated */
+#define TB_PORT_PENDING_TIMEOUT		500 /* ms */
+
 /* Switch NVM support */
 
 struct nvm_auth_status {
@@ -712,6 +715,7 @@ static int tb_init_port(struct tb_port *port)
 	int cap;
 
 	INIT_LIST_HEAD(&port->list);
+	port->pp_timeout_msec = TB_PORT_PENDING_TIMEOUT;
 
 	/* Control adapter does not have configuration space */
 	if (!port->port)
diff --git a/drivers/thunderbolt/tb.h b/drivers/thunderbolt/tb.h
index 5b3bf280bbf79..da8ee1abf68a0 100644
--- a/drivers/thunderbolt/tb.h
+++ b/drivers/thunderbolt/tb.h
@@ -273,6 +273,8 @@ struct tb_bandwidth_group {
  * @max_bw: Maximum possible bandwidth through this adapter if set to
  *	    non-zero.
  * @redrive: For DP IN, if true the adapter is in redrive mode.
+ * @pp_timeout_msec: How long a hop of this adapter is given to drain when a
+ *		     path is deactivated. %0 means a single read.
  *
  * In USB4 terminology this structure represents an adapter (protocol or
  * lane adapter).
@@ -302,6 +304,7 @@ struct tb_port {
 	struct list_head group_list;
 	unsigned int max_bw;
 	bool redrive;
+	unsigned int pp_timeout_msec;
 };
 
 /**
-- 
2.53.0

