Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874628;
	b=eG6l/FUjdOC7WuDN+tyq4RAeQFblIm1YjfgvlDDhbaV8KIKKOby5Ar9pESL8l/cz0U0k
	 RhlG4KVNZCqyea7GueJXa8nh/n1PBKyZEMowe5hXeyinD5ylxJ4CCaPK6tNpkmquvf3yc
	 4rfzfSg6m5L68/FI5iPE6HufWL5Oq2cKukNZgc3JF75ZYaFQ15RQQppnOm0GaxY9pRMbf
	 gzG775oAcAEl9WGWm/rCyRooVugIsBlUTYCu4wojiSFH3nLBPZra3+GhII87Fa3pxtAQG
	 D7E0/Xdh48fpjFXlOXcaO110KULVhTf4lqFBBVALoFXGcM4Jbdy8h0gc3lWPUNBhhHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nesh64qXmek9udXh6tuwLltSO+fSmNGCfxQHG0Ivgcw=;
	b=p+JteivZy5lsMh5aD+tu+QTyIcx43XFLfkZzSporhV8hXUM7/0mnx/qu5A2XCT+Z0WnW
	 RlBC5wnOOpW+onTpyCZtNjA4/hEn8ipBap/oo5PjO7bevAHOMggSs+F6TG9b51jNaRP5U
	 RzAP1ZNK4tAjgZZPKycs9xyMqLKNMbB7UYGRA77ge/AQ/fgrIAa5+Fe0l8fgVYHF/8jHz
	 6UZNOZk2QsC0aVlQZJ76vB4kk5jFApIAPEHDey/BpOEm9QMM7DiNov/UdC8KHgwLGKn4u
	 e2qrF+GskvyNuZQe7+9C54PBl5+y0UrOAIrqHxFAlRFojW4UJyuPGxZiF2wToABEU7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVFX101I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBB460B139B;
	Mon, 21 Dec 2026 17:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVFX101I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACBD31F000D9;
	Mon, 21 Dec 2026 17:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874627;
	bh=nesh64qXmek9udXh6tuwLltSO+fSmNGCfxQHG0Ivgcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RVFX101Izp62AIXj2oZ6ufw5hrqdOBVr+NVZxQso9Vkvo51KC3YtsfCen1pWATyPB
	 iBIE9sravOSlzfvxEAbkHvyd0lgsBf+KE5IZOFB8F7LH8D4IoSeMvwjsVFMqYcCJzR
	 QnQkxIY8kBqsE4xU+VdbtWw2/KLj2wFcvQhWtCwVttFKWD00yM3h9bSHVHwGusOOqG
	 5Bu21ZVGoXL+LmZdSM2aW54o46fGzYXeIn9sLQbf76KvhKjDSRjf5hYRWhf5zIQMIH
	 LyYfX/FvILwxWsYA/8q6EbVjfYKdBS10y3onDYbhEpQnh5iTVDKKi6SgC6ygMx7nb0
	 djJwblhbZMiXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Maxim Skokov <skokovmaksimevg@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Cover test_run csum validation after bpf_skb_change_tail()
Date: Mon, 21 Dec 2026 12:01:27 -0500
Message-ID: <20261221171316.1184659-772-sashal@kernel.org>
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

From: Maxim Skokov <skokovmaksimevg@gmail.com>

[ Upstream commit 2e6be13e8ca42348ca9c68544f014f29cc677894 ]

Add BPF_F_TEST_SKB_CHECKSUM_COMPLETE tests for tc programs that move the
skb out of CHECKSUM_COMPLETE with bpf_skb_change_tail():

- change_tail_trim trims the last 4 bytes of pkt_v4. They hold the
  non-zero tcp.urg_ptr, so the stale skb->csum no longer matches the
  packet.
- change_tail_grow_write appends 4 zero bytes, which on their own do
  not change the sum, and then writes a byte with BPF_F_RECOMPUTE_CSUM.
  That write can no longer update skb->csum.

Both return -EBADMSG without the preceding test_run fix and pass with
it.

Also add store_no_recompute as a negative test. It writes a byte
without BPF_F_RECOMPUTE_CSUM, so the skb stays CHECKSUM_COMPLETE with a
stale skb->csum, and test_run must keep returning -EBADMSG. This checks
that the validation still runs for CHECKSUM_COMPLETE skbs. The passing
case, a CHECKSUM_COMPLETE skb whose checksum is updated correctly, is
already covered by test_skb_pkt_end.

