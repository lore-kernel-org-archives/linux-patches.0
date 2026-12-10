Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911227;
	b=hSabFuNTWrJzqON60GK4mGc7+nGrKfwa6hyhAXUajhDFwJamY3jsQNIT0STNyFHkBoMI
	 jgAJiYuq5yvPyjIDb7+cp1huAN7se7l8TP73GlSsT3Co+n3EMUJxEfAK66jpCtNny3sCt
	 WVNp3398TtFokSAupn+yY2qPkBkVtrDJbZ3QPNflTatQydIxH41BJad8mrVGuEM5/sPf5
	 pZYf5p+3Sl0AWJIvgiuaPYLb31YYpByld7xLOqGzN2BApIVmYQnJ3YEtpAhgLvJZp9K7G
	 5Z5jL3tvZh8nobcbJq0aMP9h+C/uouyNSi9UG8PkvIEikZF6Ki/gtOF9wF7+rmg5InA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SzaHwaqWfxP21Y8iRBTs3IMIcUXeEb94rsMgCvDbYcE=;
	b=aiiKRVtlZ8w3awUtjbhG6SllOxY6F8swRqAFULkZQE1Hvh+IDIzzNYmnLgxhEtb0yPKO
	 Gw4qioVNdG0C+qnDOLowZSbO/RjCTvbzY1JOy7DeBep4HxIpEcq2jKGJgrLsH3Z7e2JZK
	 x8BuzVupMEd+SU5TGA4Tf4f0mMDOas8i1jgKZU1ktv5kJiJ2E+dYbAWdoc6U7mbFOwXQe
	 CLypO+W6b+x3SKBQqHvN3zyyTPThwIfPh2GVxdTorNy7ix5s37eCSRGChLLNGBONZezGu
	 D8S+KLVBL2nkA2Y9NHENZPwtJKfb96p9fRCGPwF1//R0EKBquNHZndDDeSZgIBI0ozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=au4JiBy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D85606A325;
	Thu, 10 Dec 2026 14:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=au4JiBy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E5E1F0092B;
	Thu, 10 Dec 2026 14:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911227;
	bh=SzaHwaqWfxP21Y8iRBTs3IMIcUXeEb94rsMgCvDbYcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=au4JiBy9JWlnyUePvk0xYlyrhBq88ZG9/Qrmer5sBwf06di6rQp/SaATVHUbGeiJk
	 nQwG4GV+EHolNmDDy/UkvdmRmVYWCus85w12tLk/yYDOEtDLRYZQLVZqJVXaVXa8bs
	 S8KnS1J8YrYjBaB1LQ/CpQXiKyPTgmzivRhARl94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 391/509] tracing: Hold file reference in splice buffer_ref
Date: Thu, 10 Dec 2026 14:38:58 +0100
Message-ID: <20261210134033.723767092@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -42,6 +42,7 @@
 #include <linux/init.h>
 #include <linux/panic_notifier.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -7227,6 +7228,7 @@ int tracing_buffers_release(struct inode
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -7238,6 +7240,7 @@ static void buffer_ref_release(struct bu
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -7356,6 +7359,7 @@ ssize_t tracing_buffers_splice_read(stru
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;


