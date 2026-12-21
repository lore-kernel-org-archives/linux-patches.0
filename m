Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873820;
	b=Yil2yMxbLaA/WOL+PayHGvDDZOT7wkJT818tpIcQN6sHHKOQMFO4QFlwRJV9ebzCGaGo
	 N4p2H5cPMsL3c9Q5mqImKIwJMNTRE/3EY+OtKH258ADQKx/xVsPGGuWRK2mu/13cKEJvI
	 1H49daywOkrDnhIELo/bE90zyz4ZszeQtiqlaqvNQsaSmBMVGkbGUhI5dQzYh8OSiwfCf
	 YssAmBOFToIe7enV4fQcKovl3Lk/vYKzI+KdfZHaIwrGTUIs+yyRPhEYu6+mc6z9+jwJ8
	 8bGun9J0aIILY+s19vQ25jr4u1+YCSBjXreBHDuWfGQffkK9mTSgkWa10WaqbD2HxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sLTD46RaQKIsGAeLKTpcQDQ75+IcrWwDvNC0Xaqv9XE=;
	b=GNGjDoVdUCoHYRQdedyn0Ys8YptWq0ttzumkIdrka4+/LtrrvRuLFnhrxf6iWhMV6fgP
	 s4kieuNtgJ0zQTONCPj+8VQMtcYwp3jDNPiQrV06qYi+WbFXpn0Zt2h/hdzN1eUHg7NvL
	 SpSX0SU4/9F2EeziYRp4J9dUfBXaH2Yh8zBNo//YUmPyrJcRiX3CH+WXn6Mq6KfycYNxr
	 e8x8VthmEV2UKLtGBXDGDO/FWFOjA77Dp6il2xuGV4/8t5iVUIz2jTTa3MwzAttgkl8s9
	 IQuUANQtIb8iDls6UfYwC1jcGAS9CEYS/PyYgRSayA6/JMPtm8nuV3EQdx6GK+QtUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPDUNofc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C002C60BBC39;
	Mon, 21 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPDUNofc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520D41F00AE9;
	Mon, 21 Dec 2026 17:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873820;
	bh=sLTD46RaQKIsGAeLKTpcQDQ75+IcrWwDvNC0Xaqv9XE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IPDUNofcBp+ZzKUwoCR/3iLAAUN1iCK0X7ZmhvmAtjSebBM1z57eAAN4AB0SZQB6i
	 aruJ+HquKztfeTIND1+p5lUNIZ6nLC2tGW2+xlV0qxFs5UsAO0QOZuNykDUymX7rvu
	 NQoog/poiTj7zWpW01/GbCIhVcPGOr2LdAymOS8TKZbmVBJifCD17euMKH3Fp4nltO
	 KXt7IxZa7CGMLuOHkS6XLhOU/Q3+vD3uKlJ2BI1AELZywA2C9DjQmSJhoE/qBBe7Am
	 tLetycveIQ0STFWc0EQ7UBqfvAzj1ycKNgDK489VtAAbddMHwOteNEU/Jm2pZvCXfh
	 g8eca17h7PXnw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] dm-crypt: Reject malformed raw keys in crypt_set_key()
Date: Mon, 21 Dec 2026 11:54:14 -0500
Message-ID: <20261221171316.1184659-339-sashal@kernel.org>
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

[ Upstream commit ba56ca86f925f639d2d1d529dda2bf534fd8b853 ]

dm-crypt calculates the raw key size by dividing the hex string length
by two. If the string has an odd number of characters, the key size is
rounded down and hex2bin() only decodes complete byte pairs.

For example, a 33-character raw key string is malformed, but dm-crypt
treats it as a 16-byte key and ignores the last character.

Reject raw key strings whose length does not match the expected number
of hex characters. This restores the trailing character check that was
lost when the open-coded decoder was replaced with hex2bin().

