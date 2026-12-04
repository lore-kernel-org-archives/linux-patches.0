Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381221;
	b=nnirr+UxHjtnSMb0eI0DNwcjnsbinLSJ54qt5QoWu0JsoQJ9MXyAbEHhS+lzpxLxcYmp
	 jWGh3ZwEUBKD/c/XF3vudpUUkiJHnANeYX9Z2aJc+XTKvWEwVvb0VEvOYUvW4WFMgqHjO
	 F53hikTI+/Mhexpq0UxW6k1m/OLwe3z89sfKfvBDLKEmjP4s9WFmD13GT9gFc/aHpBtVo
	 vEBfKM90MnYseHAu36GEpoiSHASyc0BRxzlpQRNsf3zlYMgMt3W0El4mpAKSzNHv4iTgl
	 DOty3xOx3rlwOyzn3CUq7NRev7c8HMGTkjHZUKmpZFzu1ywlH182hI4BYoTqOcG4Rag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kO+uK+harRSbw3MnvoRiiHI72HdPdhUSLWJT6Rnmq6w=;
	b=T5IfpeIJ95qTNiygkUGirgwFKNgLxdmd/ffK2dFsbwcS6ClDrAsV0o4YZl9+z1IV+pY4
	 ZGMCtQCTSr1gzHFKYCYfo4PosB3iJebUA6NKYQfXqGUta5GC6OpMIUSGiCJy7xXw03NYL
	 yLd6+9C/eJRnveA/8h63vldcmr6ceOUFd79pGxGSvTEItoHHZHllPJxm6si+Op/2PVAd7
	 DcdjWdYjYxc0ob73naxltx1ZFNU2pnsAdsX2EEK76RhXUZEQdazhpOq/Yfmb3h3FF9NWG
	 EmgWhPLd/qjJzwLboK4Jvdyoi0GxXX8Jfyg47dPPRp1Nz0w9WM9teDT3cCgA6Sa4KEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pkbSF60B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F71B606A322;
	Fri,  4 Dec 2026 10:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pkbSF60B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E7A1F000CE;
	Fri,  4 Dec 2026 10:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381221;
	bh=kO+uK+harRSbw3MnvoRiiHI72HdPdhUSLWJT6Rnmq6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pkbSF60BvRwDbKVVIGwWe7ZyHJ9BkGCKVe66k/ce559vFvg1jtWpIDxaai/2z2495
	 4FnsJqkLycSd3uBvxzl4QA/+D6lTC4x29XjdvELehx8P8y2/923LaHjTIvdxxWSs4V
	 09o84lArOSFh0Hj0s0G7A8hbl83jJkDQi2nLQn64=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 574/742] ring-buffer: Order remote page commit with data and timestamp
Date: Fri,  4 Dec 2026 19:07:18 +0900
Message-ID: <20261204100650.385811647@linuxfoundation.org>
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

commit d1a4551c99aa6a29c1c4e6466dfebaa4449ad0ed upstream.

__rb_get_reader_page_from_remote() uses page::commit to check if more
data is available for consumption. However, it needs to make sure that
data and page::time_stamp are not stale. Enforce page::commit order with
page::data and page::time_stamp, and defer updating read_stamp on page
swap until rb_page_size() confirms committed data is present.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113152729.837429-4-vdonnefort@google.com
Fixes: 2e67fabd8b77 ("ring-buffer: Introduce ring-buffer remotes")
Fixes: 34e5b958bdad ("tracing: Introduce simple_ring_buffer")
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c        |   23 ++++++++++++++++-------
 kernel/trace/simple_ring_buffer.c |    5 +++++
 2 files changed, 21 insertions(+), 7 deletions(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -5841,11 +5841,8 @@ __rb_get_reader_page_from_remote(struct
 	smp_rmb();
 
 	/* More to read on the reader page */
-	if (cpu_buffer->reader_page->read < rb_page_size(cpu_buffer->reader_page)) {
-		if (!cpu_buffer->reader_page->read)
-			cpu_buffer->read_stamp = cpu_buffer->reader_page->page->time_stamp;
-		return cpu_buffer->reader_page;
-	}
+	if (cpu_buffer->reader_page->read < rb_page_size(cpu_buffer->reader_page))
+		goto out;
 
 	if (!rb_num_of_entries(cpu_buffer))
 		return NULL;
@@ -5891,10 +5888,22 @@ __rb_get_reader_page_from_remote(struct
 	cpu_buffer->reader_page = new_reader;
 	cpu_buffer->reader_page->read = 0;
 	cpu_buffer->pages = &new_head->list;
-	cpu_buffer->read_stamp = new_reader->page->time_stamp;
 	cpu_buffer->lost_events = cpu_buffer->meta_page->reader.lost_events;
 
-	return rb_page_size(cpu_buffer->reader_page) ? cpu_buffer->reader_page : NULL;
+	if (!rb_page_size(cpu_buffer->reader_page))
+		return NULL;
+
+out:
+	/*
+	 * Order page::commit read before page::data and page::time_stamp, most
+	 * likely paired with simple_ring_buffer_commit().
+	 */
+	smp_rmb();
+
+	if (!cpu_buffer->reader_page->read)
+		cpu_buffer->read_stamp = cpu_buffer->reader_page->page->time_stamp;
+
+	return cpu_buffer->reader_page;
 }
 
 static struct buffer_page *
--- a/kernel/trace/simple_ring_buffer.c
+++ b/kernel/trace/simple_ring_buffer.c
@@ -294,6 +294,11 @@ EXPORT_SYMBOL_GPL(simple_ring_buffer_res
  */
 void simple_ring_buffer_commit(struct simple_rb_per_cpu *cpu_buffer)
 {
+	/*
+	 * Order page::data and page::time_stamp before page::commit. Paired
+	 * with __rb_get_reader_page_from_remote().
+	 */
+	smp_wmb();
 	local_set(&cpu_buffer->tail_page->page->commit,
 		  cpu_buffer->tail_page->write);
 


