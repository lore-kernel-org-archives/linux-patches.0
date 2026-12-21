Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873857;
	b=aYnOknato2aV9BmnmycpT4GflK/GAyij3kUkiYDQi0HzSHddDfuL4rI1n/dFRLuOYMs6
	 vtqmnNfh7U4obd+cfGufF0w2vrV7h9Ig9aCZsBEZvexxJvozxD5qKc/0d21zEpA6FvNif
	 iv9LpXVbk0JHDdH+R9340WlIN6atngc+s9M8Jixh5SlPVtTgA3dsWWng06sDVDELR3UlT
	 JNlZwqOl1ik2p1+yxaCL0bnJlTv7SlzfDqfc/rF8VM8uSqZxBVFsit6taATQ+/hD7aX0X
	 u94SXOS1W8SX2YGwG6Od22vg6LwbW6MVtLb0afnhM/rSPXSqMnwXjzNJdmmxxTuo/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4MkYYsebS6fSwQCLSnEVdM4vRzNTrQO07AaaL0hYTqs=;
	b=KVcwRPgXNrvbR11fmyFSHj4gqte5fCrCVZfOJyyf1fxyxxxMUc78IJgEjAxNHA1bMNqX
	 Cod1wJAfvlgnXhGWq2/a00Ub4r0ECHOZWQ3M5QXAYu+4YqeC01xn0PosjXIJawfaMWyeW
	 mxKK+MVQ+iOufzlCJtciTSs0GUDaAuwo7DVuRcyh8iUqbN/Uipcpla08bEyvmNvpqzYle
	 xynU0HppjyKstidUJ+JkkB8tqMtKWstCNE03SEpw7mzz4nexLm+d7QZMc0zLNn6eEkdR6
	 7C6xEq0PAQkVm8THzWcyhMOudq5O5jGefF/JEHYpLJ1JAuVNWSOmSmn9Cma04Q7i+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J/Gevs0G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E181C6085E0A;
	Mon, 21 Dec 2026 17:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J/Gevs0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EDCB1F000E4;
	Mon, 21 Dec 2026 17:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873856;
	bh=4MkYYsebS6fSwQCLSnEVdM4vRzNTrQO07AaaL0hYTqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J/Gevs0Gxe0euP3JVur8oxWCMeprz4NzPJjjLT9Z9wOARn/Yfv/kXHB77l/Zdgyij
	 R7E4fiZLR5n4SN9B3lpt9y7JtUmmzhHPWjgelLzosIj7i5PPUogcT8z5XpbwtLGGe1
	 EFnlWxUXdRG5k7XohNIQ4J6HCl5e6nuu8AiOXwWWI92QATLBtC/AhaMrbPqdHlX0uT
	 F3ZxN8raqPtHRj3tjWEHeZdrFIGyb2R7FZyYOGwIiyd128HkzJy0rjt2kV1vIJOEYG
	 t5pIt2x2l0wOHGHcqbBuvMQcw1bYHDLWTaeTH6ooju6XVYBvtQ7FN3RTJbxXVPPtbf
	 rqTGOK33YfXNg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Jeff Johnson <jjohnson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	ath10k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ath10: set 'hw_restart_disconnect' for qca6174 hw3.2
Date: Mon, 21 Dec 2026 11:54:35 -0500
Message-ID: <20261221171316.1184659-360-sashal@kernel.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 13781efe819fdb9a5f5b786f7711214566dde6f0 ]

I suspect all the ath10 cases should set this flag (or the test for it
in ath10k_reconfig_complete() should just be deleted), but this is the
only hardware I can actually test.

I've been running this on my old Dell XPS 13 for most of a month now,
and for the first time in the years I've had this laptop, the wireless
no longer needs a manual restart every once in a while when the firmware
goes tits up.

What apparently happens is that the firmware restart resets a wifi mac
sequence number, and as a result the AP will no longer talk to the
machine because the sequence number has jumped to the past.  End result:
everything _looks_ fine after the firmware restart, but no actual
traffic goes through.

