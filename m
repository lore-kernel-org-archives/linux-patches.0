Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874242;
	b=ah5QLQrdMqWTdDW7DCbdTTS6x3jQLBjAYr6TeQEqfWYhWgw4/Gy0BX3XS1/kFv33pYZv
	 pSLN9qGj7Jwio2sn9akHANhVk1eFGNg1nUVAKLFzlBScA+7FcBJ2pX7sufJpZi/QGu6Q/
	 8gnCmrJdCXd1cAuOStg6UDbbJq8oZQNa2v4PeP3eBOnFyuhqTw8ZM0DvyHX1L75VXphSu
	 Y02oQWgF0PEk86QMAAqv8ZGdzSgI1aWLvNdfT/VUyOSP/Gn90DLf7rcSTZAtIWkrh8OSH
	 3k2abpO5qqbhXytSDJ7TB6JEkEo/Wv+r5Y6+tKHrMfs9ntqefdN+JTt6pk/XWWTn7Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PyAgqUjDaC8bcz0NWx+3sKv/S1VsMW4E4skyKjCcnXc=;
	b=Rk9L/9+eUjqoVnnWNMbsoIVX6sFtR4eCI0FfLrVkkhYkxs4pLhqTv29a/s5HhXLRyceX
	 3ojB3D793aHC4suFgQBeItWtik4ofhau4HcgOTrOtgRD+onu/PHP4P/+rX4vCK38P/mI2
	 lyBYqCEody/xj6F7G+RKHeecqtnPfRJsnLNEpY25o93GRYKODCYG6lOmmA5m0RsPLT9Yo
	 I9oND00Ptv7y9w8zBaXFaA7U6Qp5E1d4SsW8NMgpC0RooFNZ4p++nCjgZ1xsy2ZumjkFF
	 iutHcBVi6Nq0BBmEHfFYbAopRDuKFbBCfHg+EqAIrefBhXhINiIyQ+4IQQw1LPoXzGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSoELoZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0F560FB6A2;
	Mon, 21 Dec 2026 17:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSoELoZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B48F1F00AEF;
	Mon, 21 Dec 2026 17:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874242;
	bh=PyAgqUjDaC8bcz0NWx+3sKv/S1VsMW4E4skyKjCcnXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iSoELoZlQlpJUcLBt1GV7Ol77eT4ftP8HVzYEmNZJ73nRwAxdBi0R/l4p23pJlYI6
	 NnWzP8Z09bPBI5tddr9QL2/9e/CtSODHvNgMKCUUUxjPM1A79ThRpT+DrT3IJP6hd7
	 IB5k1z7y84GYMR5KS0j6mLYdyiezvJxbCRpCoKT6CmgyDL1SBVwxzhoKs+uY8Ez59F
	 N2l0CYkAyp3HfkcuWXfB0QEz1clWy3ECBIc1+fyfzY/eUnZoEsQzwyfmLmIBaGip03
	 ASLezcsMYVBEedpdpiktFd+5ksI3nSFR3OLpZvf3gbQLEpAble4WTRLmOBs5CJPbnN
	 cvc+CSG8I3jHA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	hirofumi@mail.parknet.co.jp,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/filesystems: Fix run_fat_tests hang
Date: Mon, 21 Dec 2026 11:57:53 -0500
Message-ID: <20261221171316.1184659-558-sashal@kernel.org>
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

From: Shuah Khan <skhan@linuxfoundation.org>

[ Upstream commit 27698b545cde67aaf947e20f8e6fe00af1b667df ]

run_fat_tests script hangs waiting at sudo prompt preventing the
kselftest default test to complete when a non-privileged user
runs the test. This is incorrect test behavior. Fix it to test
for root and skip the test.