Signed-off-by: Thorsten Blum <thorsten.blum@linux.dev>
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ba56ca86f925` to the checked-out v7.3.6 tree.** This tree
can accept a 33-character raw encryption key as the same 16-byte key
encoded by its first 32 characters. The final character is silently
discarded. The candidate restores the lost validation with three added
lines, applies cleanly, and passed isolated parser tests against the
local source. The compatibility cost is specific: an existing malformed
configuration will fail the next time its key is loaded. [Local key
parser](/home/sasha/linux-cve/drivers/md/dm-crypt.c:2595) · [Hex
decoder](/home/sasha/linux-cve/lib/hexdump.c:64)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `dm-crypt`. Action `Reject`. The stated
  intent is to reject a malformed raw key in `crypt_set_key()`.
- **1.2 Record:** The committed message has exactly two trailers,
  `Signed-off-by: Thorsten Blum <thorsten.blum@linux.dev>` and `Signed-
  off-by: Mikulas Patocka <mpatocka@redhat.com>`. The original mailing-
  list submission also identified the introducing commit, as recorded in
  Phase 4.
- **1.3 Record:** The author describes a user-visible success where key
  setup should fail. Integer division rounds the character count down,
  and `hex2bin()` consumes only the requested byte pairs. The message
  gives the 33-character example and identifies the decoder replacement
  as the cause. It gives no affected version, crash trace, or field
  incident.
- **1.4 Record:** This is an explicit correctness fix. The former
  decoder rejected trailing input, and the candidate restores that
  behavior. [Original submission](https://lore.kernel.org/dm-
  devel/20260813081335.40282-3-thorsten.blum@linux.dev/)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/md/dm-crypt.c`, one function,
  `crypt_set_key()`, one hunk, **+3/−0**.
- **2.2 Record:** Previously, a nonempty raw key went directly to
  `hex2bin()`. The new guard requires exactly two characters per
  expected byte. A mismatch takes the existing `-EINVAL` exit before
  decoding or installing the key. The common exit still wipes the input
  string.
- **2.3 Record:** The bug is incomplete input validation. Both local
  `get_key_size()` implementations round a raw string’s length down to
  bytes. `hex2bin()` validates the characters it consumes and stops when
  its byte count reaches zero. An unpaired final character therefore
  escapes validation. [Size calculation](/home/sasha/linux-
  cve/drivers/md/dm-crypt.c:2558) · [Decoder loop](/home/sasha/linux-
  cve/lib/hexdump.c:64)
- **2.4 Record:** The placement preserves the `-` no-key marker and the
  earlier `:` keyring dispatch. It adds no allocation, lock, or cipher
  change. On a malformed raw key update, the existing code has already
  cleared `DM_CRYPT_KEY_VALID`. The failed update therefore requires a
  valid key before the target can resume. [Key
  handling](/home/sasha/linux-cve/drivers/md/dm-crypt.c:2595) · [Resume
  check](/home/sasha/linux-cve/drivers/md/dm-crypt.c:3610)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `e944e03e336f`, *dm crypt: replace
  custom implementation of hex2bin()*. Its diff removes the explicit
  end-of-string check. Ancestry places the regression after v4.11 and in
  v4.12-rc1, making **v4.12** the first final release containing it. The
  introducing commit is an ancestor of local `HEAD`.
- **3.2 Record:** The committed candidate has no `Fixes:` trailer. I
  inspected the blame-identified commit directly and cross-checked it
  against the original submission’s `Fixes: e944e03e336f`. Both identify
  the same change.
- **3.3 Record:** Recent local file history includes the LMK/AEAD
  validation fix `3195e0daf590` and the pending-I/O race fix
  `148845aa1921`. Neither changes raw-key length validation. The nearby
  upstream wipe change `624c30d967ac` accounts for the different length
  type and wipe operation in the supplied context.
- **3.4 Record:** Thorsten Blum also authored that wipe change and an
  earlier `md/raid0` change. The local `MAINTAINERS` entry lists
  signatory Mikulas Patocka among the device-mapper maintainers. Blum is
  the patch author. [Device-mapper maintainers](/home/sasha/linux-
  cve/MAINTAINERS:7506)
- **3.5 Record:** The guard has no missing prerequisite. The local
  parser already has the length, key size, error return, and cleanup
  label. The upstream wipe change is unnecessary for this backport.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the patch by patch ID and found one
  revision, v1, posted August 13, 2026. Andy Shevchenko, author of the
  decoder replacement, asked why the old terminator check was not
  restored directly and raised a historical newline-parsing detail. Blum
  explained that checking length first rejects the input before
  `hex2bin()` writes key bytes. The three-message thread contains no
  NAK, formal review trailer, or stable nomination. [Original
  patch](https://lore.kernel.org/dm-
  devel/20260813081335.40282-3-thorsten.blum@linux.dev/) · [Review and
  author’s reply](https://lore.kernel.org/dm-
  devel/an44CG_PDBM4KCCv@linux.dev/)
- **4.2 Record:** `b4 dig -w` identified all four listed DM maintainers
  as recipients: Alasdair Kergon, Mike Snitzer, Mikulas Patocka, and
  Benjamin Marzinski. Andy Shevchenko, `dm-devel`, and `linux-kernel`
  were also included. Shevchenko supplied the technical feedback.
