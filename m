Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442475;
	b=rV40blrqnNc9vzcE3CRHII+1g3LlAKMN+NxqriP6N8YJ6XhvAu55c7YdnVIkLxoCMWDd
	 sSdFUTIxCZHdGKtzdQMsOrYou/kotzPyG44x1uPdGiUwVyEYoa1OXK1YJuebFOFb4bw9e
	 3/0P/LknBamnHw20FGfEsMDgiP8N6C6echeqbl9bHQnoLydCeWMiYxqGvHgqqIeL4AD4Q
	 IflySpuhlBPLkJUHTEyCd/eyw1kREzRHn8O9yB7ZvYLrhIPjwU554kFryhov+3IGl9hN2
	 bz5Zx6JNN5P+6Y46iNciECmtw8DbRCaX6MPIippHHVblfBsIkuhST/OVM3jGTMVFZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zNdZNKzVkaYMQjRo2CwX7U+oKfeTVpuk2drS4Qq+faU=;
	b=LLlE3i4DNVIDsML2SeItp2Jt4s1veuSiZt+hyB448UwDxLe1WG7ENv3VLA+Ejx1NFzDj
	 dfTmap5yWVyxP4th5G3qvAoxSPwtX3z5d3kPZdIEhQVaGGGIL/tO1vQvD6oCROPfOT61h
	 xopTA3WwnS0cgKr59FsllZHEFZscE8opvgi/j+lsNtCH9IgJQ6NYqu+uH3PtjeloH8vYE
	 RVK37codVWL9itYtRjIEhGIXAdsu9TG0HxypXNUohLVztk3Ovoq3SSK0V2SBzLzUboMST
	 WCClzv1VBlGkG4dwuRd0B8KRi6+2ch7XPD4fTpEz8Pwzi2A7kUo3ZvK8lqgOAAP8Jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pf0UuWZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E827E606A31D;
	Wed, 16 Dec 2026 17:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pf0UuWZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5F31F00936;
	Wed, 16 Dec 2026 17:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442474;
	bh=zNdZNKzVkaYMQjRo2CwX7U+oKfeTVpuk2drS4Qq+faU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pf0UuWZlSmnCHIDadqxrucIt0AIYv6r+xocT5FcsY/rbFdWjZ1rWAtSIgqsWJ64h2
	 fQbarjhpdGpAsSbcjvPKgQ53PY8jllyhzjKeRgqDe2vJ+idol2PI8ez93JsGn+l8Te
	 o94vOYEZgJ+5wG14KY4oP0h+WO43Q0Bs+PT+JYCA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 050/631] tracing: Hold file reference in splice buffer_ref
Date: Wed, 16 Dec 2026 15:43:46 +0100
Message-ID: <20261216145255.341144074@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit b26dd76962f7f80947e7b346e2e479a3d7b2953d ]

tracing_buffers_splice_read() stores a raw pointer to
iter->array_buffer->buffer in each struct buffer_ref attached to the pipe
buffers, and buffer_ref_release() later dereferences ref->buffer in
ring_buffer_free_read_page() when the pipe drains or closes.

However, struct buffer_ref does not hold a reference to the source file
(and thus the owning struct trace_array). If the trace_pipe_raw file
descriptor is closed while spliced pages are still sitting in the pipe
and the trace instance is then destroyed (via manual rmdir or backup
instance autoremove), ring_buffer_free_read_page() dereferences the freed
trace_buffer, causing a use-after-free.

Store a get_file(file) reference in struct buffer_ref for each spliced
page and release it via fput() in buffer_ref_release() after
ring_buffer_free_read_page(). Holding the file reference keeps the
trace_array (including tr->trace_ref, so tracer switches and instance
removal return -EBUSY until the pipe drains) and its ring buffer alive
without taking trace_types_lock on the splice data path.

Cc: stable@vger.kernel.org
Fixes: 73a757e63114 ("ring-buffer: Return reader page back into existing ring buffer")
Link: https://patch.msgid.link/179636441309.1289712.3872630578310009929.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Retained the existing void *page in place of the upstream struct buffer_data_read_page *rpage. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 5694943378967..b98891ac272fd 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -41,6 +41,7 @@
 #include <linux/panic_notifier.h>
 #include <linux/kmemleak.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -8300,6 +8301,7 @@ static int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file		*file;
 	struct trace_buffer	*buffer;
 	void			*page;
 	int			cpu;
@@ -8311,6 +8313,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->page);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8425,6 +8428,7 @@ tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ref->page);
 
 		spd.pages[i] = page;
-- 
2.53.0



