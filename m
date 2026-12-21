Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875313;
	b=mqOye/sntbfz4gePcAyLD9tOdJWQ1kHk5VE/sX1vjo9p09vX3cg1zFuUIGOl3vFn1xn6
	 tnHM3n8nilIj+TvsMX3+V1t+MjMvB0vmrhh/TpmVj6V3rLtdIL7bmJF9PRKC3q0dZLCVL
	 qvw1UzG11Lpw4dEE4PMAe56OiXa9berwTIi3ojAYOmj/wkkmDJyN+4XnYH1fHq23EfIgt
	 eA3FEUERrm+vcA8iXX59D6x5H5krpY2ylyLJc2BEEvlEVqGwWsZ2eh/jfrgFuExCiTlnr
	 FtLJ6KnvvVr8mYA5Bv+k/TJZHWMPQ3cdjYsa7TPFCW0OLrc7YZ8KkGOtoD2DqT51Eqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vMEjQdRSyNRydir0jZjFaxQola55s5Jidl9HxywepXU=;
	b=nZ+63h2RsWEG1pynT0W2Lb0K4TW2s10gmy14s9tqUpgLMlKNEsYuu7e06qvvK+zxaymx
	 arG3BtGGKVuS51E9Hs7bgXYokZFyjbM+IkCB2ytz3uffJELq5BMOKNgetKvGepFv1OGv5
	 LFXEMNY3eOlvu3qMDvzriqDgnl+5bP2/vqR2CmUzL0Dm3P8bSDVsFlgoMH1EkTr8/goMI
	 fkPTfejKWAFTSWwo5ZygJUy1qmcoIqb3l1yXJ4NKIDHw/JeJq1wxIfOaVgbnyCWxaVqyZ
	 t+7PVfQ9i0b0Hu6pzV7Csuzx8CuRXhO4DPiDTAWN/J5LDmm8JEnrAMsJcMIW/TpVYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TekO5ALF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2D9608D3C2;
	Mon, 21 Dec 2026 17:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TekO5ALF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1A11F000DB;
	Mon, 21 Dec 2026 17:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875312;
	bh=vMEjQdRSyNRydir0jZjFaxQola55s5Jidl9HxywepXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TekO5ALFVvcHo0LmF3NpmPSgfDBvy4G7Gk/ZL6NLOfqH/vOkudFKS+yEgyGAnCorn
	 nLqdobSEMdK2gMm088xA1SasARCYyjLe5++wohwZV1Y6j+7HdpKL+UFb2ZS9VGj5Lk
	 mSwDPF7Fmm1etm/2Yz4OxyA+K8VWuBmkwnzSCP5GGRgIcCAeUvGmoJJ1uy1Xc8jzif
	 1n9pFSzN2Nc13BtgxT1cQBga+wpfG2O4dinhewExgW7atwee+5LsqyJ2Rtjjx+TQ76
	 aXu6kLcYANhUpxS7ln4Xtp1kKdSwWMUNt2yxDRQElGfgXp5heCdUPvbDIyr24+TKUz
	 2GTfM6NCE9gQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhiling Zou <zhilinz@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: mac80211: serialize debugfs netdev rename with recreate
Date: Mon, 21 Dec 2026 12:07:46 -0500
Message-ID: <20261221171316.1184659-1151-sashal@kernel.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

[ Upstream commit 1b60ed34f712e9f606d80951f1586f4274ebadf1 ]

ieee80211_debugfs_rename_netdev() renames sdata->vif.debugfs_dir
without sharing synchronization with ieee80211_debugfs_recreate_netdev().
When MLO link updates switch an interface to or from MLO, the recreate
path can remove and rebuild that dentry while a concurrent netdev rename
still uses the stale pointer.

Serialize the rename helper with the same wiphy mutex that protects the
recreate path so the dentry cannot be removed while debugfs_change_name()
is operating on it.

Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Link: https://patch.msgid.link/76eecaf74ca2d4e4aedf46c3ee7505917433468b.1785729184.git.zhilinz@nebusec.ai
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
It closes a real use-after-free of a mac80211 debugfs dentry, and the
same code is already in v7.4-rc.

