Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439504;
	b=kWMpWPutoxAI1ajxqV7KlAkhaAeQTlFUQ3YnIxeorzcuHphoAWxemxoGGaGBN6keLEci
	 YYvnwHMNSWFpa0EMBmLIkzy4auy4ezskmZydxAWM8oOo8CYVZ+eIXd6D7jM62658MV3xR
	 lMvkYr1urrd2qEato/j3gBbX2bZyf3pPYysa2tjj+T41+r3Ta1u1G+nAb09poZ1JrolX8
	 g9RHkEa+ftixI9N6ZkuwBthb/JVxinbacEXKfTdJCIl0/34RaYsA27LC5E6MW45tm3kbC
	 ukZks4AtVl2Z2jcaC8MIIg08b2wvV9Oexh7zMHbWwcA9VltXoCnNFk8dSZBz664ZrdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WikXGp7o5OeNaiHTsLF8149b5aIADT/L+FumUFBJpzI=;
	b=a/JWgHTKBKH1g3BA69IYiubYvYr3RInLRljcQJ02+/ksefQHBe5nodBxJ8nZAj79sBdu
	 BjgypD7lTh710sZRXIPmqHY5NMBZnN6BF0Pz3/L3byr+/PsO/M3XNbt+U3lS9JpvITWLz
	 nDS1/duC1oXFHnn8YJCyAttnFlYIhytvBKAmgIUsw6ubgoZd62QBXFi1KqxDkJDDnJqNJ
	 /HL5/3kTqGoj71c+0hHRacB4qZsqUW3m7j8BJl2SQZoii45XU8FonfGKOlu5QHC+aVlNS
	 ORRm5f0DFQl68txawtcE3NQK26/yVyuE5RcdecEQILPB4YsfLKISmjdOJ5795s9AuLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2yG8DPY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F43606A31D;
	Wed, 16 Dec 2026 16:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2yG8DPY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448E81F01562;
	Wed, 16 Dec 2026 16:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439503;
	bh=WikXGp7o5OeNaiHTsLF8149b5aIADT/L+FumUFBJpzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K2yG8DPYKKYBdOQPvzY64NjSBD0uQ/owm6pYzNb2qMuBboz0F3wA9Zdec+YLMyiq6
	 G+BpgzR6f7raUyE6nDgvMylitNiTHOf1NmDeZZEPdMQlmrjPcdjjh7MVDhCDNHSKmZ
	 mFQYPGUhcsOf6nWcnvG17Sm8iqePFo0Q4F/leKxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 683/986] tracing: Do not cache the event across trace_pipe splice calls
Date: Wed, 16 Dec 2026 15:49:02 +0100
Message-ID: <20261216145345.279196263@linuxfoundation.org>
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

From: David Carlier <devnexen@gmail.com>

commit fcf0f6e4347a7e4e9f794bba6cc8c3440a2af49e upstream.

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Cc: stable@vger.kernel.org
Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Link: https://patch.msgid.link/20261204185056.207092-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -6882,14 +6882,20 @@ static ssize_t tracing_splice_read_pipe(
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -6913,6 +6919,8 @@ static ssize_t tracing_splice_read_pipe(
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);