[ See also commits 2c3fc50591ff ("ath10k: Trigger sta disconnect on
  hardware restart") and 75bd32f5ce94 ("wifi: ath10k: Trigger STA
  disconnect after reconfig complete on hardware restart").

  I'm just parroting that first commit message, I don't actually know
  anything about how the ath10 hardware restart works or how the AP
  sequence numbers affect the time of day.

  Somebody who knows the driver better should decide if this whole
  restart should be made unconditional for all ath10 versions or whether
  the list of entries that set the restart flag should be extended, or
  whether it really is just a couple of special cases ... ]

Cc: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit belongs in the 7.3.6 tree. It turns on an existing firmware-
restart recovery for QCA6174 hw3.2 PCI, the chip in Linus's Dell XPS 13,
so a firmware crash reconnects the station instead of leaving the link
up with no traffic.

The checkout is 7.3.6 (`Makefile` `VERSION`/`PATCHLEVEL`/`SUBLEVEL`,
`git describe` `v7.3.6-9106-gd1461b6bd0c5b`). At tag `v7.3.6` the
QCA6174 hw3.2 PCI entry still has `hw_restart_disconnect = false`. The
recovery code that consumes the flag is already present and unchanged
relative to that tag.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ath10k] [set] enable `hw_restart_disconnect` for
the qca6174 hw3.2 hardware-parameter entry.

