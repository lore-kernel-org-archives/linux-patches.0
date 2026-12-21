Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873306;
	b=XnMytNJsroQeAWs4Uv8hCmmD2BOMjnQiAeyMMpG4nM20DX2uAsLuj+yWAinQ2McLTfAR
	 P3/qR+avMvUClR5rp5skaaUB/Ncq9at4vKPZbxb/U2E+JTm9EyV8XrFhmDdOMbcyWqd86
	 vOcCDjJEZ5pjIV5IBicPHDXpEDXM10T/wkR/Ifp5x++bw3npeajx3ouoKR0n0xF266gtK
	 pcndJa1p3+d1+gpNtoXFYwH9qOQfvSLxY67YU2kFVf0qDrK0CskH9x2vB+lt8TiC3sv3B
	 SVwHALHcyXjgR5bfAEI0T2R57uiUBbOpQo1ravW1GHDSyxQMd3YONaSNQJHkqO6cAiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=tOvv5p8srwtjf4+RIJu3V0mT3fHTvEXCS8r0cXlr1sc=;
	b=xcKwUTEGGGl0p4Q0ATPN0RjINWTdAu8v7hrzdYZNPpqQE08z+s9UC8XA7kfGLgBrMIw7
	 YlLQZF95+7JHCHfN7rGstkJ5XdPr8DS0bP8L8G4uLHrHkKEZ/zNSngGmZ0QozIpX1HGDO
	 nYHVPPtaNjpNssOTxRxCoJE+SvEcR72akuh9XsymaRDi9wviFclYiS9+pqJdNfLuuAPfE
	 Y6kMRNW1w83MOOhUHWsZb7eG9rZB6LvGI45chW8kO0l6DVLh6rUSNaR2/PXwLjJxBsM9Q
	 sjOvnQgG312MrGPLACb/xF0cW/4vy/nsVEIKu+8cpj1svX3N1+ltoPiishZ7VrNy9zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcmYwKz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A54F606A686;
	Mon, 21 Dec 2026 17:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcmYwKz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FACE1F000DA;
	Mon, 21 Dec 2026 17:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873305;
	bh=tOvv5p8srwtjf4+RIJu3V0mT3fHTvEXCS8r0cXlr1sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QcmYwKz052St1bikMxAeV0GwdAGWMNSg8vel1heeqZN12kYinmJaUyLOTJrdjZTg7
	 jzi6jnBMGE1xb208ZwPzMyqe/HSCVUMdy9qA2CCMnB+YnX/mGJT/rcKxiuRVduS/QU
	 euzNe8EMdXJ95qJAfwFdlHz3Wp8kQX5bX0q1Iisyi6BIaMocD+BW4OhoCzQp9rJ7vq
	 h198ZlLlhWW+Z/9dog0FKO7tmIEQkOPqV+n54h4UI/uoV3ikiSp9CaZ4qHeKTNkAEx
	 UINeyIgRvi4JDJHoBMErA2CzuCrutGoe3Of0cCeU1t0iAntVhv2u+2Zk7XBDhac4aw
	 Q96AxFmiy8IYA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: tc-testing: add duplicate action delete batch test
Date: Mon, 21 Dec 2026 11:49:34 -0500
Message-ID: <20261221171316.1184659-59-sashal@kernel.org>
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

From: Jamal Hadi Salim <jhs@mojatatu.com>

[ Upstream commit 044ad3c90d9d2df2c5cb3325ae17b4e9603a311f ]

tca_action_gd() takes one reference per nested TCA_ACT_TAB entry while
tcf_action_delete() consumes two per slot, so three duplicate
TCA_ACT_INDEX entries in one RTM_DELACTION free the action mid-walk and
the next slot dereferences it.  Assert a duplicate batch is rejected and
the action survives.

Conditions to recreate the bug:
  tc actions add action pass index 1
  tc actions delete action gact index 1 action gact index 1 \
                     action gact index 1

Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/QDISC-K1TH.v1.r3.20261012134653-2@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: "selftests: tc-testing: add duplicate action delete batch
test" (upstream 044ad3c90d9d), checked against the local v7.3.6 tree

### Phase 1: Commit message
- **1.1 Subject:** `selftests: tc-testing:`. The verb is "add". It adds
  a regression test for a duplicate-action RTM_DELACTION batch.
- **1.2 Tags:** SoB from Jamal Hadi Salim (net/sched maintainer). SoB
  from Jakub Kicinski (net maintainer). One Link: to patch.msgid.link.
  There are no Fixes:, Reported-by: or Cc: stable tags, as expected for
  a test patch.
- **1.3 Body:** It describes the kernel bug. `tca_action_gd()` takes one
  reference per TCA_ACT_TAB slot, but `tcf_action_delete()` drops two
  per slot. Three duplicate indices therefore free the action mid-walk,
  and the next slot uses it after free. The test checks that such a
  batch is rejected and that the action survives.
- **1.4 Hidden fix?** No. This is test-only. It is the regression test
  for a UAF fix.

### Phase 2: Diff
- **2.1:** One JSON file, about 33 lines added. It appends test `8135`
  to `tc-tests/actions/batch-delete.json`. No kernel code changes.
- **2.2:** Setup adds `gact pass index 1`. The test deletes index 1
  three times in one batch and expects exit 255. It then expects `index
  1 ref 1 bind 0`.
- **2.3:** This is a test for a refcount/UAF fix (category c/d) and does
  not fix anything itself.
