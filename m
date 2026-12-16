Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441087;
	b=c0Q/fH7WMHNxJHqgdCQSXQCbsRUabXscJ0tCY2M6TeuKr9z1IN2bDysfrvFU7MKEbfaN
	 0SuvU/2bM17q26cf4ci4glcnpoAFD1uZqBUBx7Gd8zR+j+D78mw37M5emeIox06wPDQ7N
	 OEDrTFP8iw3KGyjFR2FUWLSCX2Cg06jzNjYQaydRQea/C8q5hAcCx/UDC+uJYIzqhHlM5
	 MpeGMOQ/4xx7C2xU7niNNgyncibfT4jfp2GDb2sNZWVXCOUEz7aSPjzbhNZzo2/5K+4A6
	 Q+g8lVRDAfSRis0sMDem93mxjT6CM4MZRCsWXEKqXYu0IgYDLjzmYoJrKEj6U99vePA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQ12ByCTV/aPAaZqGwq0UAYq9jbu8hD/KgrepH9nnCo=;
	b=0/0MiSEfanIaxjsil1Er/QhjKlQtUk6qDN9+uDhohTWx5AwWrT0e7Y3bN2feXeYB7xva
	 2kvaJPmQfIfQTZfDeiJIKBdzmcpWaji/cOoUqD4lJYfOm1oXLY6w4A7DH707qkYw1aah3
	 k97+65U31ghSJRmGHeey0NNHHkCZCDJyTjIotoO+vYCwbCRb4lZApouq7fXWmTaFFDjvn
	 V6pK0vXVTQX40tQs0IJwhLQB6ScHKznd7TwaIyfT1RrfbaSVvY508T37j0KrQQdX1NIEa
	 YgLWk7sypIWMc1zppBjt9GSLr4XISgiIM/gh7+J9mWymJmGD+IO6pzzHLYFX29TpmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w6FQ57Q4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBF1606A31D;
	Wed, 16 Dec 2026 17:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w6FQ57Q4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0441F01562;
	Wed, 16 Dec 2026 17:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441087;
	bh=gQ12ByCTV/aPAaZqGwq0UAYq9jbu8hD/KgrepH9nnCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w6FQ57Q46HkuQ6UdM/N6TJu0xNRt9WImPa6o8aFJCfuu5tRi4OBtJ2ICCnYkUFRTY
	 bbPaQw4Hg3KUnFusUNKhyq3VeOf5tmP2/CFA4C+8x7nCzDyoGIcJpLmSg3OSCOVhKh
	 lvuwoTwHAtmLKPkbA+xmPGTIx9FKkIXXJU3C4VFg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 298/747] ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate
Date: Wed, 16 Dec 2026 15:46:08 +0100
Message-ID: <20261216145313.978939979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 1d2580f923cf9..349fa2a437cc8 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -7468,8 +7468,7 @@ int trace_rb_cpu_prepare(unsigned int cpu, struct hlist_node *node)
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



