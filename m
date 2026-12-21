Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874807;
	b=xp+PMpP9V2uRUGnDVjXwowrEUFgsPnzi7YDtXYgJ8F4EaYNGT8BJ58u6z5of3cS/wQGx
	 GBqLrlGXOghzkHhXy529LJ8GsUegvnzNfD/Ntborh09VX1isQ+nenNLVpKLYBANafK38d
	 ptOhQ45NZ5gc8967maMGr/bR9tDcwjvWhkxzV5AtyQmDkUpRVqBFmca8FIyXO7RMacnff
	 Gq+9uKefFXxrHUlDrfjfcHEhyJAslN1eS4uc3NY29IItj2CuxPt3h0TbdkL+/X9Mqp+gp
	 bofBMPWbBegxBoiOTWM3tnnGu+sRg6LKnvrCFzIjOj6ouNv5+nXQyu/gjNQyLGPXMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=blSoU2o8A2dU3C3cfVkdGG/6bcT9oxy1H/UqW0NFJRQ=;
	b=aZvsoQJ7jB8v9j11hp72dmuE+ns1A2hfmdUixlryeIS/plWJc79jtXSeiQy03qA8r5We
	 mtpLJWMzBOXLpnFFxeWPe4YNRLHyEdzp0tykjN4Y15mpqjrLV8hRBOXxYD71DpzWZNqXw
	 H0ku/ULuWyyS4bjDINcrQ6D57B+1ppcOTuhbfM4TjJEtlXg6i3SgcjL3llI17wz+IiI4t
	 KOvPnJKc446p8FaB2evUhd9dA7VWnuEhn9pN2Yl9QYQcT2KNhKsPpkI3vZd8CF8e2W5Kl
	 Obdoy3vCC3BheiJ2zvaB/pDrWXEYXcR5vmiFvCdwfyleLgKb1XJmIk/X+AOviaEeS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeReaW1o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4030A60839E5;
	Mon, 21 Dec 2026 17:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeReaW1o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5F41F000D9;
	Mon, 21 Dec 2026 17:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874807;
	bh=blSoU2o8A2dU3C3cfVkdGG/6bcT9oxy1H/UqW0NFJRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OeReaW1oxzH/t9mKxFgXqlV+LTE5SfHo3DrIwcepNIxYemQP4/J5nkQRTPK5fdOMo
	 5ECRHyDuo6KqbzDphIhVjqblgfGmlcf8QzxAUUuNdk6SmYoNMFCn7MKsKNumRCuFu+
	 q6bPJWrvtfeGacFQBMOj9PahKNceFkdhDurHqfMOiujfd7QyuiaVFgO35e/jcav8Mj
	 9wD1cBVW15LX3q3CKtCSMI0mbLys78UReazBwS3yaa8cHPBLgD3X2WoMn0fedgCOK9
	 Jw5+RWwNesJMukLTWujY6etDlLmdix6UtmFfXpAsgrLCPGhGUBs0ulowwRzIMudXDL
	 t66cC8jgMJ5lw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	john.allen@amd.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] crypto: ccp - repair all kernel-doc comments
Date: Mon, 21 Dec 2026 12:03:06 -0500
Message-ID: <20261221171316.1184659-871-sashal@kernel.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit 75ed7550da436aeefbe86c1d3e46d9d7e4fcc940 ]

Eliminate all kernel-doc warnings in <linux/ccp.h>:
- add Returns: for function return values
- use the enum keyword when describing an enum in kernel-doc
- add missing enum value descriptions
- add or repair missing struct member descriptions
- use nested struct notation as needed

Warning: include/linux/ccp.h:30 No description found for return value
 of 'ccp_present'
Warning: include/linux/ccp.h:42 No description found for return value
 of 'ccp_version'
Warning: include/linux/ccp.h:67 No description found for return value
 of 'ccp_enqueue_cmd'
Warning: include/linux/ccp.h:97 cannot understand function prototype:
 'enum ccp_aes_type'
Warning: include/linux/ccp.h:114 cannot understand function prototype:
 'enum ccp_aes_mode'
Warning: include/linux/ccp.h:128 Enum value 'CCP_AES_MODE_GHASH' not
 described in enum 'ccp_aes_mode'
Warning: include/linux/ccp.h:128 Enum value 'CCP_AES_MODE_GCTR' not
 described in enum 'ccp_aes_mode'
