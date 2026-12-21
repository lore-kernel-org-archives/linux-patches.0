Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873997;
	b=yehrQq9HDOMa5MZNpR7R4bqVtlIXsQckRdkd+Ij5LIafi+Lk/WQsu+PSp1EZiWzVcpvh
	 1svMwefoRuByx7QWO8gZeCtwnHy/hCr5HTNVRXRUo90W5mYkYupB/D+b0Xfjbnkep5nvG
	 aiZjkELasZPtds7xIrBvBtDOYl5agH2wJFI0YFw1AwmRn69jzeMwQsrlr3IrAJcOPerdI
	 b1OU7YFHQU+r2jmx//eeFAsTuFFylXDzuFbWgyAklb5dOCrqo+JIPYZsZuy+hOqMfxTs2
	 PQw+3Pq7wFSsKpA6aCJH189tAp2DpPhWPpPAE+ySsn1AC736v5wfTLFygzD3InrpNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H8ByNztCebe4Lfith1J64/mJfK/dGgufU1gbKbekihA=;
	b=JO/JnMSKYOkaMVzlTqePv8xTVQke6qP145sPxapr3zO16gJBu/vmli3ndEbjYCnvRjwz
	 IG2yKzniY6KkHmy9GrEyw82tlWeiElNDX6m2Wq4s+8qMDdFJBcTb5ct6G8+dsXVrv67Be
	 2Dy+BAhmH6r6KjU4HlLzbkHgNUsNmHEvZYMYpVgn3SjLlVqxiQ3SCd7XWSDGn4Ldg2NnR
	 60iHxbdT0eAuOzgB1ndD51Ta7UoUIggBWwAbwn0cUL40cmnrzrjo5rpX8ovfx7VMMLAK6
	 jAU1ZiaUqzU/j8sElCMzGJXxL78de/EklCNFZjKel7cSGORl1ZFLf+CXxS7gMlFQ9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbqPXedL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C312606BA60;
	Mon, 21 Dec 2026 17:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbqPXedL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E921F000E4;
	Mon, 21 Dec 2026 17:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873997;
	bh=H8ByNztCebe4Lfith1J64/mJfK/dGgufU1gbKbekihA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HbqPXedLoj+0fx+IHgqkqP62kfDO6UQyEiQbGB+I8o8MmTUxak9fz4PIq4rn7pBdM
	 ++cJIyHYj34ciO33ykEgioBSszdrrEIlmW4V+s2clvo+YWWER06AiBV1VAN4NF+X/H
	 KH5ARAmHpuM+yClc+U8f5stW+oLpofkm8O4ouf9nBcU4JJd5QyWQ+W2Q8MLd6ieK76
	 njreoT3Hp4IUTuS4nzCswGsdqTnQtdsS+6Gnc/oYIwSxOVAUuGDzOEUNPFBhc6yTE9
	 f1OlLm/mTPBhbOr178CffschjCsaTI5ob6tJccb9uO3nKfzFic509nq/uvaEtQrQ3H
	 PaUJsHbU3SFdw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Zenghui Yu (Huawei)" <zenghui.yu@linux.dev>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	jasowang@redhat.com,
	virtualization@lists.linux-foundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] virtio_pci: don't take the MSI mutex under cpu_hotplug_lock
Date: Mon, 21 Dec 2026 11:55:40 -0500
Message-ID: <20261221171316.1184659-425-sashal@kernel.org>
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

From: "Zenghui Yu (Huawei)" <zenghui.yu@linux.dev>

[ Upstream commit 1a577f9402c1780cc1e663f48d5dd54c02051b09 ]

Lockdep reports the following circular locking dependency when a virtio-net
device is probed with lockdep enabled on a system whose devices sit behind
an IOMMU:

    ======================================================
    WARNING: possible circular locking dependency detected
    7.3.0-rc1+ #84 Not tainted
    ------------------------------------------------------
    kworker/u34:0/57 is trying to acquire lock:
    ffff800104f83ee8 (&md->mutex){+.+.}-{4:4}, at: msi_domain_get_virq+0xf0/0x118

    but task is already holding lock:
    ffffc00081edd930 (cpu_hotplug_lock){++++}-{0:0}, at: cpus_read_lock+0x10/0x1c

    which lock already depends on the new lock.

    Chain exists of:
      &md->mutex --> &group->mutex --> cpu_hotplug_lock

