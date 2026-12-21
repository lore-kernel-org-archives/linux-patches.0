Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875278;
	b=yVsmuscyOizhM0YGOivfELs+bnZlTgfljk/fgLGa1A01DRKfaQMiWHGOAXK2bXChGp8W
	 EKVXPWNMSsQ5FFFVRerGyaw2R+26BvvkKMP5gyLdILFofCwXzKpu4x/+o5ZcWr81QdQXf
	 ihn4FQam0SKnkRlPwepGelHlY36gYLXu1UR23R3sKv2GD/UagiL9JI2U743PAMZz8Ho0e
	 Kk/Xc2m+R2OvsStdAQz4M9RsehxZAre+78q9K4CrsTV2Ensr2cY8xSWFUwbEQWyyf/bYw
	 1QOHY+PwlI39gqm1eVGEZmUJIdnMWvxy8D+lpZdIxZpFGoQfgpIq5Ui4Qxu2wsp7DRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DKCu+1ivpFcnwPF30CDOIHYpz+XzKQKsV8cS8fjIwbM=;
	b=pDxPreN5qcPtSTfYxCcQdhhkeHgy3KQvPh3z7GNjc/jDaK79hLBvYWQB6RMfHRjeqFkU
	 mRiqkSRqMRNHCoFDjZTA0lriZrWuozXaZbp4A5YC38g5O3C3QRZDiKvb7WmXv5o6eZvls
	 0DyIZgMcg7PXkcgzn3hPU+Zdky1TfqWX/wpAkpskBoC6G6n1Gp20+wDOBWg4NPsaq/cOh
	 H7fuQOMVAlLb+a0E6mevhD2SDdGbsdY5JTaexRM85XFOZGAcIjrykHKhCU0b+5zdSVfTs
	 BhBY2/0BnuLPQvfxNChdobcf8Z3qYXfzEg1i/ugA8UYspRnKfJDX8Q14+3B7vasUGSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwOdwcYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA1A60D464E;
	Mon, 21 Dec 2026 17:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwOdwcYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3471F008B5;
	Mon, 21 Dec 2026 17:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875278;
	bh=DKCu+1ivpFcnwPF30CDOIHYpz+XzKQKsV8cS8fjIwbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwOdwcYzk34R08Lb0hu3dCJEB/8onoOIxWKusuAZXjuh4s5gZal0k2p/gN2r2xgfO
	 I4ZelnZ9Ya9aUGZxB/9UZ3WNDxiHlJHyB3RJpVTRBkbDCCGryzdPDNb74rk5Bc66zn
	 drJEV5X5FFlax8dYW2qOC5wqrbbRgCCy+EMy1ncuMdd/Edb3FDZmTubjhlGy+OwjW2
	 FI89ZE2feOS8Z0e/vQdtMVvA4N58HS73hdBEk06oTd4jiyBOoWkMOted6yLt/MQbg2
	 kDmkxO0OCJdNRSWU6VG/hiWi0PhtHolzEfDkQWObR3nsVtv6hhPTQohastQmXwjy8O
	 xtr6mrdmI92Zw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Martin George <marting@netapp.com>,
	Laurence Oberman <loberman@redhat.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	james.smart@broadcom.com,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nvme-fc: fix reference leak in nvme_fc_nvme_discovery_store()
Date: Mon, 21 Dec 2026 12:07:28 -0500
Message-ID: <20261221171316.1184659-1133-sashal@kernel.org>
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

From: Martin George <marting@netapp.com>

[ Upstream commit a563f13a54efb5662627743ef56b3d5f87ef6045 ]

nvme_fc_nvme_discovery_store() takes an lport and rport reference before
checking whether the rport is already queued on the local discovery
list. On the retry path (goto restart), rports that were queued in an
earlier pass are skipped by the list_empty() check, but the references
taken for them in the current pass are never dropped, leaking one lport
and one rport reference per retry.

Check list_empty() first and only take references for rports that are
actually added to the local discovery list.

Reviewed-by: Laurence Oberman <loberman@redhat.com>
Signed-off-by: Martin George <marting@netapp.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a563f13a54efb` to the checked-out v7.3.6 tree.** On a
discovery retry, the local code takes a second pair of references for
each remote port it revisits, but its cleanup loop releases only one
pair per queued port. The extra references can keep both port objects
allocated after teardown. The patch applies cleanly, the patched driver
object builds, and six isolated tests of the patched function passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `nvme-fc`, action `fix`. The stated intent is
to repair reference accounting in `nvme_fc_nvme_discovery_store()`. |
| 1.2 Tags | `Reviewed-by: Laurence Oberman <loberman@redhat.com>` ·
`Signed-off-by: Martin George <marting@netapp.com>` · `Signed-off-by:
Keith Busch <kbusch@kernel.org>`. These are the complete trailers. |
| 1.3 Body | The author identifies the retry, the two unmatched
references, and the late list-membership check. The message gives no
affected version, field report, crash trace, or test result. |
| 1.4 Hidden fix | The subject explicitly identifies a reference leak.
The diff confirms it. |

### Phase 2 — Diff and reference accounting

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/nvme/host/fc.c`, **4 insertions and
3 deletions**, all in one function. |
| 2.2 Hunks | The first hunk skips an already-queued remote port before
either `get`. The second makes insertion unconditional after both gets
succeed. A failed remote-port get still drops the local-port reference
before retrying. |
| 2.3 Mechanism | An entry queued on the first pass owns one local-port
reference and one remote-port reference. Before the fix, revisiting it
acquired both again without adding a second entry. The drain therefore
had no entry against which to release the extra pair. The leak is **one
pair per already-queued remote port revisited**, so a single retry can
leak several pairs. |
| 2.4 Quality | The existing `nvme_fc_lock` protects both the membership
test and insertion. Remote-port removal from the endpoint list also
takes that lock before freeing the object, so examining `disc_list`
during the locked walk is safe. The fix preserves event delivery, retry
handling, and lock ordering. |

