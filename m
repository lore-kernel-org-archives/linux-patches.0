Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874728;
	b=Pbw7BCjN+lk2HjCc6gJm04XkcH44eQI9VdhQ7NIc/ibuHpDzazJKRRIBBzqE++A+h+EY
	 IZlbHK+kCxZmqGKbZNj9ZFUJK4MQztppMUVlDpxuwNU2fGv0C4akStoH8NkOj1rZvwHLL
	 0CZ5j866sIKavn/B/pIxUkwlMAjc17/GcFrElbeYXABz1HSxk9Z3mFje5UqwFuVWQQ/Kn
	 ttOD/xe/Gv8PgZKccAbhhNVPjooG2UzUBQE6fXZh4P4tYiK/wwtbhZ26ioshYsXFPs3rz
	 LleCjlC7VS+2LMw4+45lyEevHsRnWgwmENwgzkKaOvQjYD0ZRxB2T4VFfqXUFwfUSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1nH9Gp2f7uXTd0PVV+umx4ua8+TBpdbMLl1tPplBhgo=;
	b=rZR0/vVxgEmO1vbkwlgNgsFYNfaKVhXt3gesY2XRPCowEi8ACPy+1DxrJtKckjEXYR3A
	 Z7beV/+cTa0+fcWwsOBwoI5bqnYffmgYSLpt/SZIlS+23MiYTIRButjRWlJUl46l8Gz8w
	 eijFuofES+98eWZYYBh5yhm85lpHPSx/10tJx9gGOVZx5Ccty9UkaXHLz4sewuUdVUl4q
	 2tjZxcLHOIUehF9fdrnXisfCngC8CWWuztA6jaz7oPvSRz7QTUxZxhDSQu7vxX/GIXehn
	 isFq38HHAVQeL5tlUe5sZuOZxKtbV0lLjMiyyDofDJ35VXv4Gq+ecQoWq0YDGsn6LJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+L7KNXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E63361416E4;
	Mon, 21 Dec 2026 17:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+L7KNXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EBB1F000E4;
	Mon, 21 Dec 2026 17:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874728;
	bh=1nH9Gp2f7uXTd0PVV+umx4ua8+TBpdbMLl1tPplBhgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+L7KNXCZed538cnUc8NKrwGVCGd0qLKDGXF46ztcokuGFYt56UuLHMJb7PuuPvJb
	 ydcqHRxS33qqUh8Sgb4YYO4xoi9vmS5GSpZANpi2xF4xOWRlgj4VKRvvwEkUl8EcL0
	 1ONjjB86zGT06qB/D/fpk/0fieID3SA/7OHvjDoPURVZ4dk7E5reMhdXPrczmc+2Ua
	 dSZcLX8/FI0WbCw7tXOPxrlULxTzlnF6beigTUp9eXriZKLXzREB+RGFYKhYtfe6a2
	 CnLSAamRvpuZctYI7PMQ7QKm+WQLR4DLn6ZEnksZzTNJsglIAl1Xkh3L6PHr5fJzoS
	 Agm5ika1FRu8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Sasha Levin <sashal@kernel.org>,
	brijesh.singh@amd.com,
	linux-kernel@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] crypto: ccp - Clean up kernel-doc warnings in psp-sev.h
Date: Mon, 21 Dec 2026 12:02:22 -0500
Message-ID: <20261221171316.1184659-827-sashal@kernel.org>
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

[ Upstream commit 360094ceb2357ed65a9ed7868397ce490fc93ddd ]

Clean up kernel-doc comments to prevent warnings in both
<linux/psp-sev.h> and <uapi/linux/psp-sev.h>.

include/linux/psp-sev.h: (62 lines; edited for brevity)
Warning: include/linux/psp-sev.h:52 This comment starts with '/**', but isn't a kernel-doc comment.
 * SEV platform state
Warning: include/linux/psp-sev.h:63 This comment starts with '/**', but isn't a kernel-doc comment.
 * SEV platform and guest management commands
