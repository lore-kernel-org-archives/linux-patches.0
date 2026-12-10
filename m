Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916507;
	b=hiJJIXm4018FbhhNxROhJnr/Vh0FQiuMpBMG5oF1BKM1oQqaB0DuiRgc5rs7yCOlbrZm
	 5pcr+k1zE91ABB4Pa7lcoazRNcCfjSxnVk62grCTG052PU2gMX0yinNwlcoccaUYDGcWY
	 mJFDoaNuoo1eTqWGu9XjE9INCfLY/+KkRCtKIFXtomC6M75Wog+IawDW2KFmHj1nIl9yl
	 o4UC2yZLonRhTSzuG/0z5KYChqs+4zhhnlU1phb3o2On5j6oqD1taG4CHbK0tvZg28fm7
	 l7jnHu1v0yj6+UnujN9KNkA+r1Ic1ziCn1o1QeK/GrI6upqQJm+5Jqv7rp85KeReZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=slp4D3bq9VxNWU/5aN7O3v90J6uFOfbewHej4inBCe8=;
	b=HPe8DZ4dhYIm8R/vNnR3EUWY12Ik2bDGHDWv5KIsaTjNItELt4Y2JjFRuA2bmzhiy1ei
	 jwPE5kSLt34EnLhysUnwzY/HlF90Rwxlw1rIGxrTFKa+v9C1RLqktRGNcVHynTd5nNpQV
	 hQ/0WDj2abtbVesuKZeImGxd4BBwpXZAbxIEvEu4l8MPOpb9rtUhy5m+S30iE2w8vCDfI
	 JAu687UjrXR9TIyig0yux121Avysx4ZVddwz4RA+wheMHJp2UZowhBXuplCsbqf4traLu
	 iBmT7LomBNXWI6NNmzShRYK389DQfdCO+be1Q05qRM+IcW7d8t8QsZfiCysM87faqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJ0sIfOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBB4606A32D;
	Thu, 10 Dec 2026 15:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJ0sIfOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87FE1F0092B;
	Thu, 10 Dec 2026 15:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916507;
	bh=slp4D3bq9VxNWU/5aN7O3v90J6uFOfbewHej4inBCe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJ0sIfOshGFgiVvwt0fwy011vF+g3O3WE27AGtwgd573jlJZbH6UkFcJYz5tWgC2c
	 DjHaTbQyNalsW0wWtMw8YcYFaob2GeuCZGRfD+KS73Btyhux+6BqjbX8odwojorURM
	 dSfE6cmEZbYnm9nCE/SBfjXEb9WnknNCTTKq29xQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 401/502] maple_tree: fix rcu reader NULL dereference after the tree is emptied
Date: Thu, 10 Dec 2026 14:39:09 +0100
Message-ID: <20261210134033.782536976@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Liam R. Howlett (Google) <liam@infradead.org>

[ Upstream commit e8a71f284ba7eeddd9475bb0b65200e95428b497 ]

Patch series "maple_tree fixes for 7.3", v2.

Two bugs found by an LLM review, and one problem Lorenzo Stoakes
reported off list.

An RCU reader that restarts after its node dies can dereference NULL if
the tree was emptied, or holds a single entry in the root pointer.
Patch 1 fixes it and patch 2 adds a test.

With CONFIG_DEBUG_MAPLE_TREE, MT_WARN_ON() and the other WARN macros
print the tree and call dump_stack() rather than WARN(), so syzbot never
sees them.  Patch 3 makes them WARN once per call site, after the dump,
and makes the BUG macros BUG() after theirs.  The userspace tests make
WARN() fatal to keep failing as they did on dump_stack().

This patch (of 3):

RCU readers may hit a NULL dereference if the tree is emptied while the
walker is restarted from a dead node.  Avoid the NULL dereference by
checking for an emptied/pointer tree (0->ptr, 1-ULONG_MAX -> NULL) and
set the maple state limits correctly.

A reader of /proc/<pid>/maps racing with an munmap() of the whole
address space can hit this.  The first implementation has the same
problem in both directions.

Initial fix was generated by LLM and sent by Chris Mason in private.

[akpm@linux-foundation.org: fix reverse iterator state when the root disappears]
  Link: https://lore.kernel.org/20261104104137.2058705ac29734a7ab5666c1@linux-foundation.org
Link: https://lore.kernel.org/20261103020724.2614498-1-liam@infradead.org
Link: https://lore.kernel.org/20261103020724.2614498-2-liam@infradead.org
Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>
Cc: Andrew Ballance <andrewjballance@gmail.com>
Cc: <stable@vger.kernel.org>
[ sashal: Adapted the recovery logic to use mas->node directly in both existing iterators. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/maple_tree.c | 86 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 56 insertions(+), 30 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index db30cf319a4ac..903f710ddedf6 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4300,16 +4300,6 @@ static inline void mas_rewalk(struct ma_state *mas, unsigned long index)
 		goto retry;
 }
 