The acquisition and release sites can be read together in the [local
discovery handler](/home/sasha/linux-cve/drivers/nvme/host/fc.c:3768).
The corresponding release callbacks show which resources the leaked
references retain. [Remote-port release](/home/sasha/linux-
cve/drivers/nvme/host/fc.c:513) · [Local-port
release](/home/sasha/linux-cve/drivers/nvme/host/fc.c:240)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | James Smart’s `97faec531460c` introduced the gets, late
membership check, retry, and drain together in 2018. Ancestry checks
place its first release in **v4.20**, and confirm it is an ancestor of
local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer. Inspecting the
commit identified by blame independently confirmed that it added the
`nvme_discovery` sysfs attribute to replay discovery events that
userspace may have missed. |
| 3.3 File history | Recent changes include `62b70e6c87121` for
controller removal and `56e6279266f69` for fabrics-option cleanup.
Neither changes this handler. |
| 3.4 Author | Martin George is a recurring NVMe contributor. Local
history includes his earlier FC fix `614fc1c0d9804`. Keith Busch, the
committer, is a listed NVMe host maintainer. |
| 3.5 Prerequisites | The list node, lock, reference helpers, retry, and
drain all exist locally. The patch introduces no helper or prerequisite
commit. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Original review | `b4 dig` matched the exact patch ID. The October
23, 2026 thread contains the submission, Laurence Oberman’s positive
review, and Keith Busch’s upstream acceptance. The three messages
contain no objection, requested change, test report, or stable
nomination. [Original thread](https://lore.kernel.org/linux-
nvme/20261023140057.6045-1-marting@netapp.com/T/) |
| 4.2 Recipients | The submission went to `linux-nvme`, with Christoph
Hellwig, Keith Busch, and Sagi Grimberg copied. All three are listed
NVMe maintainers. Oberman supplied the review. [Review
reply](https://lore.kernel.org/linux-
nvme/cc8cee8648fd4a1614b71a49606c9520f87ae1e4.camel@redhat.com/) |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The thread supplies no separate incident report or affected-user count.
|
| 4.4 Series | `b4 dig -a` identified one standalone v1. An independent
archive subject search returned the submission and its two replies. No
companion patch or later revision surfaced. |
| 4.5 Stable discussion | Stable-archive searches for the function name
in subjects and bodies returned zero matches. This finding is limited to
those searches and carries no weight in the technical verdict. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | The only changed function is
`nvme_fc_nvme_discovery_store()`. |
| 5.2 Caller | Its sole callback registration is the `nvme_discovery`
device attribute. The FC class exposes the attribute on
`fc_udev_device`. |
| 5.3 Callees | Both port-get helpers use `kref_get_unless_zero()`. The
drain removes each entry, calls `nvme_fc_signal_discovery_scan()`, then
puts both ports. The signal helper emits a change event for a discovery-
role remote port. |
| 5.4 Reachability | A userspace sysfs write reaches
`kernfs_fop_write_iter()` → `sysfs_kf_write()` → `dev_attr_store()` →
the FC store callback. The attribute is root-owned and mode `0200` by
default. This is an administrative rediscovery operation. |
| 5.5 Similar patterns | A search of `drivers/nvme/host` found the
`disc_list` initialization, release-time assertion, and this
enqueue/drain loop. It found no sibling enqueue path requiring the same
edit. |

