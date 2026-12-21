Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873837;
	b=yPaBdMoe77XrcyIff7LEb9o0W2ilEKp9Mr45/wuuqxsTk5qchwTWMBhDF1ws4kTuEYOm
	 DGM8Eca93GOuiG6Kg0gwKTs4kGjjecsJ7ZsMAYgHrQg4UMQQ58KXPIa3ZeJOzjVeBA64u
	 zGkQrYopLwJXEVa+LVddT1tgraCjYWMp1Xlf1NS/wOCM5hVP0eK6P8+apwjJF58FiWCKC
	 YqJGn26JX0ieo8aDGd8e3sUCbYbnS4RkgGtCf+N+08x3whYwMZpa0VRe3th+L+H6SM+UP
	 voUO9fiI6yVVnXA9LErmkSNnw37dxHDes/8EPXQqAC8aEUnIpTGZoRN+fdESU1w4Q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JsdWRPzolkRowlOb812El7on/Ta4AM1QqxnAmosOOHU=;
	b=BkPtkkHi7LPdvAHjQ9ZuPuAg2AP1z1Yl39MxUKAkRloksj70HnwFuyNwO6TmoO+Or+YN
	 qPLxXYTJpkYduqY3bJacsGKbmBvXauwL97voNIUnIovUouGt83iKgGUBg+coUnrhzZ5dA
	 pQAVVPaJ2lvenTUb9mGQ5OwQGxzvaNQEBVnGFheMvEdbR61GS7NfuRoL18dQHYfL5NMIR
	 6iaXM92I2ksPN59Kb1YvSIrpxsQMyP0hnZmM93vlPBlylo+M24CZIdqGSC/jNEZGvIWhZ
	 OyOYPQKYHr8oyPt3R/bPzOxkPPUC7gOWg8oRbe7HXCLsiXzzk3Qj3fbp6qM6Vh78+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kJH6/Ap4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A48E6072A18;
	Mon, 21 Dec 2026 17:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJH6/Ap4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8514C1F000D9;
	Mon, 21 Dec 2026 17:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873837;
	bh=JsdWRPzolkRowlOb812El7on/Ta4AM1QqxnAmosOOHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJH6/Ap4STomukNGip6U6AsKccc25SnlumVG3rFPSjrYzBbUIf+QLjnb548Go7iCt
	 zFRcYbqaHkaA1XcBP04dE0bGT5DgcoIfQCTRvi4WiNPdVa2XCVoxYaXh/DrVKz+DIx
	 pekv6vz2x3CRlXgmJxvOgCGEIC9vc6HPCImtgLAvMToHlpNaIBkhMSkRFJpocRMO5t
	 iVgCoQOw9+ma7OFoL4XfYDiwp/iaHWyFAeO+S16hLECPVpHgwhwUMaDg+v7YZfIVzv
	 KBVKH0QB/aM4ZGgDnavsi6VCv70Y3dWPAeuLgI+Fv14AEl2dPUl3ho0QhKdTA1dHyM
	 Bcjfh3uUYBWrw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Len Brown <len.brown@intel.com>,
	Amarjeet <amarjeet@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] x86_energy_perf_policy: Simplify write_sysfs() return type
Date: Mon, 21 Dec 2026 11:54:24 -0500
Message-ID: <20261221171316.1184659-349-sashal@kernel.org>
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

From: Len Brown <len.brown@intel.com>

[ Upstream commit 5afe2d3ce2fb6a2772acacc96b1d7eb870a1cdb5 ]

Simplify error check in write_sysfs().

Suggested-by: Amarjeet <amarjeet@intel.com>
Signed-off-by: Len Brown <len.brown@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: x86_energy_perf_policy: Simplify write_sysfs() return type
(upstream 5afe2d3ce2fb6)

The subject says "simplify", but in v7.3.6 the patch fixes a real bug.
When writing a SoC-slider or platform-profile value to sysfs fails, the
tool reports success and exits 0.

### Phase 1: Commit message
- **1.1** Record: subsystem `tools/power/x86/x86_energy_perf_policy`.
  The verb is "Simplify". The stated intent is to simplify the error
  check in `write_sysfs()`.
- **1.2** Record: tags are `Suggested-by: Amarjeet`, plus Len Brown's
  SoB. Len Brown maintains the tool. There is no Fixes:, Reported-by:,
  Link:, Tested-by: or Cc: stable.
- **1.3** Record: the body is one line, "Simplify error check in
  write_sysfs()". It describes no symptom.
- **1.4** Record: yes, this is a hidden bug fix. `write_sysfs()` returns
  `unsigned int`, and on a failed `write()` it does `return -1`, which
  becomes `UINT_MAX`. `sysfs_write_string()` then does `return
  write_sysfs(...) ? 0 : -1;`. Since `UINT_MAX` is non-zero, a failed
  write is reported as success (0).