**Step 1.2.** Record: No `Fixes:` tag. No `Reported-by:`. No `Tested-
by:` or `Reviewed-by:` on the commit itself. `Cc: Jeff Johnson
<jjohnson@kernel.org>`. `Signed-off-by: Linus Torvalds`. Upstream commit
is `13781efe819f` ("ath10: set 'hw_restart_disconnect' for qca6174
hw3.2"), committed directly (one parent) and present in `origin/master`
as `v7.4-rc7~49` / Linux 7.4. It is not an ancestor of `v7.3.6`. Body
points at `2c3fc50591ff` and `75bd32f5ce94`.

**Step 1.3.** Record: After a firmware restart the MAC sequence number
(and, per later review, the CCMP packet number) starts over. The AP
still expects the old values, so it drops frames. The interface stays
associated and passes no traffic until the user reconnects manually.
Linus ran the change on a Dell XPS 13 for about a month and the stuck
link stopped happening. He only claims this for the hardware he tested.

**Step 1.4.** Record: This is a bug fix, not a hidden cleanup. The verb
is "set", and the body describes a real connectivity failure and the
existing flag that avoids it.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/net/wireless/ath/ath10k/core.c`, one line
in `ath10k_hw_params_list[]` for `"qca6174 hw3.2"`
(`QCA6174_HW_3_2_VERSION`, `QCA6174_2_1_DEVICE_ID`, `ATH10K_BUS_PCI`).
Scope is a single-field hardware-parameter change. The SDIO hw3.2 entry
and the other PCI revisions stay false.

**Step 2.2.** Record: Before, `ath10k_init_hw_params()` copies
`hw_restart_disconnect = false` for this PCI id/version/bus match. After
a successful restart, `ath10k_reconfig_complete()` skips
`ieee80211_hw_restart_disconnect()`. After, that call runs for every up
station vdev.

**Step 2.3.** Record: Hardware workaround / logic fix. The flag already
gates station disconnect after `IEEE80211_RECONFIG_TYPE_RESTART` when
`ar->state == ATH10K_STATE_RESTARTED`. WCN3990 has had it set since
`2c3fc50591ff`. This commit opts QCA6174 hw3.2 PCI into the same path.
`ieee80211_hw_restart_disconnect()` only sets
`IEEE80211_SDATA_DISCONNECT_HW_RESTART` and taints keys so mac80211
drops the association after reconfig.

**Step 2.4.** Record: The change is one boolean in a table that already
has the field. It does not change locking, AP/mesh vdevs, or the
recovery state machine. The user-visible effect is a reconnect after a
firmware crash instead of a silent black hole. That is the same behavior
WCN3990 has shipped since 2022, corrected in 2023 by `75bd32f5ce94` to
run from `ath10k_reconfig_complete()`.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on the current line is the candidate
commit itself. At `v7.3.6` the same entry, same surrounding fields
(`hw_clk = qca6174_clk`, `fw_diag_ce_download = true`,
`mcast_frame_registration = true`), is `false`. The flag was introduced
by `2c3fc50591ff` (2022-03-21), which set it true only for WCN3990 and
false for every other entry, including both QCA6174 hw3.2 rows.
`75bd32f5ce94` (2023-06-01) moved the disconnect from early recovery
into `ath10k_reconfig_complete()` and did not change which chips set the
flag.

**Step 3.2.** Record: No `Fixes:` tag. Both cited commits are ancestors
of `HEAD` and of `v7.3.6`. `2c3fc50591ff` lists `Tested-on: QCA6174
hw3.2 PCI` while leaving the flag false, so that tag is a no-behavior-
change test, not evidence the chip was immune. The 2026 report shows the
same failure on that PCI part.

**Step 3.3.** Record: Recent `core.c` history is unrelated
initialization and recovery work. This commit is standalone. A later
ath-next patch ("wifi: ath10k: disconnect stations on every firmware
restart") deletes the flag entirely. It is not in Linux 7.4
(`origin/master` still has the flag and the `if` in `mac.c`). It is not
a prerequisite. On this chip it would do the same thing this one-line
change already does.

**Step 3.4.** Record: Author is Linus Torvalds, who committed it
directly after weeks on his own laptop and asked Jeff Johnson to judge
whether every ath10k chip should do this. Jeff is the wireless
maintainer who was Cc'd. Not an ath10k-only series.

**Step 3.5.** Record: Depends only on `hw_restart_disconnect`,
`ath10k_reconfig_complete()`, and `ieee80211_hw_restart_disconnect()`.
All three are in `v7.3.6`. `git diff v7.3.6` vs the parent of the
candidate shows no change to `mac.c` or `hw.h`. Applies as a one-line
context match.

## Phase 4: Mailing list

`b4 dig` got a lore server error for both the local and upstream hashes.
A direct lore search found the thread.

**Step 4.1.** Record: https://lore.kernel.org/all/gmail-patch-
mxdgikns.j83zarqvktvr@linux-foundation.org/ — Linus posted the patch on
2026-12-07, noted he had already committed it, and asked for comment. No
NAK. Revisions: one submitted version, which matches `13781efe819f`.

**Step 4.2.** Record: To Jeff Johnson; Cc `linux-wireless` and `ath10k`.
Jeff replied on 2026-12-08: "The PN reset is indeed the issue here. I'm
not sure why the nerd knob wasn't set for that hardware version."
Qualcomm agreed a follow-up that drops the flag for every chip is
appropriate. Loic Poulain replied `Reviewed-by` on that follow-up, and
wrote that behavior on WCN3990 and QCA6174 hw3.2 is unchanged by making
the disconnect unconditional. Chaitanya Tata reproduced the AP-side drop
(reorder window and CCMP replay) on hwsim.

**Step 4.3.** Record: No bugzilla or syzbot link. The report is the
author's laptop: firmware crash every so often, link looks up, no
traffic, manual reconnect required, gone after a month on this patch.
Severity is loss of connectivity, not an oops.

**Step 4.4.** Record: The follow-up that removes the flag is not in v7.4
and is not required here. This commit is the mainline fix for the tested
chip.

**Step 4.5.** Record: A stable-list search for the same words did not
show a discussion of this commit. No recorded reason to keep it out.

## Phase 5: Call chain

**Step 5.1.** Record: No function body changes. The modified object is
the `ath10k_hw_params_list[]` initializer. The consumer is
`ath10k_reconfig_complete()`.

**Step 5.2.** Record: `ath10k_init_hw_params()` selects the row by bus,
target version, and device id, then copies it into `ar->hw_params`.
`ath10k_reconfig_complete` is `ieee80211_ops.reconfig_complete`.
mac80211 calls it after a hardware restart. `ath10k_start()` moves
`ATH10K_STATE_RESTARTING` to `ATH10K_STATE_RESTARTED` before that
callback.

**Step 5.3.** Record: On the flagged path the callee is
`ieee80211_hw_restart_disconnect()` →
`ieee80211_reconfig_disconnect(...,
IEEE80211_SDATA_DISCONNECT_HW_RESTART)`. It warns if called outside
reconfig; this callback runs during reconfig. WCN3990 has used that
sequence since 2023.

**Step 5.4.** Record: Reachable from normal station operation whenever
ath10k firmware restarts, and from debugfs `simulate_fw_crash`
(`drivers/net/wireless/ath/ath10k/debug.c`). No special privilege is
required for a real firmware crash.

**Step 5.5.** Record: The same flag is already true for WCN3990 and
false for the other ath10k rows. ath11k and ath12k disconnect stations
on restart by their own logic. No second QCA6174 hw3.2 PCI row exists.
The SDIO hw3.2 row is a different entry and is untouched.

## Phase 6: This tree

**Step 6.1.** Record: The buggy setting exists at
`v7.3.6:drivers/net/wireless/ath/ath10k/core.c` line 391,
`.hw_restart_disconnect = false` on `"qca6174 hw3.2"`. The bug dates to
the flag's introduction in 2022, which left this chip opted out. Both
prerequisite commits are in `v7.3.6`.

**Step 6.2.** Record: Clean apply. The `v7.3.6` struct fields around the
line match the patch context. `mac.c` and `hw.h` match between `v7.3.6`
and the parent of this change.

**Step 6.3.** Record: `git log -S`/`--grep` on
`drivers/net/wireless/ath/ath10k/` shows no other change that sets this
flag for qca6174 hw3.2. `v7.3.6` still has it false.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/net/wireless/ath/ath10k/`. Important, not
core: users of QCA6174 PCI (a common laptop chip, including the XPS 13
named in the commit).

**Step 7.2.** Record: The driver is mature. The recovery hook has been
stable since 2023. Recent `core.c` commits are small fixes, not a
redesign of this table.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and chip-specific. Only PCI
devices that match QCA6174 hw3.2's bus, target version, and device id.
Other ath10k chips keep the old flag.

**Step 8.2.** Record: Trigger is a firmware restart while a station
interface is up. That happens in ordinary use on this hardware; it can
also be provoked through `simulate_fw_crash`. Not a privileged-userspace
memory-safety bug.

**Step 8.3.** Record: Failure mode is a dead association: the AP drops
data frames because the sequence number and the CCMP PN went backwards.
Severity HIGH for anyone on this chip (network unusable until a manual
reconnect). Not a panic or filesystem corruption.

**Step 8.4.** Record: Benefit is high for a widely deployed laptop chip,
and the maintainer confirmed the PN reset is why the flag should have
been set. Risk is low: one tested boolean, same helper WCN3990 already
uses, station vdevs only. After a crash the client reconnects instead of
sitting associated with no traffic.

## Phase 9: Synthesis

Evidence for backporting: real, repeatedly observed loss of
connectivity; a month of testing on the affected laptop; maintainer
confirmation that the packet-number reset is the bug and that this
hardware should have had the flag; one line; prerequisites already in
7.3.6; identical context so it applies cleanly; no new API.

Evidence against: the author was unsure whether every ath10k chip should
disconnect, and the follow-up that does that is not in mainline yet.
That argues against backporting a broader change. It does not argue
against this chip-specific line. There was no NAK.

Unresolved: lore's `b4` endpoint failed, so the thread was read via the
raw mailing-list messages instead. No stable-list nomination for this
exact commit was found.

Stable-rules checklist:

1. Obviously correct and tested? PASS. One existing flag, exercised for
   weeks on the hardware, and the maintainer identified the PN reset as
   the reason.
2. Fixes a real bug that affects users? PASS. Associated station passes
   no traffic after firmware restart.
3. Important? PASS. Silent loss of the network link until a manual
   reconnect. Same class as the existing WCN3990 hardware-restart quirk.
4. Small and contained? PASS. One line, one table entry.
5. No new features or APIs? PASS. Enables an existing mac80211
   disconnect helper for one chip.
6. Applies to this tree? PASS. `v7.3.6` has the false flag and the same
   consumer.

Exception category: hardware quirk for an existing driver.

**YES**

 drivers/net/wireless/ath/ath10k/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 7c2939cbde5f0..286eeaa0854c4 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -388,7 +388,7 @@ static const struct ath10k_hw_params ath10k_hw_params_list[] = {
 		.tx_stats_over_pktlog = false,
 		.supports_peer_stats_info = true,
 		.dynamic_sar_support = true,
-		.hw_restart_disconnect = false,
+		.hw_restart_disconnect = true,
 		.use_fw_tx_credits = true,
 		.delay_unmap_buffer = false,
 		.mcast_frame_registration = true,
-- 
2.53.0