- **2.4:** I traced the expected result against the in-tree fix:
  - Slot 0 takes a reference.
  - Slot 1 finds a duplicate, drops its own reference and returns
    -EINVAL.
  - `tcf_action_put_many()` then drops slot 0's reference.
  - The refcount ends at 1, which matches the pattern.

  There is no runtime risk.

### Phase 3: Git history
- **3.1:** The bug comes from 16af6067392c ("implement reference counted
  action release"). That commit is the Fixes: target of the kernel patch
  and dates from v5.1, so it is in this tree.
- **3.2:** The companion kernel fix f67b3ed1308d is already in 7.3.y as
  d6c2174294977. The duplicate check is present at
  `net/sched/act_api.c:2059-2070`.
- **3.3:** The test's context is the previous entry, from 14c5eb685cdef
  ("test action batch deletion failure cleanup"). That commit is in
  v7.3.
- **3.4:** The author is the tc maintainer. This is patch 2/2 of his
  series, and 1/2 is the fix.
- **3.5:** Its only dependencies are the kernel fix and 14c5eb685cdef,
  and both are present. `git apply --check` succeeds on this tree.

### Phase 4: Mailing list
- **4.1:** I fetched the thread with lei (msgid
  `QDISC-K1TH.v1.r3.20261012134653-2`). It is "[PATCH net 2/2 repost3]",
  posted 2026-10-12.
- **4.2:** The patchwork bot shows Jakub applied both patches to
  netdev/net: 1/2 as f67b3ed1308d and 2/2 as 044ad3c90d9d. It went to
  the net tree, which carries fixes.
- **4.3:** The kernel fix credits Sashiko (gemini) as reporter and
  quotes a refcount underflow / UAF splat.
- **4.4:** The series has two patches. The fix is already backported
  here; this test is the missing half.
- **4.5:** I did not search stable@ separately.

### Phase 5: Code semantics
- `tca_action_gd()` is reached from `tc_ctl_action()` (RTM_DELACTION),
  so the path the test exercises is reachable from userspace netlink.
- The test ID `8135` is not used anywhere else in tc-testing.

### Phase 6: Local tree
- **6.1:** The fix is in this tree, so the test will pass here.
- **6.2:** The patch applies cleanly; `git apply --check` succeeds.
- **6.3:** The test itself is not in the tree yet. The only commit
  touching batch-delete.json is 14c5eb685cdef.

### Phase 7: Subsystem
- net/sched tc-testing selftests. This tree already carries many tc-
  testing regression tests that pair with net/sched fixes.

### Phase 8: Impact and risk
- It affects only people running the tc-testing selftests.
- Benefit: it gives regression coverage in 7.3.y for a UAF fix that has
  already been backported, so a bad future backport to act_api.c would
  be caught.
- Risk: essentially none, since it is a JSON test file only.

### Phase 9: Synthesis
**For:**
- It is the companion test of a fix that is already in this tree.
- It applies cleanly and has no runtime risk.
- It came from the maintainer and went through net.
- Stable routinely takes selftests that go with backported fixes.

**Against:**
- It does not fix a bug by itself.

**Stable rules:**
1. Correct and tested: PASS
2. Real bug: PASS (it tests a real UAF fix)
3. Important: PASS (the bug it covers is a UAF)
4. Small: PASS
5. No new features: PASS
6. Applies to this tree: PASS

**Exception category:** a selftest that accompanies a backported fix.

### Verification
- [Phase 1] Parsed the tags: two SoBs (Jamal, Jakub) and a Link:. No
  Fixes: or Reported-by: on the test itself.
- [Phase 2] Read the diff: one new JSON test, id 8135, about 33 lines.
- [Phase 3] `git describe`: v7.3.6.
- [Phase 3] `git show d6c2174294977`: this is upstream f67b3ed1308d, it
  is in 7.3.y, and its Fixes: target is 16af6067392c.
- [Phase 3] Read `tca_action_gd()` at act_api.c:2028-2093. The duplicate
  rejection and the `tcf_action_put_many()` error path match the
  expected `ref 1 bind 0`.
- [Phase 3] 14c5eb685cdef (the context commit) is an ancestor of v7.3.
- [Phase 4] lei thread: 3 messages. The patchwork-bot reply confirms
  both patches were applied to net, with the test as 044ad3c90d9d.
- [Phase 6] `git apply --check` on the original patch succeeded.
- [Phase 6] `grep '"8135"'` finds no ID collision in tc-testing.
- UNVERIFIED: I did not run tdc.py locally.

**YES**

 .../tc-tests/actions/batch-delete.json        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/actions/batch-delete.json b/tools/testing/selftests/tc-testing/tc-tests/actions/batch-delete.json
index ef7ca4a6775bc..7620e927ae2cd 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/actions/batch-delete.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/actions/batch-delete.json
@@ -111,5 +111,38 @@
                 255
             ]
         ]
+    },
+    {
+        "id": "8135",
+        "name": "Reject duplicate action in a delete batch",
+        "category": [
+            "actions",
+            "gact"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            [
+                "$TC actions flush action gact",
+                0,
+                1,
+                255
+            ],
+            "$TC actions add action pass index 1"
+        ],
+        "cmdUnderTest": "$TC actions del action gact index 1 action gact index 1 action gact index 1",
+        "expExitCode": "255",
+        "verifyCmd": "$TC actions ls action gact",
+        "matchPattern": "total acts 1\\b.*index 1 ref 1 bind 0\\b",
+        "matchCount": "1",
+        "teardown": [
+            [
+                "$TC actions flush action gact",
+                0,
+                1,
+                255
+            ]
+        ]
     }
 ]
-- 
2.53.0

