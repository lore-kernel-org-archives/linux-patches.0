Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874990;
	b=PghwAv9AIOvrWSy1oxrv41fV2vx9K8aEn3Ke0MC+PWfP82qMHL1GiuUdOQA+uo0Z4ONQ
	 dJU2QPBR9+09yw/GdCR7OZnEdxT3KvYuRvsRAlIut4XudjZclEKoA3VbvcKgU4v5EwptC
	 AI/kOWCxWIX+0l/ZjSnoXHrxzoMPM4f/Qo1gl8v0ky3uHI5q3fxcFBKMNBotmrt1Ve4mY
	 dLrC3flIYx3gqQNkvHUcoJLElNnrbky0g3knkkkXdRKQqCSTfgma1W/JVZAjj6lDUJqQy
	 za1IDwKKEfNWRRxKfVD74HEfoynlPLSAYnX491nMz/b7ldRISFqge2X+OUx8TaOWi3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pcu/72E3T+Y5pSg1wXjMtlCZ0a3pu5ibaxpoIK77voI=;
	b=sVX1emCMcuznqJs73BzhpHzwXdT7ZRTtM+pggKY6bY1jRw2oP0RceJH2KA0rp/Ujyzst
	 SK8LD6m3Tk6hmPZUA9WfMIkWpPHQ6AT9YZhV4y/yMX9VkzUuQlCmU0oq5NIi5+IV4j/A+
	 VnpQt9j+pgyfBrEMpRNjOvGsu2C9bkHl46XtYN1XXLissqf3kwqEzeKc3gW/4o2BN/cyo
	 qnv4Wpqdds+J5OarMNJZ4Nj6/PHvd+HIhMViZSDcgRy3TWPBNDWkwlx91qLMxDG5EYn2C
	 Wqg7uzFi9oKMpREP60Rcpp4ql5fNMFTunqGwNEi7BoBzrhYKSS+LrcxL3MuBYuei0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXgbiP2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAD860C654F;
	Mon, 21 Dec 2026 17:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXgbiP2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0641F000E7;
	Mon, 21 Dec 2026 17:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874989;
	bh=pcu/72E3T+Y5pSg1wXjMtlCZ0a3pu5ibaxpoIK77voI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXgbiP2iDqsGyjYH8ZrNtitKDShPBHeaY7n/bedKW7EIJQAwGpsZUIIZvsmIhnZOw
	 55Il2P83YkmgCPMyMRUzDgneBHS2cWDqUQQUZR0NCFVXt1SGmx28e7o1Fd3ZwXuyiu
	 RPPM4ppVk/1gt2roxjxV0+zD26mQapuk/r3/NDoxXVEiIPNtLHeS0+CJIfP7+UuQOD
	 4cKXg6roiDhvt5cr4retd3hvVFupv0Tz4o9bpIbOxDFVl5cC4vWrFBaoWFtKvCZr8+
	 70EJntCTL+Upn+WI0TdkPl2NmW7cug6Z/FJTiZ0JSKA1dFaspf1vxdeJw1jJMXSBkL
	 XSQx0kxmFrIBA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <nikolay@nvidia.com>,
	Gabriel Goller <g.goller@proxmox.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] selftests: forwarding: bridge_mdb_max: Add a test for rejected MDB entries
Date: Mon, 21 Dec 2026 12:04:54 -0500
Message-ID: <20261221171316.1184659-979-sashal@kernel.org>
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

From: Ido Schimmel <idosch@nvidia.com>

[ Upstream commit 335ae22c2e9db0514fd27615b9bf0c9e2a8302cf ]

Add a test that checks that MDB entries that are rejected because the
port reached its maximum number of MDB entries (mcast_max_groups) do not
count towards the maximum number of MDB entries in the bridge
(mcast_hash_max).

The test lowers mcast_hash_max so that only three more entries can be
added. It then configures the port's maximum so that new (*, G) entries
are rejected and tries to add four of them. Next, it raises the maximum
by one so that a new (*, G) entry is accepted, but its (S, G) entry is
rejected, and tries this with four groups. Finally, it checks that
multicast snooping was not disabled because the bridge ran out of MDB
entries.