Link: https://lore.kernel.org/r/20261021215045.26522-1-skhan@linuxfoundation.org
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `27698b545cde` to the checked-out v7.3.6 tree.** Its default
kselftest run includes the affected FAT script. In a controlled run as
UID 1000, the original script reached `sudo mount` and the runner
recorded a timeout. The patched script made zero `sudo` calls, and the
same runner recorded one skip and zero failures. The patch applies
cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests/filesystems`, verb `Fix`. The stated intent
is to stop `run_fat_tests.sh` from hanging during an unprivileged run. |
| 1.2 Tags | The complete trailers are `Signed-off-by: Shuah Khan
<skhan@linuxfoundation.org>` and `Link:` pointing to the [original submi
ssion](https://lore.kernel.org/r/20261021215045.26522-1-
skhan@linuxfoundation.org). |
| 1.3 Body | Khan reports that the default kselftest run waits at a
`sudo` password prompt when started by a non-root user. The proposed
remedy is to recognize the missing privilege and skip. The message gives
no affected version, stack trace, or separate bug report. |
| 1.4 Hidden fix | The bug is explicit. Both the subject and body
identify the hang, and the diff changes the execution path that reaches
the prompt. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One executable shell script,
`tools/testing/selftests/filesystems/fat/run_fat_tests.sh`, gains 14
lines with zero deletions. The patch adds one function,
`check_prereqs()`, and changes the script’s top-level sequence. |
| 2.2 Hunks | The first addition defines `ksft_skip=4`. The second
defines a function that reads the effective UID with `id -u`, prints a
diagnostic to stderr for a nonzero UID, and exits with 4. The third
calls it after temporary-directory creation and cleanup-trap
installation, but before image creation or mounting. |
| 2.3 Mechanism | This is a missing prerequisite check. The original
script formats an image and unconditionally enters `mount_image()`,
whose first privileged operation is `sudo mount -o loop`. Both rename
tests depend on that mount. [Local FAT script](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/fat/run_fat_tests.sh:35) |
| 2.4 Quality and risk | Exit 4 matches the runner’s skip contract. I
verified that the exit trap removes the temporary directory on this
path. The coverage trade-off is that every non-root invocation now
skips, including callers whose sudo policy would allow all the commands
without prompting. UID 0 falls through to the existing test sequence.
[Skip-code definition](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/ktap_helpers.sh:17) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `dd7c9be330d8` introduced both `sudo mount` and its
unconditional caller in June 2022. The commit is an ancestor of local
`HEAD`. It entered mainline in the v6.0 merge window, verified by its
absence from v5.19 and presence in v6.0-rc1. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspecting the commit identified by blame independently confirmed it
added the VFAT `RENAME_EXCHANGE` test and registered the FAT target. |
| 3.3 File history | The two subsequent local changes made the script
executable (`24b5308cf5ee`) and corrected the `mktemp` template
(`1e9519b6fbe4`). Neither guards the mount. |
| 3.4 Author | Local `MAINTAINERS` lists Shuah Khan as the kselftest
framework maintainer. Her earlier selftest work includes `04786c0659db`,
which corrected connector selftest error paths to skip. The date-limited
author search found only this FAT fix in the relevant filesystem
selftests. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:14225) |
| 3.5 Dependencies | The patch has no companion-commit dependency. The
shell operations and skip convention are available here, and the
candidate’s original file matches the checkout byte for byte. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the commit by patch
ID. `-a` returned one revision, v1, dated October 21, 2026. The saved
thread contained only the submission, with no reviewer objections,
change requests, or stable nomination. [Original mailing-list
message](https://lists.openwall.net/linux-kernel/2026/10/21/2715) |
| 4.2 Recipients | `b4 dig -w` and the message headers confirmed that
FAT maintainer OGAWA Hirofumi and kselftest maintainer Shuah Khan were
addressed, with `linux-kselftest` and `linux-kernel` copied. The thread
contains no independent review or testing endorsement. [FAT maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:28640) |
| 4.3 Bug report | The commit link resolves to the author’s patch
submission. It documents the password wait. The archive search did not
establish an independent reporter or an affected-user count. |
| 4.4 Series | The submission was a standalone `[PATCH]`. The
maintainer’s later pull request lists it as a fix alongside unrelated
tracing fixes. [Maintainer pull request](https://lore.kernel.org/r/65ee4
aa7-b581-4b60-bdda-e91855499ee2@linuxfoundation.org) |
| 4.5 Stable discussion | The stable archive returned no result for the
exact subject. A broader script-name and `hang`/`sudo` search returned
an older message whose FAT-script change was an executable-mode change.
I found no stable-specific objection or nomination for this fix. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `check_prereqs()` is the sole new function. Its
definition and one top-level call are the only references in the patched
FAT directory. |
| 5.2 Callers | The FAT Makefile lists `run_fat_tests.sh` in
`TEST_PROGS`. The shared `run_tests` rule passes it to `run_many()`,
which calls `run_one()` on the ordinary execution path. [FAT
Makefile](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/fat/Makefile:3) · [Shared
rule](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:129) |
| 5.3 Callees | The guard invokes `id -u`, tests its result, and uses
`echo` and `exit` on the skip path. The pre-existing exit trap checks
the mountpoint and removes the temporary directory. |
| 5.4 Reachability | `make kselftest` invokes the selftests `run_tests`
target. `filesystems/fat` is in its default target list. An ordinary
user can therefore reach the affected script through the normal test
entry point or by invoking it directly. [Top-level
target](/home/sasha/linux-cve/Makefile:1639) · [Default FAT
target](/home/sasha/linux-cve/tools/testing/selftests/Makefile:40) |
| 5.5 Similar patterns | The efivarfs and firmware selftests already
check for root and use exit 4 when it is missing. [efivarfs
check](/home/sasha/linux-
cve/tools/testing/selftests/efivarfs/efivarfs.sh:16) · [Firmware
check](/home/sasha/linux-
cve/tools/testing/selftests/firmware/fw_lib.sh:35) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `HEAD` is `1a0388846138`, tagged exactly
`v7.3.6`. Its Makefile independently reports `7.3.6`. The original
unconditional call to `mount_image` is present.
[Version](/home/sasha/linux-cve/Makefile:2) · [Local call
site](/home/sasha/linux-
cve/tools/testing/selftests/filesystems/fat/run_fat_tests.sh:76) |
| 6.2 Backport difficulty | Clean apply. The committed file and working
copy both hash to the candidate’s preimage, `d61264d4795d`. `git apply
--check --verbose` succeeded without adjustment. |
| 6.3 Equivalent fixes | The script still reaches `sudo` as UID 1000,
verified at runtime. Local file history and direct inspection found no
equivalent privilege check. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The change affects the userspace FAT
filesystem selftest. Its inclusion in the default suite gives the bug
visibility beyond developers who select FAT tests explicitly. |
| 7.2 Activity | The latest 20 filesystem-selftest commits show active
development, including overlayfs and epoll fixes. The FAT script itself
has only three commits in local history, including its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The affected population is people and automation
running the FAT selftest with a nonzero effective UID. |
| 8.2 Trigger | Image setup must succeed and the script must reach a
`sudo` invocation that waits for authentication. The author reported the
prompt. I verified the waiting-command path using a controlled `sudo`
stand-in. Trigger frequency across installations is unknown. |
| 8.3 Severity | **MEDIUM.** A default validation run can stall or
report a false failure. The local runner sets a 45-second default and
reports `TIMEOUT` when its timeout utility expires. The observed impact
is on test completion and results. [Timeout handling](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:39) · [Result
handling](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:139) |
| 8.4 Balance | **Moderate benefit, low risk.** An unattended run gets
an immediate, machine-readable skip. The cost is lost FAT coverage for
non-root callers with sufficient sudo permissions. The patch changes
only this test script. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the maintainer’s report,
the reachable default test path, the verified timeout-to-skip behavior,
and exact applicability. The evidence against is the coverage loss for
non-root callers who could previously complete the test. A live password
exchange, a full privileged mount-and-rename run, and the number of
affected installations remain unverified.

**9.2 Record:** The local stable rules accept a real hang or other user-
visible bug and require a small, tested fix. [Stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Bash syntax check passed. UID
1000 produced exit 4 directly and `# SKIP` through the local runner. |
| Fixes a real user-visible bug | PASS | The author reported a password
wait, and the original script demonstrably reaches the privileged
command. |
| Important issue | PASS | A password wait can stall default validation
or turn a missing privilege into a test failure. Severity is medium. |
| Small and contained | PASS | 14 added lines in one selftest script. |
| No new feature or API | PASS | The patch uses the existing kselftest
skip result. |
| Applies to this tree | PASS | Exact preimage match and successful dry-
run application on v7.3.6. |