-static inline bool mas_rewalk_if_dead(struct ma_state *mas,
-		struct maple_node *node, const unsigned long index)
-{
-	if (unlikely(ma_dead_node(node))) {
-		mas_rewalk(mas, index);
-		return true;
-	}
-	return false;
-}
-
 /*
  * mas_prev_node() - Find the prev non-null entry at the same level in the
  * tree.  The prev value will be mas->node[mas->offset] or MAS_NONE.
@@ -4414,14 +4404,14 @@ static void *mas_prev_slot(struct ma_state *mas, unsigned long min, bool empty,
 	node = mas_mn(mas);
 	type = mte_node_type(mas->node);
 	pivots = ma_pivots(node, type);
-	if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-		goto retry;
+	if (unlikely(ma_dead_node(node)))
+		goto dead;
 
 	if (mas->min <= min) {
 		pivot = mas_safe_min(mas, pivots, mas->offset);
 
-		if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-			goto retry;
+		if (unlikely(ma_dead_node(node)))
+			goto dead;
 
 		if (pivot <= min)
 			goto underflow;
@@ -4433,10 +4423,8 @@ static void *mas_prev_slot(struct ma_state *mas, unsigned long min, bool empty,
 		mas->last = mas->index - 1;
 		mas->index = mas_safe_min(mas, pivots, mas->offset);
 	} else  {
-		if (mas_prev_node(mas, min)) {
-			mas_rewalk(mas, save_point);
-			goto retry;
-		}
+		if (mas_prev_node(mas, min))
+			goto dead;
 
 		if (mas_is_none(mas))
 			goto underflow;
@@ -4450,8 +4438,8 @@ static void *mas_prev_slot(struct ma_state *mas, unsigned long min, bool empty,
 
 	slots = ma_slots(node, type);
 	entry = mas_slot(mas, slots, mas->offset);
-	if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-		goto retry;
+	if (unlikely(ma_dead_node(node)))
+		goto dead;
 
 	if (likely(entry))
 		return entry;
@@ -4469,6 +4457,32 @@ static void *mas_prev_slot(struct ma_state *mas, unsigned long min, bool empty,
 	if (set_underflow)
 		mas->node = MAS_UNDERFLOW;
 	return NULL;
+
+dead:
+	mas_rewalk(mas, save_point);
+	if (likely(mas_is_active(mas)))
+		goto retry;
+
+	mas->index = 0;
+	if (mas_is_none(mas)) {
+		mas->last = ULONG_MAX;
+		return NULL;
+	}
+
+	mas->last = 0;
+	if (!save_point || min)
+		return NULL;
+
+	entry = mas_root(mas);
+	if (!entry) {
+		mas->node = MAS_NONE;
+		mas->last = ULONG_MAX;
+	}
+
+	if (unlikely(xa_is_node(entry))) /* The root changed again */
+		goto dead;
+
+	return entry;
 }
 
 /*
@@ -4580,8 +4594,8 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty,
 	type = mte_node_type(mas->node);
 	pivots = ma_pivots(node, type);
 	data_end = ma_data_end(node, type, pivots, mas->max);
-	if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-		goto retry;
+	if (unlikely(ma_dead_node(node)))
+		goto dead;
 
 	if (mas->max >= max) {
 		if (likely(mas->offset < data_end))
@@ -4589,8 +4603,8 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty,
 		else
 			goto overflow;
 
-		if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-			goto retry;
+		if (unlikely(ma_dead_node(node)))
+			goto dead;
 
 		if (pivot >= max)
 			goto overflow;
@@ -4605,10 +4619,8 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty,
 		else
 			mas->last = mas->max;
 	} else  {
-		if (mas_next_node(mas, node, max)) {
-			mas_rewalk(mas, save_point);
-			goto retry;
-		}
+		if (mas_next_node(mas, node, max))
+			goto dead;
 
 		if (WARN_ON_ONCE(mas_is_none(mas))) {
 			mas->node = MAS_OVERFLOW;
@@ -4626,8 +4638,8 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty,
 
 	slots = ma_slots(node, type);
 	entry = mt_slot(mas->tree, slots, mas->offset);
-	if (unlikely(mas_rewalk_if_dead(mas, node, save_point)))
-		goto retry;
+	if (unlikely(ma_dead_node(node)))
+		goto dead;
 
 	if (entry)
 		return entry;
@@ -4647,6 +4659,20 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty,
 	if (set_overflow)
 		mas->node = MAS_OVERFLOW;
 	return NULL;
+
+dead:
+	mas_rewalk(mas, save_point);
+	if (likely(mas_is_active(mas)))
+		goto retry;
+
+	if (mas_is_ptr(mas))
+		mas->index = 1;
+	else
+		mas->index = 0;
+
+	mas->last = ULONG_MAX;
+	mas->node = MAS_NONE;
+	return NULL;
 }
 
 /*
-- 
2.53.0



