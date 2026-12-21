Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875434;
	b=OT8gV4n34LHfZ5Jt5hrRlCsLEGIoWW9BCoJdt1acxrGR+jpv3DvMI7IhFBETTO1++20N
	 d1XOJ+UBzAiQpjRqv9pi+ZsOBFN4rkfrGISBISF/dITSNVg8UZAOkiAxBDqN817XMTEOx
	 WZdALStxmL6d3/Vk3M3tHbba7AE3vUMJkb7HbmvhNkGg5304oItTvwA/Oct8xw5ghVwhB
	 R7581/5hLBM+gHfK83OV3FZAiVpy+ZR4KhBR1hnYkWMuQqzSE+yw1BAcyybONKOVdU668
	 qDw92qeb/h1Ov5jpfrUncEfVZI3/fr0f8wqZeyQtYOfhfI67mAEjhmQYfF/xug5lB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UKP/gJMPYfh3bhgh1faFq822lH+sdZaKjoLgAyE6Lf0=;
	b=UxybUDE1VstbbSFM7b/DOgsvykrgHXUjMuNuSlLjHdstcNhIfynJhjOVu2M3YtiKaHw5
	 lPLxI1dHELeFgpzu2n/h1deFyGzOiOj/nFksW/bIjmfnC6Pph7EMtmCf9Q13cpEOtYR+J
	 CTCXlDcR2o12uolVFLM7vydO/60ogwsoMKzwZkACecQxnm8lR1OnnOULtXb0eg+KPggzb
	 aps8VcybglKoGx3P+ruHGHYjava75keBeTL0QqiNbfoyp3qlqJRt+DMbIRDnNjVXxAiQj
	 2OMc5Nb+7ki2EZkKpPgLSOTPUdJL57vjm5g3QiS//dte2oxqLI59CWn743NkDAtQdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjuV8MmM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC4161AC6AC;
	Mon, 21 Dec 2026 17:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjuV8MmM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE601F000E4;
	Mon, 21 Dec 2026 17:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875433;
	bh=UKP/gJMPYfh3bhgh1faFq822lH+sdZaKjoLgAyE6Lf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjuV8MmM1d1jkGoaxtYGBGGO+lT2ROtTPFwUJrpQBfF9AJnKdXx2nV7A3n6sAgk9d
	 0Ts1iqXxR/EM/ExtdiisLUEeApQhNI0K/B9kqm6udNe3VhshE8fCdNkl75pmIblNTk
	 N4oagtFR5tJFTMaBN4ithmgSLPzTw5bdDPxxDP5LhJhvcrlEmwgMsQib3Kn6+kI2En
	 Uto0o2k8hGzltCE5MMtPvKaciF3+ocr3VJAiHPY5GOOMzWx3HV41n7gPRnrg6k0t0P
	 99wcyz8OLAz/0by70jdWCLny1ScjSlqMVHdwG4cUuOExRVlX85kADZI6yyGrH+Qqm6
	 AJYPOp3XP9LBA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alireza Feyzabadi Farahani <arfa79lg@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	shuah@kernel.org,
	alsa-devel@alsa-project.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: ALSA: Skip timer tests when device is unavailable
Date: Mon, 21 Dec 2026 12:08:53 -0500
Message-ID: <20261221171316.1184659-1218-sashal@kernel.org>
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

From: Alireza Feyzabadi Farahani <arfa79lg@gmail.com>

[ Upstream commit 3e9c6464dadd52334abc22bc089cc5307d46314a ]

When CONFIG_SND is disabled, opening /dev/snd/timer fails and the
userspace timer tests report failures even though the test environment
does not support ALSA timers.

Skip the affected tests when opening the timer device fails because the
device is unavailable. Continue to report unexpected open failures as
test failures.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=218479
Signed-off-by: Alireza Feyzabadi Farahani <arfa79lg@gmail.com>
Reviewed-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260927064430.2112688-1-arfa79lg@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "selftests: ALSA: Skip timer tests when device is unavailable"
go to 7.3.y?

This tree is v7.3.6. The candidate is upstream commit 3e9c6464dadd5,
which is in mainline v7.4-rc4. I recommend YES: it only touches a test
program, applies cleanly here, and stops a false test failure on stable
kernels built without ALSA.

## Phase 1: Commit message
- **1.1 Subject:** `selftests: ALSA:`, verb "Skip". It stops the
  userspace timer test from reporting failure when `/dev/snd/timer` is
  missing.
- **1.2 Tags:** `Closes:` bugzilla 218479; `Reviewed-by: Mark Brown`;
  SoB from the author (Alireza Feyzabadi Farahani) and from Takashi
  Iwai, the ALSA maintainer; `Link:` to the v2 posting. There is no
  Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3 Body:** With `CONFIG_SND=n`, opening `/dev/snd/timer` fails, and
  `timer_f.utimer` and `wrong_timers_test` report FAIL. After the fix, a
  "device unavailable" errno means SKIP; any other open error still
  fails.
