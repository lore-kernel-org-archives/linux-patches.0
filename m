Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380543;
	b=IAJMBcxyEh5tWHMwOJXCpsckz7P8glfpRhGUp7Sz3NGeU2YOUtMIF1elnl/HeOcFp5rT
	 LRxiqo5qYw/IjXqjBube8XD01APHaI9oQImjND8vcgzqOCJlCTsZ+kh0hvBG1e1NVhprc
	 d8b9FrU1vSAZ7D1t951SYF2ifPg26juRXmvtO+X1l7eD1V6bx1aLF2cA1FCM/RJqHlPXT
	 lH4c2OQ8MGneVfW2QHpAW5ucGr/fzGeHtWqcaotPeDLmK4tnsHH7XIU81VPgSwsb1RhqR
	 92oVamF7N3wr3eV4gPkEvGBGTu34yllWR/NwmbiRiFqy4bnu5Lr6GGtcKa6fqCxWLPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RBhIbEbu1Ag2y47Y4B1I9QW1ixJ9Kp0b22Hrl65qVWU=;
	b=IGEsGU4MaTGMyQe4kE/GhsJTUjDAIL75IhN1HJt0Cu056Ew79RbN/cMrJbJAUU2wj6se
	 iSSFy3OciXqVO2WLV6XD7t6JRnwv5bWoHb6IrYVk19prPxDammq48aaXvqGuAHI7TqoAx
	 //4RF99qGjGCVVkdGsaTwJQZXrcq0s3HNRlhaPXB5sk5wfM206jCr7KLgo6uljpn3wZ3F
	 6p/awF39slotm1sMvhlCQZu2rvuQMxm/5BIdtOwHSFZj1Sr2Bx7idRGuRtNci2cCKqk5I
	 QWeRD/ksMyCuTRa32Wr24MKw/A7dCsP4yaxlTSI/eebOUTmOAC/HYkh95jZwqoQgmeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYmEtFGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1996B606A681;
	Fri,  4 Dec 2026 10:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NYmEtFGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 862E21F000CE;
	Fri,  4 Dec 2026 10:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380543;
	bh=RBhIbEbu1Ag2y47Y4B1I9QW1ixJ9Kp0b22Hrl65qVWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NYmEtFGd/nRI1sGGmIhCIrnO28W70f8Wn8HfgxLmhpI39aojBksvfjyR5wveQQaKS
	 XhO/u/zoondmZb8gAwNRJSyZbNhGUsEs7wAoX095y/4EbYa6sJsCmQ5PXG3brFHfXN
	 EJpF2cqdnZC8H+huRauHGEyQPuPjWX4yQxwe7Dns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 320/742] sched/topology: Dont claim sched_domain_shared twice on the same domain
Date: Fri,  4 Dec 2026 19:03:04 +0900
Message-ID: <20261204100643.526459335@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Breno Leitao <leitao@debian.org>

[ Upstream commit 40fddc398878c2cf661b7f16d783bfc5b0000642 ]

build_sched_domains() lets the asymmetric capacity path claim a
sched_domain_shared object on the lowest SD_ASYM_CPUCAPACITY_FULL
ancestor, and then unconditionally claims one for the topmost
SD_SHARE_LLC domain. When those are the same sched_domain - a system
whose single LLC spans CPUs of differing capacity, for example an arm64
machine with one MC domain covering every CPU - init_sched_domain_shared()
runs twice on that domain. The second call overwrites sd->shared without
dropping the reference the first call took, so the asym blob ends up with
a refcount equal to the CPU count and nothing pointing at it.
claim_allocations() sees the non-zero refcount and clears the per-CPU
slot, so __sds_free() does not reclaim it either, and the object leaks.

kmemleak reports one 32-byte object per build_sched_domains() call:

  unreferenced object 0xffff0000c02432a0 (size 32):
    comm "swapper/0", pid 1, jiffies 4294667436
    hex dump (first 32 bytes):
      08 00 00 00 08 00 00 00 00 00 00 00 20 00 00 00  ............ ...
      00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
    backtrace (crc f4478cb7):
      kmemleak_alloc+0x44/0xd8
      __kmalloc_cache_node_noprof+0x344/0x5d0
      build_sched_domains+0x2f8/0x2110
      sched_init_domains+0xec/0x160
      sched_init_smp+0x48/0x108
      kernel_init_freeable+0x1cc/0x2b8

ref and nr_busy_cpus are both the online CPU count and alloc_flags is
0x20, SD_ASYM_CPUCAPACITY, identifying it as the blob the asym path
claimed.

Only claim a shared object for the LLC domain when the domain does not
already have one. sd_init() zero initialises sd->shared for every domain
it builds, so a non-NULL sd->shared here means the asym path already
claimed this very domain. Cache aware scheduling still finds a shared
object on sd_llc, the same one, covering the same span.

Reproduced under QEMU/virtme-ng on arm64 with two capacity tiers
(capacity-dmips-mhz 0x400 on cpu0-3 and 0x200 on cpu4-7), where the MC
domain spans all CPUs and carries both SD_SHARE_LLC and
SD_ASYM_CPUCAPACITY_FULL. Leaked sched_domain_shared objects reported by
kmemleak, with a kmemleak-test module loaded as a positive control:

                                        before   after
    after boot                               1       0
    after 12 rebuilds via CPU hotplug       13       0

That is exactly one leak per build_sched_domains(), and none once the
domain is only claimed once.

Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Tested-by: André Draszik <andre.draszik@linaro.org>
Link: https://patch.msgid.link/20260810-b4-sched_shared_leak-v1-1-3eacd249d0a3@debian.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/topology.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 21e3ab1af4c85..4a776734d2eef 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3169,7 +3169,13 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 			sd = sd->parent;
 
 		if (sd->flags & SD_SHARE_LLC) {
-			init_sched_domain_shared(&d, sd, SD_SHARE_LLC);
+			/*
+			 * The asym path above may have claimed a shared object
+			 * on this very domain; claiming it again overwrites
+			 * sd->shared and leaks the first reference.
+			 */
+			if (!sd->shared)
+				init_sched_domain_shared(&d, sd, SD_SHARE_LLC);
 
 			/*
 			 * In presence of higher domains, adjust the
-- 
2.53.0