Signed-off-by: Maxim Skokov <skokovmaksimevg@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261009174755.22026-3-skokovmaksimevg@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests/bpf: Cover test_run csum validation after
bpf_skb_change_tail()

**Recommendation: YES.** This commit only adds tests. The kernel fix it
tests is already in this 7.3.6 tree, the two test files are new so the
patch applies cleanly, and it carries no runtime risk.

### Phase 1: Commit message
- **1.1 Subject.** Prefix `selftests/bpf`, verb "Cover". It adds tests
  for the checksum check that `bpf_prog_test_run` does under
  `BPF_F_TEST_SKB_CHECKSUM_COMPLETE`.
- **1.2 Tags.** SoB from the author (Maxim Skokov) and from Alexei
  Starovoitov, the BPF maintainer. The Link is patch 2 of the series
  (`...22026-3-...`); patch 1 is `...22026-2-...`. There is no Fixes:,
  Reported-by: or Cc: stable.
- **1.3 Body.** It adds three subtests:
  - `change_tail_trim` and `change_tail_grow_write` return -EBADMSG
    without "the preceding test_run fix" and pass with it.
  - `store_no_recompute` is a negative test: the check must still fire
    when the skb stays CHECKSUM_COMPLETE but `skb->csum` is stale.
- **1.4 Hidden fix?** No. It is test coverage only, the companion to a
  kernel fix.

### Phase 2: Diff
- **2.1** Two new files: `prog_tests/skb_csum_complete.c` (+39) and
  `progs/skb_csum_complete.c` (+46). Nothing existing changes.
- **2.2–2.3** The BPF programs use the existing helpers
  `bpf_skb_change_tail` and `bpf_skb_store_bytes`. The runner uses the
  existing `pkt_v4` and the existing `BPF_F_TEST_SKB_CHECKSUM_COMPLETE`
  flag. No kernel code is touched.
- **2.4** Zero runtime risk. The only failure mode would be a failing
  test in this tree, and the fix that makes it pass is present (Phase
  3).

### Phase 3: Git history
- **3.1/3.2** No Fixes: tag of its own. The companion fix is
  80a72fea12e77 "bpf: test_run: Fix false -EBADMSG after skb leaves
  CHECKSUM_COMPLETE" (upstream 36edb1c7738d). It is in this tree's
  `net/bpf/test_run.c` history, and that fix carries `Fixes:
  a3cfe84cca28`.
- **3.3** This is patch 2 of a two-patch series. Patch 1 is already
  here, so nothing else is needed.
- **3.4** The author also wrote the fix, and the patch was applied by
  the BPF maintainer.
- **3.5** Dependencies are the flag (present at
  `include/uapi/linux/bpf.h:1486`), `pkt_v4` (present at
  `network_helpers.h:56`) and the test_run fix (present). It stands
  alone otherwise.

### Phase 4: Mailing list
I did not run b4 dig or fetch lore. Series membership comes from the
Link msgid numbering (-2 is the fix, -3 is this test). Review
discussion: UNVERIFIED.

### Phase 5: Semantics
Only selftest code is involved. The kernel path it exercises is
`bpf_prog_test_run_skb()`, where the post-run check is at about
`net/bpf/test_run.c:1245`. That function is reachable through the
BPF_PROG_TEST_RUN syscall.

### Phase 6: This tree
- **6.1** The tree is v7.3.6. The fix under test is present and the test
  files are not.
- **6.2** New files, so it applies cleanly.
- **6.3** No equivalent test exists in the tree.

### Phase 7: Subsystem
BPF selftests. The subsystem is active, and stable trees routinely take
selftests that go with backported fixes.

### Phase 8: Impact and risk
- **Benefit:** a regression test for a fix that was backported to this
  tree. It stops that fix from silently regressing in later stable
  updates.
- **Risk:** none at runtime. It only affects the bpf selftest build and
  run.

### Phase 9: Synthesis
- **For:** it is the companion test to a fix already in 7.3.6. The patch
  is small, self-contained and new-file-only, and the BPF maintainer
  applied it.