## Phase 1: Commit message forensics

Step 1.1: Subject is `wifi: mac80211:` / `serialize`. It claims that
debugfs netdev rename must be serialized with debugfs recreate.

Step 1.2: Tags in the applied commit `1b60ed34f712e` (not in this tree;
it is in v7.4-rc4):
- Reported-by: Vega \<vega@nebusec.ai\>
- Signed-off-by: Zhiling Zou \<zhilinz@nebusec.ai\>
- Link: https://patch.msgid.link/76eecaf74ca2d4e4aedf46c3ee7505917433468
  b.1785729184.git.zhilinz@nebusec.ai
- Signed-off-by: Johannes Berg \<johannes.berg@intel.com\> (mac80211
  maintainer)

The applied message has no `Fixes:` or `Cc: stable` line. The original
lore submission does:

- `Fixes: c942398f95efb ("wifi: mac80211: handle debugfs when switching
  to/from MLO")`
- `Cc: stable@vger.kernel.org`
- Subject prefix `[PATCH wireless 1/1]`

Step 1.3: Rename of `sdata->vif.debugfs_dir` does not share a lock with
`ieee80211_debugfs_recreate_netdev()`. An MLO link update that switches
an interface to or from MLO removes and rebuilds that dentry while a
concurrent netdev rename still uses the old pointer. The failure mode is
a use-after-free inside `debugfs_change_name()`.

Step 1.4: This is an explicit synchronization fix, not a cleanup
disguised as one.

## Phase 2: Diff analysis

Step 2.1: One file, `net/mac80211/debugfs_netdev.c`, +7/−1. Only
`ieee80211_debugfs_rename_netdev()` changes. Surgical, single-function.

Step 2.2: Before, the helper called
`debugfs_change_name(sdata->vif.debugfs_dir, ...)` with no lock. After,
it takes `wiphy_lock()`, snapshots `sdata->vif.debugfs_dir`, calls
`debugfs_change_name()` only if that pointer is non-NULL, then unlocks.
The affected path is `NETDEV_CHANGENAME`.

Step 2.3: Race / use-after-free. `ieee80211_debugfs_remove_netdev()`
calls `debugfs_remove_recursive()`, which reaches `d_make_discardable()`
and `dput()`. `d_make_persistent()` had taken the extra reference that
`d_make_discardable()` drops, so the dentry can be freed before
`sdata->vif.debugfs_dir` is set to NULL. `debugfs_change_name()` then
walks that freed dentry (`dget_parent`, `start_renaming_two_dentries`,
`d_move`). The wiphy mutex is the lock `ieee80211_vif_update_links()`
already asserts around recreate.

Step 2.4: The change is obviously correct and minimal.
`debugfs_change_name()` already treats `IS_ERR` dentries as a no-op, so
the new `if (dir)` check does not change the error-pointer case. Lock
order stays RTNL, then wiphy, which this tree already uses in
`cfg80211_netdev_notifier_call()`, `ieee80211_restart_work()`, and
`ieee80211_register_hw()`. mac80211 never takes `netdev_lock()`, so the
ops lock held by `dev_change_name()` does not invert with the wiphy
mutex here. Rename is only invoked from the netdev notifier, not from a
wiphy-held path, so this is not a recursive lock.

## Phase 3: Git history

Step 3.1: `ieee80211_debugfs_rename_netdev()` dates to `47846c9b0c1080`
(2009) and is called only from `netdev_notify()` in
`net/mac80211/iface.c`. The unsynchronized recreate was added by
`c942398f95efb0` (2023-10-23), "wifi: mac80211: handle debugfs when
switching to/from MLO". That commit is an ancestor of HEAD.

Step 3.2: The applied commit dropped the `Fixes:` line. The submission’s
`Fixes:` target is `c942398f95efb0`, which is in this tree. `git merge-
base --is-ancestor c942398f95efb0 HEAD` succeeds. `git log
v7.3..v7.4-rc4 -- net/mac80211/debugfs_netdev.c` shows no later fix or
revert of `1b60ed34f712e`.

Step 3.3: Recent history of this file is unrelated (TSF access, link-
change guards, debugfs short fops). The fix is standalone, marked `1/1`.