The cycle is composed of three dependencies:

* cpu_hotplug_lock -> &md->mutex (which triggers the splat). virtio_net's
  init_vqs() calls cpus_read_lock() around virtnet_set_affinity(), which
  reaches vp_set_vq_affinity(). That calls pci_irq_vector(), which takes
  the per-device MSI mutex (&dev->msi.data->mutex) via
  msi_domain_get_virq().

* &md->mutex -> &domain->mutex -> &group->mutex.  MSI-X allocation of any
  device behind the IOMMU holds the MSI mutex while allocating interrupts
  through the IRQ domain hierarchy. The MSI parent domain (GICv2m, or ITS
  likewise) calls iommu_dma_prepare_msi() from its .alloc() to map the MSI
  doorbell, which takes the IOMMU group mutex.

* &group->mutex -> cpu_hotplug_lock. bus_iommu_probe() calls
  iommu_setup_dma_ops() under the group mutex; initializing the IOVA
  rcaches registers a cpuhp instance, which takes cpu_hotplug_lock.

The cycle only became complete since commit 288683c92b1a ("iommu: Make
iommu_dma_prepare_msi() into a generic operation"), where
iommu_dma_prepare_msi() switched to use the group mutex.

pci_irq_vector() is a pure lookup of a vector that is bound to the
queue for the whole lifetime of the queue, so there is no reason to
take the MSI mutex for it from cpu hotplug locked contexts.

Cache the IRQ number in virtio_pci_vq_info {} at vector binding time and
make vp_set_vq_affinity() use the cached value.

This also covers the CPU hotplug callbacks
(virtnet_cpu_online/virtnet_cpu_dead), which call virtnet_set_affinity()
with cpu_hotplug_lock already held.

Signed-off-by: Zenghui Yu (Huawei) <zenghui.yu@linux.dev>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261029121648.22155-1-zenghui.yu@linux.dev>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `1a577f9402c1` to the checked-out Linux v7.3.6 tree.** All
three edges of the reported lock cycle are present. The patch removes
the virtio PCI edge by looking up the Linux IRQ when the queue is
created, before virtio-net takes `cpu_hotplug_lock`. It applies cleanly,
compiles, and passed focused affinity tests. The observed failure was a
lockdep warning during device probe. An actual hang and a post-fix arm64
guest run remain unverified.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `virtio_pci`. The action is “don't
  take.” The stated intent is to avoid acquiring the MSI descriptor
  mutex while holding the CPU hotplug lock.
- **1.2 Record:** The complete trailers are `Signed-off-by: Zenghui Yu
  (Huawei) <zenghui.yu@linux.dev>`, `Signed-off-by: Michael S. Tsirkin
  <mst@redhat.com>`, and `Message-ID:
  <20261029121648.22155-1-zenghui.yu@linux.dev>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc`
  trailers. The author reported the problem separately.
- **1.3 Record:** On `7.3.0-rc1+`, lockdep warned when virtio-net probe
  tried to acquire the MSI descriptor mutex under `cpu_hotplug_lock`.
  MSI-X allocation and IOMMU initialization had established the reverse
  dependencies. The author identified `288683c92b1a` as the change that
  completed the cycle. [Original report](https://lore.kernel.org/all/98f
  2f4f9-a7fe-413e-a366-7bed08290697@linux.dev/)
- **1.4 Record:** This is an explicit locking fix. Caching matters
  because it removes a mutex acquisition from a specific calling
  context.

### Phase 2 — Diff and correctness

- **2.1 Record:** `drivers/virtio/virtio_pci_common.c` changes by
  **+7/−1** across `vp_setup_vq()` and `vp_set_vq_affinity()`.
  `drivers/virtio/virtio_pci_common.h` changes by **+3/−0** in the
  private `virtio_pci_vq_info` structure. Total scope is **+10/−1**,
  within one driver.
- **2.2 Record:** The header gains `unsigned int virq`. After transport
  queue setup succeeds, `vp_setup_vq()` records the Linux IRQ for an
  assigned MSI-X vector, or zero for `VIRTIO_MSI_NO_VECTOR`, before
  publishing the queue info. `vp_set_vq_affinity()` reads that field for
  both setting and clearing affinity hints. Queue setup failure still
  exits before the lookup. [Queue setup]( /home/sasha/linux-
  cve/drivers/virtio/virtio_pci_common.c:205) · [Affinity
  setter](/home/sasha/linux-cve/drivers/virtio/virtio_pci_common.c:561)
- **2.3 Record:** The bug category is lock ordering. On MSI-X,
  `pci_irq_vector()` reaches `msi_domain_get_virq()`, which locks the
  device’s MSI descriptors. The new field removes that call from the
  affinity setter. [PCI lookup](/home/sasha/linux-
  cve/drivers/pci/msi/api.c:311) · [MSI descriptor
  lookup](/home/sasha/linux-cve/kernel/irq/msi.c:453)
- **2.4 Record:** The cached value has the right lifetime. The driver
  allocates PCI vectors before setting up queues, modern queue re-enable
  uses the saved vector index, and teardown frees the queue info before
  releasing the PCI vectors. `pci_irq_vector()` can return `-EINVAL` for
  an invalid index, so correctness depends on caching an allocated
  vector. The local setup paths satisfy that condition and explicitly
  handle the no-vector sentinel. [Vector allocation and
  teardown](/home/sasha/linux-
  cve/drivers/virtio/virtio_pci_common.c:266) · [Queue re-
  enable](/home/sasha/linux-cve/drivers/virtio/virtio_pci_modern.c:653)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the current spelling of the IRQ
  lookup to `0a9b3f47da5b`, a revert present in v4.11. The relevant bug
  boundary is later. `288683c92b1a` introduced the IOMMU group-mutex
  acquisition, first present in v6.15-rc1 and still present at local
  `HEAD`.
- **3.2 Record:** There is no formal `Fixes` target. I followed the
  body’s reference to `288683c92b1a` and verified its ancestry. I also
  checked `5a9e89ea34e0`, which restored a separate lock around the MSI
  page list. The group mutex is still taken in
  `iommu_dma_prepare_msi()`, so that later fix leaves this cycle intact.
  [Local IOMMU code](/home/sasha/linux-cve/drivers/iommu/iommu.c:4237)
- **3.3 Record:** Recent local changes include queue-info indexing fixes
  `f7d380fb525c` and `dc3f1eef9ab6`, and interrupt-handler fix
  `93fa09455fb1`. The candidate needs no companion change from that
  history.
- **3.4 Record:** The path-limited author search found this patch on its
  upstream history and no earlier Zenghui Yu commit under
  `drivers/virtio` at local `HEAD`. Yu is the reporter and patch author.
  Michael S. Tsirkin is a listed virtio core maintainer, reviewed v1 on-
  list, and signed the commit. [Maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:28889) · [Maintainer
  feedback](https://lore.kernel.org/all/20261029061405-mutt-send-email-
  mst@kernel.org/)
- **3.5 Record:** Earlier affinity changes include `19e226e8cc5d` and
  `210d150e1f5d`. The local tree already has the queue metadata, vector
  lookup, and affinity helpers the patch uses. The patch stands alone.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the committed diff to v2 by patch ID.
  It found v1 and v2, both posted October 29, 2026. Tsirkin requested
  removal of a redundant comment and an explicit `else` for zero
  initialization. V2 implements both requests. I found no technical
  objection outstanding in either thread. [V1 discussion](https://lore.k
  ernel.org/all/20261029084043.19409-1-zenghui.yu@linux.dev/) · [Matched
  v2](https://lore.kernel.org/all/20261029121648.22155-1-
  zenghui.yu@linux.dev/)
- **4.2 Record:** `b4 dig -w` listed the virtualization and Linux kernel
  lists, `mst@redhat.com`, `jasowangio@gmail.com`,
  `eperezma@redhat.com`, `xuanzhuo@linux.alibaba.com`,
  `nicolinc@nvidia.com`, `jgg@nvidia.com`, and the author. Tsirkin’s
  reply is evidence of human review. The v2 bot reply reported no issues
  and supplied no runtime test result.
- **4.3 Record:** I found the September report and its full trace. Yu
  observed the warning in an **arm64 QEMU guest with PCI devices behind
  an SMMUv3**. The trace records GICv2m MSI allocation during
  `virtblk_probe()` and the closing lookup during `virtnet_probe()`.
  That identifies which paths established the lock dependencies. I
  verified one reporter and no observed system hang. [Report](https://lo
  re.kernel.org/all/98f2f4f9-a7fe-413e-a366-7bed08290697@linux.dev/) ·
  [Full trace](https://lore.kernel.org/all/c8afe60f-d475-42d4-a325-
  b93272ec92a4@linux.dev/)
- **4.4 Record:** Both formal revisions are single patches. The
  September report contains an earlier draft of the same approach. The
  archive search found no later formal revision.
- **4.5 Record:** Stable-list searches for the subject and for the two
  distinctive function names returned no matching discussion. I found no
  stable-specific nomination, objection, or test result in the retrieved
  material.

### Phase 5 — Call paths

- **5.1 Record:** The two modified functions are `vp_setup_vq()` and
  `vp_set_vq_affinity()`.
- **5.2 Record:** `vp_find_one_vq_msix()` and `vp_find_vqs_intx()` call
  the setup function. Legacy and modern PCI transports register the
  affinity setter. Virtio-net uses it for RX and TX queues during probe,
  restore, CPU hotplug, and channel changes. Virtio-crypto also calls it
  during multiqueue affinity setup under `cpus_read_lock()`. [Virtio-net
  affinity](/home/sasha/linux-cve/drivers/net/virtio_net.c:3988) ·
  [Virtio-crypto initialization](/home/sasha/linux-
  cve/drivers/crypto/virtio/virtio_crypto_core.c:225)
- **5.3 Record:** Setup calls the transport’s `setup_vq` and, with the
  patch, resolves the IRQ before taking the queue-list spinlock. The
  setter still uses `irq_update_affinity_hint()` to clear a hint, or
  `cpumask_copy()` and `irq_set_affinity_and_hint()` to apply one.
- **5.4 Record:** I verified each edge in v7.3.6:
  1. **CPU hotplug → MSI descriptor.** `init_vqs()` finds the queues,
     then takes `cpus_read_lock()` around `virtnet_set_affinity()`. The
     PCI setter calls `pci_irq_vector()`, which reaches the mutex-
     protected MSI lookup. CPU online and dead callbacks also call
     `virtnet_set_affinity()`. [Probe ordering](/home/sasha/linux-
     cve/drivers/net/virtio_net.c:6572) · [Hotplug
     callbacks](/home/sasha/linux-cve/drivers/net/virtio_net.c:4029)
  2. **MSI descriptor → IRQ domain → IOMMU group.** MSI-X setup holds
     the descriptor mutex across interrupt allocation. The IRQ allocator
     takes the root-domain mutex before dispatching allocation. Both
     GICv2m and ITS allocation call `iommu_dma_prepare_msi()`, which
     takes the group mutex. [MSI-X setup](/home/sasha/linux-
     cve/drivers/pci/msi/msi.c:701) · [IRQ domain
     allocation](/home/sasha/linux-cve/kernel/irq/irqdomain.c:1700) ·
     [IOMMU group lock](/home/sasha/linux-
     cve/drivers/iommu/iommu.c:4237)
  3. **IOMMU group → CPU hotplug.** `bus_iommu_probe()` holds
     `group->mutex` across `iommu_setup_dma_ops()`. Initializing the
     IOVA caches registers a CPU hotplug instance, and that registration
     takes `cpus_read_lock()`. [Group probe](/home/sasha/linux-
     cve/drivers/iommu/iommu.c:1954) · [IOVA
     registration](/home/sasha/linux-cve/drivers/iommu/iova.c:748) ·
     [CPU hotplug lock](/home/sasha/linux-cve/kernel/cpu.c:2438)
- **5.5 Record:** Other PCI vector lookups occur in IRQ registration,
  synchronization, teardown, and the affinity getter. The reported path
  uses the **setter**. In particular, `virtnet_find_vqs()` completes
  before `init_vqs()` takes the hotplug read lock, which is why moving
  this lookup to queue setup breaks the reported cycle.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile agrees. The local setter still performs
  the mutex-taking lookup at line 574, and the IOMMU group-lock change
  is an ancestor of `HEAD`. [Local lookup](/home/sasha/linux-
  cve/drivers/virtio/virtio_pci_common.c:574)
- **6.2 Record:** **Clean apply.** `git apply --check --verbose`
  accepted both files. Differences between the upstream parent and local
  target files are comments and an unrelated diagnostic newline. The
  patched local common, legacy, and modern PCI objects all compiled.
- **6.3 Record:** The local source and path-limited history show no
  equivalent fix. The related IOMMU page-list fix protects a different
  operation.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT.** The change is in the virtio PCI
  transport shared by the legacy and modern drivers. The demonstrated
  impact is on PCI-backed virtio networking with the relevant MSI and
  IOMMU paths.
- **7.2 Record:** The latest 20 local `drivers/virtio` commits show
  active maintenance, including September interrupt-handling fixes and
  November reset and callback fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is configuration- and platform-dependent. The
  confirmed case uses virtio-net over PCI with MSI-X and an IOMMU-aware
  interrupt controller. INTx skips MSI-X affinity handling.
- **8.2 Record:** Normal device probe was sufficient to produce the
  warning on the reported guest. CPU hotplug and administrative channel
  changes also reach the setter. The ethtool channel-setting interface
  requires `CAP_NET_ADMIN` in the relevant user namespace. Trigger
  frequency and a direct unprivileged trigger are unverified. [Channel
  change](/home/sasha/linux-cve/drivers/net/virtio_net.c:4401) ·
  [Netlink permission](/home/sasha/linux-cve/net/ethtool/netlink.c:1303)
- **8.3 Record:** **MEDIUM observed severity** for the lockdep warning.
  A deadlock would have **CRITICAL** impact, but the trace establishes
  lock acquisition order, not an observed hang. The decision rests on
  the reported warning and verified cycle.
- **8.4 Record:** **High benefit for affected configurations, low
  regression risk.** The change removes a demonstrated lock dependency
  from probe and hotplug while preserving the IRQ number used by the
  affinity helpers. The principal regression concern is a stale cached
  IRQ. Allocation, queue reset, and teardown ordering support the cache
  lifetime.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the original trace,
  all three edges in local code, maintainer review, clean application,
  successful compilation, and focused behavioral tests. The evidence
  limits are one confirmed reporter, no observed hang, and no post-fix
  arm64 guest result. No missing prerequisite or conflicting local
  change was found.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Queue lifetime checked, three
driver objects compiled, and focused tests exercised both modified
functions with mocked kernel services. |
| Fixes a real user-visible bug | PASS | The reporter supplied the
probe-time warning and full lockdep trace. |
| Important issue | PASS | The local tree has a circular locking
dependency on normal device-management paths. |
| Small and contained | PASS | +10/−1 in two files within virtio PCI. |
| No new feature or API | PASS | One private queue field and a change in
lookup timing. |
| Applies to this tree | PASS | The upstream diff applies directly to
v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  locking bug fix.
- **9.4 Record:** Select the commit for the checked-out v7.3.6 tree
  without backport adjustments.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile. Located the candidate by subject in path-
limited upstream history. Read its full message, author, committer, and
trailers with `git show`. |
| 2 | Used `git show --numstat --patch` and `git show --check`. Read
common queue setup and teardown, both transport setup implementations,
modern queue re-enable, and the PCI lookup’s error contract. Confirmed
three hunks and the allocation-lifetime invariant. |
| 3 | Blamed the changed C and header lines. Inspected `288683c92b1a`
and `5a9e89ea34e0`. Checked release boundaries and local ancestry with
`git merge-base --is-ancestor`. Searched path-limited file, function,
author, and follow-up history and checked `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read both
revision threads and the original report with its full trace. Direct
HTML fetches failed, and an initial archive-library call failed to
initialize. Mailbox retrieval succeeded. Stable-filtered subject and
function searches returned the archive’s no-match response, while a
control query returned stable-list mail. |
| 5 | Semcode was unavailable. Used source searches and function-body
reads across virtio-net, virtio-crypto, both PCI transports, PCI MSI,
IRQ domains, GICv2m, ITS, IOMMU, IOVA, and CPU hotplug. Traced the three
edges and checked neighboring IRQ lookups. |
| 6 | Compared the target files to the upstream parent and ran `git
apply --check --verbose`. Applied the diff to temporary copies and
compiled `virtio_pci_common.o`, `virtio_pci_legacy.o`, and
`virtio_pci_modern.o` with the checkout’s x86-64 configuration.
Disassembly confirmed the patched setter has no `pci_irq_vector()` call.
The reviewed checkout files remained clean. |
| 7 | Checked the virtio maintainer entries, Kconfig, transport
operation tables, and the latest 20 subsystem commits. |
| 8 | Checked the probe and hotplug callbacks, ethtool dispatch and
capability checks, and the reporter’s trace. Ran the patched setup and
setter bodies with mocked PCI, IRQ, and queue services. Assigned and
shared vectors, hint setting and clearing without another lookup, no-
callback queues, INTx, and setup failure all passed. |
| 9 | Checked the evidence against the local stable rules.
**Unverified:** a post-fix arm64/SMMUv3 lockdep run, an actual deadlock,
the number of affected deployments, and any direct unprivileged trigger.
|

**YES**

 drivers/virtio/virtio_pci_common.c | 8 +++++++-
 drivers/virtio/virtio_pci_common.h | 3 +++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 24af84b0c6adf..4149768456912 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -224,6 +224,12 @@ static struct virtqueue *vp_setup_vq(struct virtio_device *vdev, unsigned int in
 		goto out_info;
 
 	info->vq = vq;
+
+	if (msix_vec != VIRTIO_MSI_NO_VECTOR)
+		info->virq = pci_irq_vector(vp_dev->pci_dev, msix_vec);
+	else
+		info->virq = 0;
+
 	if (callback) {
 		spin_lock_irqsave(&vp_dev->lock, flags);
 		if (!vp_is_slow_path_vector(msix_vec))
@@ -571,7 +577,7 @@ int vp_set_vq_affinity(struct virtqueue *vq, const struct cpumask *cpu_mask)
 
 	if (vp_dev->msix_enabled) {
 		mask = vp_dev->msix_affinity_masks[info->msix_vector];
-		irq = pci_irq_vector(vp_dev->pci_dev, info->msix_vector);
+		irq = info->virq;
 		if (!cpu_mask)
 			irq_update_affinity_hint(irq, NULL);
 		else {
diff --git a/drivers/virtio/virtio_pci_common.h b/drivers/virtio/virtio_pci_common.h
index 8cd01de27bafe..18b15a5f84ae3 100644
--- a/drivers/virtio/virtio_pci_common.h
+++ b/drivers/virtio/virtio_pci_common.h
@@ -40,6 +40,9 @@ struct virtio_pci_vq_info {
 
 	/* MSI-X vector (or none) */
 	unsigned int msix_vector;
+
+	/* Linux IRQ number of msix_vector, or 0 if not mapped */
+	unsigned int virq;
 };
 
 struct virtio_pci_admin_vq {
-- 
2.53.0

