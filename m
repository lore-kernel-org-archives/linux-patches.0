Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874662;
	b=jnlQ7I3vuMgfYSsKTuePDz9c4rYKzR0c+rNkb8s1EuZObjO3tbOq2t70w426joE8y9uY
	 0qtncJBECbTmDyMW1sI5UQc8ctNuaA7YIMLqhEaq0FLK1xSkqU8XgrQCaG6kgdXjhfBRj
	 0RuSUUQ8zEBg5YczuSgRARElKJmKlngc9LjkcCqbp3ffaK1wvC+1yUxfuOhX911P9yHnU
	 DWNvHDkgnJ0C+cFVXHVCMQ80ia6BsyLVGt2AXSG6mB78tXqhnZi7M8LffNyEhEzO/RICR
	 LVTDg2KYmJHet08pflALrrRa8JWlKwk/7EC2myh0BZcMc8NjL24ZJXhe3yfy/weaaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Qf4JO5ss8SV4MtTwsfeYO1Wc0592NoVXONR+kLsTcps=;
	b=oYTSshBBR6UuKILVm21u1rnGgvfIXsAveID1AvACTtIbUnz3gFjCXSY0+H/Nf/2BsYQb
	 orJPDiNbeSh3Dt41OL70Vcw64i8y8bNWg+MZtQQxITQzkzOcX8ELiOZaE7lWjYDKqtIdQ
	 SoSDRILxy5Fo09X5YH3+0dPhN1otLgJURDixbshGtQkCan684atnPytQJMrtYzNZp3usn
	 D7ytNobN8hawM1W1GsW7NbLEYMh2jrjoUJizJ/BEEjwG2ghYcjjZHXcirSbGtdUWiBy8r
	 0k+Wy3POL50j7yyC6LHxUMRR35GDBqt6h5uW9o/UifN8mhEYG3IGzL1Vk5JvGuwSMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld1uTt1b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3BC6081453;
	Mon, 21 Dec 2026 17:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld1uTt1b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2A231F008B3;
	Mon, 21 Dec 2026 17:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874662;
	bh=Qf4JO5ss8SV4MtTwsfeYO1Wc0592NoVXONR+kLsTcps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ld1uTt1btu2CxxNt2SAwEKLx1WukQrk6Z5MSZp9DMiBgXQPzPrWTKPe8wyRysI3j9
	 TN2ajPFo/X8pytpeVR2IJqaeQfVfFoUXCkgwq04KJVzbYw0aiadLBLvtH0SSLXRDOT
	 9CAkflRt7UdIa+iLv7f+ikCQqxy3golRKS7M9VL9mByrz2pb9k0y2j6qvNJOq1MGuE
	 IC8Oj9Exhzo2fviKkQafgfQs3G9sTdmLZIb5CEdmxgqBCcWV0gSbRmDTXDo8DGvMGd
	 faRvIrKSqZ3iSPBa4AVfvtDzHcAr1i80an4R5qRQiDM0EMiHmOZEaXnAKe2s+/LfZA
	 7YhzbCpFOapAQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michael Bommarito <michael.bommarito@gmail.com>,
	Richard Weinberger <richard@nod.at>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: ubd: validate COW header fields before use
Date: Mon, 21 Dec 2026 12:01:47 -0500
Message-ID: <20261221171316.1184659-792-sashal@kernel.org>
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

From: Michael Bommarito <michael.bommarito@gmail.com>

[ Upstream commit 3d1b041d41ebbd7a1e93ec7c2966c1499554c0c5 ]

read_cow_header() copies the backing-file path and computes geometry
from header fields without validating them, and the historical
"XXX Need to sanity-check the values read from the header" comment was
never addressed. Three image-controlled fields are unsafe:

  - backing_file[]: not guaranteed NUL-terminated. cow_strdup() and the
    later strlen()/printf() walk off the end of the header buffer when a
    crafted image leaves the array unterminated (heap over-read).

  - sectorsize: used as a divisor in cow_sizes()
    (bitmap_len = (size + sectorsize - 1) / (8 * sectorsize)); a zero or
    negative sectorsize causes a divide-by-zero / bogus geometry.

  - For the V3/V3_b layouts the existing "align == 0" check printed a
    warning but fell through and then computed
    ROUND_UP(sizeof(header), 0), another divide-by-zero.