Step 3.4: Zhiling Zou already has other mac80211 fixes in this tree
(`2c51457d930f7`, `437f3727b4fd7`, `3412e9a800786`). None of them is a
prerequisite. Johannes Berg applied `1b60ed34f712e`.

Step 3.5: The patch uses `wiphy_lock()`, `debugfs_change_name()`, and
`sdata->vif.debugfs_dir`, all present here. `git merge-base --is-
ancestor 1b60ed34f712e HEAD` fails: the fix itself is not in 7.3.6. The
pre-change function body in `1b60ed34f712e^` matches this tree.

## Phase 4: Mailing list

Step 4.1: `b4 mbox` saved one message, dated Mon, 3 Aug 2026. No
replies, no v2, no NAK. Lore HTML fetch returned 403; the mbox is the
thread.

Step 4.2: To `linux-wireless@vger.kernel.org`. Cc: Johannes Berg,
Gregory Greenman, Miri Korenblit, and the reporter. Those are the
mac80211 maintainers. Johannes’s Signed-off-by is on the applied commit.

Step 4.3: The report is from Vega at nebusec.ai. The thread itself
contains no crash log or reproducer beyond the race description. The
mechanism is confirmed in code (Phase 2 and 5), not from a public syzbot
report.

Step 4.4: Single patch, not a series.

Step 4.5: A lore stable search returned 403. The stable nomination that
is verified is the `Cc: stable@vger.kernel.org` line on the original
submission. No stable-list objection was retrieved.

## Phase 5: Call paths

Step 5.1: Modified function: `ieee80211_debugfs_rename_netdev()`.

Step 5.2: One caller, `netdev_notify()` on `NETDEV_CHANGENAME`. That
notifier runs from `netif_change_name()` (`net/core/dev.c`), which
`ASSERT_RTNL_NET()`s. Callers are `dev_change_name()` (`SIOCSIFNAME`)
and rtnetlink `do_setlink()` (`IFLA_IFNAME`). Both are process context,
so a mutex is allowed. `CAP_NET_ADMIN` is required.

Recreate/remove callers:
- `ieee80211_vif_update_links()` (`net/mac80211/link.c`) asserts the
  wiphy mutex and calls recreate when `old_links == 0` or `new_links ==
  0`. It does not take RTNL. Callers in `net/mac80211/mlme.c` also
  assert only the wiphy mutex (association and
  `ieee80211_ml_reconf_work`).
- `drv_remove_interface()` asserts the wiphy mutex.
- `ieee80211_change_iface()` asserts the wiphy mutex before
  `ieee80211_if_change_type()` → setup/teardown.
- `ieee80211_if_add()` runs from cfg80211 ops (wiphy already held) and
  from `ieee80211_register_hw()` under RTNL then wiphy.
- `ieee80211_if_remove()` asserts both RTNL and the wiphy mutex.

The race the patch describes is the MLO update path: wiphy held, RTNL
not held, concurrent with a rename that holds RTNL and, before this fix,
does not take the wiphy mutex.

Step 5.3: Rename calls `debugfs_change_name()`. Recreate calls
`debugfs_remove_recursive()` then `debugfs_create_dir()`.

Step 5.4: Reachable from `ip link set <dev> name ...` or an rtnetlink
rename, racing with an MLO transition to or from zero links. That
transition runs from station MLME under the wiphy mutex.

Step 5.5: cfg80211’s own netdev notifier already takes the wiphy mutex
for `NETDEV_REGISTER`, `UNREGISTER`, `GOING_DOWN`, `DOWN`, and `UP`.
`CHANGENAME` falls through to `default` and does not take it. This patch
adds the same lock on the mac80211 rename path only.

## Phase 6: This tree