- **4.3 Record:** The original post supplies the concrete 33-character
  example. A lore search for that symptom returned the submission and
  its two replies. The number of affected installations is unverified.
- **4.4 Record:** `b4 dig -a` identified a standalone patch. An author-
  and-subsystem search found the key-wiping patch posted separately two
  days later.
- **4.5 Record:** Exact-subject and introducing-SHA searches of the
  stable list returned no results. Broader terms returned release
  traffic. I found no stable-specific technical objection or request in
  those searches.

### Phase 5 — Code semantics

- **5.1 Record:** `crypt_set_key()` is the only modified function.
- **5.2 Record:** It has two direct callers. `crypt_ctr_cipher()` sets
  the key during table construction. `crypt_message()` sets a
  replacement key on a suspended target. The latter checks the rounded
  byte count, so it also admits an extra character before the fix.
  [Constructor caller](/home/sasha/linux-cve/drivers/md/dm-crypt.c:3046)
  · [Message caller](/home/sasha/linux-cve/drivers/md/dm-crypt.c:3647)
- **5.3 Record:** Raw input passes through `hex2bin()` and then
  `crypt_setkey()`, which calls the skcipher or AEAD key setter. The
  valid-key flag is set on success. This explains the practical failure:
  if the cipher accepts the decoded prefix length, key setup can
  succeed. [Cipher key installation](/home/sasha/linux-
  cve/drivers/md/dm-crypt.c:2387)
- **5.4 Record:** Table load reaches `crypt_ctr()` through
  `populate_table()` and `dm_table_add_target()`. A target-message ioctl
  dispatches to `crypt_message()`. The userspace control ioctl requires
  `CAP_SYS_ADMIN`. Early-boot DM configuration can also construct a
  `crypt` target. The affected operations are key setup and replacement,
  outside ordinary block I/O. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/md/dm-ioctl.c:1997) · [Capability
  check](/home/sasha/linux-cve/drivers/md/dm-ioctl.c:2179) · [Target
  constructor dispatch](/home/sasha/linux-cve/drivers/md/dm-table.c:749)
  · [Early-boot target list](/home/sasha/linux-cve/drivers/md/dm-
  init.c:44)
- **5.5 Record:** Nearby targets support the same validation principle.
  `dm-integrity` rejects an odd key-string length before decoding. `dm-
  verity` checks exact lengths for its salt and root digest. [Integrity
  key parser](/home/sasha/linux-cve/drivers/md/dm-integrity.c:4474) ·
  [Verity digest parser](/home/sasha/linux-cve/drivers/md/dm-verity-
  target.c:1536)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The checked-out parser still
  calls `hex2bin()` with the rounded byte count and has no exact-length
  guard. [Kernel version](/home/sasha/linux-cve/Makefile:2) · [Local
  decode call](/home/sasha/linux-cve/drivers/md/dm-crypt.c:2618)
- **6.2 Record:** **Clean apply.** `git apply --check --verbose`
  accepted the upstream commit diff. I also applied it to a temporary
  copy of the file from `HEAD`. The local `int key_string_len` and
  `memset()` cleanup require no adjustment to the hunk.
- **6.3 Record:** No equivalent fix is present. A history search found
  `31998ef19385`, which validates trailing characters in numeric fields
  such as sector offsets. Inspection confirmed it does not validate raw
  key strings. The later `6fc51504388c` adds a cast to one size
  calculation and retains the rounding.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — device-mapper encrypted block storage.
  Exposure is specific to the `crypt` target, built under
  `CONFIG_DM_CRYPT`. [Kconfig](/home/sasha/linux-
  cve/drivers/md/Kconfig:294) · [Build rule](/home/sasha/linux-
  cve/drivers/md/Makefile:57)
- **7.2 Record:** The subsystem is actively maintained. The latest 20
  local DM file-history entries include November 2026 fixes in snapshot,
  bufio, writecache, integrity, and dm-crypt. The decoder regression
  itself dates to 2017.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are administrators or boot
  configurations supplying raw hexadecimal keys to dm-crypt. The driver
  documents raw hexadecimal and kernel-keyring forms separately. [Key
  format and configuration example](/home/sasha/linux-
  cve/Documentation/admin-guide/device-mapper/dm-crypt.rst:51)
- **8.2 Record:** The trigger is deterministic: an odd-length raw string
  has a valid hexadecimal prefix whose decoded length the configured
  cipher accepts. Both table construction and suspended key replacement
  can reach it. The ioctl capability check rules out direct invocation
  by an unprivileged user. Field frequency is unknown.
