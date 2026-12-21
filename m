Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873595;
	b=vfvez4HZ1aG7A+nL2f3QeAxMsaZxgckGfoZfMs7UH48u0fE12dHwbH6wDpBccsru6xRT
	 mXJJnit25xQFSQkasmrlq0BerMXwTSKJQiicBNAajqeHBhPP5t+hofTT+2ZrV57m1XKuC
	 tmJskcn1oAsJeu0j7cvc7YwoycO6b6EcEQdMEi4qhRHHc1bHGB2nkWuETDTg7Rh5+zwFg
	 gCtZ2L3gaDu9gH4uV71vqPamgWMpb9VoOq0re1BbqusnXYIT4OXDXWgMSqpKI1m8zMIUv
	 TKkHQQrkmnmBgYan7bA7DmOwWqJ735NAqDVu/OE+CPyzn0ZEk2kr8XxHz3BLrrb9nZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GElrI1zUj8RGUBOAs9LMjI0U9TNqgFttY1AAJYXwEc8=;
	b=r7xi+WzNkifAu8nRmSgZjxOTmcTKy/hcLBJIvq7z2bCFacRhPEeAM4HCga+a+S7RT8ZD
	 FOf8y2q0R6ksoWO/d1uMoLv1HBOe+J5iDw0cJ6+ypz1vScyceK8kSQerQZBSSPjbO6bJJ
	 AaCu3lORRhzPV5EFc6bofHft3HK6OD4aMBchPn4MpE1/tdOoG0T4oXAa/w5UWsD6im5QE
	 H7tH+dQK7n4VfKwir8EwM0db570ST4yPj+MheiGP/PSnO0md7yt5V29nE9nhHARFDVmxL
	 fGJXHug2XJ+yd61vzxzGYKSAV3WiE+Kd4N3M5hiWnpzVamyZRGD7cPT5cfXF9inLOaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="faJG/dmy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4962606DA7C;
	Mon, 21 Dec 2026 17:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faJG/dmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD871F000D9;
	Mon, 21 Dec 2026 17:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873595;
	bh=GElrI1zUj8RGUBOAs9LMjI0U9TNqgFttY1AAJYXwEc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=faJG/dmy0InwlK1klpFa5ZUaJCEfluCIHn0EC2yFBM5Jhnas2iQk4cQA3ifBfsj2k
	 sHyoSFjB0b/I8wloUPbEvONMvOT0atAttry1Bugal5yQTtuIKZbA9+7llxLel/8TAO
	 KRY0JMsBCuxH3i7ps6oQ1/S2xXD25SnaFRJbvM3P7FdSbU8BT9O5rusV1BMY+UjVZc
	 MwVB8MH7fuYq/+ESTnGtbKEFwLW/VPEsNfnsTt3TV3iAjA2thg8320xkmhsLI++8N/
	 mcX/2Py4sw1oV9sGJKR+d/6ZqnSUzEpzLlTGUktvlazhQ0OiogQSfQAd07TaZfFHL2
	 VERtaKJO/2bcw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dimitri Daskalakis <daskald@meta.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests: drv-net: remove duplicate functions in hds.py
Date: Mon, 21 Dec 2026 11:52:09 -0500
Message-ID: <20261221171316.1184659-214-sashal@kernel.org>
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

From: Dimitri Daskalakis <daskald@meta.com>

[ Upstream commit 3661253d2253b92d30e3734aa46e5ad41df7043d ]

There were duplicate definitions of the enabled_set_xdp and set_xdp
test methods. The two enabled_set_xdp copies were identical apart from
a comment and whitespace.

