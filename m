Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874763;
	b=moDjQvQz9vJNa3tL/Xhyvy9hpkvcZCM7pFu0fGTE19HxqhcpHwg1bmiVke/kOvuHtWrm
	 dyDNRMoD4+fpKz3KtWUCn3GIPDLOIgna0cY98KgF25QyQ/ohrQmoICO4/JkJOo8QTvaD9
	 GCqoMkrFP9WevFmuczl5OFRn3k1G8GTdsV40WOeFEv58As+8SrVtdBuao4ikwLemABcLn
	 UvI+1NHGSvbt8Tq2VtDzpRxoe+nCHUk/KK9IXpd+Hm8YxO4a7oFCUKPNg5HQ7BCJY/Z/V
	 GZQH3r94gKytDbpXmLLs4KrgmVScEoJ4gtwMqAQXcgok8Z0mbgkp/hAN/d7VHpy76aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=u8IOw+Pv9RYXzPoO53lI14nGQmocj5o+m8ClbXMJt/4=;
	b=pmWK7Hcha7PS6yVV1kpn3ko8mM++CWcBBZiya1krcu1otKDQ+d3ZKfqvl2kIPfQXISDM
	 06dog/O4DwGeZ/YkY8OLH5JAsrBGcJr9h5R9My6ADgWPtGLXeAsKlJW1yQHJC4P8C1A+X
	 V33lDZxasJf7wvk4F5EKDWcVcIKpixmT84trRkuwyl1Jofw7S9H9LvXAquwwVyctvg69L
	 oxc4aKJBMJZIbPQ9AUiOXz3hlLqvXuuQeUaF1nv9M59oHiIJFNATfhTvmdeLS/ld8C5tC
	 TkRrGpGjRQZHwWr+nLeGWp9cM1r4aZ+ZqERwlEV1KJbPZ86bbRVGyum4AxXDJypZB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzJBqNnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682666146496;
	Mon, 21 Dec 2026 17:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzJBqNnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAC11F000DE;
	Mon, 21 Dec 2026 17:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874763;
	bh=u8IOw+Pv9RYXzPoO53lI14nGQmocj5o+m8ClbXMJt/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzJBqNnj8fPy4MXvYaqD5RDwqEjo0lex8YOAbCCzu68wn6CpKsIVHV1xi4YGJyJRJ
	 IqpgbGcU4yntzpLYCjILRSklh3r57xh1wza6ldTX+rD2uERtg+m4QHqou/5pAWDye8
	 p7djHSnA6qa7WbMRL9haMeSsYkrunecZw3HaFjaUa4/J/R+BB3MNfsXj6+iEdTIao3
	 GkBfB8Ks05DuJQ0P1RjacX1mE0slika5Obg2dIy74oH02pq45KiXIHkTb10oTzHRfg
	 2RP8DymjPTezu3wF34xMMrYZTsg/pzItTg6FQY9V6G0zIRyh/TaHaZUyAr3hbWYNp2
	 fM0caxjPTow8Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexandre Cassen <acassen@corp.free.fr>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jhs@mojatatu.com,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: tc-testing: test offload flags of reused matchall actions
Date: Mon, 21 Dec 2026 12:02:42 -0500
Message-ID: <20261221171316.1184659-847-sashal@kernel.org>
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

From: Alexandre Cassen <acassen@corp.free.fr>

[ Upstream commit 4b3a32b56e5bada8e05ddaba1340ade9d0f22679 ]

Check that a skip_hw filter leaves the flags of an action it reuses
unchanged, even when the filter add fails on a later action. Also check
that a filter without skip_hw still cannot reuse a skip_hw action. The
dummy device has no tc offload, so skip_hw stands in for skip_sw.

Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261021193222.1318333-3-acassen@corp.free.fr
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The selftest should go into this tree (YES). It tests a kernel fix that
7.3.6 already has, and it applies cleanly.

## Phase 1: Commit message forensics
- **1.1** Record: [selftests: tc-testing] [test] Adds tdc cases checking
  that a matchall filter reusing an existing action does not change that
  action's offload flags.
- **1.2** Record: Signed-off-by Alexandre Cassen (author) and Jakub
  Kicinski (net maintainer, who applied it). Reviewed-by Simon Horman.
  Link: patch.msgid.link/20261021193222.1318333-3-acassen@corp.free.fr.
  No Fixes:, Reported-by:, Tested-by: or Cc: stable tag.
- **1.3** Record: There is no bug description, because this is a test.
  It covers three things:
  - a skip_hw filter that reuses an action leaves that action's flags
    alone;
  - the same holds when the filter add fails on a later action;
  - a filter without skip_hw still cannot reuse a skip_hw action.

  skip_hw stands in for skip_sw because the dummy device has no offload.
- **1.4** Record: Not a hidden kernel fix, since it only touches JSON
  test data. It is patch 2/2 of a `[PATCH net]` series whose patch 1/2
  is the kernel fix.