### Phase 2: Diff
- **2.1** Record: one file, +5/-7. It changes `write_sysfs()`,
  `sysfs_write_string()` and `set_epb_sysfs()`. Scope is a single-file
  surgical change.
- **2.2** Record, hunk by hunk:
  - `write_sysfs()` now returns `int`: -1 when open fails (was 0), -1
    when write fails, 0 on success (was the byte count).
  - `sysfs_write_string()` passes that result straight through, so a
    failed write now returns -1.
  - `set_epb_sysfs()` changes from `ret <= 0` to `if (write_sysfs())`.
    Its behaviour is unchanged: it already worked, because the `int ret`
    turned `UINT_MAX` back into -1.
- **2.3** Record: a logic bug (wrong-type return value hides an error).
  The fix uses a signed return with 0/-1 semantics.
- **2.4** Record: obviously correct, minimal, userspace-only. No
  regression risk that I can see. `set_epb_sysfs()`'s return value is
  ignored by its only caller (line 1381).

### Phase 3: Git history
- **3.1** Record:
  - `write_sysfs()` dates from fe0a5788624c8 (2020, v5.11).
  - The caller that hits the bug, `sysfs_write_string()`, came from
    feffac1874820 "Add SOC slider and platform profile support" (`git
    describe --contains` gives v7.1-rc1). It is present in this tree.
- **3.2** Record: there is no Fixes: tag. In practice the bug was
  introduced by feffac1874820, which is in v7.3.6.
- **3.3** Record: this is part of Len Brown's v7.4 hardening/cleanup
  batch for the tool. Two of that batch's fixes are already in 7.3.y:
  0177067d195a4 (as 9876dac265178) and 2778dc35d40e7 (as e338159c0c06c).
  The patch is standalone in function.
- **3.4** Record: the author is the tool's maintainer.
- **3.5** Record: there is a context-only dependency on 0aaac38a0d770
  "Harden with strtol()", which is not in this tree (it adds `errno =
  0;` and a range check next to the `set_epb_sysfs` hunk). There is no
  functional dependency.

### Phase 4: Mailing list
- **4.1–4.5** Record: `b4 dig -c 5afe2d3ce2fb6 -a` failed with "Server
  returned an error" from lore. Two `lei q` searches returned nothing. I
  could not check review discussion, revisions or any stable nomination;
  this is UNVERIFIED.

### Phase 5: Code semantics
- **5.1** Record: functions touched are `write_sysfs`,
  `sysfs_write_string` and `set_epb_sysfs`.
- **5.2** Record: `sysfs_write_string()` is called three times from
  `update_soc_slider()`, for `--soc-slider-balance`, `--soc-slider-
  offset` and `--platform-profile`. Each call is guarded by `err(1, "...
  write failed")`, which can never fire on a write() failure today.
- **5.3/5.4** Record: `main()` → `update_soc_slider()` →
  `sysfs_write_string()` → `write_sysfs()` → `write()`.
  - The `-O`/`-S` options check the value with `parse_cmdline_int()`
    (any int is accepted, no range check) and check that the file is
    writable (`soc_slider_access(W_OK)`).
  - So the realistic failure is the kernel rejecting the value with an
    error from `write()`. The user then sees the `warn()` text, but the
    process continues and `main()` returns 0.
- **5.5** Record: `set_epb_sysfs` had the same pattern but was already
  correct because it stored the result in a signed int.

### Phase 6: This tree
- **6.1** Record: `git describe HEAD` gives v7.3.6. The buggy
  `sysfs_write_string()` and `write_sysfs()` are present at lines
  874–918.
- **6.2** Record: `git apply --check` fails on the `set_epb_sysfs` hunk
  because 0aaac38a0d770's context is missing. `git apply --check -C1`
  succeeds (fragment applied at line 1028). This is a minor context
  conflict and the result is the same.
- **6.3** Record: no other fix for this is present.

### Phase 7: Subsystem
- **7.1** Record: a userspace power tool that distributions ship in
  their linux-tools packages. Criticality is PERIPHERAL.
- **7.2** Record: the tool is actively maintained, and 7.3.y already
  takes fixes from it.

### Phase 8: Impact and risk
- **8.1** Record: affects users of x86_energy_perf_policy on platforms
  with SoC slider or platform_profile support.
- **8.2** Record: triggered by passing a value the kernel rejects to
  `--soc-slider-*` or `--platform-profile`. Users with write access can
  hit it.
- **8.3** Record: the exit status is 0 on failure, so scripts and power-
  management tooling think the setting was applied. A warning is still
  printed. Severity: LOW-MEDIUM.
- **8.4** Record: small benefit, near-zero risk (5 lines in a userspace
  tool, no kernel code). The ratio is favourable.