Warning: include/linux/ccp.h:128 Enum value 'CCP_AES_MODE_GCM' not
 described in enum 'ccp_aes_mode'
Warning: include/linux/ccp.h:128 Enum value 'CCP_AES_MODE_GMAC' not
 described in enum 'ccp_aes_mode'
Warning: include/linux/ccp.h:134 cannot understand function prototype:
 'enum ccp_aes_action'
Warning: include/linux/ccp.h:190 struct member 'authsize' not described
 in 'ccp_aes_engine'
Warning: include/linux/ccp.h:190 struct member 'aad_len' not described
 in 'ccp_aes_engine'
Warning: include/linux/ccp.h:202 cannot understand function prototype:
 'enum ccp_xts_aes_unit_size'
Warning: include/linux/ccp.h:245 struct member 'type' not described in
 'ccp_xts_aes_engine'
Warning: include/linux/ccp.h:255 cannot understand function prototype:
 'enum ccp_sha_type'
Warning: include/linux/ccp.h:394 cannot understand function prototype:
 'enum ccp_passthru_bitwise'
Warning: include/linux/ccp.h:410 cannot understand function prototype:
 'enum ccp_passthru_byteswap'
Warning: include/linux/ccp.h:472 struct member 'src_dma' not described
 in 'ccp_passthru_nomap_engine'
Warning: include/linux/ccp.h:472 struct member 'dst_dma' not described
 in 'ccp_passthru_nomap_engine'
Warning: include/linux/ccp.h:472 Excess struct member 'src' description in
 'ccp_passthru_nomap_engine' (did you mean one of: 'src_len', 'src_dma')
Warning: include/linux/ccp.h:472 Excess struct member 'dst' description in
 'ccp_passthru_nomap_engine' (did you mean one of: 'dst_dma')
Warning: include/linux/ccp.h:489 cannot understand function prototype:
 'enum ccp_ecc_function'
Warning: include/linux/ccp.h:587 struct member 'u' not described in
 'ccp_ecc_engine'
Warning: include/linux/ccp.h:587 Excess struct member 'mm' description in
 'ccp_ecc_engine' (did you mean one of: 'u.mm')
Warning: include/linux/ccp.h:587 Excess struct member 'pm' description in
 'ccp_ecc_engine' (did you mean one of: 'u.pm')
Warning: include/linux/ccp.h:602 cannot understand function prototype:
 'enum ccp_engine'

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Tom Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the documentation fix to the checked-out Linux v7.3.6 tree,
with one wording correction.** The patch applies cleanly and takes the
local strict kernel-doc check from 35 warning emissions and exit status
3 to zero warnings and exit status 0. Change the proposed `@authsize`
description to `length in bytes of the GCM authentication tag`. The
driver uses that value to copy and verify the tag, and the corrected
wording also passed the strict check. [GCM request
setup](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-crypto-aes-
galois.c:120) · [Tag handling](/home/sasha/linux-
cve/drivers/crypto/ccp/ccp-ops.c:881)

### Phase 1 — Commit message

