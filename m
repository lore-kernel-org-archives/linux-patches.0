Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874531;
	b=GRsS9gRP8cYKDsgOEkPVDnpvCnTFAFR3QFBv4Ri4zQViL6W+VcTI/c9jJgYGZJb+8lX8
	 G1yTKBgUKBuXPQg9OlA+PGfVig6WwYpYMlycWNnJ2o/ukC/IBHZVookABna8sHymiPthf
	 CUMzulM+BzXIUuc9DlsX7ySIX+39TOFvsHmnVR5fYWfTn0Y11ACUthm1nkrCc4jQnArdY
	 5RyWzL7bF9J6n/A+0skaM+wORCniOLefqiIvmx2iDzv8AWa3fRi1GmX3V36Ktcbb6kfHj
	 AAS4rve25S9eToq0TeyWRP6H1OsmVP7s23dV0jdah+6auMC5y8dobs2AJ9LgOoh+K9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=GDfZvOdMaF9+b7lmHOL6kz8lmejVO09KiMAbMMOeFnM=;
	b=jGAJFsw3Ud6Jl2EJBcCyizbLvAdw9OsJLDNAFmTIjz0ZSXL3WpWIWzWzVnYVnJCnbtZW
	 13a79Y4dmLtQoFqDw397tWYc09CShXI13biMqsBt6xKYPNvPhn6PBaZq6Dd6nrzhqDpxs
	 xI6+Yp8KlTPy9n+lOvijHfAmeuQvMwQFNNnnEuEUonwzo2TD5oIfJNdPXaXEbkMynczey
	 Q78ulOGnapQIyPCjoZSd515a4nw9CQ9ayzMWowOMG3FzHeXia/FgFrWZqbn9LuQ7TRGMY
	 JAUkknBLO6x/rdPWA0i6Ipao4f0+FaqRUNw5co8vtpJqhRD17g+Jr8sKRF79aJR/b+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NqhL/JQ3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E395C607F8FF;
	Mon, 21 Dec 2026 17:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqhL/JQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C641F00AE9;
	Mon, 21 Dec 2026 17:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874530;
	bh=GDfZvOdMaF9+b7lmHOL6kz8lmejVO09KiMAbMMOeFnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NqhL/JQ375NhJ72VKARE7K/oznlvWLi4RQv/U4OEcOLHKxi679EMQ47aXZYDOdNLP
	 pHeg9qEG6nxgG/9zUzPImvnRFMVrj6u5J92oR4NArx75sC+raeoQNX1Jo4kFlg9nSP
	 43YeMNuabDx9OY04yXEoVNCyha9JQ0vj+uYGZuwR3+5rdTvthLZTpZUqSkyqbUaZbS
	 erblFLA5aTuV9Bb8m4gY3bg44giEudBKVYAJu7Ec5R3eaUf/y2CYhUwIN2kD/jVb2y
	 XoQE1XGbgO8kM0ki9O1ryjNCc6X5/xE8MlPuL6XKn9anjUVGrVmHo3jcu5DSFR7R5R
	 fW+raKZ5D8Tmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: cfg80211: require zero terminator in valid_regdb country table
Date: Mon, 21 Dec 2026 12:00:35 -0500
Message-ID: <20261221171316.1184659-720-sashal@kernel.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit 6c05e2aac50fc009e0c6fa16fcace0411411c640 ]

valid_regdb() walks the regulatory.db country table and returns
true as soon as either:
- a zero coll_ptr entry (the required terminator) is found, or
- the next country entry would no longer fit in the buffer.

The second case silently accepts a database image whose country
table reaches the end of the buffer without a zero-terminator.
The callers of valid_regdb() assume that every country is zero
terminated.

Exit immediately upon zero terminator, don't accept a database
without a zero terminator.

Assisted-by: GitHubCopilot:GPT-5.3-Codex
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20260922133709.3d75b1440a1b.Ib92fa3a47e4cd5109c6139e9a4aac85c50f9be22@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I couldn't delete the scratch directory `/tmp/regdb-thread`, which holds
one downloaded mbox of the patch thread. It was my current working
directory, so the safety check blocked the removal. You can delete it by
hand.

## Analysis: wifi: cfg80211: require zero terminator in valid_regdb
country table (upstream 6c05e2aac50fc)

**Tree:** `git describe HEAD` gives v7.3.6 and the Makefile says 7.3.6,
so this verdict is for 7.3.y.

### Phase 1: commit message
- **1.1 Record:** subsystem `wifi: cfg80211:` (regulatory). The verb is
  "require". The commit rejects a `regulatory.db` whose country table
  has no terminator.
