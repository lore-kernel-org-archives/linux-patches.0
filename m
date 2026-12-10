Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911732;
	b=20NYYWb0VE4hA1Dg2hjmPoJNCrbqaeLjjjJRi8YmZcvqzNpbZA70YkEvb2n1GS8yr8P2
	 1vaEZzktAzpTXuIFxgQyl0MJIr0MEFKhlFw/+8V0xtGFYiI6tLlBT66KbahfOd/RjgTtn
	 gRu8WSUa7Ts3s4870VQlhA1nrX3hEmos0EK3i2SorYuqMz47wIZ0x7L2wEVQm68ZV1mS8
	 ddGV99am2k09Tb33wX4Efe0eXNv19HEr5iD5/W8WK8mAf4sRuKPQdn9IZF8ArSMDCBGGF
	 /0Frdpi4+9Rf0xmjR4F+U3H7vKcyAIpbZR6fudUzMEqfHIvUz+sMCNd27cKfIuRRr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXRD3FUdl6nw+YhrqkaSdeAf4wrcaTkft5sPSdRYalE=;
	b=yDYiABQ07ipMzHguuJzNik9V+dkaxwl6Fp0cx28D2trX5zDUYcNUdeLjan3Z6OFToVDY
	 4oD30JIsh+ubCvr0JaUOTrW8vaidgtZebmRODdDfs7l+ymAriqEEeD2L6MBuYe3z1e3lA
	 Yo+OdCBjIUZyVQZXxc7QBPWvtLTekJVshnbQHU1INLw+LQR3Xq04RejSGC3Eo5eEzJFH/
	 eg3iUYIj3ygNVrJbFkL0Epg989pPeUwjeIrH4VDPsDlK8fRbZYSIxFIWnCs7brkeaNrGZ
	 bAEcJBS85h6ELlIxNW47LxUyT7BgfVz67i+FPmQQJ/6is7Spe+i3Ap69tXQiWgKX9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzTUqjTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71478606A325;
	Thu, 10 Dec 2026 14:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzTUqjTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFA551F0092B;
	Thu, 10 Dec 2026 14:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911732;
	bh=vXRD3FUdl6nw+YhrqkaSdeAf4wrcaTkft5sPSdRYalE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qzTUqjTl/WuHcvveE6jrKFLduS058gXSffh+HrnVcDzPvYS3MtUF0ikFMFJ0Jx/r+
	 sdZQrOl2OhXlxz9KNpV+cJE7SVsaZTJrYzcjtKvb6OMkPkY3DfhpxsPRYRwJBDxLem
	 z4qQfpQ+LesI5ji/mq7/SDJNZlYzPKI1hSkU1uOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ye Liu <ye.liu@linux.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Brendan Jackman <jackmanb@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Artem Dinaburg <artem@trailofbits.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 024/588] mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()
Date: Thu, 10 Dec 2026 14:31:36 +0100
Message-ID: <20261210134032.631522831@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ye Liu <ye.liu@linux.dev>

[ Upstream commit 90f095b816e25c6a9e4446d299bac5007fdcb3df ]

print_page_owner_memcg() reads page->memcg_data via READ_ONCE() at the
start to guard against tail pages and NULL data.  However, it later
re-reads page->memcg_data locklessly in two places:

1: page_memcg_check(page)

2: PageMemcgKmem(page) (via folio_memcg_kmem(), which includes
   VM_BUG_ON assertions for tail pages and MEMCG_DATA_OBJEXTS)

If the page is concurrently freed and reallocated as a THP tail page or
slab page between these calls, the VM_BUG_ON assertions can trigger on
CONFIG_DEBUG_VM=y builds, crashing the kernel.

Fix both TOCTOU issues by using the memcg_data snapshot throughout.

Link: https://lore.kernel.org/20260714015117.78351-10-ye.liu@linux.dev
Fixes: fcf8935832b8 ("mm/page_owner: print memcg information")
Signed-off-by: Ye Liu <ye.liu@linux.dev>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Brendan Jackman <jackmanb@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: David Hildenbrand (Arm) <david@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ Backport to 6.18.y: Commit f1cf8d2f36dc ("mm: memcontrol: eliminate
the problem of dying memory cgroup for LRU folios") changed ordinary
folio charges to use obj_cgroup pointers upstream. On 6.18.y, only
MEMCG_DATA_KMEM denotes an obj_cgroup. Use the same snapshot for the
charge and its label. For ordinary charges, use the direct mem_cgroup
pointer. Keep the existing CSS_ONLINE test. ]
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_owner.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4862fc52c5ec8..e4bdaaaa9ae21 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -504,6 +504,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 {
 #ifdef CONFIG_MEMCG
 	unsigned long memcg_data;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	bool online;
 	char name[80];
@@ -513,11 +514,18 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data || PageTail(page))
 		goto out_unlock;
 
-	if (memcg_data & MEMCG_DATA_OBJEXTS)
+	if (memcg_data & MEMCG_DATA_OBJEXTS) {
 		ret += scnprintf(kbuf + ret, count - ret,
 				"Slab cache page\n");
+		goto out_unlock;
+	}
 
-	memcg = page_memcg_check(page);
+	if (memcg_data & MEMCG_DATA_KMEM) {
+		objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+		memcg = objcg ? obj_cgroup_memcg(objcg) : NULL;
+	} else {
+		memcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	}
 	if (!memcg)
 		goto out_unlock;
 
@@ -525,7 +533,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	cgroup_name(memcg->css.cgroup, name, sizeof(name));
 	ret += scnprintf(kbuf + ret, count - ret,
 			"Charged %sto %smemcg %s\n",
-			PageMemcgKmem(page) ? "(via objcg) " : "",
+			(memcg_data & MEMCG_DATA_KMEM) ? "(via objcg) " : "",
 			online ? "" : "offline ",
 			name);
 out_unlock:
-- 
2.53.0



