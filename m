Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873327;
	b=IaZFrCHcBLCMmH59hw6iJpSMUYdeQdRlHojRHRONQtYTpUCLqX4NfZyox0MAgGBE3diA
	 SZm6/7GCe83u1dY5VC8PzR7Mgac2opYM+o85c7UqVPsvku6cL2pteW/7huLRvI1h1YvZW
	 9Zy19AZZKtq9vyhwynT+K5/mRczzHQjgBlLhlTWWZyTPtftkGdN95DxsFkMcxAnHckEqv
	 pBA0V2PET0uA8qjYy/khrSNlG9nrTeQ6h7SwzKnEjDtw6/v5eMA5yvksHNfm/k09G7rKn
	 prKa2yX39uISP4OQ1inmIMTQ22lwNEHWtWV38t/m6atdQLfk2GlqAINl2/KYwR/Ge+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Qmf5gnBoASndFPEAGqjPlifwiWi24RcV8b0nAloGZv8=;
	b=5pVJtsd3/p/y6469MOKmtcJBB8gizwqRyYh+hRteguTktEToQGqG0g69nboA15Cku/CK
	 psKqAhMIsbGY/QZh2J2nc11QEfpnhu8Lcn+NdAbs/kJNlwsJ5gHKmOFCEtn6AicKTb+VE
	 ly880RVtcC5Go+qnC0p1MI0v6sInCulkjEwhVRsocgAOXMfhmUvuOiEsVxUK2aITZnkhK
	 UA9QhotYC5BRPzcAFufQVI/S7FOvvCDJpXyUL5wVhCT2GfpqSE3b7vK7WcPvjnqwyUV7C
	 LpVIp+urqU6369oA61c4c+eAgI+ui879vsaVXY61wzrHiqIcVcwaS9lWhM3RNwEkUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnGSWx5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868B060A6F74;
	Mon, 21 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnGSWx5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624941F000DA;
	Mon, 21 Dec 2026 17:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873327;
	bh=Qmf5gnBoASndFPEAGqjPlifwiWi24RcV8b0nAloGZv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PnGSWx5k2ItqJNjnQqYRCEREX5TnPqOosIuP4I1R2OOOhVvRn3pBcTngC43VDRlid
	 N0NkLpuGG2jIVcwbIq+6amu9+sTuB0fWOeQZfgS1G/MJeoOj0G3nfsW8ZrGmbuwIxE
	 bS9I5VSA2IVkzaCOV1Uz8m6yFu0zUigZsQGUFTEgERrJ9lR3M2idUv6JHW/wrqqoAE
	 ct6QxZ/iw/VnAqplYy0WloxFBimVNbfZFci7v1W8neBkEZcExFFa7jrS9gf5Wz5t25
	 uUDQsgFZ223JB4GhtLG1n+CDeCZ8EeOxl8t/SQh5qtProK96mRIQ4MIps2To6Tp+XE
	 NRv82KEpkM72A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Willy Tarreau <w@1wt.eu>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] tools/nolibc: validate directory with O_DIRECTORY in opendir()
Date: Mon, 21 Dec 2026 11:49:46 -0500
Message-ID: <20261221171316.1184659-71-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit f19ae28f1f050b7d6551412a04281955cc4103e5 ]