- **1.2 Record:** Signed-off-by Emmanuel Grumbach (Intel wireless).
  Reviewed-by Johannes Berg (the cfg80211 maintainer). Signed-off-by
  Miri Korenblit and Johannes Berg. Link to the patch.msgid. Assisted-
  by: GitHubCopilot:GPT-5.3-Codex. There are no Reported-by, Tested-by,
  Fixes: or Cc: stable tags.
- **1.3 Record:** `valid_regdb()` accepted a database whose country
  table reaches the end of the buffer without the zero `coll_ptr`
  terminator. The callers assume the terminator is there. The message
  names no symptom, but the consequence follows directly (see Phase 2):
  the walkers read past the end of the buffer.
- **1.4 Record:** This is a hidden memory-safety fix. It is a validation
  hardening that stops an out-of-bounds read.

### Phase 2: diff
- **2.1 Record:** one file, `net/wireless/reg.c`, +2/-2, only in
  `valid_regdb()`. A surgical change.
- **2.2 Record:** In the loop, a zero `coll_ptr` used to `break` and
  then `return true`. It now does `return true` directly, so behaviour
  is the same. When the loop runs out of buffer without finding a
  terminator, the function used to return true and now returns false.
  Nothing else changes.
- **2.3 Record:** the bug class is a missing bounds check (validator
  gap), which leads to an out-of-bounds read. Validation runs on
  `fw->data` and `fw->size`, and the image is then `kmemdup()`ed into
  `global_regdb`. Two walkers trust the terminator:
  - `query_regdb()` loops `while (country->coll_ptr)` with no size bound
    (reg.c ~986).
  - `reg_query_regdb_wmm()` uses the same loop (reg.c ~911).

  Without a terminator, both read past the end of the kmemdup'ed slab
object. A garbage `coll_ptr` taken from beyond the buffer is then fed to
`regdb_query_country()`, which dereferences `db + (coll_ptr << 2)`, up
to about 256 KB past the base. `valid_country()` never checked that
pointer.
- **2.4 Record:** The fix is obviously correct and behaves identically
  on every well-formed database. The only regression risk would be a
  legitimate database without a terminator. That cannot happen in
  practice: the existing walkers already depend on the terminator, and
  the shipped database has one (checked below).

### Phase 3: git history
- **3.1 Record:** `git blame` puts the whole loop in 007f6c5e6eb45
  ("cfg80211: support loading regulatory database as firmware file",
  2015, v4.15 era). The bug has been there since then, so it exists in
  this tree.
- **3.2 Record:** there is no Fixes: tag. The effective origin is
  007f6c5e6eb45, which is in this tree.
- **3.3 Record:** the closest related commit is 73ec0cd32c6ad, "fix out-
  of-bounds read in valid_rule()" (upstream 9d8ec0b5b529). It closes the
  same class of bug, a malformed `regulatory.db` leading to an OOB read,
  and **it is already in this 7.3.y tree**. Other reg.c commits (RCU
  protection of the regdb pointer, NAN, RTNL reduction) are unrelated.
  This patch is standalone.
- **3.4 Record:** Emmanuel Grumbach is a long-time Intel wireless
  developer, and the cfg80211 maintainer reviewed the patch.
- **3.5 Record:** no prerequisites. `git apply --check` passes on v7.3.6
  (hunk at offset +3).

### Phase 4: mailing list
- **4.1 Record:** `b4 dig -a` finds only v2 ("[PATCH v2 wireless-next]",
  2026-09-22, posted twice). The committed patch is the latest version.
  The thread I fetched has the patch and no replies, so there are no
  objections and no stable discussion. It went to wireless-next rather
  than the wireless fixes tree, which suggests the maintainers saw it as
  hardening rather than an urgent fix.
- **4.2 Record:** Johannes Berg (maintainer) gave the Reviewed-by.
- **4.3 Record:** there is no bug report. The finding came from code
  review assisted by an AI tool.
- **4.4 Record:** single patch, not part of a series.
- **4.5 Record:** I found no stable-specific discussion.

### Phase 5: semantics
- **5.1 Record:** `valid_regdb()`.
- **5.2 Record:** `valid_regdb()` is called from `regdb_fw_cb()` (the
  async firmware load at init and on a regulatory hint) and from
  `reg_reload_regdb()`. The second is reachable from
  `NL80211_CMD_RELOAD_REGDB`, which has `GENL_ADMIN_PERM`.
- **5.3/5.4 Record:** the consumers of the unchecked walk are
  `query_regdb()`, which runs on every regulatory hint (country change,
  driver hint), and `reg_query_regdb_wmm()`, which iwlwifi calls from
  `iwl-nvm-parse.c:1868`. To trigger the bug, an attacker needs write
  access to the firmware path. With
  `CONFIG_CFG80211_REQUIRE_SIGNED_REGDB=y` they would also need a valid
  signature, so the realistic case is `=n` or a distro-signed malformed
  image. That means root/admin only.
