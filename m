Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875292;
	b=KzlsdHpTYJk5MEjtBkZuD2Gv1UybYRciCvh1bgLWEDFOEnMm7i6I5dQ887hsJRRsCgTU
	 qxpLyqM21qceEUikTQhmKeIGHl7yQYQooBAz/GaOjbq1138gnHa2Wtq3b5GS1eZuG/zjd
	 CDUAf1Rp7kWNx92VVXMkk+4Z8117XoqK1fPMaayUsrl8KJNdEbt8q/D3OvkceQr0unbly
	 N2InCCEQMrhR+Gzxw9kFsq6UXATwxXmTTImKnAWV7lLsIrqIb+8mQW96k7g5zDrLut56C
	 QAz8jciLpfPww0g7lY2ULTPbdBmIX8Y5jwUtHNu1aYxNcco9+P6OMXey6wDTf493eag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=cRbK79lSDrFnyMCjX6ljL4vXBGv4C8P/Zi4HT88fcIg=;
	b=l+VIC4xFu+Meb3wSZeNxHUhatyrEwfoD/e5Wbl8Yh3aJUoVWlGedQxuAoU3jMvp0Xtyq
	 icqCSqqT5i+y47noldpkjsmWxg3F+VSn3jSZZa5qO1L0bNOiRYWPVwwcBuQxAYO4+Vy+8
	 SttRrc/bRjIb64tPlazZ0ae8xXj7x3kmJHbJJxBUbqHGONcTYm3sisN0r8UvzAHX/ApQu
	 ++YyuhT89cUKSJRHT2M0CWvZ4Sm6NbwnXygknlZjYEHivf4KRoqelIjAdFJmhqkZEs13P
	 Wbnxw/Z2tYo7nWpG7Mt3RGWlC+X0M4wPy0+v9YIto7EPYyG8Mz2bLlb4lh+Y6ZCMilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lQ/HT+vq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70196074F9E;
	Mon, 21 Dec 2026 17:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQ/HT+vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFC6B1F000D9;
	Mon, 21 Dec 2026 17:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875292;
	bh=cRbK79lSDrFnyMCjX6ljL4vXBGv4C8P/Zi4HT88fcIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQ/HT+vqXq1tJ5GapgkpZQpR1qc5DplSEEIG7Y7GxboCOOhgfgnZ1T87WSIuwDK0n
	 xo5jwQLgBEZsES3uFxUkJVwVIzCygWkRY5OE06NU9HxZIL/7FfhPN4Qnmlark/x9SZ
	 K418pLugyTTH89nc4pPu3i7Jo3SBTJTh+6OLuKiIl0zGvJkuaaPx6+bWab8sEGmpnx
	 tABuacn8hAoR2RmBCfqlZ/jBMe033GZIwKaW39FJe4QRlReSsxzFmdRMF/zr+LPNYT
	 zXdJgBlBlquU8FF3g5aYA1lzk4xGJKFXcGzCulxCgoiJHotNcOaKurJTdxtLDPuXSR
	 gmih2oTo/E61w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hannes Laimer <h.laimer@proxmox.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Petr Machata <petrm@nvidia.com>,
	Gabriel Goller <g.goller@proxmox.com>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests: forwarding: vxlan_reserved: add gbp changelink test
Date: Mon, 21 Dec 2026 12:07:34 -0500
Message-ID: <20261221171316.1184659-1139-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Hannes Laimer <h.laimer@proxmox.com>

[ Upstream commit e7cb2f638f7e4f5f95ca7956566de70e5e915ba3 ]

On a device created with gbp, run the reserved bit probes before and
after an unrelated changelink. Check that what the device accepts has
not changed.

Signed-off-by: Hannes Laimer <h.laimer@proxmox.com>
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>
Reviewed-by: Petr Machata <petrm@nvidia.com>
Link: https://patch.msgid.link/20261023-b4-vxlan-changelink-gbp-v1-2-f0d13951c09b@proxmox.com
Tested-by: Gabriel Goller <g.goller@proxmox.com>
Reviewed-by: Gabriel Goller <g.goller@proxmox.com>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Applying the analysis checklist to this tree:

**Phase 1: Commit message**
- Subject: `selftests: forwarding: vxlan_reserved:`, verb "add". It adds
  a regression test for a GBP changelink case.
- Tags: three Reviewed-by on the original posting (Nikolay Aleksandrov,
  Petr Machata, who wrote `vxlan_reserved.sh`), and Gabriel Goller and
  Hangbin Liu added Tested-by/Reviewed-by later. Signed off by Paolo
  Abeni (net maintainer). Link: is patch 2/2 of series `b4-vxlan-
  changelink-gbp-v1`. No Fixes:, Reported-by or Cc: stable, which is
  expected for a test.
- Body: the test creates a vxlan device with `gbp` and runs the
  reserved-bit probes before and after an unrelated `ip link set ...
  ageing 300`. It checks that the set of accepted bits does not change.
- Hidden bug fix? No. This is test-only. The bug fix is patch 1/2.

**Phase 2: Diff**
- One file, +15/-0: one new entry in `ALL_TESTS`, plus new
  `gbp_changelink_test_do()` and `gbp_changelink_test()`.
- No kernel code changes, so runtime risk is zero. It reuses the
  existing helpers `vxlan_device_add`, `__default_test_do` and
  `in_defer_scope`.
- The test expects 25 unreserved bits for GBP. That matches this tree's
  `VXLAN_GBP_USED_BITS = VXLAN_HF_GBP | 0xFFFFFF` (1 + 24 bits) in
  `include/net/vxlan.h:114`.