**9.3 Record:** No exception category is needed. The patch qualifies on
its technical merits as a selftest correctness fix.

**9.4 Record:** Backport the patch as written to this checkout. The
controlled comparison demonstrates the intended improvement at the test
runner’s reporting boundary.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject and message against the commit in
`origin/master`. Read the full body, author, and trailers. |
| 2 | Compared preimage and postimage blobs, inspected the full commit
diff and local script, and checked `--numstat`. Confirmed one file, 14
additions, and the ordering of the trap, guard, and mount. |
| 3 | Ran line-limited `git blame`, inspected the introducing and
intervening commits, checked ancestry against release boundaries and
`HEAD`, and searched path-limited file, function, and author history.
Cross-checked the author against `MAINTAINERS`. |
| 4 | Ran `b4 dig` in its default, revision, recipient, and saved-thread
modes. Read the mbox and searched the general and stable archives.
Direct web and Atom fetches failed, but the lore mbox searches
succeeded. The exact-subject stable query explicitly returned “No
results found.” |
| 5 | Semcode was unavailable. Used `git grep` and direct reads of the
Makefiles, runner, skip helper, FAT script, and sibling selftests to
verify registration, callers, callees, and skip semantics. |
| 6 | Checked the exact tag, commit, Makefile version, Git tree entry,
working-file hash, file history, and `git apply --check`. The working
copy of the target file was clean after verification. |
| 7 | Read the selftest and FAT maintainer entries and compared the
latest 20 filesystem-selftest commits with the FAT script’s complete
local history. |
| 8 | Ran the original script through the local runner at UID 1000 with
a waiting `sudo` stand-in and a one-second timeout. It reached `mount -o
loop` and recorded one timeout failure. The patched script passed `bash
-n`, exited 4 directly, cleaned its temporary directory, and recorded
one skip with zero sudo calls through the runner. |
| 9 | Compared those results with the checked-out stable rules. The
assessment relies on the tested non-root path and clean application. The
full privileged workload and a real sudo password exchange were not
exercised. |