- **5.5 Record:** the sibling gap in `valid_rule()` was fixed the same
  way and is already in this tree.

### Phase 6: this tree
- **6.1 Record:** the buggy loop is present byte for byte at
  reg.c:823-832.
- **6.2 Record:** the patch applies cleanly.
- **6.3 Record:** no other fix for this gap is present. The valid_rule()
  fix covers a different missing check.

### Phase 7: subsystem
- **7.1 Record:** wireless core regulatory code (cfg80211). IMPORTANT:
  it affects every Wi-Fi system that loads `regulatory.db`.
- **7.2 Record:** an actively developed area with mature parsing code.

### Phase 8: impact and risk
- **8.1 Record:** all cfg80211 users who load a firmware regdb.
- **8.2 Record:** needs a malformed `regulatory.db`. Not reachable by
  unprivileged users.
- **8.3 Record:** when triggered, a slab OOB read past the kmemdup'ed
  database while walking countries, and then wild reads up to about 256
  KB away through an untrusted `coll_ptr`. The results are a KASAN
  report, a possible oops, and garbage regulatory rules being applied.
  Severity is MEDIUM-HIGH as memory safety, limited by the privilege
  needed to trigger it.
- **8.4 Record:** benefit is moderate: it closes the parser hole that
  the already-backported valid_rule() fix left open. Risk is very low:
  two lines, and only a database that would already be unsafe gets
  rejected.

### Phase 9: synthesis
- **For:** a real memory-safety gap in a parser of external input. The
  fix is tiny and obviously correct, and reviewed by the maintainer. It
  applies cleanly. The bug has existed since 2015 in this tree. A
  sibling fix of the same class is already in 7.3.y, and this one
  completes the hardening of the same validator. The shipped database is
  unaffected.
- **Against:** no reported crash. It needs root and an unsigned or
  malformed database. The maintainers routed it via -next.
- **Unresolved:** none that affect the decision.
- **Stable rules checklist:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (OOB read is reachable).
  3. Important: PASS, borderline (memory safety, privileged trigger).
  4. Small: PASS (2 lines).
  5. No new feature: PASS.
  6. Applies: PASS.
- **Exception category:** none applies.

### Verification
- [Phase 1] Read the full commit message: Reviewed-by Johannes Berg,
  Assisted-by tag, no Reported-by or Fixes:.
- [Phase 2] Read `valid_regdb`, `valid_country`, `query_regdb`,
  `reg_query_regdb_wmm`, `regdb_query_country` and `regdb_fw_cb`.
  Confirmed the walkers loop on `coll_ptr` with no size bound, and that
  `kmemdup(fw->data, fw->size)` is the stored copy.
- [Phase 3] `git blame`: the loop comes from 007f6c5e6eb45 (2015),
  present in this tree. 73ec0cd32c6ad (valid_rule OOB fix) is in v7.3.6.
- [Phase 3] `git describe --contains 6c05e2aac50fc`: next-20260928.
- [Phase 4] `b4 dig -a`: a single v2 posting to wireless-next. The
  fetched thread has no replies.
- [Phase 5] `git grep`: the iwlwifi caller of `reg_query_regdb_wmm`, and
  `nl80211_reload_regdb` with `GENL_ADMIN_PERM`.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` succeeds
  (offset 3).
- [Phase 8] Parsed the local `/lib/firmware/regulatory.db` (6348 bytes,
  version 20): terminator at offset 736 after 182 countries, so
  legitimate databases are unaffected.
- UNVERIFIED: no actual KASAN reproduction was run. The OOB read is
  inferred from reading the code.

The fix closes a real out-of-bounds read in the regulatory-database
parser, the same class of hole as the valid_rule() fix this tree already
carries. It is two lines, obviously correct, and applies cleanly.

**YES**

 net/wireless/reg.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/wireless/reg.c b/net/wireless/reg.c
index bd83743fb35d0..903e88297ce25 100644
--- a/net/wireless/reg.c
+++ b/net/wireless/reg.c
@@ -823,13 +823,13 @@ static bool valid_regdb(const u8 *data, unsigned int size)
 	country = &hdr->country[0];
 	while ((u8 *)(country + 1) <= data + size) {
 		if (!country->coll_ptr)
-			break;
+			return true;
 		if (!valid_country(data, size, country))
 			return false;
 		country++;
 	}
 
-	return true;
+	return false;
 }
 
 static void set_wmm_rule(const struct fwdb_header *db,
-- 
2.53.0