[Attribute declaration](/home/sasha/linux-
cve/drivers/nvme/host/fc.c:3828) · [Sysfs write
dispatch](/home/sasha/linux-cve/fs/sysfs/file.c:136) · [Device attribute
dispatch](/home/sasha/linux-cve/drivers/base/core.c:2501)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. The checked-out handler still takes
both references before the membership check. |
| 6.2 Application | `git apply --check --index --verbose` passed.
Comparing the candidate’s parent with local `HEAD` found just one
difference elsewhere in `fc.c`, in `nvme_fc_reconnect_or_delete()`. A
scratch copy accepted the patch with zero fuzz. |
| 6.3 Equivalent fix | The local function body, blame, and path-limited
history confirm that the reference imbalance remains. The candidate
itself is not an ancestor of `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for hosts using NVMe over Fibre
Channel. `CONFIG_NVME_FC` selects this transport. The workspace’s
current `.config` disables it, but the affected source is present and
buildable in this tree. |
| 7.2 Activity | The 20 most recent local NVMe host commits include
multiple November 2026 fixes. Blame nevertheless traces this particular
loop back to its original 2018 implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hosts using the NVMe/FC transport with registered
ports and an administrative discovery scan. |
| 8.2 Trigger | A scan queues at least one remote port, a later remote-
port get fails, and the retry revisits the queued entry. The release
path explains how a port can still be listed while its reference count
has reached zero. Ordinary unprivileged users lack write access under
the default permissions. Field frequency is unverified. |
| 8.3 Severity | **MEDIUM** for this administrative path. Extra
references prevent final release of port allocations and associated IDs.
The retry limit bounds retries within a write but does not recover
leaked references. No crash, corruption, or field outage was
established. |
| 8.4 Trade-off | The benefit is correct teardown on an affected host.
Regression risk is **low** because the change restores one reference
pair per queued entry under the existing lock. The clean build and
focused tests support that assessment. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for inclusion is the demonstrable ownership
imbalance in v7.3.6, a standalone correction, upstream review, clean
application, successful compilation, and focused tests. The limiting
factors are the administrative trigger, unknown field frequency, and
absence of a hardware runtime test.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | One successful reference
pair per new list entry. Six isolated cases passed against the patched
function, and the patched driver object compiled. |
| Fixes a real user-affecting bug | **PASS** | An accessible sysfs
operation can leave port references outstanding after the scan and
prevent final cleanup. |
| Important issue | **PASS** | Persistent resource retention across port
teardown is a substantive driver defect. |
| Small and contained | **PASS** | Seven changed lines in one function.
|
| No new feature or API | **PASS** | The existing attribute,
permissions, event interface, and function signature are preserved. |
| Applies to the local tree | **PASS** | The unmodified patch passed the
index check and applied with zero fuzz. |

**9.3 Record:** No exception category is needed. This qualifies as a
reference-leak fix.

**9.4 Record:** The narrow fix and verified cleanup benefit justify
inclusion in v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by exact subject on `origin/master`. Read
its full message, author, committer, and trailers with `git show`. |
| 2 | Checked the diff, blob statistics, full local function, list
implementation, and both port-release callbacks. Confirmed `+4/−3`, the
locking scope, and one put pair per drained entry. |
| 3 | Ran line-range blame, inspected `97faec531460c`, and checked
ancestry against v4.19, v4.20-rc1, v4.20, and `HEAD`. Reviewed path-
limited file, function-name, and author history and the relevant
`MAINTAINERS` entries. |
| 4 | Ran `b4 dig` with the base, `-a`, `-w`, and `-m` forms. Direct web
and compound archive queries encountered access errors, including HTTP
403/503. The saved `b4` thread, direct lore mbox, and `lei` recovered
the discussion. Simpler `lei` queries succeeded for revision and stable-
list checks. |
| 5 | Semcode was unavailable. Used Git/source searches to trace the
attribute registration, write dispatch, default ownership, kref helpers,
discovery event, and every host-side use of `disc_list`. |
| 6 | Checked the tag, Makefile, `HEAD`, source against the index,
candidate ancestry, parent-to-local file differences, scoped history,
and clean application. Confirmed the checkout’s `fc.c` remained
unchanged. |
| 7 | Read the transport Kconfig, Makefile, `.config`, maintainer
entries, and the latest 20 local NVMe host commits. |
| 8 | Compared unregister and release with the scan’s retry and drain.
**Unverified:** production incidence, affected-user count, and hardware
runtime behavior. |
| 9 | Built the patched `fc.o` with local Kbuild and verified the
callback symbol with `nm`. Compiled and ran the patched function with
mocked reference, lock, and event helpers. Empty scan, ordinary scan,
unavailable local port, successful retry, retry exhaustion, and already-
queued port all passed. `checkpatch.pl` reported no style problems. |

**YES**

 drivers/nvme/host/fc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index ba188e52b5e71..26b9f59c3a549 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -3782,6 +3782,9 @@ static ssize_t nvme_fc_nvme_discovery_store(struct device *dev,
 restart:
 	list_for_each_entry(lport, &nvme_fc_lport_list, port_list) {
 		list_for_each_entry(rport, &lport->endp_list, endp_list) {
+			/* skip rports already queued for discovery */
+			if (!list_empty(&rport->disc_list))
+				continue;
 			if (!nvme_fc_lport_get(lport))
 				continue;
 			if (!nvme_fc_rport_get(rport)) {
@@ -3803,9 +3806,7 @@ static ssize_t nvme_fc_nvme_discovery_store(struct device *dev,
 				       "failures\n");
 				goto process_local_list;
 			}
-			if (list_empty(&rport->disc_list))
-				list_add_tail(&rport->disc_list,
-					      &local_disc_list);
+			list_add_tail(&rport->disc_list, &local_disc_list);
 		}
 	}
 
-- 
2.53.0

