Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915162;
	b=esLwNG0QgNP2jlDjeUcOEF9oUgSby1Fy0IrvRuoygOj2oRmHXV8WE9pf68BaMZjZPlZN
	 3zfDVC0hH3XkUIHY8QdZQUhY19w7VayLObtygZ8rex7vZ3t0JEo9FAfqJ4i7/7w1rvtWS
	 jROslJFOt9V86YKrFO+lkPG4+S8T34PoUFWQlWLNEe/n0/8Fyt/yy1W+sriaEELYeb9zY
	 Pttw8OXczYDL2U6uhjmElA0qjv0WgWqjdxQrunyRx+rEX9MaPtU/0MWXFP+TbtEsK0uZU
	 1jKNGgSEHDCMGObXmkdCj771lbATgTRUZaWODFA7+7fd3rw+EwEqugt8RClJYAx7LAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+8LgnixjIGezbpx5GzPqCl3d++VwtQCP2jyoI4Z6qzk=;
	b=dsDBnTOsqg9iFTsyxnm0GGY7e+oYO3mEO0rRAAS6HzA9J8bpiCTwQjzPZrsn8mmXpbK6
	 TxdVfcNFJAUWnCMJBXBBh/IcLjYc/KfZ1JvPNQsWwEancYdMINLRlm4ZSgv+6fmtIZrVg
	 XOTvX0wmxKq2ohVKcns9Jy9naOYF9xtZUe2ZySf5VR1uL4k785onQTzJuc6TdBY0pJ4ZU
	 EnwmRlFyOukykyVdBtphpTpMnhBuSdVE3RkLdTjIhUdbY6JBMTxO0JDVq3y5ktXcH9c9T
	 gKoS1gNBVOf0koNaATWE/A+CnLp0EtHsOJqUA7OR/zA52lEcwE+suPp/rD3k7ESU5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QrF9Nt7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB23606A32F;
	Thu, 10 Dec 2026 15:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QrF9Nt7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BDA1F00936;
	Thu, 10 Dec 2026 15:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915162;
	bh=+8LgnixjIGezbpx5GzPqCl3d++VwtQCP2jyoI4Z6qzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QrF9Nt7vvs3enKD8Nir5tds3RsJ+KmTUTDtDRSfhwJoerRiu4YxxROSVahK6MZWnn
	 LFyUa08X3f2lClPmV3khX3kii1z8H+g0iTUcFkdeD4ioQXLQD+wbESwaarIII9Lg0d
	 5CTJ/2nK0PDrMSJqjcUKskdNTIOXTgmqaldH0jBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 526/592] tracing: Hold file reference in splice buffer_ref
Date: Thu, 10 Dec 2026 14:39:57 +0100
Message-ID: <20261210134045.550511181@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit b26dd76962f7f80947e7b346e2e479a3d7b2953d upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -41,6 +41,7 @@
 #include <linux/init.h>
 #include <linux/panic_notifier.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -7996,6 +7997,7 @@ static int tracing_buffers_release(struc
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -8007,6 +8009,7 @@ static void buffer_ref_release(struct bu
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8128,6 +8131,7 @@ tracing_buffers_splice_read(struct file
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;