Step 6.1: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`. `ieee80211_debugfs_rename_netdev()` is
still the unlocked call. The bug from `c942398f95efb0` (v6.6 era, 2023)
is present. The fix exists in v7.4-rc4 as `1b60ed34f712e` and is absent
here.

Step 6.2: The hunk context matches this file. Expected to apply cleanly.
With `CONFIG_MAC80211_DEBUGFS` unset, the header supplies an empty stub
and this `.c` function is not built; the patch does not touch the stub.

Step 6.3: `git log --grep='serialize debugfs netdev' --
net/mac80211/debugfs_netdev.c` on this branch is empty. No alternate fix
is present.

## Phase 7: Subsystem

Step 7.1: mac80211 debugfs, under wifi. Importance is driver/subsystem-
specific, and only when `CONFIG_MAC80211_DEBUGFS=y`. In-tree defconfigs
that set it include `ppc6xx_defconfig`, `ath25_defconfig`, and
`ath79_defconfig`. The Kconfig help says to leave it off unless needed.
The bug is still a kernel use-after-free on that config.

Step 7.2: The file is actively maintained (MLO debugfs work from 2023
through 2026). The missing lock has been there since recreate was added.

## Phase 8: Impact and risk

Step 8.1: Users of mac80211 with `CONFIG_MAC80211_DEBUGFS=y` who use MLO
(switch to or from an MLD) and who rename the netdev at the same time.

Step 8.2: The trigger is a concurrent privileged rename
(`CAP_NET_ADMIN`) and an MLO link-set change that drops to zero links or
adds the first link. Association and ML reconfiguration do that under
the wiphy mutex without RTNL. Not a boot-time or per-packet path. An
unprivileged user cannot rename the device.

Step 8.3: Use-after-free of a debugfs dentry in `debugfs_change_name()`.
That is a kernel oops or memory corruption. Severity is high for the
enabled config: a crash, not a warning or a cosmetic rename failure.

Step 8.4: Benefit is a crash fix on a real race, in code that has been
in the tree since 2023, with a maintainer-applied upstream commit. Risk
is low: seven lines, one existing mutex, same lock order the wireless
notifier already uses. No new API, no behavior change except closing the
race and skipping the rename when the directory is already gone.

## Phase 9: Synthesis

For backporting:
- Real use-after-free, confirmed in `debugfs_remove` →
  `d_make_discardable` / `dput` versus unlocked `debugfs_change_name()`.
- The racing MLO path holds the wiphy mutex and not RTNL; rename holds
  RTNL and not the wiphy mutex.
- Fix is seven lines and matches this tree’s function body.
- Upstream commit `1b60ed34f712e` is in v7.4-rc, applied by Johannes
  Berg.
- Original submission included `Fixes:` (target is in this tree) and
  `Cc: stable@vger.kernel.org`.
- Introduced by `c942398f95efb0`, which is an ancestor of v7.3.6.

Against backporting:
- Requires `CONFIG_MAC80211_DEBUGFS`, which is not the Kconfig default.
- Needs `CAP_NET_ADMIN` plus a concurrent MLO to/from-zero-links
  transition.
- The applied commit message omits the stable tags that were on the
  submission, and the patch went through wireless-next into v7.4 rather
  than the v7.3 fixes tree.

Those limits narrow who hits the bug. They do not remove it. The stable
checklist still passes.

Stable rules:
1. Obviously correct and tested: PASS. Lock matches the recreate side;
   maintainer applied it; it is in v7.4-rc with no follow-up revert.
2. Fixes a real bug that affects users: PASS. Use-after-free on debugfs
   rename versus MLO recreate.
3. Important: PASS. Kernel use-after-free, high severity, config-gated
   and privileged.
4. Small and contained: PASS. One function, +7/−1.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Pre-change source matches v7.3.6.

Exception category: none. It qualifies as a bug fix, not as a device-id,
quirk, DT, build, or documentation exception.

Verification:
- [Phase 1] Parsed applied commit `1b60ed34f712e`: Reported-by Vega, SOB
  Zhiling Zou and Johannes Berg, Link msgid `76eecaf74ca2d4e4aedf46c3ee7
  505917433468b.1785729184.git.zhilinz@nebusec.ai`. No `Fixes:` or `Cc:
  stable` in the applied message.
- [Phase 1] `b4 mbox` of that msgid: original patch is `[PATCH wireless
  1/1]`, with `Fixes: c942398f95efb` and `Cc: stable@vger.kernel.org`.
  One message in the thread.
- [Phase 2] Local `ieee80211_debugfs_rename_netdev()` is the unlocked
  `debugfs_change_name()` call (`net/mac80211/debugfs_netdev.c` lines
  1034–1037). Upstream diff is +7/−1 in that function only.
- [Phase 2] `debugfs_remove()` → `simple_recursive_removal()` →
  `d_make_discardable()` (drops `DCACHE_PERSISTENT` and the persistent
  ref) then `dput()`. `debugfs_change_name()` uses the dentry with no
  NULL/ERR check beyond `IS_ERR_OR_NULL` at entry.
- [Phase 3] `git blame` on the rename call: `f7862dfef6612` (Al Viro,
  `debugfs_change_name`). Recreate introduced by `c942398f95efb0`. `git
  merge-base --is-ancestor c942398f95efb0 HEAD` exit 0. `git merge-base
  --is-ancestor 1b60ed34f712e HEAD` exit 1.
- [Phase 3] `git log --oneline --author='Zhiling Zou' -- net/mac80211`
  shows three other mac80211 commits already in this tree; none touch
  this helper.
- [Phase 4] Recipients on the submission: linux-wireless, Johannes Berg,
  Gregory Greenman, Miri Korenblit. No review replies in the saved mbox.
- [Phase 4] Lore HTML and the stable-list query returned HTTP 403.
  Stable discussion beyond the submission’s `Cc: stable` line is
  UNVERIFIED.
- [Phase 5] Only caller of rename: `netdev_notify()` (`iface.c`
  2545–2556), `NETDEV_CHANGENAME` only. `netif_change_name()` asserts
  RTNL. Callers: `dev_change_name()` and rtnetlink `do_setlink()`.
- [Phase 5] `ieee80211_vif_update_links()` (`link.c` 305 and 352–385)
  asserts wiphy and recreates debugfs when entering or leaving MLO.
  `mlme.c` callers assert wiphy and do not assert RTNL.
- [Phase 5] `drv_remove_interface()`, `ieee80211_change_iface()`, and
  `ieee80211_if_remove()` assert the wiphy mutex. cfg80211’s notifier
  takes that mutex for other netdev events, not for `CHANGENAME`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. v7.3 tag
  date 2026-10-18. v7.4-rc4 contains the locked helper via
  `1b60ed34f712e`. Pre-change body in `1b60ed34f712e^` matches this
  file.
- [Phase 6] `git log --grep='serialize debugfs netdev' --
  net/mac80211/debugfs_netdev.c` on this branch: no hits.
- [Phase 7] `MAC80211_DEBUGFS` help text says to say N. Enabled in
  `arch/powerpc/configs/ppc6xx_defconfig`,
  `arch/mips/configs/ath25_defconfig`,
  `arch/mips/configs/ath79_defconfig`.
- [Phase 8] Failure mode: dentry use-after-free in
  `debugfs_change_name()` during MLO recreate versus netdev rename.
  Trigger needs `CAP_NET_ADMIN` and `CONFIG_MAC80211_DEBUGFS`.
- UNVERIFIED: No public crash log or syzbot report was retrieved. The
  race is established from the code paths above.

**YES**

 net/mac80211/debugfs_netdev.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/debugfs_netdev.c b/net/mac80211/debugfs_netdev.c
index 6aba224936708..81d18ab835435 100644
--- a/net/mac80211/debugfs_netdev.c
+++ b/net/mac80211/debugfs_netdev.c
@@ -1033,7 +1033,13 @@ void ieee80211_debugfs_remove_netdev(struct ieee80211_sub_if_data *sdata)
 
 void ieee80211_debugfs_rename_netdev(struct ieee80211_sub_if_data *sdata)
 {
-	debugfs_change_name(sdata->vif.debugfs_dir, "netdev:%s", sdata->name);
+	struct dentry *dir;
+
+	wiphy_lock(sdata->local->hw.wiphy);
+	dir = sdata->vif.debugfs_dir;
+	if (dir)
+		debugfs_change_name(dir, "netdev:%s", sdata->name);
+	wiphy_unlock(sdata->local->hw.wiphy);
 }
 
 void ieee80211_debugfs_recreate_netdev(struct ieee80211_sub_if_data *sdata,
-- 
2.53.0