Reject an unterminated backing_file for each header version, turn the
align == 0 warnings into hard errors (goto out), and reject a
non-positive sectorsize before the geometry math runs.

A COW image is parsed from a file the guest opens (ubdN=cow,backing on
the command line, or a cow file an unprivileged user can point ubd at),
so a crafted header is attacker-reachable.

Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Michael Bommarito <michael.bommarito@gmail.com>
Reviewed-by: Richard Weinberger <richard@nod.at>
Link: https://patch.msgid.link/20260622124823.1695944-1-michael.bommarito@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3d1b041d41eb` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). Its UBD parser matches the candidate’s preimage byte
for byte. The original submission reports a KASAN heap over-read and two
divide errors on UML, successful rejection of the same images after the
fix, and successful opening of a valid image before and after. `git
apply --check` passes without adjustment. [Original submission and test
report](https://lore.kernel.org/linux-
um/20260622124823.1695944-1-michael.bommarito@gmail.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `um: ubd:` is the subsystem prefix. The verb is
`validate`. The patch checks copy-on-write (COW) image fields before
using them as a string or in disk geometry calculations. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-4-8` · `Signed-off-by:
Michael Bommarito <michael.bommarito@gmail.com>` · `Reviewed-by: Richard
Weinberger <richard@nod.at>` · `Link: https://patch.msgid.link/202606221
24823.1695944-1-michael.bommarito@gmail.com` · `Signed-off-by: Johannes
Berg <johannes.berg@intel.com>`. The commit has no `Fixes`, `Reported-
by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer. The original
submission contains additional provenance and test evidence, recorded
below. |
| 1.3 Failure described | The parser trusts a fixed-width pathname to
contain a NUL, accepts a non-positive sector size, and continues after
warning about zero V3 alignment. The described consequences are an out-
of-bounds read, division by zero, and invalid geometry. The commit body
gives no affected kernel release or stack trace. |
| 1.4 Hidden fix | This is an explicit correctness fix. The longstanding
sanity-check comment identifies the omission, and the new checks prevent
concrete failures. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/um/drivers/cow_user.c`, **+33/−1**.
Only `read_cow_header()` changes behavior. The other edit replaces its
preceding comment. |
| 2.2 Before and after | **V1 and V2:** each formerly accepted its path
unconditionally. Each now searches its own array for a NUL. **V3 and
legacy V3:** each now exits on zero alignment before `ROUND_UP()` and
checks its own path array. **Common tail:** a non-positive decoded
sector size now exits before pathname duplication or successful return
to the geometry caller. |
| 2.3 Mechanism | `cow_strdup()` reaches `kstrdup()`, which calls
`strlen()` without a field bound. `ROUND_UP()` divides by alignment, and
`cow_sizes()` divides using sector size. The patch bounds each pathname
scan with `sizeof` of the selected field and returns `-EINVAL` for the
invalid values it detects. |
| 2.4 Quality and risk | Each new rejection uses the existing exit that
frees the header. Valid inputs retain their original path through the
parser. The diff changes no format, API, locking, or I/O path. One
caller behavior matters operationally: automatic detection may still
open a rejected image as a raw disk. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The unchecked V1–V3 paths, sector-size arithmetic, and V3
alignment calculation are visible in the initial Git import,
`1da177e4c3f4` (`v2.6.12-rc2`). That establishes a lower bound on their
age. `f2ea394082c5` added legacy V3 recovery and the warning-only
alignment checks. It first appears between `v2.6.17-rc1` and
`v2.6.17-rc2` and is an ancestor of this checkout. |
| 3.2 Originating change | The original email names `1da177e4c3f4` in a
`Fixes:` trailer. Inspection confirms the original unsafe operations,
and ancestry confirms the import is in `HEAD`. The later legacy-layout
change accounts for the fourth parser branch. |
| 3.3 File history | Intervening edits include byte-order conversion
(`d824d0632890`), time handling (`853bc0ab341b`), and the
`kernel_strrchr()` build fix (`91e901c65b4d`). The current file still
contains the unchecked operations. |
| 3.4 Author | Michael Bommarito has prior UML contributions, including
`91e901c65b4d` in this file and `af421e9aed39` in the vector driver.
`MAINTAINERS` lists reviewer Richard Weinberger and final signatory
Johannes Berg as UML maintainers. |
| 3.5 Prerequisites | No prerequisite surfaced in the scoped history or
diff. The parser already includes `<string.h>`, and its existing error
path and callers support the change. The exact preimage match and clean
applicability check confirm it stands alone here. |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by patch ID. Its revision
search found one standalone v1, dated June 22, 2026. The matched thread
contains the submission and Weinberger’s July 22 review. His reply
supplies `Reviewed-by`; it raises no objection or revision request.
[Review reply](https://lore.kernel.org/linux-
um/CAFLxGvz+e5cq6n0_juZWyU4iUpWqMkh1Dk9cu_0eSxAfRneEvw@mail.gmail.com/)
|
| 4.2 Recipients | `b4 dig -w` lists Michael Bommarito, UML maintainers
Richard Weinberger, Anton Ivanov, and Johannes Berg, and the `linux-um`
and `linux-kernel` lists. |
| 4.3 Bug and testing | The author reports a KASAN slab out-of-bounds
read in the V2 pathname-copy path and divide errors in both geometry
cases. The patched parser rejected all three test images, UML continued,
and a valid control image opened on both builds. The email offers logs
on request. I did not inspect those logs or independently run UML. The
thread establishes one author’s test report; the number of affected
deployments is unknown. [Test report below the sign-
off](https://lore.kernel.org/linux-
um/20260622124823.1695944-1-michael.bommarito@gmail.com/) |
| 4.4 Series | Both `b4` and the UML archive search identify a single
patch. No companion patch was found. |
| 4.5 Stable discussion | The original email carries an author-supplied
`Cc: stable@vger.kernel.org`. The reviewer supplied no separate stable
nomination. Targeted stable-archive searches found no separate
discussion of this validation fix. A broader query found an older UBD
disk-size fix, `8535639810e5`, which obtains the size from the backing
file and leaves header validation unresolved. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `read_cow_header()` is the sole modified
function. [Parser](</home/sasha/linux-
cve/arch/um/drivers/cow_user.c:284>) |
| 5.2 Callers | `ubd_file_size()` calls it during automatic size
detection. `open_ubd_file()` calls it when opening a possible COW image.
These paths run during device setup. [Size
detection](</home/sasha/linux-cve/arch/um/drivers/ubd_kern.c:487>) ·
[Image open](</home/sasha/linux-cve/arch/um/drivers/ubd_kern.c:636>) |
| 5.3 Callees | `file_reader()` uses `pread()`. The pathname copy goes
through `cow_strdup()` → `uml_strdup()` → `kstrdup()` → `strlen()`. A
successful COW open proceeds to `cow_sizes()`. The new errors exit
before those unsafe uses. [String duplication](</home/sasha/linux-
cve/mm/util.c:82>) · [Geometry](</home/sasha/linux-
cve/arch/um/drivers/cow_user.c:128>) |
| 5.4 Call chain | Boot configuration reaches `ubd_init()` →
`ubd_add()`. Runtime management reaches `ubd_config()` → `ubd_add()` in
process context. `ubd_add()` calls `ubd_file_size()` and
`ubd_open_dev()`; the latter calls `open_ubd_file()`. An unprivileged
**host** user can launch a UML instance. I did not establish that an
arbitrary unprivileged **guest** process can select a new host image.
[Device setup](</home/sasha/linux-cve/arch/um/drivers/ubd_kern.c:829>) ·
[UML execution model](</home/sasha/linux-
cve/Documentation/virt/uml/user_mode_linux_howto_v2.rst:35>) |
| 5.5 Similar code | All four read layouts share the same eventual
pathname copy and receive a field-specific bound. On the creation side,
the existing V3 writer checks path length and `ubd_open_dev()` supplies
`SECTOR_SIZE` and `PAGE_SIZE`. [Writer](</home/sasha/linux-
cve/arch/um/drivers/cow_user.c:203>) · [Creation
caller](</home/sasha/linux-cve/arch/um/drivers/ubd_kern.c:734>) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` and the top-level Makefile
identify **v7.3.6**. Direct inspection confirms the unchecked pathname
copies, non-positive sector-size acceptance, and both warning-only
alignment branches. |
| 6.2 Backport difficulty | **Clean apply.**
`HEAD:arch/um/drivers/cow_user.c` and the candidate parent’s file are
the same blob, `dc1d1bcd85ec2`. `git apply --check --verbose` exited 0.
|
| 6.3 Equivalent fix | Scoped history and current caller inspection
found no equivalent guard. With an explicit backing file, a parser error
fails the COW open. With automatic detection, `-EINVAL` can lead to raw-
image handling. Both paths avoid using the rejected fields as COW
metadata. [Caller error handling](</home/sasha/linux-
cve/arch/um/drivers/ubd_kern.c:640>) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by population. UBD is specific to
User-Mode Linux, but it handles block-device setup for those instances.
`CONFIG_BLK_DEV_UBD` depends on UML, and `BLK_DEV_COW_COMMON` defaults
to that driver setting. [Kconfig](</home/sasha/linux-
cve/drivers/block/Kconfig:111>) |
| 7.2 Activity | The latest 20 changes under `arch/um/drivers` include
recent UBD and vector-driver work. The COW parser itself changes
infrequently; its file history shows the 2026 build fix preceded by 2019
edits. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | UML users who attach host files through UBD and enter
the COW parser. |
| 8.2 Trigger | Parsing an affected image during boot-time or
management-console device setup. The failure depends on image contents.
The submission documents reproduction; deployment frequency is unknown.
|
| 8.3 Severity | **HIGH** for the affected UML instance. The author
observed a heap over-read and divide errors during disk setup. Host-
kernel compromise, privilege escalation, and disclosure to another user
are unverified and do not factor into the verdict. |
| 8.4 Trade-off | High benefit for affected instances and low regression
risk. The guards prevent observed failures, the author’s valid-image
control passed, and the patch applies exactly. Raw fallback is the main
operational qualification when interpreting “rejected.” |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the vulnerable code is present, the original
submission documents before/after tests and a valid control, a UML
maintainer reviewed it, and the patch applies cleanly. **Against or
limiting:** the affected population is narrow, and the existing raw
fallback qualifies the effect of a parse error. **Unresolved:** raw test
logs, deployment incidence, and arbitrary guest-user reachability. |
| 9.2 Stable rules | **1. Correct and tested — PASS**, from control-flow
inspection and the author’s UML tests. **2. Real user-facing bug —
PASS**, reproduced during UBD setup. **3. Important issue — PASS**, heap
over-read and divide errors. **4. Small and contained — PASS**, one
function, +33/−1, 83 diff lines with standard context. **5. No new
feature or API — PASS**, existing parser and error contract. **6.
Applies locally — PASS**, identical preimage and successful dry run.
[Local stable rules](</home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8>) |
| 9.3 Exceptions | None needed. This qualifies as a tested memory-safety
and correctness fix. |
| 9.4 Decision | The verified failures and the clean, contained fix
justify backporting this commit to v7.3.6. |

### Verification

- **Phase 1.** Read the supplied message and the local upstream commit
  object. Compared their subject, body, author, trailers, and message
  ID.
- **Phase 2.** Compared the old and new blobs, inspected every changed
  branch, and checked the diff statistics and whitespace. Confirmed
  +33/−1 in one file and the shared `-EINVAL` cleanup.
- **Phase 3.** Ran line-limited blame, inspected the initial import and
  legacy-layout commit, checked ancestry against named releases and
  `HEAD`, and reviewed path-limited file, function, and author history.
  Cross-checked reviewer roles against `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  messages in the matched thread. The web viewer could not open lore
  directly. Direct archive queries recovered the UML and stable search
  results; retrying the broader stable query returned seven older
  results. The author’s runtime results are verified as reported,
  without an independent replay.
- **Phase 5.** Semcode was unavailable. Source searches and direct reads
  identified the two callers, the boot and management-console paths,
  `pread()`, the duplication chain, geometry helpers, and the writer’s
  conventions.
- **Phase 6.** Checked `HEAD`, `git describe`, Makefile version fields,
  parser blob IDs, caller error handling, scoped history, and `git apply
  --check`. The initial sandbox launch failed because `/tmp` had
  exhausted its inodes. The read-only checks succeeded on retry. The
  reviewed source files were unchanged.
- **Phases 7–8.** Read the UBD Kconfig, Makefile, UML documentation, and
  recent driver history. Assessed severity using the local call paths
  and the author’s reported KASAN and arithmetic failures.
- **Phase 9.** Read the local stable rules, verified upstream ancestry,
  counted the standard-context diff, and checked the six criteria
  against the preceding evidence. No local UML boot or runtime test was
  performed.

**YES**

 arch/um/drivers/cow_user.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/um/drivers/cow_user.c b/arch/um/drivers/cow_user.c
index dc1d1bcd85ec2..bb9f05ac70cf4 100644
--- a/arch/um/drivers/cow_user.c
+++ b/arch/um/drivers/cow_user.c
@@ -279,7 +279,7 @@ int file_reader(__u64 offset, char *buf, int len, void *arg)
 	return pread(fd, buf, len, offset);
 }
 
-/* XXX Need to sanity-check the values read from the header */
+/* Sanity checks are performed after reading each header version below. */
 
 int read_cow_header(int (*reader)(__u64, char *, int, void *), void *arg,
 		    __u32 *version_out, char **backing_file_out,
@@ -325,6 +325,12 @@ int read_cow_header(int (*reader)(__u64, char *, int, void *), void *arg,
 		*sectorsize_out = header->v1.sectorsize;
 		*bitmap_offset_out = sizeof(header->v1);
 		*align_out = *sectorsize_out;
+		if (!memchr(header->v1.backing_file, '\0',
+			    sizeof(header->v1.backing_file))) {
+			cow_printf("%s - V1 backing_file not terminated\n",
+				   __func__);
+			goto out;
+		}
 		file = header->v1.backing_file;
 	}
 	else if (version == 2) {
@@ -338,6 +344,12 @@ int read_cow_header(int (*reader)(__u64, char *, int, void *), void *arg,
 		*sectorsize_out = be32toh(header->v2.sectorsize);
 		*bitmap_offset_out = sizeof(header->v2);
 		*align_out = *sectorsize_out;
+		if (!memchr(header->v2.backing_file, '\0',
+			    sizeof(header->v2.backing_file))) {
+			cow_printf("%s - V2 backing_file not terminated\n",
+				   __func__);
+			goto out;
+		}
 		file = header->v2.backing_file;
 	}
 	/* This is very subtle - see above at union cow_header definition */
@@ -354,8 +366,15 @@ int read_cow_header(int (*reader)(__u64, char *, int, void *), void *arg,
 		if (*align_out == 0) {
 			cow_printf("read_cow_header - invalid COW header, "
 				   "align == 0\n");
+			goto out;
 		}
 		*bitmap_offset_out = ROUND_UP(sizeof(header->v3), *align_out);
+		if (!memchr(header->v3.backing_file, '\0',
+			    sizeof(header->v3.backing_file))) {
+			cow_printf("%s - V3 backing_file not terminated\n",
+				   __func__);
+			goto out;
+		}
 		file = header->v3.backing_file;
 	}
 	else if (version == 3) {
@@ -385,14 +404,27 @@ int read_cow_header(int (*reader)(__u64, char *, int, void *), void *arg,
 		if (*align_out == 0) {
 			cow_printf("read_cow_header - invalid COW header, "
 				   "align == 0\n");
+			goto out;
 		}
 		*bitmap_offset_out = ROUND_UP(sizeof(header->v3_b), *align_out);
+		if (!memchr(header->v3_b.backing_file, '\0',
+			    sizeof(header->v3_b.backing_file))) {
+			cow_printf("%s - V3 backing_file not terminated\n",
+				   __func__);
+			goto out;
+		}
 		file = header->v3_b.backing_file;
 	}
 	else {
 		cow_printf("read_cow_header - invalid COW version\n");
 		goto out;
 	}
+
+	if (*sectorsize_out <= 0) {
+		cow_printf("%s - invalid sectorsize %d\n", __func__,
+			   *sectorsize_out);
+		goto out;
+	}
 	err = -ENOMEM;
 	*backing_file_out = cow_strdup(file);
 	if (*backing_file_out == NULL) {
-- 
2.53.0