Switch to O_DIRECTORY to validate that the opened file is a directory.
ALso remove the call to fdopendir() in opendir() to avoid a double check
of 'fd'. This will also make it easier to add a similar check for
fdopendir().

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Reviewed-by: Willy Tarreau <w@1wt.eu>
Link: https://patch.msgid.link/20260831-nolibc-fdopendir-enotdir-v1-3-8cf0e79c4e6f@weissschuh.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f19ae28f1f050` to the checked-out v7.3.6 tree
(`1a0388846138`).** Its nolibc `opendir()` returns a directory stream
for a readable regular file. It can also block the calling process when
the path names a FIFO with no writer. I reproduced both behaviors. With
this patch alone, `opendir()` returned `NULL` with `errno = ENOTDIR` in
both cases, and the existing directory selftests passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `tools/nolibc` is the subsystem. The verb is *validate*.
The stated intent is to require a directory when `opendir()` opens a
pathname. |
| 1.2 Tags | `Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>`
and `Reviewed-by: Willy Tarreau <w@1wt.eu>`. The only other trailer is
the submission link. [Original
patch](https://patch.msgid.link/20260831-nolibc-fdopendir-
enotdir-v1-3-8cf0e79c4e6f@weissschuh.net) |
| 1.3 Body | The author describes enforcing the file type at `open()`
and removing a redundant descriptor check. The message gives no affected
version, crash trace, or reproducer. |
| 1.4 Hidden fix | The reference to future `fdopendir()` work
understates this patch’s standalone value. On v7.3.6, it corrects which
call reports a non-directory and prevents a FIFO open from waiting for a
writer. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `opendir()` in
`tools/include/nolibc/dirent.h`, with 3 lines added and 2 removed,
including one blank line. [Local implementation](/home/sasha/linux-
cve/tools/include/nolibc/dirent.h:41) |
| 2.2 Before and after | Previously, `open(name, O_RDONLY)` accepted a
readable regular file, and `fdopendir(fd)` accepted any nonnegative
descriptor. The patch adds `O_DIRECTORY`, retains the `NULL` return on
open failure, and directly encodes a successful descriptor as `~fd`. |
| 2.3 Mechanism | This fixes file-type validation. The local VFS
translates `O_DIRECTORY` to `LOOKUP_DIRECTORY` and returns `-ENOTDIR`
for a non-directory. Nolibc’s `open()` propagates that error through
`errno`. [Flag handling](/home/sasha/linux-cve/fs/open.c:1330) · [Type
check](/home/sasha/linux-cve/fs/namei.c:4825) · [Error
conversion](/home/sasha/linux-cve/tools/include/nolibc/sys.h:40) |
| 2.4 Quality | The successful return expression matches the existing
`fdopendir()` encoding that `closedir()` decodes. The sole behavioral
change is on pathname opening. There is no allocation, lock, or
additional syscall. [Descriptor encoding and close](/home/sasha/linux-
cve/tools/include/nolibc/dirent.h:31) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes both the unrestricted open and the
call to `fdopendir()` to `665fa8dea90d9`, which introduced nolibc
directory access. Its first mainline release was v6.15. It is an
ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow.
Inspection of the blame-identified commit independently confirmed the
origin and the intended descriptor representation. |
| 3.3 File history | The latest local change to the header,
`7df6c7e889e70`, corrected 64-bit directory offsets in `readdir_r()`.
Its diff leaves `opendir()` untouched. |
| 3.4 Author | Thomas Weißschuh introduced this code and contributed
other local nolibc `open()` changes, including `219d120c195e5`. Both he
and reviewer Willy Tarreau are listed nolibc maintainers.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:19447) |
| 3.5 Dependencies | Upstream commit order is `f19ae28f1f050` →
`f90242f39f32c` → `319b153f400a5`. The latter two add direct
`fdopendir()` validation and selftests. The candidate applies and works
by itself. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch by patch ID.
`-a` found v1, submitted as 3/3. David Laight pointed out that applying
the proposed `fdopendir()` check first could make `opendir()` leak its
newly opened descriptor on validation failure. Thomas agreed to reorder
the commits, and git confirms he did. This concern applied to the posted
ordering.
[Review](https://lore.kernel.org/all/20260901095158.2de73aa8@pumpkin/) ·
[Author’s reply](https://lore.kernel.org/all/56e20692-a13c-45c7-8ff7-
23810d99575c@t-8ch.de/) |
| 4.2 Reviewers | `b4 dig -w` identified Thomas Weißschuh, Willy
Tarreau, Shuah Khan, `linux-kernel`, and `linux-kselftest`. Willy gave a
series-wide `Reviewed-by`. [Maintainer
review](https://lore.kernel.org/all/apXDS0OApeUHy9Wx@1wt.eu/) |
| 4.3 Bug report | The cover letter identifies the user-visible fault:
the error arrives during directory reading. The retrieved thread
contains no separate user incident, sanitizer report, or affected-user
count. POSIX specifies `ENOTDIR` at `opendir()` for this input. [Cover
letter](https://lore.kernel.org/all/20260831-nolibc-fdopendir-
enotdir-v1-0-8cf0e79c4e6f@weissschuh.net/) · [POSIX `opendir()`](https:/
/pubs.opengroup.org/onlinepubs/9799919799/functions/opendir.html) |
| 4.4 Series | The submitted series contained descriptor validation,
tests, and pathname validation. The committed order puts pathname
validation first. The follow-up test explicitly expects
`opendir("/dev/null")` to return `NULL` with `ENOTDIR`. |
| 4.5 Stable discussion | The seven-message submission thread contained
no stable nomination or objection to backporting. The separate stable-
archive search was inconclusive because direct and list-scoped queries
returned HTTP errors. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `opendir(const char *name)` is the only
modified function. |
| 5.2 Callers | The confirmed in-tree caller is the nolibc selftest’s
`test_dirent()`, which opens `/proc/self`, reads entries, and closes the
stream. This executes in userspace. [Caller](/home/sasha/linux-
cve/tools/testing/selftests/nolibc/nolibc-test.c:823) |
| 5.3 Callees | Nolibc `open()` calls `_sys_open()`, which issues
`openat(AT_FDCWD, …)`. On the old regular-file path, `readdir_r()`
eventually calls `getdents64`, where directory iteration can return
`ENOTDIR`. [Open wrapper](/home/sasha/linux-
cve/tools/include/nolibc/fcntl.h:53) · [Directory
iteration](/home/sasha/linux-cve/fs/readdir.c:87) |
| 5.4 Reachability | An ordinary nolibc program reaches the bug by
calling `opendir(path)`. I exercised it as UID 1000. The local FIFO
implementation waits for a writer on a blocking read-only open, which
explains the observed stall. [FIFO open](/home/sasha/linux-
cve/fs/pipe.c:1243) |
| 5.5 Similar patterns | The local `test_getdents64()` helper already
uses `O_RDONLY \| O_DIRECTORY`. Direct `fdopendir()` has a separate
type-validation gap covered by the follow-up commit. [Existing flag
use](/home/sasha/linux-cve/tools/testing/selftests/nolibc/nolibc-
test.c:805) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, the Makefile
reports `7.3.6`, and the checked-out header still uses `open(name,
O_RDONLY)`. [Version](/home/sasha/linux-cve/Makefile:2) · [Affected
line](/home/sasha/linux-cve/tools/include/nolibc/dirent.h:45) |
| 6.2 Application | `git apply --check --verbose` succeeded. The exact
upstream diff also applied cleanly to a temporary copy of the v7.3.6
headers used for testing. No adjustment was needed. |
| 6.3 Equivalent fix | The path-limited history search found no
equivalent fix. Inspection and execution of the local implementation
confirmed the defect is present. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral.** This is a userspace library header
shipped in `tools/`. The affected population is programs built with
nolibc that call `opendir()`. [Nolibc scope](/home/sasha/linux-
cve/tools/include/nolibc/nolibc.h:7) |
| 7.2 Activity | The last 20 local nolibc commits show active
maintenance, including fixes to allocation, descriptor sets, and
directory reading. Blame nevertheless traces this particular fault to
the original implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Programs pick up the fix when rebuilt against the
corrected nolibc header. |
| 8.2 Trigger | A readable regular file reliably produced false success.
A FIFO with no writer blocked the caller. Neither test required
privilege or a race. Production frequency is unverified. |
| 8.3 Severity | **Medium overall.** A regular file produces a
misleading success result. A FIFO can stall the calling process until a
writer arrives. In a control run, introducing a writer released the
original caller, which then received `ENOTDIR` when it tried to read. |
| 8.4 Trade-off | The benefit is immediate, correct failure and
avoidance of a demonstrated process stall. Regression risk is low.
Directory and symlink-to-directory cases continued to open, read, and
close successfully. A missing path continued to produce `ENOENT`. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the reproduced behavior,
the existing API contract, maintainer review, clean application, and
successful tests with the candidate alone. The limits are its narrow
user population, unverified deployment frequency, and runtime coverage
on one architecture. The stable-list search did not affect the decision.

**9.2 Record:** The local rules accept concrete hangs and other user-
visible correctness problems. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — verified the flag and
descriptor handling, ran before-and-after probes, and ran three existing
selftests. |
| Real user-visible bug | **PASS** — `opendir()` returned a stream for
both a regular file and `/dev/null`. |
| Important issue | **PASS** — opening a writerless FIFO stalled an
unprivileged caller that should have received an immediate error. |
| Small and contained | **PASS** — one function, one header, +3/−2. |
| No new feature or API | **PASS** — corrects an existing function’s
error behavior. |
| Applies to this checkout | **PASS** — clean application and successful
standalone build. |

**9.3 Record:** No device, quirk, DT, build, or documentation exception
is needed.

**9.4 Record:** Backport this commit on its own merits. Neither later
series member is a prerequisite for the pathname fix.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history and
read the full commit. Its body and three trailers match the supplied
candidate. |
| 2 | Used `git show --numstat --patch` and read the local descriptor,
`open()`, errno, and VFS implementations. Confirmed one hunk and the
behavior described above. |
| 3 | Ran line-limited blame, inspected the introducing and neighboring
commits, and checked scoped file and author histories. Ancestry checks
placed the introduction after v6.14, in v6.15-rc1 and v6.15, and in
local `HEAD`. Checked the actual parent order of the three series
members. |
| 4 | Ran `b4 dig -c` with `-a`, `-w`, and `-m`, then read the seven-
message mailbox. Retrieved the POSIX specification separately. Direct
archive fetches returned 403, list-scoped fallbacks returned HTTP
errors, and a web search found no independent stable discussion.
**Unverified:** stable-list discussion outside the retrieved thread. |
| 5 | Used `git grep`, `rg`, and source inspection to trace the
selftest, library wrapper, VFS directory check, `getdents64`, and FIFO
wait. Semcode was unavailable. |
| 6 | Checked `HEAD`, the release Makefile, path-limited local history,
and the actual source. Dry-ran the patch against the checkout and
applied it to a temporary copy. The reviewed paths remained clean. |
| 7 | Read the nolibc `MAINTAINERS` entry, header documentation, and the
latest 20 path-limited subsystem commits. |
| 8 | Compiled static programs against original and patched v7.3.6
nolibc headers. An initial selftest build found non-native generated
syscall headers. I rebuilt with native x86-64 UAPI headers before
running the binaries. Tests ran as UID 1000 on the `7.3.4+deb14-amd64`
host. Regular file and `/dev/null` changed from delayed to immediate
`ENOTDIR`. The original writerless FIFO exceeded the one-second timeout
and the patched call returned `ENOTDIR`. Directory, directory symlink,
and missing-path controls passed. |
| 9 | Ran `getdents64_root`, `getdents64_null`, and `directories` before
and after the patch. All three passed in both builds. Applied the
checkout’s stable rules to those results. |

**YES**

 tools/include/nolibc/dirent.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/include/nolibc/dirent.h b/tools/include/nolibc/dirent.h
index f6dbe3a66e902..1600947bfe964 100644
--- a/tools/include/nolibc/dirent.h
+++ b/tools/include/nolibc/dirent.h
@@ -42,10 +42,11 @@ DIR *opendir(const char *name)
 {
 	int fd;
 
-	fd = open(name, O_RDONLY);
+	fd = open(name, O_RDONLY | O_DIRECTORY);
 	if (fd == -1)
 		return NULL;
-	return fdopendir(fd);
+
+	return (DIR *)(intptr_t)~fd;
 }
 
 static __attribute__((unused))
-- 
2.53.0

