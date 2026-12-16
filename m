Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438464;
	b=zvpH3mgD/Qr/gMY4mMzQfimw0l59/VG3uSehw/yisFd9jJnHSB8iW/Z97yk+nG4PVej/
	 1C7g5j8AH6HUXFYtEDyuplNNF9GuybUeI5Kzu0WHcNBdMpVWNQV02Q2cyt1Xya8yQvIlZ
	 k5rG0FN+9mH2Jqp2rtlxcMiRnwTDu5t0Kw/7suYbwRDcuU94Q8w8in7MMAk2aLsodHdco
	 BdOcbpPfMbi3enj9nzaMYUUQEka2cJbEEPcWPD+5iZWkwAptE5v5B8rf0mb6K+hRV8rmJ
	 0YwU/8Su+BjvFWV6CKoH0W1LInYNFM7CmPG6+DkRIAuZB86HqEythu7f2XIRdtULO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438464;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBm8xWIURXyoTp5OlDlUMQyISBHo0Hao3qItDbiKs9U=;
	b=quqkZX06tgFHjVSMhcrZjEDF5l5ndK5F68G2q6QQ5HqCWYcUqYex1IOCOOF+zKK2ps9a
	 k2wWdWVDVE3AeUSIkdS09nPIsY4gFvq+gEeFD1/Hd2KkbFGpXwjghNFPcrJ3XyNotAUCL
	 BoiLA0k+zWrMHQzSLpO4VAMG7Nbbv6ACRa5ggZd8Wr1e1jX9TpVcYSDh7vnZtAyFWTBe1
	 meO4dj7Qu8R1JpKQC+uXJP5RzUfOSbO4EuXUQYLUXjV95nAHYbSdf2EvnTJm37LVewHaH
	 ibMwxPLUOH4mMDQM16NowVdYpAKjF34CAvqENZNPCTDpFS5ZnHI8lyKNPJycIOwCNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT0eI02f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170A6606A31D;
	Wed, 16 Dec 2026 16:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nT0eI02f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605C61F00936;
	Wed, 16 Dec 2026 16:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438463;
	bh=fBm8xWIURXyoTp5OlDlUMQyISBHo0Hao3qItDbiKs9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nT0eI02fhn3vJyt+OkPHYiEkt6MUmN4djbYYm4Mr0gFyG3RKq2+naWTqXxDBmSD4y
	 DnnnWROipIs4jTm8Xe5cQxhNgLG/tBX8r5dzCpHuug+QDUUhfw/gOpGNjv4+fS8rOH
	 TPhD+PQrUBFRzp/6bzhbjs3Wzwk/UAtusTXDLz4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 313/986] ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate
Date: Wed, 16 Dec 2026 15:42:52 +0100
Message-ID: <20261216145336.845888665@linuxfoundation.org>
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

From: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>

[ Upstream commit 63714f698ffa52563a8978636c2e05929736b608 ]

Creating a tracing instance allocates the buffers of the other CPUs
through trace_rb_cpu_prepare(), which WARNs if the allocation fails.
But __rb_allocate_pages() bails out on purpose when si_mem_available()
is too low or the task gets killed, so a mkdir in instances/ with a
large trace_buf_size is enough to trigger it:

  WARNING: kernel/trace/ring_buffer.c:8094 at trace_rb_cpu_prepare+0xf1/0x100

The same failure for the current CPU, or in ring_buffer_resize(), just
returns -ENOMEM. Use pr_warn() here instead.

Link: https://patch.msgid.link/20261104222558.863948-1-christian.aurichzm@gmail.com
Fixes: b32614c03413 ("tracing/rb: Convert to hotplug state machine")
Reported-by: syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a707c4f.13bfb6d0.1ecdd5.027e.GAE@google.com/
Signed-off-by: Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 104ceb7e1135d..51f4ea9454e02 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -7653,8 +7653,7 @@ int trace_rb_cpu_prepare(unsigned int cpu, struct hlist_node *node)
 	buffer->buffers[cpu] =
 		rb_allocate_cpu_buffer(buffer, nr_pages, cpu);
 	if (!buffer->buffers[cpu]) {
-		WARN(1, "failed to allocate ring buffer on CPU %u\n",
-		     cpu);
+		pr_warn("failed to allocate ring buffer on CPU %u\n", cpu);
 		return -ENOMEM;
 	}
 	smp_wmb();
-- 
2.53.0