## Phase 2: Diff analysis
- **2.1** Record: One file, `tools/testing/selftests/tc-testing/tc-
  tests/filters/matchall.json`, +71/-0. Three new JSON test objects
  (230c, 1f7a, 9117). No kernel code.
- **2.2** Record: The three cases are inserted between the existing
  police skip_sw test and test "2638". Nothing existing changes.
- **2.3** Record: These tests check the logic changed by the companion
  fix, `tcf_action_init()` in `net/sched/act_api.c`:
  - The fix only lets a filter's skip flags reach an action when the
    filter creates that action (`init_res[i-1] == ACT_P_CREATED`).
  - The existing mismatch check still applies.
- **2.4** Record: I traced each case against this tree's
  `act_api.c:1528-1560`:
  - **230c:** gact 199 is reused, so the code hits `continue` before
    setting SKIP_HW, and the action keeps no skip_hw flag. Pass.
  - **1f7a:** 199 is reused without flag changes. The standalone action
    200 then fails the standalone flag-mismatch check with -EINVAL,
    giving exit 2, and 199 still has no skip_hw. Pass.
  - **9117:** 199 was created with skip_hw. The second filter lacks
    skip_hw, so `tc_act_skip_hw && !skip_hw` gives a mismatch, -EINVAL
    and exit 2. Pass.

  There is no runtime regression risk because no kernel code changes.