### Phase 9: Synthesis
- **9.1** Evidence:
  - For: a real error-reporting bug that exists in this tree, a
    trivially correct fix written by the maintainer, and 7.3.y already
    taking sibling fixes from the same batch.
  - Against: the severity is low and the patch needs a small context
    adjustment.
  - Unresolved: the lore discussion (unreachable).
- **9.2** Stable rules:
  1. Obviously correct: PASS
  2. Real bug: PASS (failed writes are reported as success)
  3. Important: weak PASS (wrong exit status, no crash)
  4. Small: PASS (12 lines)
  5. No new features: PASS
  6. Applies: PASS with minor fuzz
- **9.3** Record: no exception category applies.
- **9.4** Record: the fix has a real effect with essentially no
  downside.

### Verification
- [Phase 1] Read the message: only Suggested-by and SoB; there is no
  Fixes: tag.
- [Phase 2] Read the local code: `write_sysfs()` returns `-1` as
  `unsigned int`, and `sysfs_write_string()` uses `? 0 : -1`, so a
  failed write returns 0.
- [Phase 3] `git blame`: `sysfs_write_string` comes from feffac1874820
  (v7.1-rc1); `write_sysfs` from fe0a5788624c8.
- [Phase 3] `git merge-base --is-ancestor 0aaac38a0d770 HEAD` failed, so
  the strtol hardening is not in this tree.
- [Phase 3] 9876dac265178 and e338159c0c06c are 7.3.y backports of the
  same batch (their `[ Upstream commit ]` lines).
- [Phase 4] `b4 dig` hit lore server errors, and `lei q` returned
  nothing. UNVERIFIED: review discussion.
- [Phase 5] grep: three `sysfs_write_string` call sites in
  `update_soc_slider()`, each guarded by `err(1, ...)`; `main()` returns
  0 afterwards. `set_epb_sysfs` return is ignored at line 1381.
- [Phase 5] Option parsing does not range-check the slider values, so
  the kernel can reject them from `write()`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` fails;
  `git apply --check -C1` succeeds.

**YES**

 .../x86_energy_perf_policy/x86_energy_perf_policy.c  | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/tools/power/x86/x86_energy_perf_policy/x86_energy_perf_policy.c b/tools/power/x86/x86_energy_perf_policy/x86_energy_perf_policy.c
index f45ca6e209fe4..324ca150fb911 100644
--- a/tools/power/x86/x86_energy_perf_policy/x86_energy_perf_policy.c
+++ b/tools/power/x86/x86_energy_perf_policy/x86_energy_perf_policy.c
@@ -871,14 +871,14 @@ static unsigned int read_sysfs(const char *path, char *buf, size_t buflen)
 	return (unsigned int)numread;
 }
 
-static unsigned int write_sysfs(const char *path, char *buf, size_t buflen)
+static int write_sysfs(const char *path, char *buf, size_t buflen)
 {
 	ssize_t numwritten;
 	int fd;
 
 	fd = open(path, O_WRONLY);
 	if (fd == -1)
-		return 0;
+		return -1;
 
 	numwritten = write(fd, buf, buflen - 1);
 	if (numwritten < 1) {
@@ -890,7 +890,7 @@ static unsigned int write_sysfs(const char *path, char *buf, size_t buflen)
 
 	close(fd);
 
-	return (unsigned int)numwritten;
+	return 0;
 }
 
 static int sysfs_read_string(const char *path, char *buf, size_t buflen)
@@ -915,7 +915,7 @@ static int sysfs_write_string(const char *path, const char *buf)
 	len = snprintf(tmp, sizeof(tmp), "%s\n", buf);
 	if (len < 0 || len >= (int)sizeof(tmp))
 		return -1;
-	return write_sysfs(path, tmp, (size_t)len + 1) ? 0 : -1;
+	return write_sysfs(path, tmp, (size_t)len + 1);
 }
 
 void print_hwp_cap(int cpu, struct msr_hwp_cap *cap, char *str)
@@ -1020,7 +1020,6 @@ static int set_epb_sysfs(int cpu, int val)
 	char path[SYSFS_PATH_MAX];
 	char linebuf[3];
 	char *endp;
-	int ret;
 
 	if (!has_epb)
 		return -1;
@@ -1028,8 +1027,7 @@ static int set_epb_sysfs(int cpu, int val)
 	snprintf(path, sizeof(path), PATH_TO_CPU "cpu%u/power/energy_perf_bias", cpu);
 	snprintf(linebuf, sizeof(linebuf), "%d", val);
 
-	ret = write_sysfs(path, linebuf, 3);
-	if (ret <= 0)
+	if (write_sysfs(path, linebuf, 3))
 		return -1;
 
 	val = strtol(linebuf, &endp, 0);
-- 
2.53.0