| Step | Record: findings |
|---|---|
| 1.1 Subject | `crypto: ccp`, verb `repair`. Commit `75ed7550da43`
repairs kernel-doc comments in the AMD Cryptographic Coprocessor header.
|
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Acked-by: Tom Lendacky <thomas.lendacky@amd.com>` · `Signed-off-by:
Herbert Xu <herbert@gondor.apana.org.au>`. These are the complete commit
trailers. |
| 1.3 Body | The author lists 26 warnings covering return sections,
unrecognized enum headings, undocumented values and fields, obsolete
field names, and incorrect ECC union paths. The reported symptom is
documentation extraction failure or warnings. The message identifies no
affected release, runtime failure, or separate bug report. |
| 1.4 Hidden fix | The documentation defect is explicit. Comparing the
header text outside comments found identical C declarations and
definitions. |

### Phase 2 — Diff

| Step | Record: findings |
|---|---|
| 2.1 Inventory | One file, `include/linux/ccp.h`, with 38 insertions
and 20 deletions. No function body changes. |
| 2.2 Before and after | **First supplied hunk:** marks the return
sections for `ccp_present`, `ccp_version`, and `ccp_enqueue_cmd`. It
identifies the AES, XTS, and SHA enums by type, corrects the duplicated
AES action heading, documents four GCM-related modes and two SHA
variants, describes AES `authsize` and `aad_len` and XTS `type`, and
marks internal enum sentinels private. **Second hunk:** fixes the
passthrough and ECC enum headings, marks passthrough sentinels private,
and replaces `src` and `dst` with the actual `src_dma` and `dst_dma`
field names. **Third hunk:** documents `u`, `u.mm`, and `u.pm`, fixes
the engine enum heading and its XTS and 3DES identifiers, and marks its
sentinel private. |
| 2.3 Mechanism | Kernel-doc uses headings and member paths to associate
prose with declarations. The old text names fields that do not exist and
leaves real fields undescribed. The patch repairs those associations. |
| 2.4 Quality | The parser accepts the entire patched header. One new
description is inaccurate: `authsize` is the GCM authentication-tag
length. The driver accepts lengths including 4, 8, and 12 bytes and uses
the selected length when comparing tags. [Size
validation](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-ops.c:673) ·
[Tag comparison](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-ops.c:896)
|

### Phase 3 — Git history

| Step | Record: findings |
|---|---|
| 3.1 Blame | The original enum headings, enqueue prose, and ECC labels
trace to `63b945091a07`, first present in v3.14. Later omissions
accumulated with CCP versioning, DMA support, GCM, SHA-384/512, 3DES,
and XTS. `9f00baf74e4b` introduced `authsize` in v5.3. These are
historical introduction points. The backport target is v7.3.6. |
| 3.2 Fixes target | No `Fixes:` trailer. Blame independently identified
the relevant introducing commits and ancestry checks confirmed their
presence in local `HEAD`. |
| 3.3 Related history | The latest local header change was
`a24d22b225ce`, the 2020 SHA header split. Earlier changes explain the
stale comments, including `58ea8abf4904` for DMA and `36cf515b9bbe` for
GCM. The candidate needs neither a preparatory refactor nor another
patch in a series. |
| 3.4 Author | Randy Dunlap authored this patch and a separate CCP
documentation cleanup, `360094ceb235`, for `psp-sev.h`. Local
`MAINTAINERS` lists Tom Lendacky and John Allen for CCP, and Herbert Xu
for the Crypto API. Lendacky supplied the acknowledgment. [CCP
maintainers](/home/sasha/linux-cve/MAINTAINERS:1078) · [Crypto API
maintainers](/home/sasha/linux-cve/MAINTAINERS:6961) |
| 3.5 Prerequisites | The candidate’s parent header and the local header
have the same Git blob ID. The local parser understands the added
syntax. No prerequisite or conflict resolution is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: findings |
|---|---|
| 4.1 Submission and review | `b4 dig` received server errors from lore.
The archive mirror yielded Dunlap’s September 1 submission, Lendacky’s
September 9 acknowledgment, and Xu’s September 16 acceptance. All 58
added and removed lines in the mailed diff match the commit. The subject
search found those three messages and no later revision, objection, or
stable nomination. [Original
submission](https://lists.openwall.net/linux-kernel/2026/09/01/2915) ·
[Review thread](https://lore-kernel.gnuweeb.org/linux-
crypto/20260901185438.31038-1-rdunlap@infradead.org/T/) |
| 4.2 Recipients | The original went to LKML and copied `linux-crypto`,
Lendacky, Allen, Xu, David S. Miller, and Dunlap. The acknowledgment
came from a listed CCP maintainer. [Original mail
headers](https://lists.openwall.net/linux-kernel/2026/09/01/2915) |
| 4.3 Bug report | The submission itself contains the diagnostic report.
It identifies no separate reporter, affected-user count, or runtime
incident. [Author’s report](https://lkml.iu.edu/2609.0/02438.html) |
| 4.4 Series | The submission is a standalone `[PATCH]`. The separate
`psp-sev.h` cleanup touches a different header and is unnecessary for
this fix. [Original submission](https://lists.openwall.net/linux-
kernel/2026/09/01/2915) |
| 4.5 Stable discussion | The stable archive mirror returned no results
for the subject. A broader diagnostic-text search timed out and its
retry reached an anti-bot page. Stable discussion under a different
subject remains unverified and carries no weight in the verdict. [Stable
subject search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22repair+all+kernel-
doc+comments%22+AND+s%3Accp) |

### Phase 5 — Code semantics

| Step | Record: findings |
|---|---|
| 5.1 Functions | Zero functions modified or added. Three existing
function declarations receive revised documentation. |
| 5.2 Callers | Within the driver, `ccp_present()` serves crypto
initialization and v5 debugfs teardown. `ccp_version()` serves algorithm
registration and XTS operations. `ccp_enqueue_cmd()` serves crypto
request submission, completion processing, and DMA command issue. |
| 5.3 Callees and behavior | The presence and version implementations
inspect the device list under its read lock. The enqueue implementation
returns `-EINPROGRESS` for ordinary queueing and `-EBUSY` when it
accepts a backlogged command. The revised return prose agrees with these
paths. [Implementations](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-
dev.c:232) |
| 5.4 Reachability | A GCM request reaches `ccp_aes_gcm_crypt()`, then
`ccp_crypto_enqueue_request()`, `ccp_crypto_enqueue_cmd()`, and
`ccp_enqueue_cmd()`. The changed comments enter a separate, directly
tested path when kernel-doc reads the header. Reproducing the warnings
requires neither hardware nor a crypto request. [GCM
submission](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-crypto-aes-
galois.c:135) · [Queue submission](/home/sasha/linux-
cve/drivers/crypto/ccp/ccp-crypto-main.c:237) |
| 5.5 Similar patterns | `ccp-dev.c` also has free-form return prose for
these functions. The candidate is scoped to the header. The `/* private:
*/` convention also appears in local kernel headers. [CCP source
comments](/home/sasha/linux-cve/drivers/crypto/ccp/ccp-dev.c:227) ·
[Private-member example](/home/sasha/linux-
cve/include/linux/skbuff.h:953) |

### Phase 6 — Local applicability

| Step | Record: findings |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile independently reports 7.3.6. The checked-
out header and `HEAD:include/linux/ccp.h` both match the candidate
preimage `868924dec5a17`. [Local version](/home/sasha/linux-
cve/Makefile:2) · [Local header](/home/sasha/linux-
cve/include/linux/ccp.h:26) |
| 6.2 Application | `git apply --check --verbose` passed against the
checkout. The proposed one-line wording adjustment is for documentation
accuracy. It is unnecessary for mechanical application. |
| 6.3 Equivalent fix | The exact preimage match, path-limited history
search, and reproduced diagnostics establish that the documentation
defect is present locally. |

### Phase 7 — Subsystem

| Step | Record: findings |
|---|---|
| 7.1 Criticality | **Peripheral, driver-specific.** The affected
interface belongs to the AMD CCP driver. The observed defect affects
readers and checkers of its documentation. |
| 7.2 Activity | The driver is active. Its recent local history includes
IRQ teardown and ioctl fixes in November 2026. The public CCP header has
had little churn, with its latest local change in 2020. |

### Phase 8 — Impact and risk

| Step | Record: findings |
|---|---|
| 8.1 Population | Developers and builders who check this header, and
readers of its extracted API documentation. |
| 8.2 Trigger | Running the local checker directly on the header
reproduces the issue without elevated privileges or CCP hardware. With
`-none -Wall -Werror`, it emitted 35 warnings, including repeated
diagnostics, and exited 3. |
| 8.3 Severity | **Low.** The strict documentation check fails and the
extracted interface descriptions are incomplete. A full kernel or Sphinx
build failure was not established. |
| 8.4 Trade-off | The benefit is a reproducibly clean check and accurate
names for existing fields and enum values. Runtime regression risk is
negligible because the C text outside comments is identical. The
verified documentation risk is the new `authsize` wording, which the
one-line adjustment resolves. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The exact preimage match, clean application, reproduced
warnings, successful post-patch check, and maintainer acknowledgment
favor the backport. Its limited audience, inaccurate `authsize` wording,
and size with context weigh against taking it verbatim. Full-build
impact and stable discussion under other subjects remain unverified.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **FAIL as written** | Both parser
tests pass after the patch, but the new `authsize` description conflicts
with the implementation. The corrected wording also passed. |
| 2. Fixes a real bug affecting users | **PASS** | The checked-out
documentation checker fails in strict mode, and the old comments
identify nonexistent members. |
| 3. Fixes an important operational issue | **FAIL** | The demonstrated
failure is confined to documentation checking. Severity is low. |
| 4. Small and contained | **FAIL on the literal size limit** | The
change is confined to one header and 58 edited lines. Its standard
three-line-context diff also contains 155 context lines, exceeding the
local rule’s 100 lines with context. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 5. Introduces no feature or API | **PASS** | The non-comment C text is
identical. |
| 6. Applies to the local tree | **PASS** | Exact preimage and
successful `git apply --check`. |

**9.3 Record:** The documentation-fix exception specified in the review
criteria applies. The verified failure is in a strict header
documentation check.

**9.4 Record:** Backport the repair to v7.3.6 with the corrected tag-
length description. That preserves the demonstrated benefit and
addresses the substantive accuracy issue found in review.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by subject in path-limited Git history. Read
its full message, counted 26 `Warning:` entries, and recorded all three
trailers. |
| 2 | Inspected `git show --numstat` and the zero-context and standard-
context diffs. Counted 38 additions, 20 removals, 22 standard-context
hunks, and 155 context lines. `git diff --check` passed. Compared both
headers after stripping C comments and normalizing whitespace. They
matched. |
| 3 | Ran line-range blame, path-limited header and author logs, and
`git merge-base --is-ancestor` against local `HEAD` and release tags.
Checked author and reviewer roles in `MAINTAINERS`. |
| 4 | Tried `b4 dig -c`, `-a`, and `-w`. Direct lore access failed.
Retrieved the original mail and replies from mirrors, compared the
posted edits with Git, and searched the crypto and stable archives. The
broader stable diagnostic search remained unverified. |
| 5 | Used `git grep` and source inspection for callers, queue return
paths, GCM field assignment, tag comparison, and sibling comment
conventions. Semcode was unavailable. |
| 6 | Verified `HEAD`, the Makefile version, both local header blob IDs,
and the candidate’s parent blob. Ran the clean-application check and
searched local history for an equivalent repair. |
| 7 | Inspected the latest 20 CCP-driver changes, the header history,
and subsystem ownership. |
| 8 | Ran local `scripts/kernel-doc -none -Werror` before and after:
**29 warning emissions to 0**. Repeated with `-Wall`: **35 to 0**. Both
baseline runs exited 3 and both candidate runs exited 0. Repeated the
strict check on a temporary copy with corrected `authsize` wording: **0
warnings, exit 0**. |
| 9 | Compared the evidence with the checkout’s stable rules and the
requested documentation exception. Verified the tracked header was
untouched. The initial sandbox startup failed from exhausted temporary
inodes. The local checks completed outside it, and all commands finished
before the verdict. |

**YES**

 include/linux/ccp.h | 58 +++++++++++++++++++++++++++++----------------
 1 file changed, 38 insertions(+), 20 deletions(-)

diff --git a/include/linux/ccp.h b/include/linux/ccp.h
index 868924dec5a17..e6c599243f116 100644
--- a/include/linux/ccp.h
+++ b/include/linux/ccp.h
@@ -26,7 +26,7 @@ struct ccp_cmd;
 /**
  * ccp_present - check if a CCP device is present
  *
- * Returns zero if a CCP device is present, -ENODEV otherwise.
+ * Returns: zero if a CCP device is present, -ENODEV otherwise.
  */
 int ccp_present(void);
 
@@ -38,7 +38,7 @@ int ccp_present(void);
 /**
  * ccp_version - get the version of the CCP
  *
- * Returns a positive version number, or zero if no CCP
+ * Returns: a positive version number, or zero if no CCP
  */
 unsigned int ccp_version(void);
 
@@ -61,9 +61,9 @@ unsigned int ccp_version(void);
  * will be -EINPROGRESS. Any other "err" value during callback is
  * the result of the operation.
  *
- * The cmd has been successfully queued if:
- *   the return code is -EINPROGRESS or
- *   the return code is -EBUSY and CCP_CMD_MAY_BACKLOG flag is set
+ * Returns: The cmd has been successfully queued if:
+ * * the return code is -EINPROGRESS or
+ * * the return code is -EBUSY and CCP_CMD_MAY_BACKLOG flag is set
  */
 int ccp_enqueue_cmd(struct ccp_cmd *cmd);
 
@@ -89,7 +89,7 @@ static inline int ccp_enqueue_cmd(struct ccp_cmd *cmd)
 
 /***** AES engine *****/
 /**
- * ccp_aes_type - AES key size
+ * enum ccp_aes_type - AES key size
  *
  * @CCP_AES_TYPE_128: 128-bit key
  * @CCP_AES_TYPE_192: 192-bit key
@@ -99,11 +99,12 @@ enum ccp_aes_type {
 	CCP_AES_TYPE_128 = 0,
 	CCP_AES_TYPE_192,
 	CCP_AES_TYPE_256,
+	/* private: */
 	CCP_AES_TYPE__LAST,
 };
 
 /**
- * ccp_aes_mode - AES operation mode
+ * enum ccp_aes_mode - AES operation mode
  *
  * @CCP_AES_MODE_ECB: ECB mode
  * @CCP_AES_MODE_CBC: CBC mode
@@ -111,6 +112,10 @@ enum ccp_aes_type {
  * @CCP_AES_MODE_CFB: CFB mode
  * @CCP_AES_MODE_CTR: CTR mode
  * @CCP_AES_MODE_CMAC: CMAC mode
+ * @CCP_AES_MODE_GHASH: GHASH mode
+ * @CCP_AES_MODE_GCTR: GCTR mode
+ * @CCP_AES_MODE_GCM: GCM mode
+ * @CCP_AES_MODE_GMAC: GMAC mode
  */
 enum ccp_aes_mode {
 	CCP_AES_MODE_ECB = 0,
@@ -123,11 +128,12 @@ enum ccp_aes_mode {
 	CCP_AES_MODE_GCTR,
 	CCP_AES_MODE_GCM,
 	CCP_AES_MODE_GMAC,
+	/* private: */
 	CCP_AES_MODE__LAST,
 };
 
 /**
- * ccp_aes_mode - AES operation mode
+ * enum ccp_aes_action - AES operation mode
  *
  * @CCP_AES_ACTION_DECRYPT: AES decrypt operation
  * @CCP_AES_ACTION_ENCRYPT: AES encrypt operation
@@ -135,6 +141,7 @@ enum ccp_aes_mode {
 enum ccp_aes_action {
 	CCP_AES_ACTION_DECRYPT = 0,
 	CCP_AES_ACTION_ENCRYPT,
+	/* private: */
 	CCP_AES_ACTION__LAST,
 };
 /* Overloaded field */
@@ -146,6 +153,7 @@ enum ccp_aes_action {
  * @type: AES operation key size
  * @mode: AES operation mode
  * @action: AES operation (decrypt/encrypt)
+ * @authsize: AES block request size
  * @key: key to be used for this AES operation
  * @key_len: length in bytes of key
  * @iv: IV to be used for this AES operation
@@ -156,6 +164,7 @@ enum ccp_aes_action {
  * @cmac_final: indicates final operation when running in CMAC mode
  * @cmac_key: K1/K2 key used in final CMAC operation
  * @cmac_key_len: length in bytes of cmac_key
+ * @aad_len: length in bytes of Additional Authenticated Data
  *
  * Variables required to be set when calling ccp_enqueue_cmd():
  *   - type, mode, action, key, key_len, src, dst, src_len
@@ -192,7 +201,7 @@ struct ccp_aes_engine {
 
 /***** XTS-AES engine *****/
 /**
- * ccp_xts_aes_unit_size - XTS unit size
+ * enum ccp_xts_aes_unit_size - XTS unit size
  *
  * @CCP_XTS_AES_UNIT_SIZE_16: Unit size of 16 bytes
  * @CCP_XTS_AES_UNIT_SIZE_512: Unit size of 512 bytes
@@ -206,11 +215,13 @@ enum ccp_xts_aes_unit_size {
 	CCP_XTS_AES_UNIT_SIZE_1024,
 	CCP_XTS_AES_UNIT_SIZE_2048,
 	CCP_XTS_AES_UNIT_SIZE_4096,
+	/* private: */
 	CCP_XTS_AES_UNIT_SIZE__LAST,
 };
 
 /**
  * struct ccp_xts_aes_engine - CCP XTS AES operation
+ * @type: ccp_aes_type - AES key size
  * @action: AES operation (decrypt/encrypt)
  * @unit_size: unit size of the XTS operation
  * @key: key to be used for this XTS AES operation
@@ -247,11 +258,13 @@ struct ccp_xts_aes_engine {
 
 /***** SHA engine *****/
 /**
- * ccp_sha_type - type of SHA operation
+ * enum ccp_sha_type - type of SHA operation
  *
  * @CCP_SHA_TYPE_1: SHA-1 operation
  * @CCP_SHA_TYPE_224: SHA-224 operation
  * @CCP_SHA_TYPE_256: SHA-256 operation
+ * @CCP_SHA_TYPE_384: SHA-384 operation
+ * @CCP_SHA_TYPE_512: SHA-512 operation
  */
 enum ccp_sha_type {
 	CCP_SHA_TYPE_1 = 1,
@@ -259,6 +272,7 @@ enum ccp_sha_type {
 	CCP_SHA_TYPE_256,
 	CCP_SHA_TYPE_384,
 	CCP_SHA_TYPE_512,
+	/* private: */
 	CCP_SHA_TYPE__LAST,
 };
 
@@ -384,7 +398,7 @@ struct ccp_rsa_engine {
 
 /***** Passthru engine *****/
 /**
- * ccp_passthru_bitwise - type of bitwise passthru operation
+ * enum ccp_passthru_bitwise - type of bitwise passthru operation
  *
  * @CCP_PASSTHRU_BITWISE_NOOP: no bitwise operation performed
  * @CCP_PASSTHRU_BITWISE_AND: perform bitwise AND of src with mask
@@ -398,11 +412,12 @@ enum ccp_passthru_bitwise {
 	CCP_PASSTHRU_BITWISE_OR,
 	CCP_PASSTHRU_BITWISE_XOR,
 	CCP_PASSTHRU_BITWISE_MASK,
+	/* private: */
 	CCP_PASSTHRU_BITWISE__LAST,
 };
 
 /**
- * ccp_passthru_byteswap - type of byteswap passthru operation
+ * enum ccp_passthru_byteswap - type of byteswap passthru operation
  *
  * @CCP_PASSTHRU_BYTESWAP_NOOP: no byte swapping performed
  * @CCP_PASSTHRU_BYTESWAP_32BIT: swap bytes within 32-bit words
@@ -412,6 +427,7 @@ enum ccp_passthru_byteswap {
 	CCP_PASSTHRU_BYTESWAP_NOOP = 0,
 	CCP_PASSTHRU_BYTESWAP_32BIT,
 	CCP_PASSTHRU_BYTESWAP_256BIT,
+	/* private: */
 	CCP_PASSTHRU_BYTESWAP__LAST,
 };
 
@@ -450,8 +466,8 @@ struct ccp_passthru_engine {
  * @byte_swap: byteswap operation to perform
  * @mask: mask to be applied to data
  * @mask_len: length in bytes of mask
- * @src: data to be used for this operation
- * @dst: data produced by this operation
+ * @src_dma: data to be used for this operation
+ * @dst_dma: data produced by this operation
  * @src_len: length in bytes of data used for this operation
  * @final: indicate final pass-through operation
  *
@@ -478,7 +494,7 @@ struct ccp_passthru_nomap_engine {
 #define CCP_ECC_MAX_OUTPUTS	3
 
 /**
- * ccp_ecc_function - type of ECC function
+ * enum ccp_ecc_function - type of ECC function
  *
  * @CCP_ECC_FUNCTION_MMUL_384BIT: 384-bit modular multiplication
  * @CCP_ECC_FUNCTION_MADD_384BIT: 384-bit modular addition
@@ -564,8 +580,9 @@ struct ccp_ecc_point_math {
  * @function: ECC function to perform
  * @mod: ECC modulus
  * @mod_len: length in bytes of modulus
- * @mm: module math parameters
- * @pm: point math parameters
+ * @u: union for math parameters
+ * @u.mm: module math parameters
+ * @u.pm: point math parameters
  * @ecc_result: result of the ECC operation
  *
  * Variables required to be set when calling ccp_enqueue_cmd():
@@ -589,11 +606,11 @@ struct ccp_ecc_engine {
 
 
 /**
- * ccp_engine - CCP operation identifiers
+ * enum ccp_engine - CCP operation identifiers
  *
  * @CCP_ENGINE_AES: AES operation
- * @CCP_ENGINE_XTS_AES: 128-bit XTS AES operation
- * @CCP_ENGINE_RSVD1: unused
+ * @CCP_ENGINE_XTS_AES_128: 128-bit XTS AES operation
+ * @CCP_ENGINE_DES3: 3DES operation
  * @CCP_ENGINE_SHA: SHA operation
  * @CCP_ENGINE_RSA: RSA operation
  * @CCP_ENGINE_PASSTHRU: pass-through operation
@@ -609,6 +626,7 @@ enum ccp_engine {
 	CCP_ENGINE_PASSTHRU,
 	CCP_ENGINE_ZLIB_DECOMPRESS,
 	CCP_ENGINE_ECC,
+	/* private: */
 	CCP_ENGINE__LAST,
 };
 
-- 
2.53.0

