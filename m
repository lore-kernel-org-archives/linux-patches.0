Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442994;
	b=M3yxeJPEarjNjPEL1Lw7AOPxqP3OVsBP+xHDaegfaaQN4iN24Pfup87Ol9vlpGX1I8k+
	 z8xcRbcC85ChSQ7P8KQXUN1zChBUR4uVLtYcY30NEZ5bjXUTprXWVyhlL5D/2v5gNVYoM
	 DBltP2+U3aPsbYEQmvTrOwAtlpqDxy+eSo8c4q7oEOtqlV1vCF67kfmvCommTIYfhIPQE
	 oYO7TXxWJcMlXVfKJnc/w8OcMoStbXgxvbpkHUUp8nLkoYKJqeB6FHDrqmJ7X0mnhK4Oq
	 OYz9IdbEo3rbgtP1GTjkWFjoGIXgHThWkCyh8NI96Ah71YUORdtY/jbUZCyyp1ZdhOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p59/+qa/q0moBtomH1uZE6tPiG0Q7cJbo1okVVBE2Nw=;
	b=KScCW2WUbSyXd0VaWn5mYG2BFMS7YY1LcUOvMZYoE7aDhFZaOY/71pzHVt3M0IYMUfrA
	 wAl6NyiIYSM1q9bLZnNThdTaogNOlpTOa3U11Oy7albRGyNf6A/OoZvHEb9VAZWU3OVcy
	 wxEdMLWYtlGlYeeLdvbWO8+AvUqeVRSKxEfxAt/6eLB8ECyO29ToX6qA/5iaQbiN2sGqu
	 /XFQJBQs+MFhj7nPnL47MgXMX8vZKIEtI7Pdq0PEW+fYUeCmpXuaekFsYF4Rop81764kW
	 Pfv15OhQYQOBKshZFeQu1muOLIm4ZKeXY3qW8MwugiXgXYpyaJepBf/mY07i61S6AFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OmCHFD1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28285606A31D;
	Wed, 16 Dec 2026 17:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OmCHFD1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E3D1F00936;
	Wed, 16 Dec 2026 17:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442993;
	bh=p59/+qa/q0moBtomH1uZE6tPiG0Q7cJbo1okVVBE2Nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OmCHFD1v/i8bGMDEcCYEKK//6dnn23oPYcRy4N1A4KoY7ZXc/jeFiRSSX8id1LFRf
	 wDXmBX0FFS+bivEIQrL2gKEfqfNOMBaaJrJTmHT4NZrDpdi7K65FKFQGkdJY6vjVLV
	 sWKJaXdaxzb33HCFNe3JmnWCTN+fT29tdcGhpL2A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 233/631] ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate
Date: Wed, 16 Dec 2026 15:46:49 +0100
Message-ID: <20261216145300.329599819@linuxfoundation.org>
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
index 046133424ab43..557db2473a968 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -5865,8 +5865,7 @@ int trace_rb_cpu_prepare(unsigned int cpu, struct hlist_node *node)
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