- **1.4 Hidden fix:** No. The fix is stated openly, and it is a fix to
  the test, not to the kernel.

## Phase 2: Diff
- **2.1 Scope:** One file, `tools/testing/selftests/alsa/utimer-test.c`,
  +6/−0. It touches `FIXTURE_SETUP(timer_f)` and
  `TEST(wrong_timers_test)`.
- **2.2 Before and after:** Before, `open()` fails and `ASSERT_GE(fd,
  0)` makes the test FAIL. After, if errno is ENOENT, ENODEV or ENXIO
  the test SKIPs; any other errno still hits the same assertion and
  fails.
- **2.3 Category:** Logic fix in the test (wrong result reported). The
  errno set matches the kernel:
  - ENOENT when there is no `/dev/snd` node (`CONFIG_SND=n`).
  - ENODEV from `snd_open()` in `sound/core/sound.c` when the minor is
    not registered.
  - ENXIO when a char major has no driver.
- **2.4 Quality:** Obviously correct and minimal. It follows the
  existing SKIP pattern from 4b097a7b25a01 a few lines below. No kernel
  code changes, so there is no runtime regression risk.

## Phase 3: Git history
- **3.1 Blame:** Both `open()`/`ASSERT_GE` pairs come from
  1026392d10af7, "Cover userspace-driven timers with test". That commit
  is in the v6.12 merge window (hid-for-linus-2024092601), so it is in
  this tree.
- **3.2 Fixes: tag:** None to follow. The behaviour dates back to
  1026392d10af7.
- **3.3 File history here:** 1026392d10af7, then 6260da046819b (leak
  fix), e6fbd1759c9ec, 1deecf7805f16, and 4b097a7b25a01 (skip when
  `CONFIG_SND_UTIMER` is off). 4b097a7b25a01 is in v7.3 and is the
  context this patch sits on. The patch is standalone and not part of a
  series.
- **3.4 Author:** An occasional contributor. It went through the ALSA
  maintainer's tree and was reviewed by Mark Brown, who is active in
  ALSA kselftests.
- **3.5 Dependencies:** None beyond 4b097a7b25a01, which is already
  present. `git apply --check` of the upstream patch on v7.3.6 succeeds.

## Phase 4: Mailing list
- **4.1 Thread:** `b4 dig` matched v2, msgid
  `20260927064430.2112688-1-arfa79lg@gmail.com`.
  - Mark Brown gave Reviewed-by. Takashi replied "Applied to for-next
    branch."
  - v1 (`20260926095756.2051290-1-arfa79lg@gmail.com`) also changed the
    mixer and PCM tests. Mark replied: "The timer tests are clearly a
    good fix here", but asked that mixer/PCM be left alone. v2 is the
    narrowed version that was applied.
- **4.2 Recipients:** Jaroslav Kysela, Takashi Iwai, Shuah Khan, linux-
  sound, linux-kselftest and LKML were on Cc, so the right maintainers
  saw it.
- **4.3 Bug report:** bugzilla 218479 returned HTTP 403, so I could not
  read it. The v1 text says the trigger is a kernel built without
  `CONFIG_SND`.
- **4.4 Related patches:** Only the dropped v1 mixer/PCM part. Nothing
  else is needed.
- **4.5 Stable discussion:** A lore search of the stable list found
  nothing.

## Phase 5: Code reach
- **5.1–5.3:** Only `FIXTURE_SETUP(timer_f)` and `wrong_timers_test`
  change. They run from `TEST_HARNESS_MAIN` in the `utimer-test` binary,
  which is in `TEST_GEN_PROGS` of the ALSA kselftest Makefile.
- **5.4 Who hits it:** Anyone running the ALSA kselftests on a kernel
  without sound, such as CI on VMs or servers. No kernel path is
  involved.
- **5.5 Similar code:** These two calls are the only `/dev/snd` opens in
  the ALSA selftests.

## Phase 6: This tree
- **6.1** The buggy code is present in v7.3.6, unchanged since v6.12.
- **6.2** The patch applies cleanly.
- **6.3** No equivalent fix is already here. 4b097a7b25a01 only covers
  the ioctl failure, not the `open()` failure.

## Phase 7: Subsystem
- **7.1** kselftests for ALSA. This is test code, so it affects people
  who test kernels, not people who run them.
- **7.2** 7.3.y already takes selftest fixes regularly: 86 selftest
  commits since v7.3, including several ALSA ones (c8c199e1b1b3b,
  c338e77291d6b, 317f2ddb6662f, c9b0768669976).