Warning: include/linux/psp-sev.h:167 struct member 'reserved' not described in 'sev_data_init'
Warning: include/linux/psp-sev.h:187 struct member 'reserved' not described in 'sev_data_init_ex'
Warning: include/linux/psp-sev.h:216 expecting prototype for struct sev_data_cert_import. Prototype was for struct sev_data_pek_cert_import instead
Warning: include/linux/psp-sev.h:253 struct member 'pdh_cert_address' not described in 'sev_data_pdh_cert_export'
Warning: include/linux/psp-sev.h:253 struct member 'pdh_cert_len' not described in 'sev_data_pdh_cert_export'
Warning: include/linux/psp-sev.h:253 struct member 'reserved' not described in 'sev_data_pdh_cert_export'
Warning: include/linux/psp-sev.h:253 Excess struct member 'pdh_address' description in 'sev_data_pdh_cert_export' (did you mean one of: 'pdh_cert_address', 'cert_chain_address')
Warning: include/linux/psp-sev.h:253 Excess struct member 'pdh_len' description in 'sev_data_pdh_cert_export' (did you mean one of: 'pdh_cert_len')
Warning: include/linux/psp-sev.h:446 expecting prototype for struct sev_data_send_update. Prototype was for struct sev_data_send_update_data instead
Warning: include/linux/psp-sev.h:469 expecting prototype for struct sev_data_send_update. Prototype was for struct sev_data_send_update_vmsa instead
Warning: include/linux/psp-sev.h:506 struct member 'policy' not described in 'sev_data_receive_start'
Warning: include/linux/psp-sev.h:799 struct member 'rapl_dis' not described in 'sev_data_snp_init_ex'
Warning: include/linux/psp-sev.h:799 struct member 'ciphertext_hiding_en' not described in 'sev_data_snp_init_ex'
Warning: include/linux/psp-sev.h:799 struct member 'tio_en' not described in 'sev_data_snp_init_ex'
Warning: include/linux/psp-sev.h:799 struct member 'max_snp_asid' not described in 'sev_data_snp_init_ex'
Warning: include/linux/psp-sev.h:843 missing initial short description on line:
 * struct sev_platform_init_args
Warning: include/linux/psp-sev.h:893 expecting prototype for struct feature_info. Prototype was for struct snp_feature_info instead
Warning: include/linux/psp-sev.h:956 missing initial short description on line:
 * struct sev_snp_tcb_version_genoa_milan
Warning: include/linux/psp-sev.h:973 missing initial short description on line:
 * struct sev_snp_tcb_version_turin
Warning: include/linux/psp-sev.h:1053 function parameter 'filep' not described in 'sev_issue_cmd_external_user'
Warning: include/linux/psp-sev.h:1053 function parameter 'id' not described in 'sev_issue_cmd_external_user'
Warning: include/linux/psp-sev.h:1112 function parameter 'data' not described in 'sev_guest_decommission'
Warning: include/linux/psp-sev.h:1112 function parameter 'error' not described in 'sev_guest_decommission'
Warning: include/linux/psp-sev.h:1112 Excess function parameter 'decommission' description in 'sev_guest_decommission'
Warning: include/linux/psp-sev.h:1112 Excess function parameter 'sev_ret' description in 'sev_guest_decommission'

include/uapi/linux/psp-sev.h:
Warning: include/uapi/linux/psp-sev.h:18 This comment starts with '/**', but isn't a kernel-doc comment.
 * SEV platform commands
Warning: include/uapi/linux/psp-sev.h:39 This comment starts with '/**', but isn't a kernel-doc comment.
 * SEV Firmware status code
