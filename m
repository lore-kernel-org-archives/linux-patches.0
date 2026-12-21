Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874115;
	b=gFfS/lCTALEAzyBlfKHyWwIrSYs5PIaZ0RmB221jtswQkh6U3y64OouZ0a+FFC5T7t6b
	 PDxxnAezxIiL5c5BdtpXtwPIVb9v2wpzv3r4mVEQBbvwKDUMuY3iWdd/YdBUy31dINjxu
	 hd5xQJXPHhI6vG+I7AUuz+rNBFWlzM86YF2wmQXFRAkI5UsjE/8nTv7nw4VQ8mzAmCNl+
	 cVcuvJg20s9FVotZem74faQI1FjNnf6SrMDfPNQiOA69q6TJ0xP39g0Q4I+z5KiOJqpY7
	 BVEuGZ2Z7jdCDye43JpaWSSlgBObJuYpxYbSDYQbvcWthwOtQTs4954G6gXFartoOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bjDzGMETtVqS2HjeXcCG5Ed7R6pLDbq2UxfEHOu6zEg=;
	b=UjW9HTaXozxNuLHlmS6Tue6Yxqp00s2cSQl1+pqG0wqqa/vwRH44G23VPOhiFa84bsY0
	 He3ZV5fXnJ9lPZQOTAgIawb5MtOnmUNmHxTvab48MeuJa8T3ROWdH+Ngd4yf4J5ZwIFPW
	 lG3PX+25MPiBIq/zBbJGJjmugpTjDv7Ut51wnq2j1Q5qB0tDTy6uiY/qBfRlspS+OfvJr
	 4Et1vwdC71lCIfV+cXUXmGkv2E70UhHN8jXIVFIH5yLAFwCL2xqThRzLbdrrRvOkHcYaL
	 VFptGR7j9ZO/MxNd1wsZqxjeTOF6OGWC09viTyLcTNffEDTbGkO58Ko91+M69uVALWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDDTVAwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0785D606CB97;
	Mon, 21 Dec 2026 17:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDDTVAwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40651F000DC;
	Mon, 21 Dec 2026 17:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874114;
	bh=bjDzGMETtVqS2HjeXcCG5Ed7R6pLDbq2UxfEHOu6zEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MDDTVAwaD7LguuH2FEJxHPp5WBI+0xKp07v5iS2HokrDzFNoSRuKM8SWr/gNvUqXv
	 35RTH8FvCHWB9t0CXX6h6+c5YCqyoh1NuCJiiojS/qvj1Z6oEZw+ymimnjx1Z8kV6w
	 /qS6ucnPFkqoHGJ+pATvfpETDxa7SgQmD1Ps+8dEDqKM0GM/feUs167aTGp+ax1mmz
	 uArWkGmjZKT9/NhwVbjP12OnQAeXiKmM5ZbL42+x20dzxURW0wAlJkQn1EIvtaMULM
	 nrp0yt/QQYiTpHT0HeK2WnC71p3BKj6cfopCD5QBfYRTH3Z14TQK5nVa6GOfCxZ5wq
	 HzfWK3Z7cC4Ng==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Sasha Levin <sashal@kernel.org>,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] apparmor: Fix the return value in split_token_from_name() kernel-doc
Date: Mon, 21 Dec 2026 11:56:43 -0500
Message-ID: <20261221171316.1184659-488-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit fcd621debff51f09cc665e1063a6025d7c1bfd48 ]

split_token_from_name() returns ERR_PTR(-EINVAL) for malformed input,
but its kernel-doc describes NULL as the failure result. NULL is instead
a successful result when the name following the token is empty.