**YES**

 .../selftests/filesystems/fat/run_fat_tests.sh     | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/filesystems/fat/run_fat_tests.sh b/tools/testing/selftests/filesystems/fat/run_fat_tests.sh
index d61264d4795d7..0712c8d23fd7e 100755
--- a/tools/testing/selftests/filesystems/fat/run_fat_tests.sh
+++ b/tools/testing/selftests/filesystems/fat/run_fat_tests.sh
@@ -15,6 +15,8 @@ BASE_DIR="$(dirname $0)"
 TMP_DIR="$(mktemp -d /tmp/fat_tests_tmp.XXXXXX)"
 IMG_PATH="${TMP_DIR}/fat.img"
 MNT_PATH="${TMP_DIR}/mnt"
+# Kselftest framework requirement - SKIP code is 4.
+ksft_skip=4
 
 cleanup()
 {
@@ -23,6 +25,17 @@ cleanup()
 }
 trap cleanup SIGINT SIGTERM EXIT
 
+check_prereqs()
+{
+        local msg="skip all tests:"
+        local uid=$(id -u)
+
+        if [ $uid -ne 0 ]; then
+                echo $msg must be run as root >&2
+                exit $ksft_skip
+        fi
+}
+
 create_loopback()
 {
     touch "${IMG_PATH}"
@@ -73,6 +86,7 @@ unmount_image()
     sudo umount "${MNT_PATH}" &> /dev/null
 }
 
+check_prereqs
 create_loopback
 mount_image
 rename_exchange_test
-- 
2.53.0