- **Against:** it fixes no kernel bug by itself.
- **Stable rules:**
  1. Correct: PASS
  2. Real bug: PASS (it validates a real fix)
  3. Important: PASS (support material for an included fix)
  4. Small: PASS
  5. No new features: PASS
  6. Applies: PASS
- **Exception category:** selftest that accompanies a backported fix.

### Verification
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git log -- net/bpf/test_run.c` shows 80a72fea12e77
  (upstream 36edb1c7738d), the preceding fix, in the tree.
- [Phase 3] `git grep BPF_F_TEST_SKB_CHECKSUM_COMPLETE` finds the flag
  in the uapi header and in test_run.c.
- [Phase 6] Neither `skb_csum_complete.c` test file exists, so the patch
  is a clean new-file apply.
- [Phase 3] `network_helpers.h` declares `pkt_v4`.
- UNVERIFIED: lore review thread (b4 dig not run). I did not build or
  run the selftest in this tree.

**YES**

 .../bpf/prog_tests/skb_csum_complete.c        | 39 ++++++++++++++++
 .../selftests/bpf/progs/skb_csum_complete.c   | 46 +++++++++++++++++++
 2 files changed, 85 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c
 create mode 100644 tools/testing/selftests/bpf/progs/skb_csum_complete.c

diff --git a/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c b/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c
new file mode 100644
index 0000000000000..919f24dbacd3d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/skb_csum_complete.c
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <network_helpers.h>
+#include "skb_csum_complete.skel.h"
+
+static void run(struct bpf_program *prog, int expected_err)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, topts,
+		.data_in = &pkt_v4,
+		.data_size_in = sizeof(pkt_v4),
+		.repeat = 1,
+		.flags = BPF_F_TEST_SKB_CHECKSUM_COMPLETE,
+	);
+	int err;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &topts);
+	if (!ASSERT_EQ(err, expected_err, "test_run"))
+		return;
+	if (!expected_err)
+		ASSERT_EQ(topts.retval, 0, "retval");
+}
+
+void test_skb_csum_complete(void)
+{
+	struct skb_csum_complete *skel;
+
+	skel = skb_csum_complete__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
+		return;
+
+	if (test__start_subtest("change_tail_trim"))
+		run(skel->progs.change_tail_trim, 0);
+	if (test__start_subtest("change_tail_grow_write"))
+		run(skel->progs.change_tail_grow_write, 0);
+	if (test__start_subtest("store_no_recompute"))
+		run(skel->progs.store_no_recompute, -EBADMSG);
+
+	skb_csum_complete__destroy(skel);
+}
diff --git a/tools/testing/selftests/bpf/progs/skb_csum_complete.c b/tools/testing/selftests/bpf/progs/skb_csum_complete.c
new file mode 100644
index 0000000000000..644731a12dc87
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/skb_csum_complete.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+
+SEC("tc")
+int change_tail_trim(struct __sk_buff *skb)
+{
+	/*
+	 * Drops CHECKSUM_COMPLETE. skb->csum still covers the trimmed bytes,
+	 * which hold the non-zero tcp.urg_ptr of pkt_v4, so it no longer
+	 * matches the packet.
+	 */
+	if (bpf_skb_change_tail(skb, skb->len - 4, 0))
+		return 1;
+	return 0;
+}
+
+SEC("tc")
+int change_tail_grow_write(struct __sk_buff *skb)
+{
+	__u8 val = 0xab;
+
+	/*
+	 * Drops CHECKSUM_COMPLETE. The new bytes are zero and do not change
+	 * the sum, but the write below can no longer update skb->csum.
+	 */
+	if (bpf_skb_change_tail(skb, skb->len + 4, 0))
+		return 1;
+	if (bpf_skb_store_bytes(skb, skb->len - 1, &val, sizeof(val),
+				BPF_F_RECOMPUTE_CSUM))
+		return 2;
+	return 0;
+}
+
+SEC("tc")
+int store_no_recompute(struct __sk_buff *skb)
+{
+	__u8 val = 0xab;
+
+	/* skb stays CHECKSUM_COMPLETE, but skb->csum is not updated. */
+	if (bpf_skb_store_bytes(skb, skb->len - 1, &val, sizeof(val), 0))
+		return 1;
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.53.0