## Phase 8: Impact and risk
- **8.1 Affected:** People running kselftests on stable kernels without
  ALSA, which is typical for CI farms validating stable releases.
- **8.2 Trigger:** Deterministic. It happens on every run with
  `CONFIG_SND=n` or no timer device.
- **8.3 Severity:** LOW–MEDIUM. A false FAIL marks the whole ALSA suite
  failed and hides real results, but there is no kernel bug.
- **8.4 Benefit vs risk:** Moderate benefit for stable validation, and
  essentially zero risk: a 6-line userspace test change that only turns
  a known non-bug into a SKIP.

## Phase 9: Synthesis
**For backporting:**
- It fixes a real, deterministic false failure in a test that exists in
  this tree.
- It is tiny, applies cleanly, was reviewed by Mark Brown and applied by
  the subsystem maintainer.
- It matches the earlier skip fix (4b097a7b25a01).
- This tree routinely takes selftest fixes.

**Against:** It does not fix a kernel crash, corruption or security
issue; the benefit is to testers only.

**Unresolved:** I could not read the bugzilla contents.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. Simple errno check, reviewed, in
   v7.4-rc4.
2. Fixes a real bug: PASS. The test wrongly reports FAIL.
3. Important issue: FAIL in the strict sense. There is no crash,
   corruption or security issue; it falls under the test-fix category
   that stable accepts.
4. Small and contained: PASS. +6 lines in one file.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Clean apply.

**Exception category:** This is a test-only fix with zero runtime risk,
the same kind of selftest fix this tree has already taken many of. It
keeps CI results on 7.3.y accurate.

## Verification
- [Phase 1] Read the candidate in linux-next/master as 3e9c6464dadd5;
  the tags match the given message. It is an ancestor of v7.4-rc4.
- [Phase 2] Read the diff: +3 lines at each of two `open()` sites.
  Confirmed `snd_open()` returns `-ENODEV` (sound/core/sound.c around
  lines 151–162).
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git blame`: the `open`/`ASSERT_GE` lines come from
  1026392d10af7, which `git describe --contains` places in hid-for-
  linus-2024092601 (the v6.12 merge window).
- [Phase 3] 4b097a7b25a01 is an ancestor of v7.3.
- [Phase 3] `git format-patch | git apply --check` on HEAD: clean.
- [Phase 4] `b4 dig -a`: only v2 matched by patch-id.
- [Phase 4] Read the thread mbox: Mark Brown gave Reviewed-by, Takashi
  wrote "Applied to for-next branch."
- [Phase 4] lei found v1 and Mark's review of it: timer part "clearly a
  good fix", mixer/PCM parts disputed and dropped in v2.
- [Phase 4] lei search of the stable list for the subject: no results.
- [Phase 5] Read the Makefile: `utimer-test` is in `TEST_GEN_PROGS`.
  grep shows the only `/dev/snd` opens in the ALSA selftests are the two
  being patched.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests/`: 86
  commits, including the four ALSA selftest backports listed above.
- UNVERIFIED: bugzilla 218479 contents (HTTP 403).

**YES**

 tools/testing/selftests/alsa/utimer-test.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/alsa/utimer-test.c b/tools/testing/selftests/alsa/utimer-test.c
index 1a9ff010cb11f..07aeaa777649a 100644
--- a/tools/testing/selftests/alsa/utimer-test.c
+++ b/tools/testing/selftests/alsa/utimer-test.c
@@ -51,6 +51,9 @@ FIXTURE_SETUP(timer_f) {
 	self->utimer_info->resolution = (NANO / FRAME_RATE * PERIOD_SIZE);
 
 	timer_dev_fd = open("/dev/snd/timer", O_RDONLY);
+	if (timer_dev_fd < 0 &&
+	    (errno == ENOENT || errno == ENODEV || errno == ENXIO))
+		SKIP(return, "ALSA timer device unavailable");
 	ASSERT_GE(timer_dev_fd, 0);
 
 	if (ioctl(timer_dev_fd, SNDRV_TIMER_IOCTL_CREATE, self->utimer_info) < 0) {
@@ -156,6 +159,9 @@ TEST(wrong_timers_test) {
 	};
 
 	timer_dev_fd = open("/dev/snd/timer", O_RDONLY);
+	if (timer_dev_fd < 0 &&
+	    (errno == ENOENT || errno == ENODEV || errno == ENXIO))
+		SKIP(return, "ALSA timer device unavailable");
 	ASSERT_GE(timer_dev_fd, 0);
 
 	utimer_fd = ioctl(timer_dev_fd, SNDRV_TIMER_IOCTL_CREATE, &wrong_timer);
-- 
2.53.0