Like the other tests, the test is run for entries added both by the
control path (IGMP / MLD reports) and by the configuration path
(RTM_NEWMDB), and for both the port and port-VLAN maximums.

Without "bridge: mcast: Delete empty MDB entry when port group creation
fails", the new tests fail (other tests omitted):

 # ./bridge_mdb_max.sh
 INFO: 802.1d tests
 TEST: cfg4: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl4: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: cfg6: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl6: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 INFO: 802.1q tests
 TEST: cfg4: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl4: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: cfg6: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl6: port maxgroups: rejected entries do not exhaust MDB     [FAIL]
         Multicast snooping disabled by rejected MDB entries
 INFO: 802.1q mcast_vlan_snooping 1 tests
 TEST: cfg4: port_vlan maxgroups: rejected entries do not exhaust MDB   [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl4: port_vlan maxgroups: rejected entries do not exhaust MDB   [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: cfg6: port_vlan maxgroups: rejected entries do not exhaust MDB   [FAIL]
         Multicast snooping disabled by rejected MDB entries
 TEST: ctl6: port_vlan maxgroups: rejected entries do not exhaust MDB   [FAIL]
         Multicast snooping disabled by rejected MDB entries

Acked-by: Nikolay Aleksandrov <nikolay@nvidia.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Tested-by: Gabriel Goller <g.goller@proxmox.com>
Reviewed-by: Gabriel Goller <g.goller@proxmox.com>
Link: https://patch.msgid.link/20261016101407.2030133-3-idosch@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests: forwarding: bridge_mdb_max: Add a test for
rejected MDB entries (upstream 335ae22c2e9db)

The local tree is **v7.3.6**. I recommend backporting. This test is
patch 2/2 of a net series. Patch 1/2 is the kernel fix, and it is
already in this tree as 3842c22aaf34d. The test applies cleanly, changes
no kernel code, and gives 7.3.y a regression check for that fix.

### Phase 1: Commit message
- **1.1 Subject:** `selftests: forwarding: bridge_mdb_max:`, verb "Add",
  adds a regression test for rejected MDB entries.
- **1.2 Tags:**
  - Acked-by: Nikolay Aleksandrov (bridge maintainer).
  - Tested-by and Reviewed-by: Gabriel Goller (Proxmox).
  - Link: 20261016101407.2030133-3-idosch@nvidia.com.
  - SoB: Ido Schimmel (author) and Jakub Kicinski (net maintainer).
  - No Fixes:, Reported-by: or Cc: stable tags.
- **1.3 Body:** The test checks that entries rejected because of the
  port's `mcast_max_groups` limit don't count towards `mcast_hash_max`.
  It lowers `hash_max` to leave three free slots, then pushes rejected
  (*,G) and (S,G) entries. Last, it checks that snooping is still
  enabled. The commit shows all 12 variants failing without "bridge:
  mcast: Delete empty MDB entry when port group creation fails".
- **1.4 Hidden fix?** No. This is test-only, and it pairs with a real
  kernel fix.

### Phase 2: Diff
- **2.1 Scope:** One file, `bridge_mdb_max.sh`, +138/-0.
  - Three new helpers: `bridge_mcast_snooping_get`,
    `bridge_mcast_hash_max_get`, `bridge_mdb_entries_count`.
  - One new test, `test_maxgroups_hash_max`, with 12 wrappers covering
    8021d, 8021q and 8021qvs × cfg4/ctl4/cfg6/ctl6.
  - Wired into the existing `test_*_maxgroups_*` suites. `ALL_TESTS` is
    unchanged.
- **2.2 Flow:** Only adds a test. At the end it restores state: `mdb
  flush`, re-enable snooping, restore `hash_max`, maxgroups back to 0.
- **2.3 Category:** Not a kernel bug fix. It is a regression test for an
  MDB-exhaustion bug. Without the fix, a host behind a port that hit its
  limit can disable snooping on the whole bridge.
- **2.4 Quality/risk:** Shell only. It cannot affect any running kernel.

### Phase 3: Git history
- **3.1 Blame:** The file comes from 3446dcd7df05e ("Add a new
  selftest"). The latest local change is a8470953b4caf. The kernel bug
  comes from b57e8d870d522, first in the v6.3 cycle, so it is present
  here.
- **3.2 Fixes target:** None on the test itself. The companion fix
  carries `Fixes: b57e8d870d52`, which is in this tree.
- **3.3 Related commits:** The companion fix is upstream 1d0590f96fa41,
  which is the direct parent of the test (`next-20261021~174^2~12^2~1`).
  In 7.3.y it is 3842c22aaf34d, and `git merge-base --is-ancestor`
  confirms it is in HEAD.
- **3.4 Author:** Ido Schimmel wrote the original `bridge_mdb_max` test
  and the fix.
- **3.5 Dependencies:**
  - The `{cfg,ctl}{4,6}_entries_add` helpers already take `n` and `grp`
    arguments (file lines 186-312).
  - `bridge mdb flush` is already used in the file (lines 1293, 1313,
    1335).
  - It applies standalone.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds one revision only (v1). The series is
  "[PATCH net 0/2] bridge: mcast: Fix MDB exhaustion by rejected
  entries". The 5-message thread has the cover letter, both patches,
  Gabriel Goller's Tested-by/Reviewed-by and the patchwork-bot "applied"
  notice. There are no objections and no explicit stable discussion.
- **4.2** Bridge maintainer Nikolay acked it, and the net maintainer
  applied it.
- **4.3** The fix's report is from Yunlong Ma (in 3842c22aaf34d's
  Closes:). The test has no report of its own.
- **4.4** It is a 2-patch series, and patch 1 is already in 7.3.y.
- **4.5** I found no stable-specific discussion in the thread. I did not
  do a separate lore/stable search.

### Phase 5: Code semantics
- **5.1-5.4** The test drives the paths the fix changed:
  - The ctl tests send IGMP/MLD reports, which go through
    `__br_multicast_add_group()` and then
    `br_multicast_new_port_group()` failure followed by
    `br_multicast_del_group()`.
  - The cfg tests use RTM_NEWMDB, which goes through
    `br_mdb_add_group()` and `br_mdb_add_group_src_fwd()`. All of these
    are present in this tree with the fix.
- **5.5** It follows the same pattern as the existing
  `test_maxgroups_too_many_entries` tests.

### Phase 6: Local tree
- **6.1** Both the test file and the fixed kernel code exist here.
- **6.2** `git diff 335ae22c2e9db~1 HEAD -- bridge_mdb_max.sh` is empty,
  so the local file matches upstream's pre-image byte for byte. `git
  apply --check` passes.
- **6.3** The companion fix is present. The test itself is not.

### Phase 7: Subsystem
- Selftests for net/bridge multicast snooping. The bridge is in the
  IMPORTANT tier, and its tests are regularly maintained.
- 7.3.y already carries selftest backports, for example d9af0b56bb2d3,
  1c7e736601bf7 and 781f1375270ef.

### Phase 8: Impact and risk
- **8.1** It affects only people who run kselftests: CI, distros and the
  stable testing farms.
- **8.2–8.3** No runtime trigger or failure mode, because no kernel code
  changes.
- **8.4**
  - **Benefit:** a regression check in 7.3.y for a snooping bypass that
    a host behind a limited port can trigger.
  - **Risk:** essentially zero. The worst case is a test failure in
    environments with an old iproute2, and the script already gates on
    that (line 1423).

### Phase 9: Synthesis
- **For:**
  - It pairs with a fix already in this tree.
  - Same author and series.
  - Acked and tested.
  - Applies cleanly.
  - Zero runtime risk.
  - It checks a security-relevant fix (snooping can be disabled from a
    port that hit its limit).
- **Against:** It is not itself a bug fix.
- **Unresolved:** I did not run the test in a VM.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (Tested-by, acked) |
| 2 | Fixes a real bug | PASS, indirectly: it tests the real bug fixed
by 3842c22aaf34d |
| 3 | Important issue | PASS for the companion fix (bridge-wide snooping
disable) |
| 4 | Small and contained | PASS (+138, test-only) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to the local tree | PASS (`apply --check` clean) |

- **9.3 Exception category:** A selftest that accompanies a fix
  backported to the same tree. Stable routinely takes these.
- **9.4 Decision:** YES.

### Verification
- [Phase 1] Parsed the tags as listed. There is no Fixes: or Reported-
  by: on the test.
- [Phase 2] Diff: one file, +138/-0, three helpers, one test function
  and 12 wrappers wired into the existing suites.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git merge-base --is-ancestor 3842c22aaf34d HEAD` reports it
  is in the tree. Its message names upstream 1d0590f96fa41 and `Fixes:
  b57e8d870d52`.
- [Phase 3] `git describe --contains`: 1d0590f96fa41 is the parent of
  335ae22c2e9db, both in next-20261021, so they are one series.
- [Phase 3] `git show 3842c22aaf34d`: it adds `br_multicast_del_group()`
  and calls it on failure in `br_mdb_add_group()`,
  `br_mdb_add_group_src_fwd()` and `__br_multicast_add_group()`.
- [Phase 3/6] `git log -- bridge_mdb_max.sh` locally: the latest change
  is a8470953b4caf.
- [Phase 3/6] `git diff 335ae22c2e9db~1 HEAD` on that file is empty, so
  the local copy is identical to the upstream pre-image.
- [Phase 6] `git apply --check` on the format-patch of 335ae22c2e9db
  succeeds.
- [Phase 3.5] grep: the helpers accept `n` and `grp`. `bridge mdb flush`
  is already used. The iproute2 `mcast_max_groups` gate is at line 1423.
- [Phase 4] `b4 dig -a`: single v1 revision, 2-patch net series.
- [Phase 4] `b4 dig -m`: 5 messages with Nikolay's Ack, Goller's
  Tested/Reviewed and the patchwork-bot applied notice. No NAKs and no
  stable discussion.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests/net/` shows 6
  commits, so selftest backports already happen in 7.3.y.
- UNVERIFIED: I did not run the test in this tree.

**YES**

 .../net/forwarding/bridge_mdb_max.sh          | 138 ++++++++++++++++++
 1 file changed, 138 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/bridge_mdb_max.sh b/tools/testing/selftests/net/forwarding/bridge_mdb_max.sh
index 625162fd7e8b4..4ebffe4588a20 100755
--- a/tools/testing/selftests/net/forwarding/bridge_mdb_max.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_mdb_max.sh
@@ -399,6 +399,24 @@ bridge_port_vlan_maxgroups_set()
 	bridge vlan set $locus mcast_max_groups $max
 }
 
+bridge_mcast_snooping_get()
+{
+	ip -j -d link show dev br0 |
+	    jq '.[].linkinfo.info_data.mcast_snooping'
+}
+
+bridge_mcast_hash_max_get()
+{
+	ip -j -d link show dev br0 |
+	    jq '.[].linkinfo.info_data.mcast_hash_max'
+}
+
+bridge_mdb_entries_count()
+{
+	bridge -j mdb show dev br0 |
+	    jq '[.[].mdb[] | [.grp, .src, .vid]] | unique | length'
+}
+
 test_ngroups_reporting()
 {
 	local CFG=$1; shift
@@ -938,6 +956,114 @@ test_8021qvs_maxgroups_too_many_entries_ctl6()
 	test_maxgroups_too_many_entries ctl6 port_vlan "dev $swp1 vid 10"
 }
 
+test_maxgroups_hash_max()
+{
+	local CFG=$1; shift
+	local context=$1; shift
+	local locus=$1; shift
+
+	local hash_max n i
+
+	RET=0
+
+	hash_max=$(bridge_mcast_hash_max_get)
+
+	# Make sure the port has entries, so that max == n is not 0 (no limit).
+	${CFG}_entries_add "$locus" temp 2 120
+	check_err $? "$locus: Couldn't add MDB entries"
+	n=$(bridge_${context}_ngroups_get "$locus")
+
+	# Leave room for three more MDB entries.
+	ip link set dev br0 type bridge \
+		mcast_hash_max $(($(bridge_mdb_entries_count) + 3))
+	check_err $? "Couldn't set mcast_hash_max"
+
+	# Port at its maximum: (*, G) entries are rejected.
+	bridge_${context}_maxgroups_set "$locus" "$n"
+	check_err $? "$locus: Couldn't set maximum"
+	for i in $(seq 121 124); do
+		${CFG}_entries_add "$locus" temp 2 "$i" &> /dev/null
+	done
+
+	# One more slot: (*, G) is accepted, (S, G) is rejected.
+	bridge_${context}_maxgroups_set "$locus" $((n + 1))
+	check_err $? "$locus: Couldn't set maximum"
+	for i in $(seq 125 128); do
+		${CFG}_entries_add "$locus" temp 2 "$i" &> /dev/null
+	done
+
+	[[ $(bridge_mcast_snooping_get) == 1 ]]
+	check_err $? "Multicast snooping disabled by rejected MDB entries"
+
+	bridge mdb flush dev br0
+	ip link set dev br0 type bridge mcast_snooping 1
+	ip link set dev br0 type bridge mcast_hash_max "$hash_max"
+	bridge_${context}_maxgroups_set "$locus" 0
+	check_err $? "$locus: Couldn't set maximum to 0"
+
+	log_test "$CFG: $context maxgroups: rejected entries do not exhaust MDB"
+}
+
+test_8021d_maxgroups_hash_max_cfg4()
+{
+	test_maxgroups_hash_max cfg4 port "dev $swp1"
+}
+
+test_8021d_maxgroups_hash_max_ctl4()
+{
+	test_maxgroups_hash_max ctl4 port "dev $swp1"
+}
+
+test_8021d_maxgroups_hash_max_cfg6()
+{
+	test_maxgroups_hash_max cfg6 port "dev $swp1"
+}
+
+test_8021d_maxgroups_hash_max_ctl6()
+{
+	test_maxgroups_hash_max ctl6 port "dev $swp1"
+}
+
+test_8021q_maxgroups_hash_max_cfg4()
+{
+	test_maxgroups_hash_max cfg4 port "dev $swp1 vid 10"
+}
+
+test_8021q_maxgroups_hash_max_ctl4()
+{
+	test_maxgroups_hash_max ctl4 port "dev $swp1 vid 10"
+}
+
+test_8021q_maxgroups_hash_max_cfg6()
+{
+	test_maxgroups_hash_max cfg6 port "dev $swp1 vid 10"
+}
+
+test_8021q_maxgroups_hash_max_ctl6()
+{
+	test_maxgroups_hash_max ctl6 port "dev $swp1 vid 10"
+}
+
+test_8021qvs_maxgroups_hash_max_cfg4()
+{
+	test_maxgroups_hash_max cfg4 port_vlan "dev $swp1 vid 10"
+}
+
+test_8021qvs_maxgroups_hash_max_ctl4()
+{
+	test_maxgroups_hash_max ctl4 port_vlan "dev $swp1 vid 10"
+}
+
+test_8021qvs_maxgroups_hash_max_cfg6()
+{
+	test_maxgroups_hash_max cfg6 port_vlan "dev $swp1 vid 10"
+}
+
+test_8021qvs_maxgroups_hash_max_ctl6()
+{
+	test_maxgroups_hash_max ctl6 port_vlan "dev $swp1 vid 10"
+}
+
 test_maxgroups_too_many_cross_vlan()
 {
 	local CFG=$1; shift
@@ -1177,6 +1303,7 @@ test_8021d_maxgroups_cfg4()
 	test_8021d_maxgroups_zero_cfg4
 	test_8021d_maxgroups_too_low_cfg4
 	test_8021d_maxgroups_too_many_entries_cfg4
+	test_8021d_maxgroups_hash_max_cfg4
 }
 
 test_8021d_maxgroups_ctl4()
@@ -1184,6 +1311,7 @@ test_8021d_maxgroups_ctl4()
 	test_8021d_maxgroups_zero_ctl4
 	test_8021d_maxgroups_too_low_ctl4
 	test_8021d_maxgroups_too_many_entries_ctl4
+	test_8021d_maxgroups_hash_max_ctl4
 }
 
 test_8021d_maxgroups_cfg6()
@@ -1191,6 +1319,7 @@ test_8021d_maxgroups_cfg6()
 	test_8021d_maxgroups_zero_cfg6
 	test_8021d_maxgroups_too_low_cfg6
 	test_8021d_maxgroups_too_many_entries_cfg6
+	test_8021d_maxgroups_hash_max_cfg6
 }
 
 test_8021d_maxgroups_ctl6()
@@ -1198,6 +1327,7 @@ test_8021d_maxgroups_ctl6()
 	test_8021d_maxgroups_zero_ctl6
 	test_8021d_maxgroups_too_low_ctl6
 	test_8021d_maxgroups_too_many_entries_ctl6
+	test_8021d_maxgroups_hash_max_ctl6
 }
 
 test_8021q_maxgroups_cfg4()
@@ -1205,6 +1335,7 @@ test_8021q_maxgroups_cfg4()
 	test_8021q_maxgroups_zero_cfg4
 	test_8021q_maxgroups_too_low_cfg4
 	test_8021q_maxgroups_too_many_entries_cfg4
+	test_8021q_maxgroups_hash_max_cfg4
 }
 
 test_8021q_maxgroups_ctl4()
@@ -1212,6 +1343,7 @@ test_8021q_maxgroups_ctl4()
 	test_8021q_maxgroups_zero_ctl4
 	test_8021q_maxgroups_too_low_ctl4
 	test_8021q_maxgroups_too_many_entries_ctl4
+	test_8021q_maxgroups_hash_max_ctl4
 }
 
 test_8021q_maxgroups_cfg6()
@@ -1219,6 +1351,7 @@ test_8021q_maxgroups_cfg6()
 	test_8021q_maxgroups_zero_cfg6
 	test_8021q_maxgroups_too_low_cfg6
 	test_8021q_maxgroups_too_many_entries_cfg6
+	test_8021q_maxgroups_hash_max_cfg6
 }
 
 test_8021q_maxgroups_ctl6()
@@ -1226,6 +1359,7 @@ test_8021q_maxgroups_ctl6()
 	test_8021q_maxgroups_zero_ctl6
 	test_8021q_maxgroups_too_low_ctl6
 	test_8021q_maxgroups_too_many_entries_ctl6
+	test_8021q_maxgroups_hash_max_ctl6
 }
 
 test_8021qvs_maxgroups_cfg4()
@@ -1234,6 +1368,7 @@ test_8021qvs_maxgroups_cfg4()
 	test_8021qvs_maxgroups_zero_cross_vlan_cfg4
 	test_8021qvs_maxgroups_too_low_cfg4
 	test_8021qvs_maxgroups_too_many_entries_cfg4
+	test_8021qvs_maxgroups_hash_max_cfg4
 	test_8021qvs_maxgroups_too_many_cross_vlan_cfg4
 }
 
@@ -1243,6 +1378,7 @@ test_8021qvs_maxgroups_ctl4()
 	test_8021qvs_maxgroups_zero_cross_vlan_ctl4
 	test_8021qvs_maxgroups_too_low_ctl4
 	test_8021qvs_maxgroups_too_many_entries_ctl4
+	test_8021qvs_maxgroups_hash_max_ctl4
 	test_8021qvs_maxgroups_too_many_cross_vlan_ctl4
 }
 
@@ -1252,6 +1388,7 @@ test_8021qvs_maxgroups_cfg6()
 	test_8021qvs_maxgroups_zero_cross_vlan_cfg6
 	test_8021qvs_maxgroups_too_low_cfg6
 	test_8021qvs_maxgroups_too_many_entries_cfg6
+	test_8021qvs_maxgroups_hash_max_cfg6
 	test_8021qvs_maxgroups_too_many_cross_vlan_cfg6
 }
 
@@ -1261,6 +1398,7 @@ test_8021qvs_maxgroups_ctl6()
 	test_8021qvs_maxgroups_zero_cross_vlan_ctl6
 	test_8021qvs_maxgroups_too_low_ctl6
 	test_8021qvs_maxgroups_too_many_entries_ctl6
+	test_8021qvs_maxgroups_hash_max_ctl6
 	test_8021qvs_maxgroups_too_many_cross_vlan_ctl6
 }
 
-- 
2.53.0