The set_xdp copies differed by a reset of the hds configuration.
commit ee3ae27721fb ("selftests: drv-net: hds: restore hds settings")
introduced the config reset, but this was shadowed by the copy.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Link: https://patch.msgid.link/20260911224255.3675903-1-dimitri.daskalakis1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `3661253d2253` to the checked-out v7.3.6 tree.** The active
`set_xdp()` can change a NIC’s TCP header/data split (HDS) setting and
finish without restoring it. The candidate removes the duplicate
definition that bypasses cleanup. It applies without adjustment. In a
model using the local `ice` driver’s HDS semantics, the current test
left HDS disabled after starting with it enabled. The patched test
restored it after both XDP success and simulated failure. [Local
selftest](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hds.py:213) · [Driver
semantics](/home/sasha/linux-
cve/drivers/net/ethernet/intel/ice/ice_ethtool.c:3224)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests: drv-net`. Action `remove`. The
stated intent is to remove duplicate definitions of two HDS/XDP tests. |
| 1.2 Tags | `Signed-off-by: Dimitri Daskalakis <daskald@meta.com>`,
`Link: https://patch.msgid.link/20260911224255.3675903-1-
dimitri.daskalakis1@gmail.com`, `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. These are the only trailers. |
| 1.3 Body | The author identifies `ee3ae27721fb` as the change that
added restoration to the first `set_xdp()`. Python binds the name to the
later definition, so that restoration never runs. The message gives no
affected version, crash trace, or hardware test result. |
| 1.4 Hidden fix | Removing the duplicate `set_xdp()` changes the NIC
state that the test leaves behind. Removing the duplicate
`enabled_set_xdp()` preserves its behavior. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/drivers/net/hds.py`. One deletion hunk, **0
additions and 29 deletions**. It removes the later definitions of
`set_xdp()` and `enabled_set_xdp()`. |
| 2.2 Before and after | When the device reports `enabled`, both
versions of `set_xdp()` request `unknown` before exercising XDP. The
surviving version first calls `_defer_reset_hds()` to snapshot the
reported settings and queue restoration. Both copies of
`enabled_set_xdp()` have identical executable Python syntax. |
| 2.3 Mechanism | This is a test-isolation bug. The runner invokes the
later definition, which discards the opportunity to save the pre-test
state. A subsequent test can therefore start with HDS in a different
state. |
| 2.4 Quality | The deletion restores the existing cleanup path without
changing test registration, the XDP operations, or kernel code. The
helper works from driver-reported state, which can differ from the
configured policy. Its restoration is therefore best-effort. [Reset
helper](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hds.py:64) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `29b036be1b0b` introduced both pairs of definitions. It
first appears in v6.14-rc5. `ee3ae27721fb` later added the reset call to
the first copy only. Both commits are ancestors of the checked-out
`HEAD`. |
| 3.2 Referenced fix | There is no `Fixes:` trailer. I followed the
commit named in the body. `ee3ae27721fb` explicitly explains that
residual HDS settings could cause later tests to pass or fail
incorrectly. It is present by v6.18-rc1. [Original restoration patch](ht
tps://patch.msgid.link/20250825175939.2249165-1-kuba@kernel.org) |
| 3.3 File history | The only local change to `hds.py` after
`ee3ae27721fb` was `b615879dbfea`, which changed the `random` import.
The duplicate definitions survived it. |
| 3.4 Author | Dimitri Daskalakis is a recurring driver-selftest
contributor. The scoped history includes fixes for RSS test flakiness
(`690043b95c18`) and error calculation (`f85db97bc5d4`). Jakub Kicinski,
the final signatory, is a listed maintainer for this directory.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:18896) |
| 3.5 Dependencies | The functional prerequisite is the earlier
definition containing `_defer_reset_hds()`, together with its helper.
Both exist locally. The deletion stands alone. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the exact patch ID. It found one
revision, a standalone `[PATCH net-next]` posted September 11, 2026. The
thread contains the submission and a Patchwork bot reply. It records no
objection, requested revision, test result, or reviewer nomination for
stable. [Original
submission](https://lists.openwall.net/netdev/2026/09/11/444) |
| 4.2 Recipients | `b4 dig -w` identified David S. Miller, Andrew Lunn,
Eric Dumazet, Jakub Kicinski, Paolo Abeni, Shuah Khan, `netdev`, and
`linux-kselftest`. The thread supplies no individual `Reviewed-by` or
`Tested-by` endorsement. |
| 4.3 Bug report | The commit link leads to the patch. A netdev search
for `shadowed` and `set_xdp` returned the same two messages. I found no
independent incident report or affected-user count. |
| 4.4 Related work | A later series addresses a limitation of
`_hds_reset()` on drivers that report effective state and a separate
missing reset in `ioctl_set_xdp()`. Its first patch starts from this
candidate’s resulting file blob. Those are follow-ups, and this
candidate has independent value for `set_xdp()`. [Later series](https://
lore.kernel.org/netdev/20261106031208.465456-1-
dimitri.daskalakis1@gmail.com/) |
| 4.5 Stable discussion | A direct stable-archive subject search found
the earlier HDS restoration patch. Searches for this candidate’s subject
and for `hds.py` with `shadowed` returned no messages. I found no
stable-specific technical objection or nomination for this candidate. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The two affected names are `set_xdp()` and
`enabled_set_xdp()`. Both remain registered after the deletion. |
| 5.2 Callers | `hds.py` is listed in the driver-selftest Makefile. Its
`main()` passes each function once to `ksft_run()`. The runner calls
them as userspace test cases. [Registration](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hds.py:310) |
| 5.3 Callees | `set_xdp()` reads HDS through ethtool netlink,
conditionally changes it, and calls `_xdp_onoff()` to attach and detach
the dummy XDP program. The surviving copy queues `_hds_reset()` before
the change. `enabled_set_xdp()` sets HDS to enabled, queues a reset to
`unknown`, and expects XDP installation to fail. |
| 5.4 Reachability | Running the selftest on a device reporting HDS
`enabled` reaches the affected branch. `ksft_run()` flushes deferred
callbacks after each case, including after a caught exception. The ring-
setting operation requires `CAP_NET_ADMIN` in the relevant namespace.
[Runner](/home/sasha/linux-
cve/tools/testing/selftests/net/lib/py/ksft.py:418) · [Ethtool
permission](/home/sasha/linux-cve/net/ethtool/netlink.c:1287) |
| 5.5 Similar patterns | Other HDS tests already call
`_defer_reset_hds()`. The local `ioctl_set_xdp()` also requests
`unknown` without saving state. It is a distinct test and is the subject
of the later follow-up. [Sibling test](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hds.py:280) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The local file has `set_xdp()` definitions at lines 213
and 243. The first contains the reset at line 220. The active second
definition omits it. [Active definition](/home/sasha/linux-
cve/tools/testing/selftests/drivers/net/hds.py:243) |
| 6.2 Application | The working file and `HEAD` both hash to
`c4fe049e9baaa…`, the candidate’s exact preimage. `git apply --check
--verbose` succeeded. |
| 6.3 Equivalent fix | The path-limited history and the active function
body show that the earlier restoration is present but still shadowed.
The before-and-after execution confirmed the difference. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in runtime scope. This is a
networking driver selftest. Its practical significance is that it writes
settings on the interface under test. |
| 7.2 Activity | The latest 20 local commits under
`tools/testing/selftests/drivers/net` include work on PSP, netdevsim,
ethtool statistics, and traffic scheduling. The affected file itself has
only seven commits in the local path history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Operators and CI systems running this driver
selftest on an HDS-capable interface. |
| 8.2 Trigger | The device reports `enabled`, and the test successfully
requests `unknown`. The omission is deterministic and requires no race.
Whether the effective setting changes depends on the driver. |
| 8.3 Severity | **MEDIUM for test reliability and device
configuration.** The local `ice` driver treats `unknown` as header
splitting off. In a model of that behavior, the unpatched test left an
initially enabled interface disabled on both success and failure. The
candidate restored the enabled state in both cases. No physical-NIC run
was performed. |
| 8.4 Trade-off | **Moderate, targeted benefit and low regression
risk.** A test can otherwise pass while leaving a NIC setting changed.
The patch corrects that side effect using an existing helper and removes
only duplicate code. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence balance | In favor are a verified state change, a working
cleanup path, exact local applicability, and deletion-only scope. The
limits are the narrow test population, driver-dependent readback, and
the absence of physical-NIC validation or an independent incident count.
|
| 9.2 Stable rules | **1. Correct and tested — PASS.** Executed both
versions with the real deferred-cleanup framework and modeled NIC
operations. **2. Real bug — PASS.** The active test can leave HDS
changed. **3. Important issue — PASS.** Persistent device state can
invalidate subsequent test results. **4. Contained — PASS.** One file,
29 deletions. **5. No new feature or API — PASS.** Existing test names
and operations are retained. **6. Applies locally — PASS.** Exact
preimage and successful dry run. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | No exception is needed. This qualifies as a functional
selftest fix. |
| 9.4 Decision basis | The checked-out tree has both the bug and its
prerequisite. Removing the shadowing definition restores the intended
per-test cleanup without a backport adjustment. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, and Makefile
version fields. A path-limited subject search located `3661253d2253`.
`git show` confirmed its message and trailers. The matching project
directory had no memory index. |
| 2 | Read the complete Git diff, `--numstat`, and both local function
bodies. Python syntax-tree comparison confirmed the two
`enabled_set_xdp()` definitions are equivalent and that the candidate
retains the first copy of each function. |
| 3 | Ran line-limited `git blame`, inspected `29b036be1b0b`,
`ee3ae27721fb`, and `b615879dbfea`, and checked release boundaries with
`git merge-base --is-ancestor`. File-, function-, and author-scoped logs
established the history and prerequisites. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, read both thread messages,
queried netdev and stable with `lei`, and read the later series. Direct
web fetches of lore failed, and initial sandbox and mailbox operations
hit `/tmp` inode exhaustion. The Git reads, thread retrieval, and
archive searches subsequently completed. |
| 5 | Semcode was unavailable. Used `git grep`, the selftest Makefile,
`hds.py`, the Python runner and `defer` implementation, and the ethtool
and generic-netlink permission checks to verify registration, call
paths, teardown, and privileges. |
| 6 | Compared the working-file and `HEAD` blob IDs with the candidate
preimage, checked scoped history for another fix, and ran `git apply
--check --verbose`. The target file matched `HEAD` after verification. |
| 7 | Checked `MAINTAINERS`, the latest 20 driver-selftest commits, and
the complete local `hds.py` history for ownership, activity, and scope.
|
| 8 | Ran 12 combinations across both blobs, three modeled starting
modes, and XDP success or failure. Then ran four cases using `ice`-style
readback. With HDS initially enabled, the latter ended **disabled
before** and **enabled after** on both paths. Physical-hardware behavior
and incident frequency remain unverified. |
| 9 | Compared the measured scope, functional results, upstream
ancestry, and local apply check with the checked-out stable rules. |

**YES**

 tools/testing/selftests/drivers/net/hds.py | 29 ----------------------
 1 file changed, 29 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hds.py b/tools/testing/selftests/drivers/net/hds.py
index c4fe049e9baaa..606e26d75951f 100755
--- a/tools/testing/selftests/drivers/net/hds.py
+++ b/tools/testing/selftests/drivers/net/hds.py
@@ -240,35 +240,6 @@ def enabled_set_xdp(cfg, netnl) -> None:
         _xdp_onoff(cfg)
 
 
-def set_xdp(cfg, netnl) -> None:
-    """
-    Enable single-buffer XDP on the device.
-    When HDS is in "auto" / UNKNOWN mode, XDP installation should work.
-    """
-    mode = _get_hds_mode(cfg, netnl)
-    if mode == 'enabled':
-        netnl.rings_set({'header': {'dev-index': cfg.ifindex},
-                         'tcp-data-split': 'unknown'})
-
-    _xdp_onoff(cfg)
-
-
-def enabled_set_xdp(cfg, netnl) -> None:
-    """
-    Enable single-buffer XDP on the device.
-    When HDS is in "enabled" mode, XDP installation should not work.
-    """
-    _get_hds_mode(cfg, netnl)  # Trigger skip if not supported
-
-    netnl.rings_set({'header': {'dev-index': cfg.ifindex},
-                     'tcp-data-split': 'enabled'})
-    defer(netnl.rings_set, {'header': {'dev-index': cfg.ifindex},
-                            'tcp-data-split': 'unknown'})
-
-    with ksft_raises(CmdExitFailure) as e:
-        _xdp_onoff(cfg)
-
-
 def ioctl(cfg, netnl) -> None:
     mode1 = _get_hds_mode(cfg, netnl)
     _ioctl_ringparam_modify(cfg, netnl)
-- 
2.53.0