## Phase 3: Git history
- **3.1** Record: The tested code path comes from `34d35b4edbbe8` ("deny
  mismatched skip_sw/skip_hw flags…"), which is in HEAD. The companion
  fix `9463e8d8c6922` was backported here as `6f2c6a4eee6ee` in v7.3.6,
  and `act_api.c:1547-1549` contains its `init_res != ACT_P_CREATED`
  check.
- **3.2** Record: This commit has no Fixes: tag. The companion's Fixes:
  target `34d35b4edbbe8` is in this tree.
- **3.3** Record: HEAD's `matchall.json` is byte-identical to the file
  at upstream `4b3a32b56e5ba~1`. This is standalone apart from the
  kernel fix, which is already present.
- **3.4** Record: The author also wrote the companion fix and later
  act_api work (`7744652f1063a`, `38c6ccbde38ed`, among others). Those
  are not needed for this test.
- **3.5** Record: The only dependency is `6f2c6a4eee6ee`, which is
  present. Without it, 230c and 1f7a would fail.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` shows one revision, posted to the net tree
  as "[PATCH net 1/2] … / 2/2". Patchwork-bot shows it applied. Simon
  Horman replied to both patches with Reviewed-by. I found no NAKs.
- **4.2** Record: Reviewed by Simon Horman and applied by Jakub
  Kicinski.
- **4.3** Record: No bug report applies to the test itself. The
  companion fix was found by code inspection after a Sashiko AI review
  and reproduced on netdevsim.
- **4.4** Record: This is a 2-patch series. Patch 1/2, the fix, is
  already in this tree.
- **4.5** Record: I found no stable-specific discussion beyond the
  series being sent to net, which is the fixes tree.

## Phase 5: Code semantics
- **5.1–5.4** Record: No kernel functions change. The test runs
  `tcf_action_init()` through `tc filter add … matchall`, a netlink path
  that needs CAP_NET_ADMIN, inside a tdc namespace.
- **5.5** Record: The existing neighbour test (police skip_sw, exit 2)
  uses the same `$DUMMY` and nsPlugin setup, so the infrastructure
  exists here.

## Phase 6: Local tree
- **6.1** Record: The tree is v7.3.6. Both the code under test and its
  fix are present.
- **6.2** Record: `git apply --check` succeeds, so it applies cleanly.
  Test IDs 230c, 1f7a and 9117 do not already exist under `tc-tests/`.
- **6.3** Record: The fix `6f2c6a4eee6ee` is present. There is no
  earlier copy of these tests.

## Phase 7: Subsystem
- **7.1** Record: tc-testing selftests for net/sched, an IMPORTANT
  subsystem. The change itself only affects the test suite.
- **7.2** Record: Development is active, and offload-flag handling has
  been changing in 7.x.

## Phase 8: Impact and risk
- **8.1** Record: Affects only people running tdc, such as CI and
  distribution test farms.
- **8.2/8.3** Record: No runtime trigger and no kernel failure mode. The
  benefit is regression coverage for a behaviour fix that 7.3.y already
  shipped.
- **8.4** Record: The benefit is modest: it locks in the 7.3.6 fix and
  keeps 7.3.y tdc in sync with mainline. The risk is essentially zero
  (JSON only, clean apply, every case passes on this tree's code by
  inspection). Overall the ratio is favourable.

## Phase 9: Synthesis
- **For:** It is the test half of a 2-patch net series whose fix is
  already in this tree. It applies cleanly to an identical file, adds no
  kernel code, and was reviewed by Simon Horman. On this tree's code,
  every case should pass.
- **Against:** It does not fix a bug on its own.
- **Unresolved:** I did not run tdc. The pass/fail results above come
  from reading `act_api.c`.

Stable rules checklist:
1. Correct and tested: PASS (reviewed, the author ran it against the
   fix, and each case checks out against local code)
2. Real bug: PASS indirectly (it covers the real flag-propagation bug
   fixed by `6f2c6a4eee6ee`)
3. Important: PASS for a test that goes with a fix (the fixed bug
   silently stopped a software filter from running its action)
4. Small: PASS (+71, one JSON file)
5. No new features or APIs: PASS
6. Applies: PASS (clean)

- **9.3** Record: Not a classic exception category. It is a selftest
  that goes with a fix already backported.
- **9.4** Record: Taking the test half of a series whose fix is already
  in the tree is normal practice. It keeps tdc coverage in line with the
  kernel behaviour 7.3.6 already has, at no runtime risk.

## Verification
- [Phase 1] Read the commit tags: Reviewed-by Simon Horman, Link to the
  -3 msgid (patch 2/2), no Fixes:.
- [Phase 2] Diff: one JSON file, three new test objects, +71 lines, no
  kernel code.
- [Phase 2] Traced 230c, 1f7a and 9117 through
  `net/sched/act_api.c:1528-1560` in HEAD: all three pass with the fix
  present.
- [Phase 3] `git log linus-next --author=Cassen`: companion fix
  `9463e8d8c6922`, selftest `4b3a32b56e5ba`.
- [Phase 3] `git log v7.3.5..HEAD --grep`: fix backported as
  `6f2c6a4eee6ee`. I also confirmed the `init_res != ACT_P_CREATED`
  check at `act_api.c:1548`.
- [Phase 3] `merge-base --is-ancestor 34d35b4edbbe8 HEAD`: present.
- [Phase 3] `git diff HEAD 4b3a32b56e5ba~1 -- matchall.json`: empty, so
  the file is identical.
- [Phase 4] `b4 dig -a`: single v1 "[PATCH net 1/2]" series, Horman
  replies on both patches, patchwork-bot shows it applied.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: clean. Grep for
  the three IDs: no collisions.
- UNVERIFIED: I did not run the tdc tests in a namespace.

**YES**

 .../tc-testing/tc-tests/filters/matchall.json | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
index f8d28c415bc3f..6b3eea401fc83 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/filters/matchall.json
@@ -481,6 +481,77 @@
             "$TC actions del action police index 199"
         ]
     },
+    {
+        "id": "230c",
+        "name": "Keep the flags of a gact action reused by a matchall filter with skip_hw",
+        "category": [
+            "filter",
+            "matchall"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress",
+            "$TC filter add dev $DUMMY parent ffff: handle 0x1 prio 1 protocol ipv4 matchall action gact pass index 199"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DUMMY parent ffff: handle 0x2 prio 2 protocol ipv4 matchall skip_hw action gact pass index 199",
+        "expExitCode": "0",
+        "verifyCmd": "$TC actions get action gact index 199",
+        "matchPattern": "skip_hw",
+        "matchCount": "0",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
+    },
+    {
+        "id": "1f7a",
+        "name": "Keep the flags of a gact action reused by a rejected matchall filter with skip_hw",
+        "category": [
+            "filter",
+            "matchall"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress",
+            "$TC actions add action gact pass index 200",
+            "$TC filter add dev $DUMMY parent ffff: handle 0x1 prio 1 protocol ipv4 matchall action gact pass index 199"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DUMMY parent ffff: handle 0x2 prio 2 protocol ipv4 matchall skip_hw action gact pass index 199 action gact pass index 200",
+        "expExitCode": "2",
+        "verifyCmd": "$TC actions get action gact index 199",
+        "matchPattern": "skip_hw",
+        "matchCount": "0",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress",
+            "$TC actions del action gact index 200"
+        ]
+    },
+    {
+        "id": "9117",
+        "name": "Reject the reuse of a skip_hw gact action by a matchall filter without skip_hw",
+        "category": [
+            "filter",
+            "matchall"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$TC qdisc add dev $DUMMY ingress",
+            "$TC filter add dev $DUMMY parent ffff: handle 0x1 prio 1 protocol ipv4 matchall skip_hw action gact pass index 199"
+        ],
+        "cmdUnderTest": "$TC filter add dev $DUMMY parent ffff: handle 0x2 prio 2 protocol ipv4 matchall action gact pass index 199",
+        "expExitCode": "2",
+        "verifyCmd": "$TC filter get dev $DUMMY parent ffff: handle 2 prio 2 protocol ipv4 matchall",
+        "matchPattern": "^filter parent ffff: protocol ip pref 2 matchall.*handle 0x2.*",
+        "matchCount": "0",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY ingress"
+        ]
+    },
     {
         "id": "2638",
         "name": "Add matchall and try to get it",
-- 
2.53.0

