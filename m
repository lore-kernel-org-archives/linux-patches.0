Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441152;
	b=FomT1/zaynEobIemUWfBQMm0MNYZsa2Zxa71em9IkwiZeYREVTzFdoiI37JRxxtwMPiy
	 4QPCe7zfPYBQ6T5MbcVXTxpA9sMTmdtpkobtckfauZefyqec4z/6+11HYfq8Z+/ueIVw2
	 CJxdUKJiku1w6pGbWD7Ub3bQlLW4CwfZ2dAIT8lRc6BCqBhmgEWdCNblykBT3JHJSZrB5
	 CKAwHfL/lOxikYTF1t+L8NpMZLTd6KYT0mHOI0ykLNN3R5cK4bV/dFQipGV7u+NPy2YY5
	 qDBsGKZka+xhMXfb3wlG81I26pzTOUlyMNRwN0q6xCOHs1VqxXw6oUfIVBFrxWX6lbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y6puwhPwtz8SGBLvG9I2TYwmcFVZr9VLYn5XdRR/+jI=;
	b=QoqUuna4qnu0W4dcFM+hLHsfa9JCG2kVzCuHlL1cPbMaEKXzwAHk9mf11jwLv8MX8PZb
	 eICp9QPjaj7rI/AEFQ+vX+o6xius5ZEq3HKHKvBPghOpRQSzY3rmvgSVVFxJOqHOb/iUy
	 5Cw8SGiJec9VT0HxsmDIA3/b4dWZTu34pJyC3SJHhyxe4U1PIUgjG5ooxPVcBTza0UE2v
	 WmiaDG3uynZ19yb/sPkQCEb8HGqWeBkK0Ps4SWq6GhjvYHls1hmWURgsvAavUvBAkdaRo
	 ozhGyCsVZyYBUfsJst8N4KAoTE1TtjC7138Leu1PRrhWeFKO7gua/IDjv79AU4a7saA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPUDVj5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348EE606A320;
	Wed, 16 Dec 2026 17:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPUDVj5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9111C1F00936;
	Wed, 16 Dec 2026 17:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441152;
	bh=y6puwhPwtz8SGBLvG9I2TYwmcFVZr9VLYn5XdRR/+jI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPUDVj5yoRHIBZlQOFNlP47g4+r0GjfJOKjPTw/FFeAjyT0god+0TL79WNJA86yV6
	 Kq6SlQjN1KrL6N57U3pNAhZvYTihYVokcRa4+W6s3tpIgknNaSBMf/GLfZQGtSXhBL
	 Awtzzq7k2A5bqDG3L0Pw7BLgd0wna1mcMJoS6h0s=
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
Subject: [PATCH 6.12 322/747] test_maple_tree: test maple_range_64 node in RCU mode
Date: Wed, 16 Dec 2026 15:46:32 +0100
Message-ID: <20261216145314.654659416@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 31561e0e1a0d4..c7ed8f826506d 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3638,6 +3638,36 @@ static noinline void __init alloc_cyclic_testing(struct maple_tree *mt)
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
@@ -3923,6 +3953,8 @@ static int __init maple_tree_seed(void)
 	alloc_cyclic_testing(&tree);
 	mtree_destroy(&tree);
 
+	check_range64_in_rcu(&tree);
+
 
 #if defined(BENCH)
 skip:
-- 
2.53.0