Warning: include/uapi/linux/psp-sev.h:125 struct member 'api_major' not described in 'sev_user_data_status'
Warning: include/uapi/linux/psp-sev.h:125 struct member 'api_minor' not described in 'sev_user_data_status'
Warning: include/uapi/linux/psp-sev.h:125 Excess struct member 'major' description in 'sev_user_data_status' (did you mean one of: 'api_major')
Warning: include/uapi/linux/psp-sev.h:125 Excess struct member 'minor' description in 'sev_user_data_status' (did you mean one of: 'api_minor')
Warning: include/uapi/linux/psp-sev.h:153 expecting prototype for struct sev_user_data_cert_import. Prototype was for struct sev_user_data_pek_cert_import instead
Warning: include/uapi/linux/psp-sev.h:168 struct member 'pdh_cert_address' not described in 'sev_user_data_pdh_cert_export'
Warning: include/uapi/linux/psp-sev.h:168 struct member 'pdh_cert_len' not described in 'sev_user_data_pdh_cert_export'
Warning: include/uapi/linux/psp-sev.h:168 Excess struct member 'pdh_address' description in 'sev_user_data_pdh_cert_export' (did you mean one of: 'pdh_cert_address', 'cert_chain_address')
Warning: include/uapi/linux/psp-sev.h:168 Excess struct member 'pdh_len' description in 'sev_user_data_pdh_cert_export' (did you mean one of: 'pdh_cert_len')
Warning: include/uapi/linux/psp-sev.h:263 expecting prototype for struct sev_data_snp_vlek_load. Prototype was for struct sev_user_data_snp_vlek_load instead
Warning: include/uapi/linux/psp-sev.h:273 expecting prototype for struct sev_user_data_snp_vlek_wrapped_vlek_hashstick. Prototype was for struct sev_user_data_snp_wrapped_vlek_hashstick instead

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Tom Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `360094ceb235` to the checked-out **Linux
v7.3.6** tree. Both headers match the upstream patch’s starting files
byte for byte. On this checkout, the patch takes strict kernel-doc
validation from **108 warning emissions to zero** for the internal
header and **21 to zero** for the UAPI header. Both checks change from
exit status 3 to 0. The generated documentation also gains descriptions
that readers were missing.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `crypto: ccp`. Action “Clean up.” The stated
intent is to eliminate kernel-doc warnings in the two AMD SEV headers. |
| 1.2 Tags | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>` ·
`Acked-by: Tom Lendacky <thomas.lendacky@amd.com>` · `Signed-off-by:
Herbert Xu <herbert@gondor.apana.org.au>`. These are the complete
upstream trailers. |
| 1.3 Body | The author provides parser diagnostics for malformed
comment openings, incorrect structure and member names, missing
descriptions, and parameter annotations that disagree with declarations.
The message identifies neither an affected release nor a kernel
compilation or runtime failure. |
| 1.4 Hidden fix | There is a concrete documentation defect behind
“clean up.” For example, the local parser renders `filep`, `id`, and
`data` as *undescribed* for `sev_issue_cmd_external_user()`. The patch
restores all three descriptions. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `include/linux/psp-sev.h` changes by +60/−26 and
`include/uapi/linux/psp-sev.h` by +13/−13. All 73 additions and 39
deletions are comment lines. Five function documentation blocks change.
|
| 2.2 Before and after | In the internal header, two enum introductions
become ordinary comments. The init, certificate, launch, migration,
debug, and attestation blocks gain missing field descriptions or
corrected names. The SNP blocks document initialization controls, fix
the feature-info type and `edx` markup, and add short structure
descriptions. Five function blocks acquire parameter names and syntax
matching their prototypes. In the UAPI header, two enum introductions
become ordinary comments, status and certificate fields gain their
declared names, and two VLEK structure headings are corrected. |
| 2.3 Mechanism | Kernel-doc associates descriptions with declarations
by name and markup. For example, the UAPI comment used `@major` and
`@minor` for fields declared as `api_major` and `api_minor`. The
generated member list omitted both before the patch and included both
afterward. |
| 2.4 Quality and risk | The preprocessed declarations and directives
compare identically in both headers. One wording issue remains worth
noting. The new `tio_en` description uses past tense, although the
driver sets that field before issuing `SNP_INIT_EX`. This limits the
precision of that description. [Driver assignment](/home/sasha/linux-
cve/drivers/crypto/ccp/sev-dev.c:1587) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Many internal-header mismatches trace to `592d5e74ddb2`,
the original UAPI mismatches to `1d57b17c60ff`, and the function
annotations to `200664d5237f`. All three first appeared in v4.16 and are
ancestors of this checkout. Later additions accumulated further
omissions, including the SNP fields from `c9760b0fca6b` and
`4be423572da1`. |
| 3.2 `Fixes:` target | The commit has no `Fixes:` trailer. Blame
identifies multiple origins. |
| 3.3 Related history | `3ac949881396` previously corrected `@opaque` to
`@data` in the UAPI `sev_issue_cmd` comment. That is a different
annotation. `4b28f0846ef6` introduced the two TCB structures whose
summaries this candidate supplies. |
| 3.4 Author | `MAINTAINERS` lists Randy Dunlap as a documentation
reviewer and Tom Lendacky as an AMD CCP SEV maintainer. The local author
search found earlier Dunlap fixes in other crypto drivers and no earlier
commit by him on the searched CCP driver and header paths.
[Documentation maintainers](/home/sasha/linux-cve/MAINTAINERS:7793) ·
[CCP SEV maintainers](/home/sasha/linux-cve/MAINTAINERS:1086) |
| 3.5 Dependencies | The candidate names no prerequisite. The checkout
contains every declaration it documents, and the patch applied and
passed the targeted tests on its own. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | The archive contains v1 and v2. On v1,
Lendacky suggested documenting reserved fields directly instead of
surrounding them with `private` and `public` markers. Dunlap made that
change in v2. All 112 added and removed lines in v2 match the commit in
order. The located replies contain no NAK or stable nomination. [v1 revi
ew](https://lore.kernel.org/all/108bb0a4-d6a0-4a6a-8fae-
33d3d9484b57@amd.com/) · [v2 submission](https://lore.kernel.org/all/202
60918232736.3095763-1-rdunlap@infradead.org/) |
| 4.2 Recipients and review | The submission went to `linux-kernel` and
copied `linux-crypto`, Ashish Kalra, Tom Lendacky, Herbert Xu, and David
S. Miller. Lendacky explicitly acknowledged v2, and Xu confirmed
upstream application.
[Acknowledgment](https://lore.kernel.org/all/f7c1c234-bdc3-4db4-8bde-
dc823d18b6e6@amd.com/) · [Maintainer reply](https://lore.kernel.org/all/
arOTX7cLai_Y_MUl@gondor.apana.org.au/) |
| 4.3 Bug report | The original submission supplies the author’s warning
output. There is no linked separate bug report or verified count of
affected users. [Original submission](https://lore.kernel.org/all/202609
01001438.3917854-1-rdunlap@infradead.org/) |
| 4.4 Series | Both postings are single patches. The archive search
found v2 as the latest revision. |
| 4.5 Stable discussion | Targeted stable-list searches returned no
matching discussion. That result does not establish whether anyone
discussed the change elsewhere. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The five documented declarations are
`sev_issue_cmd_external_user()`, `sev_guest_deactivate()`,
`sev_guest_activate()`, `sev_guest_df_flush()`, and
`sev_guest_decommission()`. No function body changes. |
| 5.2 Callers | The corresponding x86 KVM callers are
`__sev_issue_cmd()`, `sev_unbind_asid()`, `sev_bind_asid()`,
`sev_flush_asids()`, and `sev_decommission()`, respectively. [KVM SEV
implementation](/home/sasha/linux-cve/arch/x86/kvm/svm/sev.c:649) |
| 5.3 Callees | The four guest helpers forward their respective commands
to `sev_do_cmd()`. The external-user helper checks the file and then
calls `sev_do_cmd()`. The corrected `@id` matches its header prototype.
[Guest helpers](/home/sasha/linux-cve/drivers/crypto/ccp/sev-dev.c:2773)
· [External-user helper](/home/sasha/linux-cve/drivers/crypto/ccp/sev-
dev.c:3046) |
| 5.4 Reachability | The affected path is directly reachable by running
`scripts/kernel-doc` on the headers. I reproduced it as an unprivileged
user, without a guest, firmware command, or SEV device operation. |
| 5.5 Similar patterns | The nearby `sev_do_cmd()` comment already uses
recognized `@name:` annotations. The earlier `3ac949881396` correction
independently illustrates the same member-name issue. [Adjacent
declaration](/home/sasha/linux-cve/include/linux/psp-sev.h:1116) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Both working headers equal `HEAD` and match the
candidate’s parent blobs, `03a79786df1d7` and `52dae70b058b6`. The
warnings reproduce on those files. |
| 6.2 Backport difficulty | Clean apply. `git apply --check` succeeded
against the checkout. Applying the diff to temporary copies produced
both upstream result blobs exactly. |
| 6.3 Equivalent fix | The earlier `sev_issue_cmd` comment correction is
present. The exact preimage match and reproduced warnings establish that
this tree still needs the candidate’s corrections. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects
documentation of the AMD Secure Processor’s SEV interface, including its
userspace header. |
| 7.2 Activity | The latest 20 CCP driver commits in the checkout
include SEV initialization fixes, new firmware command support, and
teardown fixes. The two headers have no intervening change between v7.3
and this checkout. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The demonstrated beneficiaries are developers
validating these headers and readers of the generated SEV interface
documentation. |
| 8.2 Trigger | Parsing either header reproduces the warnings. With
`-Wall -Werror`, each invocation fails before the patch and succeeds
afterward. |
| 8.3 Severity | **LOW.** There is a reproducible documentation-check
failure and missing generated content. A normal kernel build failure or
runtime fault was not demonstrated. |
| 8.4 Trade-off | The benefit is specific and measured. Runtime
regression risk is negligible given the comment-only diff and identical
preprocessed headers. The main drawback is the patch’s size under the
checkout’s written stable rules. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting rests on the failed strict
check, missing rendered descriptions, exact local applicability, and
subsystem maintainer acknowledgment. The factors against are low
operational severity, one imprecise field description, and the formal
size limit. The number of downstream users affected and the effect on a
full documentation build remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after parser and
rendering tests verify the intended corrections. |
| Fixes a real user-facing defect | PASS | Generated output omitted UAPI
field descriptions and marked three function parameters *undescribed*. |
| Fixes an important operational issue | FAIL | The demonstrated
severity is low and confined to documentation. |
| Small and contained | FAIL on size | Scope is confined to two headers,
but +73/−39 exceeds the checkout’s 100-line limit even before context.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:10) |
| Introduces no feature or API | PASS | Preprocessed declarations and
directives are identical. |
| Applies to this tree | PASS | Clean application produced the exact
upstream postimages and cleared the warnings. |

**9.3 Record:** This qualifies for the documentation-fix exception
specified in the request. It repairs generated reference material as
well as diagnostics.

**9.4 Record:** For v7.3.6, the verified documentation benefit and
clean, comment-only application justify backporting under that
exception.

### Verification

- **Phase 1.** Matched the subject in path-limited upstream history
  after the local `master` search returned no match. Read the full
  upstream message and extracted its trailers.
- **Phase 2.** Inspected the zero-context diff and `--numstat`, counted
  the changed lines, and compared GCC-preprocessed headers. Checked the
  new `tio_en` wording against the driver’s assignment and firmware
  submission.
- **Phase 3.** Blamed both headers, examined the originating and related
  commits, tested ancestry against v4.15, v4.16, and `HEAD`, and
  searched path-limited file, function, and author histories. Checked
  maintainer roles against the local `MAINTAINERS`.
- **Phase 4.** `b4 dig -c`, `-a`, and `-w` failed with archive server
  errors, including a retry of the basic lookup. Direct web opens also
  failed. Archive searches and `lei` recovered both submissions and all
  four replies. I checked recipients, review text, the v2 diff, and the
  stable-list search results.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection identified the KVM callers, CCP callees, neighboring
  annotations, and kernel-doc parsing path. Inspected the generated
  reStructuredText before and after.
- **Phase 6.** Verified the release from Git and the Makefile, compared
  both local files with `HEAD` and the candidate parent, ran `git apply
  --check`, and compared the patched temporary files with the candidate
  result. Both working headers remained byte-identical to `HEAD`.
- **Phase 7.** Inspected the latest 20 path-limited CCP commits and the
  v7.3-to-`HEAD` header history. Two auxiliary Makefile search paths did
  not exist. The relevant Kbuild rule was located in
  [scripts/Makefile.build](/home/sasha/linux-
  cve/scripts/Makefile.build:170).
- **Phase 8.** Ran kernel-doc on each header with default warnings,
  `-Werror`, `-Wshort-desc -Werror`, and `-Wall -Werror`. The strict
  counts of 108 and 21 include repeated diagnostics, representing 57 and
  13 distinct warning lines respectively. Every tested mode produced
  zero warnings after application.
- **Phase 9.** Compared the measured scope and impact against the
  checked-out stable rules and the requested documentation exception.
  Full kernel and Sphinx builds were not run. The verdict relies on the
  targeted checks.

**YES**

 include/linux/psp-sev.h      | 86 +++++++++++++++++++++++++-----------
 include/uapi/linux/psp-sev.h | 26 +++++------
 2 files changed, 73 insertions(+), 39 deletions(-)

diff --git a/include/linux/psp-sev.h b/include/linux/psp-sev.h
index 03a79786df1d7..fab62228f9817 100644
--- a/include/linux/psp-sev.h
+++ b/include/linux/psp-sev.h
@@ -49,7 +49,7 @@
 
 #define SEV_FW_BLOB_MAX_SIZE	0x4000	/* 16KB */
 
-/**
+/*
  * SEV platform state
  */
 enum sev_state {
@@ -60,7 +60,7 @@ enum sev_state {
 	SEV_STATE_MAX
 };
 
-/**
+/*
  * SEV platform and guest management commands
  */
 enum sev_cmd {
@@ -157,6 +157,7 @@ enum sev_cmd {
  * struct sev_data_init - INIT command parameters
  *
  * @flags: processing flags
+ * @reserved: reserved
  * @tmr_address: system physical address used for SEV-ES
  * @tmr_len: len of tmr_address
  */
@@ -174,6 +175,7 @@ struct sev_data_init {
  * @flags: processing flags
  * @tmr_address: system physical address used for SEV-ES
  * @tmr_len: len of tmr_address
+ * @reserved: reserved
  * @nv_address: system physical address used for PSP NV storage
  * @nv_len: len of nv_address
  */
@@ -201,12 +203,13 @@ struct sev_data_pek_csr {
 } __packed;
 
 /**
- * struct sev_data_cert_import - PEK_CERT_IMPORT command parameters
+ * struct sev_data_pek_cert_import - PEK_CERT_IMPORT command parameters
  *
- * @pek_address: PEK certificate chain
- * @pek_len: len of PEK certificate
- * @oca_address: OCA certificate chain
- * @oca_len: len of OCA certificate
+ * @pek_cert_address: PEK certificate chain
+ * @pek_cert_len: len of PEK certificate
+ * @reserved: reserved
+ * @oca_cert_address: OCA certificate chain
+ * @oca_cert_len: len of OCA certificate
  */
 struct sev_data_pek_cert_import {
 	u64 pek_cert_address;			/* In */
@@ -240,8 +243,9 @@ struct sev_data_get_id {
 /**
  * struct sev_data_pdh_cert_export - PDH_CERT_EXPORT command parameters
  *
- * @pdh_address: PDH certificate address
- * @pdh_len: len of PDH certificate
+ * @pdh_cert_address: PDH certificate address
+ * @pdh_cert_len: len of PDH certificate
+ * @reserved: reserved
  * @cert_chain_address: PDH certificate chain
  * @cert_chain_len: len of PDH certificate chain
  */
@@ -304,6 +308,7 @@ struct sev_data_guest_status {
  * @policy: guest launch policy
  * @dh_cert_address: physical address of DH certificate blob
  * @dh_cert_len: len of DH certificate blob
+ * @reserved: reserved
  * @session_address: physical address of session parameters
  * @session_len: len of session parameters
  */
@@ -321,6 +326,7 @@ struct sev_data_launch_start {
  * struct sev_data_launch_update_data - LAUNCH_UPDATE_DATA command parameter
  *
  * @handle: handle of the VM to update
+ * @reserved: reserved
  * @len: len of memory to be encrypted
  * @address: physical address of memory region to encrypt
  */
@@ -335,6 +341,7 @@ struct sev_data_launch_update_data {
  * struct sev_data_launch_update_vmsa - LAUNCH_UPDATE_VMSA command
  *
  * @handle: handle of the VM
+ * @reserved: reserved
  * @address: physical address of memory region to encrypt
  * @len: len of memory region to encrypt
  */
@@ -349,6 +356,7 @@ struct sev_data_launch_update_vmsa {
  * struct sev_data_launch_measure - LAUNCH_MEASURE command parameters
  *
  * @handle: handle of the VM to process
+ * @reserved: reserved
  * @address: physical address containing the measurement blob
  * @len: len of measurement blob
  */
@@ -363,10 +371,13 @@ struct sev_data_launch_measure {
  * struct sev_data_launch_secret - LAUNCH_SECRET command parameters
  *
  * @handle: handle of the VM to process
+ * @reserved1: reserved
  * @hdr_address: physical address containing the packet header
  * @hdr_len: len of packet header
+ * @reserved2: reserved
  * @guest_address: system physical address of guest memory region
  * @guest_len: len of guest_paddr
+ * @reserved3: reserved
  * @trans_address: physical address of transport memory buffer
  * @trans_len: len of transport memory buffer
  */
@@ -399,10 +410,13 @@ struct sev_data_launch_finish {
  * @policy: policy information for the VM
  * @pdh_cert_address: physical address containing PDH certificate
  * @pdh_cert_len: len of PDH certificate
+ * @reserved1: reserved
  * @plat_certs_address: physical address containing platform certificate
  * @plat_certs_len: len of platform certificate
+ * @reserved2: reserved
  * @amd_certs_address: physical address containing AMD certificate
  * @amd_certs_len: len of AMD certificate
+ * @reserved3: reserved
  * @session_address: physical address containing Session data
  * @session_len: len of session data
  */
@@ -423,13 +437,16 @@ struct sev_data_send_start {
 } __packed;
 
 /**
- * struct sev_data_send_update - SEND_UPDATE_DATA command
+ * struct sev_data_send_update_data - SEND_UPDATE_DATA command
  *
  * @handle: handle of the VM to process
+ * @reserved1: reserved
  * @hdr_address: physical address containing packet header
  * @hdr_len: len of packet header
+ * @reserved2: reserved
  * @guest_address: physical address of guest memory region to send
  * @guest_len: len of guest memory region to send
+ * @reserved3: reserved
  * @trans_address: physical address of host memory region
  * @trans_len: len of host memory region
  */
@@ -447,13 +464,15 @@ struct sev_data_send_update_data {
 } __packed;
 
 /**
- * struct sev_data_send_update - SEND_UPDATE_VMSA command
+ * struct sev_data_send_update_vmsa - SEND_UPDATE_VMSA command
  *
  * @handle: handle of the VM to process
  * @hdr_address: physical address containing packet header
  * @hdr_len: len of packet header
+ * @reserved2: reserved
  * @guest_address: physical address of guest memory region to send
  * @guest_len: len of guest memory region to send
+ * @reserved3: reserved
  * @trans_address: physical address of host memory region
  * @trans_len: len of host memory region
  */
@@ -491,8 +510,10 @@ struct sev_data_send_cancel {
  * struct sev_data_receive_start - RECEIVE_START command parameters
  *
  * @handle: handle of the VM to perform receive operation
+ * @policy: policy information for the VM
  * @pdh_cert_address: system physical address containing PDH certificate blob
  * @pdh_cert_len: len of PDH certificate blob
+ * @reserved1: reserved
  * @session_address: system physical address containing session blob
  * @session_len: len of session blob
  */
@@ -510,10 +531,13 @@ struct sev_data_receive_start {
  * struct sev_data_receive_update_data - RECEIVE_UPDATE_DATA command parameters
  *
  * @handle: handle of the VM to update
+ * @reserved1: reserved
  * @hdr_address: physical address containing packet header blob
  * @hdr_len: len of packet header
+ * @reserved2: reserved
  * @guest_address: system physical address of guest memory region
  * @guest_len: len of guest memory region
+ * @reserved3: reserved
  * @trans_address: system physical address of transport buffer
  * @trans_len: len of transport buffer
  */
@@ -534,10 +558,13 @@ struct sev_data_receive_update_data {
  * struct sev_data_receive_update_vmsa - RECEIVE_UPDATE_VMSA command parameters
  *
  * @handle: handle of the VM to update
+ * @reserved1: reserved
  * @hdr_address: physical address containing packet header blob
  * @hdr_len: len of packet header
+ * @reserved2: reserved
  * @guest_address: system physical address of guest memory region
  * @guest_len: len of guest memory region
+ * @reserved3: reserved
  * @trans_address: system physical address of transport buffer
  * @trans_len: len of transport buffer
  */
@@ -567,6 +594,7 @@ struct sev_data_receive_finish {
  * struct sev_data_dbg - DBG_ENCRYPT/DBG_DECRYPT command parameters
  *
  * @handle: handle of the VM to perform debug operation
+ * @reserved: reserved
  * @src_addr: source address of data to operate on
  * @dst_addr: destination address of data to operate on
  * @len: len of data to operate on
@@ -583,6 +611,7 @@ struct sev_data_dbg {
  * struct sev_data_attestation_report - SEV_ATTESTATION_REPORT command parameters
  *
  * @handle: handle of the VM
+ * @reserved: reserved
  * @mnonce: a random nonce that will be included in the report.
  * @address: physical address where the report will be copied.
  * @len: length of the physical buffer.
@@ -781,9 +810,14 @@ struct sev_data_snp_guest_request {
  *
  * @init_rmp: indicate that the RMP should be initialized.
  * @list_paddr_en: indicate that list_paddr is valid
+ * @rapl_dis: whether RAPL is disabled
+ * @ciphertext_hiding_en: whether ciphertext hiding is enabled
+ * @tio_en: Indicates that SNP_INIT_EX initialized the RMP for SEV-TIO
  * @rsvd: reserved
  * @rsvd1: reserved
  * @list_paddr: system physical address of range list
+ * @max_snp_asid: When non-zero, enable ciphertext hiding and specify the
+ *  maximum ASID that can be used for an SEV-SNP guest.
  * @rsvd2: reserved
  */
 struct sev_data_snp_init_ex {
@@ -841,7 +875,7 @@ struct sev_data_snp_shutdown_ex {
 } __packed;
 
 /**
- * struct sev_platform_init_args
+ * struct sev_platform_init_args - parameters for sev_platform_init()
  *
  * @error: SEV firmware error code
  * @probe: True if this is being called as part of CCP module probe, which
@@ -879,12 +913,12 @@ struct sev_data_snp_feature_info {
 } __packed;
 
 /**
- * struct feature_info - FEATURE_INFO structure
+ * struct snp_feature_info - FEATURE_INFO structure
  *
  * @eax: output of SNP_FEATURE_INFO command
  * @ebx: output of SNP_FEATURE_INFO command
  * @ecx: output of SNP_FEATURE_INFO command
- * #edx: output of SNP_FEATURE_INFO command
+ * @edx: output of SNP_FEATURE_INFO command
  */
 struct snp_feature_info {
 	u32 eax;
@@ -954,7 +988,7 @@ struct sev_data_snp_verify_mitigation_dst {
 } __packed;
 
 /**
- * struct sev_snp_tcb_version_genoa_milan
+ * struct sev_snp_tcb_version_genoa_milan - v1 SVN payload
  *
  * @boot_loader: SVN of PSP bootloader
  * @tee: SVN of PSP operating system
@@ -971,7 +1005,7 @@ struct sev_snp_tcb_version_genoa_milan {
 };
 
 /**
- * struct sev_snp_tcb_version_turin
+ * struct sev_snp_tcb_version_turin - v2 SVN payload
  *
  * @fmc: SVN of FMC firmware
  * @boot_loader: SVN of PSP bootloader
@@ -1037,9 +1071,9 @@ int sev_platform_status(struct sev_user_data_status *status, int *error);
  * behalf of userspace. The caller must pass a valid SEV file descriptor
  * so that we know that it has access to SEV device.
  *
- * @filep - SEV device file pointer
- * @cmd - command to issue
- * @data - command buffer
+ * @filep: SEV device file pointer
+ * @id: command to issue
+ * @data: command buffer
  * @error: SEV command return code
  *
  * Returns:
@@ -1056,8 +1090,8 @@ int sev_issue_cmd_external_user(struct file *filep, unsigned int id,
 /**
  * sev_guest_deactivate - perform SEV DEACTIVATE command
  *
- * @deactivate: sev_data_deactivate structure to be processed
- * @sev_ret: sev command return code
+ * @data: sev_data_deactivate structure to be processed
+ * @error: sev command return code
  *
  * Returns:
  * 0 if the sev successfully processed the command
@@ -1071,8 +1105,8 @@ int sev_guest_deactivate(struct sev_data_deactivate *data, int *error);
 /**
  * sev_guest_activate - perform SEV ACTIVATE command
  *
- * @activate: sev_data_activate structure to be processed
- * @sev_ret: sev command return code
+ * @data: sev_data_activate structure to be processed
+ * @error: sev command return code
  *
  * Returns:
  * 0 if the sev successfully processed the command
@@ -1086,7 +1120,7 @@ int sev_guest_activate(struct sev_data_activate *data, int *error);
 /**
  * sev_guest_df_flush - perform SEV DF_FLUSH command
  *
- * @sev_ret: sev command return code
+ * @error: sev command return code
  *
  * Returns:
  * 0 if the sev successfully processed the command
@@ -1100,8 +1134,8 @@ int sev_guest_df_flush(int *error);
 /**
  * sev_guest_decommission - perform SEV DECOMMISSION command
  *
- * @decommission: sev_data_decommission structure to be processed
- * @sev_ret: sev command return code
+ * @data: sev_data_decommission structure to be processed
+ * @error: sev command return code
  *
  * Returns:
  * 0 if the sev successfully processed the command
diff --git a/include/uapi/linux/psp-sev.h b/include/uapi/linux/psp-sev.h
index 52dae70b058b6..536626abe6db1 100644
--- a/include/uapi/linux/psp-sev.h
+++ b/include/uapi/linux/psp-sev.h
@@ -15,7 +15,7 @@
 
 #include <linux/types.h>
 
-/**
+/*
  * SEV platform commands
  */
 enum {
@@ -36,7 +36,7 @@ enum {
 	SEV_MAX,
 };
 
-/**
+/*
  * SEV Firmware status code
  */
 typedef enum {
@@ -109,8 +109,8 @@ typedef enum {
 /**
  * struct sev_user_data_status - PLATFORM_STATUS command parameters
  *
- * @major: major API version
- * @minor: minor API version
+ * @api_major: major API version
+ * @api_minor: minor API version
  * @state: platform state
  * @flags: platform config flags
  * @build: firmware build id for API version
@@ -139,12 +139,12 @@ struct sev_user_data_pek_csr {
 } __packed;
 
 /**
- * struct sev_user_data_cert_import - PEK_CERT_IMPORT command parameters
+ * struct sev_user_data_pek_cert_import - PEK_CERT_IMPORT command parameters
  *
- * @pek_address: PEK certificate chain
- * @pek_len: length of PEK certificate
- * @oca_address: OCA certificate chain
- * @oca_len: length of OCA certificate
+ * @pek_cert_address: PEK certificate chain
+ * @pek_cert_len: length of PEK certificate
+ * @oca_cert_address: OCA certificate chain
+ * @oca_cert_len: length of OCA certificate
  */
 struct sev_user_data_pek_cert_import {
 	__u64 pek_cert_address;			/* In */
@@ -156,8 +156,8 @@ struct sev_user_data_pek_cert_import {
 /**
  * struct sev_user_data_pdh_cert_export - PDH_CERT_EXPORT command parameters
  *
- * @pdh_address: PDH certificate address
- * @pdh_len: length of PDH certificate
+ * @pdh_cert_address: PDH certificate address
+ * @pdh_cert_len: length of PDH certificate
  * @cert_chain_address: PDH certificate chain
  * @cert_chain_len: length of PDH certificate chain
  */
@@ -248,7 +248,7 @@ struct sev_user_data_snp_config {
 } __packed;
 
 /**
- * struct sev_data_snp_vlek_load - SNP_VLEK_LOAD structure
+ * struct sev_user_data_snp_vlek_load - SNP_VLEK_LOAD structure
  *
  * @len: length of the command buffer read by the PSP
  * @vlek_wrapped_version: version of wrapped VLEK hashstick (Must be 0h)
@@ -264,7 +264,7 @@ struct sev_user_data_snp_vlek_load {
 } __packed;
 
 /**
- * struct sev_user_data_snp_vlek_wrapped_vlek_hashstick - Wrapped VLEK data
+ * struct sev_user_data_snp_wrapped_vlek_hashstick - Wrapped VLEK data
  *
  * @data: Opaque data provided by AMD KDS (as described in SEV-SNP Firmware ABI
  *        1.54, SNP_VLEK_LOAD)
-- 
2.53.0