**Phase 3: Git history**
- Companion fix: e3a629477d52a, "vxlan: keep reserved_bits across
  changelink". It has `Fixes: e4f8647767cf ("vxlan: Track reserved bits
  explicitly as part of the configuration")`, and e4f8647767cf is in
  this tree.
- That fix is **already in v7.3.6** as 4ce635a28e1ea (`[ Upstream commit
  e3a629477d52a ]`). The `} else if (!changelink) {` change is present
  at `drivers/net/vxlan/vxlan_core.c:4361`.
- The local `vxlan_reserved.sh` history goes back to d84b5dccf3ebd,
  which added the reserved_bits selftest, and includes the later adf_*
  renames. Comparing this file between HEAD and mainline, the only
  difference is this 15-line commit.
- The author (Proxmox) is not the subsystem maintainer. The test was
  reviewed by the original test author (Petr Machata).

**Phase 4: Mailing list**
- `b4 dig` found `[PATCH net 2/2]` in the thread "[PATCH net 0/2] vxlan:
  keep reserved_bits on changelink" (10 messages). It was sent to the
  `net` fixes tree, not net-next, as a regression test for the fix. The
  thread has review tags and no objections. Nobody in it nominated it
  for stable.

**Phase 5: Code semantics**
- Not applicable beyond the helper check: no kernel functions are
  touched. Everything the test calls exists locally: `in_defer_scope`
  (`net/lib/sh/defer.sh:119`), `adf_ip_link_add` (`net/lib.sh:582`),
  `tc_rule_stats_get` (`net/lib.sh:309`) and `link_stats_get`
  (`forwarding/lib.sh:947`). The `lib.sh` differences from mainline
  (`log_test_expected` and others) are not used by this test.

**Phase 6: Local tree**
- This tree is v7.3.6. Both the buggy code and its fix are present.
- `git apply --check` passes, so the patch applies cleanly.

**Phase 7: Subsystem**
- kselftest for net/forwarding (vxlan). It has no runtime effect on
  users. It matters to CI and to anyone validating stable kernels.

**Phase 8: Impact and risk**
- Benefit: this tree already carries the vxlan fix, and nothing here
  tests it. Without this test, a later stable change could bring the
  regression back unnoticed: GBP packets silently dropped after any
  changelink. This was a real user-hit bug (ifupdown2).
- Risk: none for the kernel. The only possible downside is a test
  failure, and the bit count matches this tree's code.

**Phase 9: Synthesis**
- For: it is the selftest half of a 2-patch `net` fix series whose fix
  is already in this tree; it applies cleanly; it changes only test
  code; it was reviewed by the test's author.
- Against: it does not fix a kernel bug by itself.
- Stable rules: (1) correct and tested: PASS (Tested-by, multiple
  reviews). (2) Real bug: PASS indirectly, since it covers a real user-
  hit bug whose fix is in this tree. (3) Important: PASS for the bug it
  covers (silent packet drops). The test itself is not a fix. (4) Small:
  PASS (+15 lines). (5) No new features or APIs: PASS. (6) Applies:
  PASS.
- Exception category: none formally. Stable trees routinely take a
  selftest that goes with a backported fix.

**Verification**
- [Phase 1] Read the commit tags and body for e7cb2f638f7e4 on
  origin/master (v7.4-rc5).
- [Phase 2] Diff is +15 in one shell script. Confirmed
  `VXLAN_GBP_USED_BITS` in `include/net/vxlan.h:114` gives 25 bits,
  matching the test's expected count.
- [Phase 3] `git merge-base --is-ancestor e4f8647767cf HEAD` succeeded,
  so the Fixes target is in the tree. 4ce635a28e1ea is the 7.3.y
  backport of e3a629477d52a, and the `else if (!changelink)` change is
  at `vxlan_core.c:4361`.
- [Phase 3] Comparing `vxlan_reserved.sh` between HEAD and origin/master
  shows only this commit's +15 lines.
- [Phase 4] `b4 dig -c e7cb2f638f7e4` found the series `[PATCH net 0/2]
  vxlan: keep reserved_bits on changelink`. The saved mbox has 10
  messages and none mention stable.
- [Phase 5] Grepped for each helper the test calls; all exist in the
  local `lib.sh`, `forwarding/lib.sh` and `lib/sh/defer.sh`.
- [Phase 6] `git describe HEAD` returns v7.3.6. `git format-patch | git
  apply --check` succeeds.
- UNVERIFIED: I did not run the selftest on a 7.3.6 kernel.

This test-only commit is the regression test for a vxlan fix that is
already in this 7.3.6 tree. It applies cleanly, uses only helpers that
exist here, its expected bit count matches this tree's code, and it
cannot affect the running kernel.

**YES**

 .../selftests/net/forwarding/vxlan_reserved.sh    | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/vxlan_reserved.sh b/tools/testing/selftests/net/forwarding/vxlan_reserved.sh
index 7098451237271..0ce264cc57f82 100755
--- a/tools/testing/selftests/net/forwarding/vxlan_reserved.sh
+++ b/tools/testing/selftests/net/forwarding/vxlan_reserved.sh
@@ -40,6 +40,7 @@
 	reserved_31_test
 	reserved_56_test
 	reserved_63_test
+	gbp_changelink_test
     "}
 
 NUM_NETIFS=4
@@ -338,6 +339,20 @@ reserved_63_test()
 	    reserved_test 63
 }
 
+gbp_changelink_test_do()
+{
+	vxlan_device_add gbp
+	__default_test_do 25 "gbp"
+	ip link set dev vx1 type vxlan ageing 300
+	__default_test_do 25 "gbp after changelink"
+}
+
+gbp_changelink_test()
+{
+	in_defer_scope \
+	    gbp_changelink_test_do
+}
+
 trap cleanup EXIT
 
 setup_prepare
-- 
2.53.0