Document all three results: the name, NULL for an empty name, and an
error pointer for malformed input.

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: John Johansen <john.johansen@canonical.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fcd621debff51` to the checked-out Linux v7.3.6 tree under
the documentation-fix exception.** The local kernel-doc tells readers
that `NULL` means failure. The implementation returns `ERR_PTR(-EINVAL)`
for malformed input and reserves `NULL` for an empty name after a parsed
token. The sole caller relies on that distinction. The patch applies
cleanly, and I verified that the local kernel-doc tool renders the
corrected contract. [Local helper and caller](/home/sasha/linux-
cve/security/apparmor/procattr.c:77)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `apparmor`. Action `Fix`. The subject
identifies the return-value documentation for `split_token_from_name()`.
|
| 1.2 Tags | The commit has exactly three trailers: `Assisted-by: LLM`,
`Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>`, and `Signed-
off-by: John Johansen <john.johansen@canonical.com>`. The original email
also had a `Fixes:` trailer, and Johansen supplied an `Acked-by:` in his
reply. |
| 1.3 Body | The author describes a false failure result in the
documentation and gives all three actual outcomes. The message reports
no runtime symptom, affected release, crash, or reproducer. |
| 1.4 Hidden fix | The stated intent accounts for the entire patch. The
diff changes one documentation comment. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `security/apparmor/procattr.c`, one hunk,
**+2/−1**. The comment belongs to `split_token_from_name()`.
`aa_getprocattr()` appears only as hunk context. |
| 2.2 Before and after | The old sentence assigns failure to `NULL`. The
replacement documents a pointer to the name, `NULL` for an empty name,
and `ERR_PTR(-EINVAL)` for malformed input. |
| 2.3 Mechanism | The helper parses a hexadecimal token with
`simple_strtoull()`. It returns the error pointer if parsing consumed
nothing or the next character is not `^`. After the delimiter, it
returns either the name pointer or `NULL` at the string terminator. |
| 2.4 Quality | Each documented outcome corresponds to a branch in the
local implementation. The local kernel-doc renderer accepted the change
with warnings treated as errors. The hunk contains no executable
statement or declaration. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `63e2b423771a` (“AppArmor: userspace interfaces”)
introduced both the incorrect comment and the three return paths.
Ancestry checks place it after v2.6.35 and in v2.6.36-rc1, v2.6.36, and
local `HEAD`. |
| 3.2 Introducing commit | The committed message has no `Fixes:`
trailer. The original submission names `63e2b423771a`. Reading that
revision confirms the mismatch existed from the first implementation. |
| 3.3 File history | `47f6e5cc7355e` changed the operation parameter
type. `fea23bf73f0ca`, the most recent local change to this file, fixed
a leak in `aa_getprocattr()`. The intervening file history and current
source show the helper’s return contract persisted. |
| 3.4 Author | The author-filtered AppArmor history through the
candidate returned this patch alone. The local `MAINTAINERS` entry names
John Johansen and Georgia Garcia. Johansen committed the patch and
acknowledged it on-list. |
| 3.5 Prerequisites | The patch uses no new symbol or API. The complete
local file matches the candidate’s parent blob, so no prerequisite or
context adjustment is necessary. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by patch ID. `b4 dig -a`
found one revision, v1, dated September 12, 2026. The retrieved thread
contains the submission and Johansen’s October 27 acknowledgment.
Neither message raises an objection or requests stable inclusion.
[Original submission](https://lists.openwall.net/linux-
kernel/2026/09/12/10) · [Maintainer reply](https://lore.kernel.org/r/247
a50dd-9fc3-460d-8ad2-1da34c0c5678@canonical.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed both AppArmor maintainers, Paul
Moore, James Morris, Serge Hallyn, and the AppArmor, Linux Security
Module, and Linux kernel lists received the submission. Johansen
supplied the acknowledgment. |
| 4.3 Bug report | Neither the commit nor the retrieved thread
identifies a separate reporter, runtime failure, or affected
installation. The source itself verifies the documentation defect. |
| 4.4 Series | The single v1 patch matches the committed diff. `b4`
found no companion patch or later revision. |
| 4.5 Stable discussion | The stable archive returned “No results found”
for the helper name and for a subject search on the AppArmor return-
value documentation. No stable-specific rationale was found in those
searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `split_token_from_name()` is the only function
documented by the change. It is `static`. |
| 5.2 Caller | Its sole caller, `aa_setprocattr_changehat()`, checks
`IS_ERR(hat)` first and propagates `PTR_ERR(hat)`. It separately rejects
an empty name paired with a zero token. An empty name with a nonzero
token reaches `aa_change_hat()` with zero names.
[Caller](/home/sasha/linux-cve/security/apparmor/procattr.c:110) |
| 5.3 Callees | The helper uses `simple_strtoull()` for parsing,
`AA_ERROR()` for the malformed-input diagnostic, and `ERR_PTR()` to
encode `-EINVAL`. |
| 5.4 Reachability | Both a proc attribute write and
`lsm_set_self_attr()` can reach AppArmor’s `do_setattr()`. For the
current attribute, `changehat` and `permhat` dispatch to the caller
above. In `aa_change_hat()`, a zero name count can lead to restoring the
previous label with the token. This gives the empty-name case a concrete
purpose. [Dispatch](/home/sasha/linux-cve/security/apparmor/lsm.c:882) ·
[Restore path](/home/sasha/linux-cve/security/apparmor/domain.c:1418) |
| 5.5 Similar patterns | Nearby `build_change_hat()` documents and
implements its own label-or-error-pointer contract. Inspection found no
sibling change needed for this correction. [Related
helper](/home/sasha/linux-cve/security/apparmor/domain.c:1117) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6** at
`1a0388846138`. The Makefile independently reports 7.3.6. The incorrect
sentence is present at line 77. |
| 6.2 Clean application | The working file, `HEAD` blob, and candidate
parent blob all hash to `c07b6e8fd9c93…`. `git apply --check --verbose`
succeeded on the actual commit diff. |
| 6.3 Equivalent fix | File history, the current source, and the
rendered local documentation all confirm that the incorrect wording
remains in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** AppArmor is a security module.
`CONFIG_SECURITY_APPARMOR` controls the build of `procattr.o`. The
defect affects readers of this internal interface documentation. |
| 7.2 Activity | The latest 20 local AppArmor commits include networking
mediation, reference-count, and policy-load fixes dated November 10 and
23, 2026. Blame independently establishes the age of this particular
defect. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Developers and maintainers consulting the
stable source or extracting this helper’s kernel-doc receive incorrect
guidance about error handling. |
| 8.2 Trigger | Reading the old return section exposes the defect. An
unprivileged task can reach the parser through its own current attribute
when permitted. Executing that path does not trigger a failure
attributable to the comment. |
| 8.3 Severity | **LOW.** The demonstrated failure is a misleading API
contract. The existing caller already distinguishes an error pointer
from an empty name. |
| 8.4 Risk versus benefit | The benefit is accurate guidance on a
distinction the caller actually uses. Regression risk is minimal because
the edit is confined to the comment, applies against an identical file,
and passes the documentation check. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes a demonstrably false
contract in this checkout, a precise correction, maintainer
acknowledgment, clean application, and verified rendering. The limiting
factor is impact: no runtime failure or downstream misuse was
established. Independent runtime testing and the number of affected
readers are unverified and carry no weight in the verdict.

**9.2 Record:** The local stable rules require a real benefit and
exclude trivial changes without one. The supplied review rubric
expressly admits corrections to inaccurate documentation. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — verified against every
return path and tested with the local kernel-doc renderer. |
| 2. Fixes a real bug affecting users | **PASS** — readers of the
extracted documentation receive a factually incorrect failure contract
today. |
| 3. Important runtime issue | **FAIL** — documentation severity is low.
No crash, corruption, security failure, or deadlock was established. |
| 4. Small and contained | **PASS** — one comment, two lines added and
one removed. |
| 5. No new features or APIs | **PASS** — the change is entirely within
the comment. |
| 6. Applies to the local tree | **PASS** — identical parent blob and
successful dry run. |

**9.3 Record:** The **documentation-fix exception** applies. The old
wording directs a reader to the wrong failure value, and that error is
visible in the rendered output.

**9.4 Record:** Include the correction in v7.3.6. Its technical merit is
the accurate distinction between a parse error and a valid empty name in
the exact code shipped by this tree.

### Verification

- **Phase 1.** Located the candidate by a path-limited subject search
  and read its full commit message and trailers with `git show`. The
  matching project directory had no `memory/` index.
- **Phase 2.** Checked `git show --numstat`, the complete hunk, and the
  numbered local source. Rendered both versions with `tools/docs/kernel-
  doc -Werror -s split_token_from_name`. Both exited successfully.
  Comparing the output verified that the signature and parameter text
  matched and that the new return section listed all three outcomes.
- **Phase 3.** Ran line-limited blame, inspected the introducing
  revision, tested release and `HEAD` ancestry, and examined path-
  limited file, function-name, and author histories. Cross-checked the
  maintainers in [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:2035).
- **Phase 4.** Ran `b4 dig` and its `-a`, `-w`, and `-m` modes, then
  read both messages in the saved mailbox. Direct Lore web and Atom
  requests were inaccessible or returned HTTP 403. The mailbox and a
  public mirror verified the thread. Lore’s mailbox search returned
  explicit empty results for the targeted stable queries. [Submission
  mirror](https://lists.openwall.net/linux-kernel/2026/09/12/10)
- **Phase 5.** Semcode was unavailable. Used `git grep` and source
  inspection to trace the sole caller, both LSM hooks, both userspace
  entry points, the zero-name path, and the neighboring helper. [Proc
  write](/home/sasha/linux-cve/fs/proc/base.c:2772) · [LSM
  syscall](/home/sasha/linux-cve/security/lsm_syscalls.c:57)
- **Phase 6.** Checked `git describe HEAD`, the Makefile version, blob
  identities, ancestry, targeted history, and `git apply --check`. The
  candidate is upstream, and its diff applies directly to the checked-
  out file.
- **Phase 7.** Read AppArmor’s Kconfig, Makefile, maintainer entry, and
  the 20 most recent local subsystem commits. [Build
  configuration](/home/sasha/linux-cve/security/apparmor/Makefile:4)
- **Phase 8.** Checked proc attribute permissions, self-task
  restrictions, the parser, and the caller’s error handling. The impact
  assessment rests on the incorrect rendered text and the comment-only
  diff. No running-kernel test was performed.
- **Phase 9.** Compared those findings with the checkout’s stable rules
  and the requested documentation exception. No independent `Tested-by`,
  field incident, or downstream misuse was verified.

**YES**

 security/apparmor/procattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/security/apparmor/procattr.c b/security/apparmor/procattr.c
index c07b6e8fd9c93..cfc45db43aa0c 100644
--- a/security/apparmor/procattr.c
+++ b/security/apparmor/procattr.c
@@ -74,7 +74,8 @@ int aa_getprocattr(struct aa_label *label, char **string, bool newline)
  * @args: string to parse  (NOT NULL)
  * @token: stores returned parsed token value  (NOT NULL)
  *
- * Returns: start position of name after token else NULL on failure
+ * Returns: the name following the token, %NULL if the name is empty, or
+ * ERR_PTR(-EINVAL) if the input is malformed.
  */
 static char *split_token_from_name(const char *op, char *args, u64 *token)
 {
-- 
2.53.0

