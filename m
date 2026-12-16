Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435748;
	b=rOhyw8z0bXAsfzf7Wd5dGxbf2TY95QG38K9QFk7Q+iX6EfLTsGdYB9+EbRf2yZCR16f/
	 HhV2cL82i/7JeCzklViOq7B+KjO7PHUGHn2CJDGVC7GXUDxg1u3QcqxKtmT39H1f3kh1/
	 cxqOHzhg5450GfbMf7mNHaRHo9/xLVml08L1/hG5rM5RUTqQeql3N2SKRpXKkRFCHM/je
	 esp0eQm53WjGD6BbEPqHNSsC6YgbVaiIGUXymJDJRx7wooc0myahczesH0oxiDTBX+MD4
	 UbFJ3/Evlq0oKrseH7VwTlXzwj+JDVrDYI/b8eknTYorDEiNx4gFbJix5TSB7F9OjiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGkaTdBCpqMpBbek7mpHVAB/pRpI7Ob5nGlTcKISz0E=;
	b=JJcTpT4aOvyMNEEGmJ+/sU+UriApupKmTL6PBW/PDQFcf+ps7+6khLxDAEU7SRCsKpAs
	 SMHPi49Kd+Pd8+kUA/Xvxf8nqg6O3CsAPpDVMBU7PDQdTJ124XeWOnZPdd2WUateLoNks
	 fzjx/H0L3ikzu2VslOTejCdE6CXrwMUEUArP1OMYtkVT4QCArqPBmpDsFWeUc8pEBCpTY
	 z0Y9beAGLpQhZXnke5rMhKIAykmeW6rJaZb9Y8Fxy7a/gs0giDfgWGFUs3VX93xjW+4QQ
	 SQ/uaBnhXwpe9YVk+33a6DEmjrINa4ty97MuL4uxTwpK+6t5vwvC4DCT0oYPvDJlSIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OzI8sDce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AD6606A324;
	Wed, 16 Dec 2026 15:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OzI8sDce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242A01F01566;
	Wed, 16 Dec 2026 15:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435748;
	bh=NGkaTdBCpqMpBbek7mpHVAB/pRpI7Ob5nGlTcKISz0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OzI8sDceQJ8krQg3ZujvpmW6q5hlYqClOYxCttV1X+P+Kae/wOTmZArSxi2sGQUwr
	 qsgUQjZ+ZVnBAJM2gMqrjj2GfRHcsWRiu9odg5ktLCMbXhDTclrzhLtzPe2AOoA6/M
	 YQkkQxjvlFqhTe/PbrQDVO5ECQaKTP64619Fku08=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 0809/1124] tracing: Do not cache the event across trace_pipe splice calls
Date: Wed, 16 Dec 2026 15:49:10 +0100
Message-ID: <20261216145403.094439445@linuxfoundation.org>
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
@@ -5627,14 +5627,20 @@ static ssize_t tracing_splice_read_pipe(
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
@@ -5658,6 +5664,8 @@ static ssize_t tracing_splice_read_pipe(
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);


