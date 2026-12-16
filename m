Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444282;
	b=EGTzsoNey5hD/DJ2pUoRhRAp+/j06fjGd9jM2hX+vUwX68p76yEK93AxHddhctB0neXW
	 rIj2I2Fid1ytOiChMgYG0S0F0mfuN3BuLxeM3OBF5HX6N8ke+WAuPE/ndM7l5a+HSvBTO
	 eZ0vaxaMMrWs3Sv2tTPtpckfpZwmDMVUHpgt7X8mzL/y16+wNF59MZ0wN19+uIF9SaHI/
	 1ufHRS6HkBf4zVfZrbEjXvQev10o14mh4kr6KFjdY407+DEWxsC/3BFRt260A8MadbtT3
	 2faNR0ydKbJkY+OF0FRD+R569ZcpaGyXFMN3OtNR/SB6hg5mD06XRCCUs1AF9FqP/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lu7ZOmv78KmZh5MyIgcARAhNx1oM3Y1hzCIDn+Zc8jQ=;
	b=nSBBgw9eICjXAUDD1j0zVMFjAQc4Tmh3vOA0CsFFhfl4Afgi029jsR+5Mm9+jtJ3nLL1
	 CdkvLS8Aeomm++/LLhY7gt5O3akzODQjN+ZO6a+hXhShQtvCX0/IudXn7XAtcub5eNS+m
	 DqlCqB3uamPwAJTFVujYy15HgiVQTJgObO/FF14Wl2WNsctTm1AXhzroe73o0uZIXK7qP
	 pVN1dKOEjAo72rFfJQomb/O9zr9uGi9+fSR6p6g5/t+ZBzHp26/vtt9D2LA2/4PcdkRsn
	 VZ/X6w2Kgw7ooYRfqT21dmGIxBokeHdr5zAknouSRjT4N1Dituk7wpa+K1tT/p4yrWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ofS3Cyup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4479F606A6A7;
	Wed, 16 Dec 2026 18:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ofS3Cyup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5601F00936;
	Wed, 16 Dec 2026 18:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444281;
	bh=lu7ZOmv78KmZh5MyIgcARAhNx1oM3Y1hzCIDn+Zc8jQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ofS3CyupetBEy8fO9icNLQwq/kCxIwwmKRk4WJe5fk6Vm3sB1O2RonQRAI/Yd1a6R
	 xZYtry5w4fJPchN7VtPSHNLzE2frFjT13W+WQNc4d4c3P52J28yPZq5z7fr2v1fPg6
	 IQmmpYLOwMrAKnDowDfEgH+ILKWqszNqGuNAAh5g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 057/540] tracing: Hold file reference in splice buffer_ref
Date: Wed, 16 Dec 2026 15:45:14 +0100
Message-ID: <20261216145247.729444392@linuxfoundation.org>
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
[ sashal: Adjusted the patch context to match buffer_ref's existing void *page field in place of the upstream rpage wrapper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 78456659526a7..b5d17f0f46bd8 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -42,6 +42,7 @@
 #include <linux/panic_notifier.h>
 #include <linux/kmemleak.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -8317,6 +8318,7 @@ static int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file		*file;
 	struct trace_buffer	*buffer;
 	void			*page;
 	int			cpu;
@@ -8328,6 +8330,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->page);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8442,6 +8445,7 @@ tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ref->page);
 
 		spd.pages[i] = page;
-- 
2.53.0



