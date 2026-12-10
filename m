Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913510;
	b=szOZTlXDnsOVJ5Pv8uQrGEJDoX/yZZLc5YPN6wnBYeCBPk6MGYnII4Yh4IeBhdiSF7nz
	 ap2AJlTE1NUQf6Ouge3TaAuVT/i7lBM3tdFNapkEYw7aci0EEE8aDcvNp41NA4WZWX+qr
	 KxdzQ7tXpZmUXT74aDehB7q/YJsPkyeo6NzXjWLLLLu5FEp4ELO2k3SjE65Wuy1Qkye/S
	 UPiOTWLIaN21RxxxUV6+Smhm5O0EaTOXGNlS4osMGLhLlCUks7588RaOdBsjpjRNLBc1s
	 0dto/cl/4QHVW5jK2Nzq0rH7CL2JLcNl/rPr9i67Q0CYSFjrPMKS2JELyg9uWuzPmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sA0yjfnwXNIkV7d44jo96xcDtZqlu0YjY7gOCDtgrgk=;
	b=0rINiahdBowlQLOYzeo4D61qkot/wNgYVvN7G0DSMb2EPBzG02zSfxIScvI8wjTEU/vE
	 nrXK/kISZHluRMqqfKdsdvLMe+2c4b8aTPcsKsYePVZrpjQNSgrLF3JocNv0LVXg5dbva
	 IxbAWHwsqj41vlmhYEEyddjLqBAA51xUhTuPfBw4ObJEyerohrtUHeq4OlbDXrOPX0gqv
	 d6cVJBLTuNX7bqQ4EdQQ94EUAj2FdpP2q0iD7L6OVsnnh//M3j5BSRRloVByjavRp/SXK
	 ePfoJCN5PoUvuQuf4VIhNDWVa/DcO0pSMC7kU4G6eZHWFuVvrLy/mtwvN7ZJ4fKvBRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RilUrVAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F10606A31A;
	Thu, 10 Dec 2026 14:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RilUrVAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2829C1F00936;
	Thu, 10 Dec 2026 14:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913510;
	bh=sA0yjfnwXNIkV7d44jo96xcDtZqlu0YjY7gOCDtgrgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RilUrVAtcDU52fhUA1ONe4bsgCYH52M6VuL/sGxXse3JxE0F3epUy6/XTE79i4d88
	 PlTRSvsESNpr/BInDjkRuRJOoAlXfxv/OK/50OxmC1pvQt5DHSh0qsvUVShtAWeQvm
	 MT0bGpn3FDdypiGxxEo4Z8g9ODuBjfZqUS5S7CFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 474/588] tracing: Hold file reference in splice buffer_ref
Date: Thu, 10 Dec 2026 14:39:06 +0100
Message-ID: <20261210134043.978157116@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -8546,6 +8547,7 @@ static int tracing_buffers_release(struc
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -8557,6 +8559,7 @@ static void buffer_ref_release(struct bu
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8676,6 +8679,7 @@ tracing_buffers_splice_read(struct file
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;