- **8.3 Record:** **MEDIUM severity.** The verified failure is silent
  acceptance of malformed encryption configuration. Two input strings
  differing only in the discarded final character install identical key
  bytes. The evidence establishes neither a crash nor a confidentiality
  breach.
- **8.4 Record:** **Moderate benefit, low regression risk.** Stable
  users gain an immediate error when they supply an incomplete key byte.
  An existing malformed table can fail on reload or at boot. If its
  final character was the discarded one, removing that character
  preserves the exact bytes previously used. Correctly encoded keys
  follow the existing path.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the confirmed local
  regression, silent key truncation on two administrative paths, clean
  application, and focused tests. The substantive downside is
  compatibility with malformed configurations. Field prevalence and
  full-kernel runtime behavior were not independently measured.
- **9.2 Record:** The six requested criteria assess as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The guard enforces two hex
  characters per byte. Isolated tests passed with `CONFIG_KEYS` enabled
  and disabled. |
  | Fixes a real user-visible bug | PASS | A malformed raw key can
  otherwise be accepted when the cipher accepts its decoded prefix. |
  | Important issue | PASS | Silently discarding part of supplied
  encryption key material is a substantive configuration error. |
  | Small and contained | PASS | Three added lines in one function,
  including the blank line. |
  | No new feature or API | PASS | Restores the former input constraint
  through the existing `-EINVAL` path. |
  | Applies to this tree | PASS | The unmodified upstream diff passed
  the apply check against v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  runtime correctness fix.
- **9.4 Record:** Recommend the standalone commit for the checked-out
  tree. The verified benefit outweighs the bounded compatibility cost.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Checked repository root, `HEAD`, `git describe`, and Makefile
version. A path-limited subject search located `ba56ca86f925` on
`origin/master`. Read its full message and trailers and matched both
supplied diff blob IDs. The matching project directory had no `memory/`
index. |
| 2 | Read `git show --numstat`, the full hunk, both local size helpers,
and the decoder loop. Compared `HEAD` with the candidate’s parent to
identify the nearby wipe and type differences. |
| 3 | Blamed the size and decode lines, inspected `e944e03e336f` and
`624c30d967ac`, and checked ancestry against v4.11, v4.12-rc1, v4.12,
and `HEAD`. Reviewed path-limited file, function, and author history and
the DM maintainer entry. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all three
messages from the downloaded mbox. The installed `b4` rejected combined
output modes, so I ran them separately. Some web fetches failed,
including HTTP 403 responses. Direct archive requests and the mbox
recovered the submission, replies, author search, symptom search, and
stable-list search results. [Review thread](https://lore.kernel.org/dm-
devel/20260813081335.40282-3-thorsten.blum@linux.dev/) |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source reads
established the direct callers, ioctl and early-boot dispatch,
capability requirement, key installation, resume check, and sibling
validation patterns. |
| 6 | Verified the relevant working files against `HEAD`, inspected
recent local history and possible alternative fixes, ran the clean-apply
check, and applied the diff in a temporary directory. The checkout’s
driver file remained identical to `HEAD`. |
| 7 | Read Kconfig, Makefile, and `MAINTAINERS`. Inspected the last 20
path-limited DM changes and their recent dates. |
| 8 | Compiled the patched local parser and local hex decoder in an
isolated harness. **128 raw lengths and five special cases passed in
each `CONFIG_KEYS` configuration.** Checks covered decoded bytes, odd-
length rejection before key-buffer modification, valid-key state, input
wiping, the hyphen marker, invalid hex, and keyring routing. Kernel
services and cipher installation were stubbed. A live encrypted-device
test and field incidence remain unverified. |
| 9 | Read the checkout’s stable rules, verified the candidate is in
`origin/master`, and weighed the confirmed behavior, test scope,
applicability, and malformed-configuration compatibility cost. |

**YES**

 drivers/md/dm-crypt.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
index df1a4d0cda6bc..97d45e15cefb6 100644
--- a/drivers/md/dm-crypt.c
+++ b/drivers/md/dm-crypt.c
@@ -2615,6 +2615,9 @@ static int crypt_set_key(struct crypt_config *cc, char *key)
 	kfree_sensitive(cc->key_string);
 	cc->key_string = NULL;
 
+	if (cc->key_size && key_string_len != cc->key_size * 2)
+		goto out;
+
 	/* Decode key from its hex representation. */
 	if (cc->key_size && hex2bin(cc->key, key, cc->key_size) < 0)
 		goto out;
-- 
2.53.0

