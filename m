Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381230;
	b=EzSITJTnUBHNpQuiaqcUMsLmzXkDgsEd2paTUVYuVaCVFnrpzAfBDtHyw+0otOlfHMUn
	 1V6Gqk6NmGIC7i5NaZzMzn0Nwa1zWKOgmq07//FdxxrhjKLdVXmfF0vp+b/UHzG549fpm
	 nQnIf9uoe3JDX8x7pFaTRS8tLKN+1exgG4nXg9vrUX15eZ0f4oHblcQf1ukjfvyXT5/X7
	 yX5rNwYIZAIvLd8qe9lXIwA3F7SLPHsPV+8u5GP/a+YgV2YtXbH7QwaN8yTGQwBI4Ylzj
	 Pr+wuvaaS14GPTKfJypkLcunEM9qHa7wWt7DCXnqphwfHCKfSvfd0mWk05ikew/wa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ja/N9ddDGi175PS0bm36Fb+zu/FCeZlr08DF0reRhI8=;
	b=oUJQ6du/Dy75MCXZKqRE9OalW0R6MtICoIpTu8sxOFmZ01KmPPG1V7CcPpg5ZcfGJMUj
	 UaLhPjwO8xPnZmN+90NfyhLsgq1XPsSZA7P+yDv9oer841JEssTGCPxciAnG+nF77lalJ
	 xdwr5Aj8Fz0K3f3j0/FrMv8piCX9VClxfAyTb5udeWhHED/e5guhj1yr91eiw4GPKbwx+
	 9uYnSnsaCdhkx4egYF3mz7gzQlZipEl8HINPCr5U9OC8/Hrv9X4UU3dbD/SGTTaIuro7i
	 qAondTEf1XStEfYJgeV9MMbXEdtjDs7vLWHVRcFkClqvN5Td1NvEgcV7IWgYE153nqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s4P0zIWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C118F606A322;
	Fri,  4 Dec 2026 10:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s4P0zIWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391A21F000C2;
	Fri,  4 Dec 2026 10:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381230;
	bh=Ja/N9ddDGi175PS0bm36Fb+zu/FCeZlr08DF0reRhI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s4P0zIWjt/8bBmISYokTrnhtOsu8D4azGQ/EPBguwYdpR9+WVnuWnukDNQbZGz+t7
	 p298febbQJ4vlRp/4VUtcmt3QNhTbU0Cs7jTWx70Xtmbuo7Ri6/+RpM0Mizyiad6AA
	 23Xj+sNO7BrsW/P9HBO2UNO6gTRl10W20SKpgOBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 575/742] ring-buffer: Skip remote reader page swap when on tail
Date: Fri,  4 Dec 2026 19:07:19 +0900
Message-ID: <20261204100650.410175879@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Vincent Donnefort <vdonnefort@google.com>

commit 2a6d7231c79ecb0e6a1d4e6549302e0c47175d22 upstream.

When the reader page is also the tail, swap should not be permitted or
it would insert the tail behind the head, breaking the integrity of the
ring buffer. While __rb_get_reader_page() does correctly prevent this
situation, the simple_ring_buffer implementation misses it.

Once the reader catches up with the tail, make
simple_ring_buffer_swap_reader_page() return 0. The remote reader now
can expect an unchanged reader. When it is the case, there's nothing
more to read.

Also, when the simple_ring_buffer writer moves the tail to a new page,
it resets the new tail counters and more specifically page::commit. As
moving the tail unblocks page swap, order the page reset before the
tail_page update. This ensures the reader can't swap the reader page
with the new tail and observe a stale commit value.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113152729.837429-2-vdonnefort@google.com
Fixes: 2e67fabd8b77 ("ring-buffer: Introduce ring-buffer remotes")
Fixes: 34e5b958bdad ("tracing: Introduce simple_ring_buffer")
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c        |    3 ++-
 kernel/trace/simple_ring_buffer.c |   15 ++++++++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -5860,7 +5860,8 @@ __rb_get_reader_page_from_remote(struct
 
 	new_reader = cpu_buffer->subbuf_ids[cpu_buffer->meta_page->reader.id];
 
-	WARN_ON_ONCE(prev_reader == new_reader);
+	if (prev_reader == new_reader)
+		return NULL;
 
 	prev_head = new_reader;  /* New reader was also the previous head */
 	new_head = prev_head;
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -139,6 +139,13 @@ int simple_ring_buffer_swap_reader_page(
 
 	reader = cpu_buffer->reader_page;
 
+	/*
+	 * The reader is already the tail page. See simple_rb_move_tail() for
+	 * memory ordering.
+	 */
+	if (reader == smp_load_acquire(&cpu_buffer->tail_page))
+		return 0;
+
 	do {
 		/* Run after the writer to find the head */
 		ret = simple_rb_find_head(cpu_buffer);
@@ -196,7 +203,13 @@ static struct simple_buffer_page *simple
 	}
 
 	simple_bpage_reset(new_tail);
-	cpu_buffer->tail_page = new_tail;
+
+	/*
+	 * Setting a new tail may unblock the swap in
+	 * simple_ring_buffer_swap_reader_page(). Ensure the reader observes the
+	 * page::commit reset.
+	 */
+	smp_store_release(&cpu_buffer->tail_page, new_tail);
 
 	simple_rb_meta_inc(cpu_buffer->meta->pages_touched, 1);
 


