Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874139;
	b=qHOWlDnhhfD4Ti8K/r9p68Uv+80aZK4JEc86jhJzGKBrPZZ1O5zaxxYDC/G0HWCerThd
	 jMxk2M13M9hayTl6sVXAlRuaP53cRPl9HE8elZAsV+DdLOiv7ZYYymlpT4Zc7t/7Qe9rP
	 HLDaqxi3gE1Ur/grV0gKaZcqFLpk6zY+LWFfzCdnv0/l41yOHADqwj3BxITaohLvIttGs
	 0mrvGC1Dvyc14tFVMEf5LZkxJ22EvVWFNys/oTo5mFacGKVjmlcjAODhKLaHNWGV87+5y
	 bF6gBC5/2dLXjUPMF5qurS4Do+TqruTXkWo96kD0ozzVu6OxwHrQGKOwS7U6iqWM91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=89FWdHziu3AS6CZq1GKyH9tslPnpK89/vZz6VZIgMVk=;
	b=SI5W4Bh8BTgpCxbpGqE8kPJvBb0DWMwpZ0BO7qezUOaXxBPTkY4Zr6InIBYrkWPK/bSV
	 PZuNPdryUJe6HHEEf0Tsug36U1Go0f1ODYpJ+DAwLHlgdUZwLyf/Sj4sipFyPEYOeWWl6
	 vxbJwpR4C5Bxfc/RGS/pJ44iL1OJQUwX1ol/9tCuYWCnUuWUxsaS6NMUf2mw92M7R6dhe
	 sUDF2wSgxcaXUVjiX72mEKOJFnW3BEeur5Ai/J80W2cG2Dq/vrmcn0mYmR3gQzzIctt+q
	 h1SOk9MXyMYsENPyn/EvZMFMcSyzgGSEnbLnIQxJUJmty4L5DP1lW2k4C5c+o8Zg8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBvQN4cu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C68C60777AA;
	Mon, 21 Dec 2026 17:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBvQN4cu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237151F000DA;
	Mon, 21 Dec 2026 17:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874139;
	bh=89FWdHziu3AS6CZq1GKyH9tslPnpK89/vZz6VZIgMVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JBvQN4cuWTMeWsr6qqPLThgj7upyWkzTNOzcYLZyA1eDwnXrN5anhQM/9Hd7oxdUh
	 rnZUma0sMi1ZvAuG2/Bt7dO0dr64aDkFMaV6NYgzw+YBu4gQvF7MHuyNpUammaD893
	 C91QKtQecH82NcvQfn35H30HADBTqgBa4SVH5urbl8sYLySudkQrDs7vby46laHQCi
	 sstuRIKROyeMZk7Ut2VFbgI9tEbDSHUXtRZ8fC924JFo9MJI6JXRMq2Rfm8Gc46XAa
	 3KrD/HBVpcraYswk65YymNPiaxPgdQ8MUN1f1TUwEfP+1fMq540jAYKnCgv7BOU2Z3
	 h8Azm/KJ4yXLA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Thorsten Blum <thorsten.blum@linux.dev>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	agk@redhat.com,
	snitzer@kernel.org,
	dm-devel@redhat.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] dm-crypt: Use memzero_explicit() to wipe key material
Date: Mon, 21 Dec 2026 11:56:54 -0500
Message-ID: <20261221171316.1184659-499-sashal@kernel.org>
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

From: Thorsten Blum <thorsten.blum@linux.dev>

[ Upstream commit 624c30d967ac81e74f24230e6abbd4e62f0a4009 ]

The code still wipes key material with memset(). Use memzero_explicit()
to prevent the compiler from optimizing these wipes away.

Also use size_t for the string length passed to memzero_explicit() and
drop the redundant sizeof(u8) multiplications.

Signed-off-by: Thorsten Blum <thorsten.blum@linux.dev>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `624c30d967ac` to the checked-out v7.3.6 tree.** All eight
affected wipes are present. The patch applies cleanly, the patched
driver compiles, and focused tests passed. It gives dm-crypt a compiler-
enforced guarantee that key material is erased at the points where the
driver already intends to erase it.

