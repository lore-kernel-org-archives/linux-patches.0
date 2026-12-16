Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445521;
	b=GBDdksTppC+Bb3scyEDj58vYPA+p0ld3Kpkm2fZ+r97mqKvfbTsTF6FtzUR8/AjOItu3
	 I/ACE9y47D8blqUV2X/LM2wA3IqBSzmQR6+F3m0/0MKQNAy3OxJ8GKZ6H6h184XyzEOPq
	 l2z4zN8oL7CiObBSuz5z/h7LxrloxntbgzAQUnw8KZOhgeYrKIKTaHlW2zeAc2Zm58rTn
	 3RA/6Jte0Zd96F268V1S5AWfN9dDKG0HmWVxM8WHIljha8kI8qwd7C6Aq1NCKWZGRnPcJ
	 LbRP80ctipUzy1gytZQCT+eiC6YIc2/fLdVAPQlGF+UIk6oL9BA2Vs+krcuEe0NEdSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DNJJaRuxytLuktWyM9TLlOlDlp6seMHvybmTFw83aIo=;
	b=KApeT7o5+UYHstC2SVBk3sBmGrvmqnjY3/k350dOvRdUJye+FAB5OeNDWBtBIJdenVQH
	 VNMjada7xkg/BIhV6Q/gy7mo3jZvb0gFhsuLQYscHwxdLdyikaIztx8vmwaq6jCSsgsmd
	 2alXr7gBM+v+sBfDZcfrjKlliRkeEmsn6qLJX83snjmii1tWlO5o5XL508jjui2nnYPdJ
	 WM4sgug0p/OsyCHGAtJzHe/AACjccmwgspc+8S1sav9O6WZ3vLx6RNj1Q+d83cmWqJ/jw
	 jkWCEd/feTEmoXa53uvjF6zU8VKJ373RPM0CfzflzpzK9IrWQcwvJisTN7i4JkgGq5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2V4Edmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AB8606A320;
	Wed, 16 Dec 2026 18:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C2V4Edmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B891F00936;
	Wed, 16 Dec 2026 18:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445520;
	bh=DNJJaRuxytLuktWyM9TLlOlDlp6seMHvybmTFw83aIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2V4EdmbU+bFsaFYVQt023fxwAGC8n+k/Wp+3xIckAOGjgxDX2EHb9HLpN699bkoe
	 JaEoQxPhwMBWZbnQVrEXbdAMDBF9SNJo1yW6rh/PDfqdyB2BuKSuEmRzbmxmgUhjcl
	 7f0iLX/TYimR+sjrVvTy+oBA7pj1awq34l1/10Rk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.1 453/540] tracing: Do not cache the event across trace_pipe splice calls
Date: Wed, 16 Dec 2026 15:51:50 +0100
Message-ID: <20261216145258.805603036@linuxfoundation.org>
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
@@ -7035,14 +7035,20 @@ static ssize_t tracing_splice_read_pipe(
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
@@ -7066,6 +7072,8 @@ static ssize_t tracing_splice_read_pipe(
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);


