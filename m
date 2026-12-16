Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433923;
	b=XiyJQBgVFZFXlvwOiSBdsswYWkGl1OkSsk1fBQy7ZJ4f3JGdFbAhUqjXfITc9HZTa/hn
	 jUfYAMA0nx9gvs/48weJe/Z/bjIwncYcsfZU6bf3ABKZUtRCkdv0ErAXQhUWIDwdQsjSY
	 gXNfLpyWDzKinjKy1lR7xAaklKTBZuu/T21S/JtLHks4fGpwTrrH1G02l+Bhe3aePpOJF
	 6Ff1y81qJCxct33ae4OqHRvXI8/YZ4rIiivbaQlvCfhxdP+KLd7kT6rpDYQgSNUkJdWM1
	 /lWTGu51G0r7+MBSG4YlXZVTqAM9s5sIGqhnJnLhinAdb1Ya1jnbTbrZ+1tpU/YtHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CDqZz6QYgqvF1DqIEopYLPt0FsFMrwraX4oaysxOQUM=;
	b=V5PKGij9KWSucv0d/WNd5XJFCrGS+X+bP04BCwMdJvRH9Xc06m6ZfH0Q19G7TNgJysLx
	 viXsDZwBPXZnS9HPrIQwFF0VYhimrSEmJ2qCrUzsCkfFI+yZW2eQMO9Sjpo/vFI+P4KCc
	 KWZtcg8gMB+tx76rDLgO4WQkVkm2vdXuXH62EAqxPp8jNxSeiQRZ8XDHvYMW7ocyfmVjH
	 AExwlSfB7uOFyikRUXOcVog8FivSpDHAgalJK3TGxDdqiX56v1ShKgTF1xJ2dRC4TwANF
	 fnPX6uu1fZaSn5UI4g9PJPeHkX82yhrxRjp4Z25FMO2Gujk9wxCcZ2XCLcJQ2VlUsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXN09S6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C500F606A31D;
	Wed, 16 Dec 2026 15:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TXN09S6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E221F00936;
	Wed, 16 Dec 2026 15:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433923;
	bh=CDqZz6QYgqvF1DqIEopYLPt0FsFMrwraX4oaysxOQUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TXN09S6tvp2w8B+FQWbLvd+qOr3ZDBZO/l25LPAo7u6kbGvi7rm5XXFb7S/v85SOs
	 LMgR3sMVTwLIBmUHjBL5M52zl6rlEVrBezgN07LbheijQV4ArK8RhFWAgZG1BF780U
	 rnhtId8ZKwzIHqBl9UwWJ3KQLUypWLmLf3ZPIOrE=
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
Subject: [PATCH 7.3 0378/1124] test_maple_tree: test maple_range_64 node in RCU mode
Date: Wed, 16 Dec 2026 15:41:59 +0100
Message-ID: <20261216145351.879891431@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index b9367c61e8b50..fb40e193a3cb7 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3710,6 +3710,36 @@ static noinline void __init alloc_cyclic_testing(struct maple_tree *mt)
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
@@ -3999,6 +4029,8 @@ static int __init maple_tree_seed(void)
 	alloc_cyclic_testing(&tree);
 	mtree_destroy(&tree);
 
+	check_range64_in_rcu(&tree);
+
 
 #if defined(BENCH)
 skip:
-- 
2.53.0