GCC 16.2 retained all eight original wipes in its optimized output for
the tested configuration. The reason to backport is the missing
guarantee across builds. I found no verified instance of a disclosed
key.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `dm-crypt`. Action verb `Use`. The stated
intent is to make key-material erasure survive compiler optimization. |
| 1.2 Tags | `Signed-off-by: Thorsten Blum <thorsten.blum@linux.dev>`
and `Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>`. These are
the only trailers. |
| 1.3 Body | The author identifies ordinary `memset()` as the root
cause. A compiler may eliminate a write whose result has no observable
use. The body also explains the switch to `size_t` and removal of
`sizeof(u8)`. It gives no affected build, version, incident, stack
trace, or reproducer. |
| 1.4 Hidden fix | The security purpose is explicit. The length-type and
byte-count edits accompany the erasure fix. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/md/dm-crypt.c` only, **9 insertions and 9
deletions** across six functions. Eight replacements change wipes. The
ninth changes the saved string length from `int` to `size_t`. |
| 2.2 Before and after | `crypt_iv_lmk_wipe()` explicitly zeros the
optional 64-byte LMK seed. `crypt_iv_tcw_wipe()` explicitly zeros the
`iv_size`-byte seed and 16-byte whitening buffer. In `crypt_set_key()`,
the length now retains the type returned by `strlen()`, and the common
exit overwrites the consumed argument with NUL bytes in place of ASCII
`0`. `crypt_wipe_key()` explicitly zeros `cc->key` after attempting to
install the random replacement key. `crypt_ctr_cipher()` explicitly
clears the keyring payload copy after IV initialization.
`crypt_message()` explicitly clears the rejected argument on a size
error and the temporary keyring payload after key replacement. |
| 2.3 Mechanism | The local `memzero_explicit()` calls `memset(s, 0,
count)` followed by `barrier_data(s)`. That compiler barrier supplies
the erasure guarantee. [Helper definition](/home/sasha/linux-
cve/include/linux/string.h:361) · [Barrier
definition](/home/sasha/linux-cve/include/linux/compiler.h:102) |
| 2.4 Quality and risk | The byte ranges match the local allocations.
`cc->key` is a `u8` flexible array, so dropping `&` and `sizeof(u8)`
preserves its start and byte count. I traced both ASCII-to-NUL changes.
The affected argument has already been consumed, and subsequent
arguments have their own pointers. The important ordering is preserved:
IV initialization can still read the real key before erasure. [Key
storage](/home/sasha/linux-cve/drivers/md/dm-crypt.c:237) · [Argument
handling](/home/sasha/linux-cve/drivers/md/dm-table.c:743) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The original explicit key-wipe operation dates to
`e48d4bbf9697f` in v2.6.19. Its current post-randomization placement
dates to `c82feeec9a014` in v4.12. The other sites trace to
`34745785937a2` for LMK in v2.6.38, `de8be5ac70f50` for the consumed
input string in v2.6.39, `ed04d98169f1c` for TCW in v3.13,
`c538f6ec9f569` for size rejection in v4.10, and `dc94902bde1e1` for the
two post-IV keyring wipes in v4.15. All are ancestors of local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. Blame and
the introducing diffs establish the history independently. |
| 3.3 File history | `dc94902bde1e1` explains why clearing the keyring
copy before IV initialization was incorrect. The candidate preserves
that fix. Local commit `0be6c2b1c18f1` already supplies the `void` wipe
callbacks shown in the patch. |
| 3.4 Author | Blum also authored `ba56ca86f925f`, which changes raw-key
length validation in `crypt_set_key()`. It was submitted separately.
Mikulas Patocka, the candidate’s committer and second signatory, is
listed as a device-mapper maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:7506) |
| 3.5 Dependencies | The validation patch is independent. The wipe patch
uses a helper already present in this driver, applies on its own, and
builds on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the original
submission by patch ID. `-a` found one revision, v1, dated August 15,
2026. The downloaded thread contains one message, with no review reply,
objection, or stable nomination. [Original submission](https://lore.kern
el.org/all/20260815110532.5343-3-thorsten.blum@linux.dev/) · [Archived
thread](https://lore-kernel.gnuweeb.org/dm-
devel/20260815110532.5343-3-thorsten.blum%40linux.dev/T/) |
| 4.2 Recipients | `b4 dig -w` lists Alasdair Kergon, Mike Snitzer,
Mikulas Patocka, Benjamin Marzinski, the author, `dm-devel`, and `linux-
kernel`. All four listed device-mapper maintainers were addressed. The
commit records Patocka’s sign-off. [Original mail
headers](https://lists.openwall.net/linux-kernel/2026/08/15/409) |
| 4.3 Bug report | The commit and original submission contain neither a
reporter nor a linked incident. The number of affected users and any
actual disclosure are unverified. |
| 4.4 Series | The matching mail is an unnumbered standalone patch. The
author search returned the malformed-key patch in a separate thread. |
| 4.5 Stable discussion | I found no stable-specific nomination,
objection, or rationale. The stable archive returned no matching posting
for the subject. A control query found the v7.3.6 release mail, and the
cross-list subject query found the original submission. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `crypt_iv_lmk_wipe()`, `crypt_iv_tcw_wipe()`,
`crypt_set_key()`, `crypt_wipe_key()`, `crypt_ctr_cipher()`, and
`crypt_message()`. |
| 5.2 Callers | `crypt_ctr()` calls `crypt_ctr_cipher()`. Both
`crypt_ctr_cipher()` and `crypt_message()` call `crypt_set_key()`.
`crypt_message()` handles `key wipe` through `crypt_wipe_key()`, which
dispatches the LMK or TCW `.wipe` callback when configured. These are
setup and key-management paths. [Constructor](/home/sasha/linux-
cve/drivers/md/dm-crypt.c:3233) · [Message handler](/home/sasha/linux-
cve/drivers/md/dm-crypt.c:3633) |
| 5.3 Callees | Raw setup decodes hex and calls `crypt_setkey()`.
Keyring setup copies the payload and retains a separate key description.
`crypt_setkey()` programs the crypto transforms. Explicit wipe obtains
random replacement bytes, invokes the IV wipe, attempts to reset the
transform key, and clears the scratch buffer even when that attempt
returns an error. [Key handling](/home/sasha/linux-cve/drivers/md/dm-
crypt.c:2387) · [Explicit wipe](/home/sasha/linux-cve/drivers/md/dm-
crypt.c:2632) |
| 5.4 Reachability | `DM_TABLE_LOAD` reaches the target constructor
through `table_load()`, `populate_table()`, and `dm_table_add_target()`.
`DM_TARGET_MSG` reaches `crypt_message()` through `target_message()`.
The userspace ioctl requires `CAP_SYS_ADMIN`, and dm-crypt requires a
suspended target for key messages. [Ioctl dispatch](/home/sasha/linux-
cve/drivers/md/dm-ioctl.c:1997) · [Capability check](/home/sasha/linux-
cve/drivers/md/dm-ioctl.c:2179) |
| 5.5 Similar patterns | The local driver already uses
`memzero_explicit()` for TCW scratch space, Elephant key material, and
the temporary authenc key. Earlier commit `1a71d6ffe18c0` adopted it for
a dm-crypt stack buffer for the same compiler reason.
[TCW](/home/sasha/linux-cve/drivers/md/dm-crypt.c:658) ·
[Authenc](/home/sasha/linux-cve/drivers/md/dm-crypt.c:2421) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. All eight ordinary wipes exist in
its tracked source. The workspace’s saved `.config` has
`CONFIG_DM_CRYPT` disabled, so I built the driver object explicitly. |
| 6.2 Application | `git apply --check` passed. The last three hunks
moved by five lines because this tree has an additional LMK/AEAD check
in `crypt_ctr_cipher_new()`. No edit or prerequisite was needed. The
patched local source compiled as an x86-64 kernel object. |
| 6.3 Equivalent fix | Local source inspection and path-limited history
found no equivalent replacement at the eight sites. The existing
explicit wipes cover other buffers. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** dm-crypt provides transparent block-
device encryption. The affected operations handle its keys and IV
material. [Kconfig](/home/sasha/linux-cve/drivers/md/Kconfig:294) |
| 7.2 Activity | The most recent 20 device-mapper changes in this
checkout include active fixes to dm-crypt, dm-bufio, dm-snapshot, and
dm-writecache. Line history independently establishes the age of these
wipe sites. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_DM_CRYPT`. Raw-key input
handling applies during ordinary key setup. The additional payload-copy
sites concern keyring-backed keys, and the IV callbacks concern LMK or
TCW mappings. |
| 8.2 Trigger | Table construction, suspended-target key replacement,
size rejection, or explicit `key wipe` reaches the relevant stores. The
security consequence requires a build that elides a wipe. Trigger
frequency is unverified. The traced userspace interface is privileged. |
| 8.3 Severity | **High potential confidentiality impact.** An omitted
wipe could leave an encryption-key copy in memory after its intended
lifetime. The verified defect is the missing erasure guarantee. The
original GCC 16.2 optimized output retained all eight writes in this
build. |
| 8.4 Balance | **Favorable.** The benefit is reliable key erasure.
Regression risk is low because the patch preserves allocation bounds,
key-installation order, error returns, and the block I/O path. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | In favor are the documented erasure intent, eight
affected local sites, the kernel’s existing helper, a clean application,
and passing focused tests. The limits are the lack of a reported
disclosure, a build demonstrating an omitted wipe, or a live encrypted-
volume test. |
| 9.2 Stable criteria | **1 PASS** — helper semantics checked, object
built, focused behavior tested. **2 PASS** — ordinary stores leave a gap
in the driver’s key-erasure guarantee. **3 PASS** — encryption-key
confidentiality is security-significant. **4 PASS** — one file, +9/−9,
78 diff lines including context. **5 PASS** — no feature or API
addition. **6 PASS** — clean application and compilation against v7.3.6.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:8) |
| 9.3 Exception | None applies or is needed. This qualifies on the
technical merit of the security fix. |
| 9.4 Decision basis | The patch enforces an existing security
requirement on this checkout with a small, tested change. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Resolved the subject in path-limited mainline history, read the
complete commit and trailers, and matched its blob IDs to the supplied
diff. |
| 2 | Inspected `git show --numstat`, every hunk, the allocation sizes,
`cc->key`’s declaration, `memzero_explicit()`, and `barrier_data()`.
Confirmed eight wipes and one type change. |
| 3 | Ran line-limited `git blame`, inspected the introducing diffs, and
checked ancestry against `HEAD` and adjacent release tags. Searched file
and author history and inspected the separate raw-key validation change.
|
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m`. Read the mbox
and checked the mirrored submission and archive queries. Direct Lore web
fetches failed. The mbox and archive mirror verified the thread. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace callback registration, callers, callees, argument disposal, ioctl
permissions, and neighboring explicit wipes. |
| 6 | Checked the tag, Makefile, saved configuration, file history, and
diff against the candidate’s parent. Ran `git apply --check`, applied to
a temporary copy, and built `dm-crypt.o`. The tracked driver source
remained unchanged. |
| 7 | Read the device-mapper `MAINTAINERS` entry, Kconfig, target
documentation, and 20 recent subsystem commits. |
| 8 | Built the original and patched source using GCC 16.2. Optimized
intermediate output retained all eight original wipes. Across the
driver, inline explicit-wipe barriers increased from **5 to 13**. A
temporary-filesystem inode shortage interrupted one repeat build, which
succeeded on the workspace filesystem. |
| 9 | Ran GCC- and Clang-optimized harnesses using the six patched
function bodies with mocked kernel services. Both passed checks for IV
erasure, raw-key success and error paths, size rejection, both post-IV
keyring wipes, backend failure, and adjacent guard bytes. Live volume
operation and an actual key disclosure remain unverified. |

**YES**

 drivers/md/dm-crypt.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index 97d45e15cefb6..3bd14ed4a40c4 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -513,7 +513,7 @@ static void crypt_iv_lmk_wipe(struct crypt_config *cc)
 	struct iv_lmk_private *lmk = &cc->iv_gen_private.lmk;
 
 	if (lmk->seed)
-		memset(lmk->seed, 0, LMK_SEED_SIZE);
+		memzero_explicit(lmk->seed, LMK_SEED_SIZE);
 }
 
 static void crypt_iv_lmk_one(struct crypt_config *cc, u8 *iv,
@@ -630,8 +630,8 @@ static void crypt_iv_tcw_wipe(struct crypt_config *cc)
 {
 	struct iv_tcw_private *tcw = &cc->iv_gen_private.tcw;
 
-	memset(tcw->iv_seed, 0, cc->iv_size);
-	memset(tcw->whitening, 0, TCW_WHITENING_SIZE);
+	memzero_explicit(tcw->iv_seed, cc->iv_size);
+	memzero_explicit(tcw->whitening, TCW_WHITENING_SIZE);
 }
 
 static void crypt_iv_tcw_whitening(struct crypt_config *cc,
@@ -2596,7 +2596,7 @@ static int get_key_size(char **key_string)
 static int crypt_set_key(struct crypt_config *cc, char *key)
 {
 	int r = -EINVAL;
-	int key_string_len = strlen(key);
+	size_t key_string_len = strlen(key);
 
 	/* Hyphen (which gives a key_size of zero) means there is no key. */
 	if (!cc->key_size && strcmp(key, "-"))
@@ -2628,7 +2628,7 @@ static int crypt_set_key(struct crypt_config *cc, char *key)
 
 out:
 	/* Hex key string not needed after here, so wipe it. */
-	memset(key, '0', key_string_len);
+	memzero_explicit(key, key_string_len);
 
 	return r;
 }
@@ -2647,7 +2647,7 @@ static int crypt_wipe_key(struct crypt_config *cc)
 	kfree_sensitive(cc->key_string);
 	cc->key_string = NULL;
 	r = crypt_setkey(cc);
-	memset(&cc->key, 0, cc->key_size * sizeof(u8));
+	memzero_explicit(cc->key, cc->key_size);
 
 	return r;
 }
@@ -3076,7 +3076,7 @@ static int crypt_ctr_cipher(struct dm_target *ti, char *cipher_in, char *key)
 
 	/* wipe the kernel key payload copy */
 	if (cc->key_string)
-		memset(cc->key, 0, cc->key_size * sizeof(u8));
+		memzero_explicit(cc->key, cc->key_size);
 
 	return ret;
 }
@@ -3659,7 +3659,7 @@ static int crypt_message(struct dm_target *ti, unsigned int argc, char **argv,
 			/* The key size may not be changed. */
 			key_size = get_key_size(&argv[2]);
 			if (key_size < 0 || cc->key_size != key_size) {
-				memset(argv[2], '0', strlen(argv[2]));
+				memzero_explicit(argv[2], strlen(argv[2]));
 				return -EINVAL;
 			}
 
@@ -3670,7 +3670,7 @@ static int crypt_message(struct dm_target *ti, unsigned int argc, char **argv,
 				ret = cc->iv_gen_ops->init(cc);
 			/* wipe the kernel key payload copy */
 			if (cc->key_string)
-				memset(cc->key, 0, cc->key_size * sizeof(u8));
+				memzero_explicit(cc->key, cc->key_size);
 			return ret;
 		}
 		if (argc == 2 && !strcasecmp(argv[1], "wipe"))
-- 
2.53.0

