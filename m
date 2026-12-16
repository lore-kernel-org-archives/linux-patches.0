Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445386;
	b=nAAxociPXhY5ymJqKiS3Yg/wC7b0mauyAOv8z9B4XbrVIgZOPQ3p2semRWz58IWSrjMl
	 nwATlAcUvbiPZvgej8jCnO7Asjw76SInBuDlw2WR1CAhbrW3Wui2CjkDCsNza39EKvRGa
	 cv1bqlhT1kDKFDE51ANg0KjKJmrYAHv3Kim5u4Hr1Kdk9mwtzOvcTabZ0Xa4uE3L9ZcoN
	 fqxAyj/KReLiCD4KrplbPqs4Lu5+OHXEl/XOguiE/tXq/gyMWjaSoO4f7UKBq7+EZaIIL
	 bGlxdb/d6PoVknDYKKJ+3NIYc5lqOuC1lQY5p80JZvRyj6OYSKlYLrLwjapGJ8fE4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vzyxT6PpPcchEYIgo/XMX5LwZKNjDXSuboHBqvLwAWA=;
	b=QGbdHN63QZ1q9TGNDWIyWjGwXq10br8InwmphKHUpw1yQ4vi5xQlpec4gQva4V3ftyak
	 myE1tFD3rUQdJNtiNj/OrHYoiWq1ogxD3WbbanBTo9/Oo1FZRdjoOIlsHFg5FlSjKZiLy
	 WnCLMtHog47/kr7HDQodfr6NxBuE61IrdXmLQeRYZcvvewZgfCIhouEb0XOATdpGAJSBU
	 t/AQBi2N3LgspnmkSLva0g/l3v2YgjaiLqeBCJvOWPy3BNPMmBqnKFFL72vf9KDrm/dvS
	 cSLeBYLRb4eoFdJlQg4lcItm0qA0KUhXGhW9/uAnwOFZ+mIZK8BHZaBZUzkpvQm3wIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qpqLUqCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F08B606A320;
	Wed, 16 Dec 2026 18:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qpqLUqCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA131F00936;
	Wed, 16 Dec 2026 18:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445386;
	bh=vzyxT6PpPcchEYIgo/XMX5LwZKNjDXSuboHBqvLwAWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qpqLUqClnTlVEs+UzIZCqP5UWt7oLOjA+Zr2MqYHIaqFup9keU3qMXjNQ6h8h64tS
	 Q68X35ESzw8Uox9oSEYqd0/il7sycqUQzBSKSYotCmzhU0WSqUHlzoAL+RVglLuGmy
	 G2ZOosxKlwdUBpZSbOvM6h+pmJbjpBSmSfvZfmEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 441/540] ring-buffer: Let the reader spin on head page update
Date: Wed, 16 Dec 2026 15:51:38 +0100
Message-ID: <20261216145258.473927129@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Vincent Donnefort <vdonnefort@google.com>

commit 14424c3f2a05b3186174705dbbdd6f9eee7796c2 upstream.

When a writer hits the head page, it needs to move it. The update
happens in two steps: first it swaps the HEAD link for UPDATE and then
swaps the following from NORMAL to HEAD. However, if a stale
cpu_buffer->head_page sits past the UPDATE link, rb_set_head_page() will
find HEAD directly and allow swapping.

This is where things get hairy. If an outer update is interrupted before
setting HEAD, a nested writer finishes the update first. Another CPU
running trace_pipe can swap that newly installed head page with its
reader page. Now back to the outer writer. It resumes and tries to swap
the following link from NORMAL to HEAD. It sees PAGE_MOVED which is
fatal for the ring buffer.

To prevent the race, mark the newly moved head links with HEAD_UPDATE
(HEAD | UPDATE) and only convert the final link to PAGE_HEAD when the
outer writer exits rb_handle_head_page(). This effectively keeps the
reader spinning.

Cc: stable@vger.kernel.org
Fixes: 77ae365eca89 ("ring-buffer: make lockless")
Reported-by: Breno Leitao <leitao@debian.org>
Closes: https://lore.kernel.org/all/20261105-ring-buffer-head-moved-v2-1-05da40cebccc@debian.org/
Link: https://patch.msgid.link/20261210180542.276431-2-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c |   76 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 58 insertions(+), 18 deletions(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1308,6 +1308,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_normalize_
 #define RB_PAGE_NORMAL		0UL
 #define RB_PAGE_HEAD		1UL
 #define RB_PAGE_UPDATE		2UL
+#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
 
 
 #define RB_FLAG_MASK		3UL
@@ -1452,6 +1453,15 @@ static int rb_head_page_set_head(struct
 				old_flag, RB_PAGE_HEAD);
 }
 
