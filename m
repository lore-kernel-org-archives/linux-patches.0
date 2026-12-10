Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910421;
	b=4XQRNQMBCtAKVOxqELS+qSQrmD8ECiSW/Kza89qRQwygILpDOdEfFpiLwt9qyqoaanEQ
	 b8o0GWq0ZE4Xh13Rt0w/SoHViLcS6Fa5x2yijE3zqeZFQk/V92NOjTYYsBVznywMlskSm
	 CaMK04qKdEyYPzLnSXqW0a15LmNPuLL3LkRD2vuMpmDK70iX1qxF5uu2z4d43Gh2NztCB
	 M8zJu8In4/wsQRp3EqkulnmHIFNoXIBOIV+4lNV2Rd80VY+0znj+NHegN1rA/gRTOkE/E
	 VmDcnUZmu0bSL8Rd5A3Lc/aslS10SKqeoT53bj/sp2LyHCnZtjqd21bM8gZwcQmi7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bCD4cEkBhSUX5IGz4zlnWKBHwKYdrMsEnvkZ5xaOTyE=;
	b=La8e+TjyZ2N/f2V4zQcdLZ0oPTeUDS3DKtY/an9g+ff+02ix6s5rBpstQDCRlL5+LEmp
	 7Yw5uzCXKcZKiAcWOcEwlcg2LWhetkZFlvaxv0OcuFrS2vhcx3rm5pfLRB8Vymkucybcs
	 /y45icRX8VbV+LHYHyUe4QUgdWtK6fXahgQMF6496mJYt641cyd57BkEkA8TTqBrN7yUn
	 L5S0z4rBK8LpQNgb9NmmazZ1OyABmfaLWKykB5DBdFfOHx0WtjmY3M/5wBG9fYx29bh2z
	 MCrrIVWwCvK3z9vHc6QYMHclwiv4MJTNt37Eyz6pBjh3YsndVO2a4YNhpM98FX3jSNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0FRiIMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E10606A31A;
	Thu, 10 Dec 2026 13:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0FRiIMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C22A1F00936;
	Thu, 10 Dec 2026 13:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910421;
	bh=bCD4cEkBhSUX5IGz4zlnWKBHwKYdrMsEnvkZ5xaOTyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e0FRiIMPrNDmNheNL/XjuguFoD95lo4XDExXFpS5pz7Xuu/z45zH9UulhlZtb2Qmm
	 p9iHErUElFzUQw64YqAo2a0lgnzdYmHnG7eWtZqdccjSybhmdKNT/mevy+P0tLqj3s
	 +A1/BN4xJM3HQlh7ds8Obuwx2LZaEWJMTznsFDAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Noah Feldt <noah@feldt.systems>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <ryncsn@gmail.com>
Subject: [PATCH 7.3 106/509] mm: mglru: splice all generations when reparenting a memcg
Date: Thu, 10 Dec 2026 14:34:13 +0100
Message-ID: <20261210134026.185006950@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shakeel Butt <shakeel.butt@linux.dev>

commit 9436a736a148e3499cc1932b866d840803fbf764 upstream.

Noah reported list_del corruption on single-node hosts running 7.2.11,
which already has commit bf4ade7dbd76 ("memcg: keep folio's objcg same as
its node").  The bad pointer is an MGLRU list head in a freed
mem_cgroup_per_node:

  slab mem_cgroup_per_node start ff31bfa36a3c9e00 pointer offset 528 size 1920
  list_del corruption. next->prev should be ffacf881ccc70e08, but was ff31bfa36a3ca010. (next=ff31bfa36a3ca010)

When a memcg goes offline, __lru_gen_reparent_memcg() moves its MGLRU
lists to the parent.  It moves only the generations (gens) from min_seq to
max_seq, and it puts each list at the same index in the parent.

A folio's gen in folio->flags can be ahead of the list it is on.  In the
parent, the same index can stand for an older gen, so the folio's gen can
end up older than its list.  Once the parent's min_seq passes that gen,
sort_folio() puts the folio on the list for max_seq + 1, where it stays
until the next aging.

If the parent goes offline before that aging, the folio is not moved to
the grandparent.  It stays on the parent's list after the parent is freed,
and the next list_del() on it touches freed memory.  This needs two
cgroups on one branch to go offline one after the other, such as a
container and then its pod.

The parent always has MAX_NR_GENS gens at this point, so every index is
valid in it.  Move all MAX_NR_GENS lists, not only the gens from min_seq
to max_seq.

A reproducer that drives these steps through the lru_gen debugfs file gets
a KASAN use-after-free on the freed mem_cgroup_per_node without this
patch, and no report with it.

Link: https://patch.msgid.link/20261111000913.22943-1-shakeel.butt@linux.dev
Fixes: f304652609ea ("mm: vmscan: prepare for reparenting MGLRU folios")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Noah Feldt <noah@feldt.systems>
Closes: https://lore.kernel.org/all/20261110132853.71228-1-noah@feldt.systems/
Reviewed-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Tested-by: Noah Feldt <noah@feldt.systems>
  Link: https://lore.kernel.org/20261115124954.7146-1-noah@feldt.systems
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/vmscan.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)
---
 mm/vmscan.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4587,19 +4587,25 @@ void max_lru_gen_memcg(struct mem_cgroup
  * The same generation has different meanings in the parent and child memcg,
  * so this compromise method will cause the LRU inversion problem. But as the
  * system runs, this problem will be fixed automatically.
+ *
+ * Move all MAX_NR_GENS lists, not only the gens from min_seq to max_seq.
+ * An earlier reparenting can leave a folio whose gen is older than the list
+ * it is on. Once min_seq passes that gen, sort_folio() puts the folio on the
+ * list for max_seq + 1, where it stays until the next aging. If that list
+ * were skipped, the folio would stay behind on a memcg that is about to be
+ * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
  */
 static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
 				     int zone, int type)
 {
 	struct lru_gen_folio *child_lrugen, *parent_lrugen;
 	enum lru_list lru = type * LRU_INACTIVE_FILE;
-	int i;
+	int gen;
 
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
-	for (i = 0; i < get_nr_gens(child_lruvec, type); i++) {
-		int gen = lru_gen_from_seq(child_lrugen->max_seq - i);
+	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
 		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
 		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;


