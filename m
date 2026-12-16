Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438439;
	b=HH8E/3qvi65xIu0p89+Zz038QwlitHqc6pJly1OHV62IS6y35EQ04LhdvRdW+83yT8Vo
	 8PjJxkDC5PJZm2s8FYm54DjD3ZCCNsmQAkTLf5DkfJccyjMw8BC63dEinPOyB4ro/gt1E
	 fapLihts+JQsVKU/cyG4MO27QuXvTDYA81pZRLG5gasrkHl1jdlD0aGRuEdJrNp/jFDCF
	 Ux8TYXPzjMy985E1/oIYdbrQ6j3A9IJg51H2zHecjbE2yjiugPLh57/AF0aFsLam1y+3Z
	 3kE2D0T5OLR4j9gOtMirXVRvjF1QYhEuz6e+22jm4JiE/21uBCSrlOiCikLIQq8n6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bl4q10Bf8VJ4Uq4sh9KQqGEkKh+MJRlH1F+xuXWKZQo=;
	b=5Q8GJV0s+q4yyms2Dvaf1FSSzizM1Wd9crVZiDRbZRw1uZVBw/tzxuSprLr8x978832M
	 0WsfyL3uqTaqiTJlHltyNP3BZSO/4lYc85NFlXG5EWxYeadwja0t6jsn69+Cir+4pNGoL
	 MCYN9s3UZw1w4U2orbTHST2KN42T6nvT/tEDTj8Sex/1n0s9FED7fKhE7MEJ+hxFmQ4G5
	 EOSf/FWXE0kBo8XWN/LT75A1iKqpvnMKhf3bR5qadiLzaa6dBcQ2M7sthdU+A7ZN/uOn9
	 nGsm8Y4Xnb/tO+6Rlev8Tim+72jDz/0ukGy7r9nNxUcBsDmHnGN5vGCrsC0jksQE8pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhZkUmhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A31606A31D;
	Wed, 16 Dec 2026 16:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhZkUmhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F1C1F01565;
	Wed, 16 Dec 2026 16:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438438;
	bh=Bl4q10Bf8VJ4Uq4sh9KQqGEkKh+MJRlH1F+xuXWKZQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nhZkUmhU4kHYpIyZe4BjyTFG/ahCpVSjVFBTajUiiM9ai0B0UY+9532SiPWBKQXyH
	 B/XOAy0TCSQNwA5QhqzZBdcWZ7NkzOCjpwIgjPo3x14YOjvNwpcod963ZdTfArZ8VK
	 KWfv1NpJB1oeVmccvfoTCF701HQeORmasiPNZmnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitris Charisis <dchar@cslab.ece.ntua.gr>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Florian Schmaus <florian.schmaus@codasip.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 342/986] test_maple_tree: test maple_range_64 node in RCU mode
Date: Wed, 16 Dec 2026 15:43:21 +0100
Message-ID: <20261216145337.489008031@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Dimitris Charisis <dchar@cslab.ece.ntua.gr>

[ Upstream commit 0fd271230891ad741b8a2f9ea814d584032afac9 ]

This commit adds a test that builds two maple_range_64 trees in RCU
mode.  The first tree has a root that is a full maple_range_64 node and
ensures that the destruction under RCU does not misinterpret the last
slot as metadata. 226 insertions produce such a root on a 64-bit build.

The second tree is a height 3 tree whose root holds 15 child pointers
and metadata in its last slot, so every slot is non-zero and ensures
that the destruction under RCU does not descend into the metadata slot.
3166 insertions produce such a tree on a 64-bit build.

Link: https://lore.kernel.org/20261005-fix-maple-tree-range64-rcu-v3-2-ebe7fb278e20@cslab.ece.ntua.gr
Signed-off-by: Dimitris Charisis <dchar@cslab.ece.ntua.gr>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Alice Ryhl <aliceryhl@google.com>
Cc: Andrew Ballance <andrewjballance@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Florian Schmaus <florian.schmaus@codasip.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/test_maple_tree.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index a182e48b5f5e6..cac5f3a1ceaa2 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3675,6 +3675,36 @@ static noinline void __init alloc_cyclic_testing(struct maple_tree *mt)
 	MT_BUG_ON(mt, ret != 1);
 }
 
+static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
+{
+	unsigned long i;
+	unsigned long nr_entries = 226; /* Build a full maple_range_64 root node */
+
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	mt_init_flags(mt, MT_FLAGS_USE_RCU);
+
+	for (i = 0; i < nr_entries; i++) {
+		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
+						      xa_mk_value(i)));
+	}
+
+	mtree_destroy(mt);
+	rcu_barrier();
+
+	nr_entries = 3166; /* Height 3. Root has 15 children + metadata */
+
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	mt_init_flags(mt, MT_FLAGS_USE_RCU);
+
+	for (i = 0; i < nr_entries; i++) {
+		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
+						      xa_mk_value(i)));
+	}
+
+	mtree_destroy(mt);
+	rcu_barrier();
+}
+
 static DEFINE_MTREE(tree);
 static int __init maple_tree_seed(void)
 {
@@ -3964,6 +3994,8 @@ static int __init maple_tree_seed(void)
 	alloc_cyclic_testing(&tree);
 	mtree_destroy(&tree);
 
+	check_range64_in_rcu(&tree);
+
 
 #if defined(BENCH)
 skip:
-- 
2.53.0