+static int rb_head_page_set_head_update(struct ring_buffer_per_cpu *cpu_buffer,
+					struct buffer_page *head,
+					struct buffer_page *prev,
+					int old_flag)
+{
+	return rb_head_page_set(cpu_buffer, head, prev,
+				old_flag, RB_PAGE_HEAD_UPDATE);
+}
+
 static int rb_head_page_set_normal(struct ring_buffer_per_cpu *cpu_buffer,
 				   struct buffer_page *head,
 				   struct buffer_page *prev,
@@ -2525,18 +2535,23 @@ rb_handle_head_page(struct ring_buffer_p
 	type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
 				       RB_PAGE_HEAD);
 
+	/* We have interrupted an update */
+	if (type == RB_PAGE_HEAD_UPDATE)
+		type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
+					       RB_PAGE_HEAD_UPDATE);
+
 	/*
 	 * type can be one of four:
-	 *  NORMAL - an interrupt already moved it for us
-	 *  HEAD   - we are the first to get here.
-	 *  UPDATE - we are the interrupt interrupting
-	 *           a current move.
-	 *  MOVED  - a reader on another CPU moved the next
-	 *           pointer to its reader page. Give up
-	 *           and try again.
+	 *  NORMAL      - an interrupt already moved it for us
+	 *  HEAD	- we are the first to get here.
+	 *  UPDATE |    - we are the interrupt interrupting a current move
+	 *  HEAD_UPDATE
+	 *  MOVED	- a reader on another CPU moved the next pointer to its
+	 *		  reader page. Give up and try again.
 	 */
 
 	switch (type) {
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_HEAD:
 		/*
 		 * We changed the head to UPDATE, thus
@@ -2597,8 +2612,8 @@ rb_handle_head_page(struct ring_buffer_p
 	new_head = next_page;
 	rb_inc_page(&new_head);
 
-	ret = rb_head_page_set_head(cpu_buffer, new_head, next_page,
-				    RB_PAGE_NORMAL);
+	ret = rb_head_page_set_head_update(cpu_buffer, new_head, next_page,
+					   RB_PAGE_NORMAL);
 
 	/*
 	 * Valid returns are:
@@ -2609,7 +2624,7 @@ rb_handle_head_page(struct ring_buffer_p
 	 *               the page forward again.
 	 */
 	switch (ret) {
-	case RB_PAGE_HEAD:
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_NORMAL:
 		/* OK */
 		break;
@@ -2623,7 +2638,7 @@ rb_handle_head_page(struct ring_buffer_p
 	 * set the head up, then more interrupts came in
 	 * and moved it again. When we get back here,
 	 * the page would have been set to NORMAL but we
-	 * just set it back to HEAD.
+	 * just set it back to HEAD_UPDATE.
 	 *
 	 * How do you detect this? Well, if that happened
 	 * the tail page would have moved.
@@ -2640,15 +2655,11 @@ rb_handle_head_page(struct ring_buffer_p
 		    buffer_tail_page != next_page)
 			rb_head_page_set_normal(cpu_buffer, new_head,
 						next_page,
-						RB_PAGE_HEAD);
+						RB_PAGE_HEAD_UPDATE);
 	}
 
-	/*
-	 * If this was the outer most commit (the one that
-	 * changed the original pointer from HEAD to UPDATE),
-	 * then it is up to us to reset it to NORMAL.
-	 */
-	if (type == RB_PAGE_HEAD) {
+	/* If this commit set the UPDATE link, reset it to NORMAL */
+	if (type == RB_PAGE_HEAD || type == RB_PAGE_HEAD_UPDATE) {
 		ret = rb_head_page_set_normal(cpu_buffer, next_page,
 					      tail_page,
 					      RB_PAGE_UPDATE);
@@ -2657,6 +2668,35 @@ rb_handle_head_page(struct ring_buffer_p
 			return -1;
 	}
 
+	/*
+	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
+	 * to HEAD, effectively releasing the reader.
+	 */
+	if (type == RB_PAGE_HEAD) {
+		struct buffer_page *prev_page = next_page;
+
+		while (1) {
+			/* Interrupts might have moved the head further */
+			while (!rb_is_head_page(new_head, &prev_page->list)) {
+				prev_page = new_head;
+				rb_inc_page(&new_head);
+				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
+					return -1;
+			}
+
+			/* Try to release the reader */
+			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
+						    RB_PAGE_HEAD_UPDATE);
+			if (ret == RB_PAGE_HEAD_UPDATE)
+				break;
+			if (ret == RB_PAGE_NORMAL)
+				continue;
+
+			RB_WARN_ON(cpu_buffer, 1);
+			return -1;
+		}
+	}
+
 	return 0;
 }
 


