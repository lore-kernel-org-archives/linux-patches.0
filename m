Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444745;
	b=h+cKg0wtV/CvPMqv1Kk6co2W4fnGGAsHiLF/OHK2pjhUdafs/xNm1wZP5Gzb9E/X/G6Q
	 mi2h5Rc6T8Rb5RmQ9BviM+emvUveElGHeSfs8IgAs13c4sU4ieUsMVQTl/8bC8N94VS2Y
	 OIqmkGWDxgG6kr1UhGD7kmR1ij0HIt1XvmmNmCZyWOCs96mtBPyuRCcUWxNfTh2D3SIWV
	 qzrRg6Vqn1MMqLJA0X+6Ftjy50eoSGrcL/uFT1WRFdCfOorwwovCLsR+TdmGt9laKbvBD
	 3fKuKkkWkrHdsD0c+yhrOJUr7GfP+00ePAKjKmGo+tMWlVaVVodiFFvo0u5s3Q4nnuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Hrxp0FbS2kf9x3vd1EDtT70bO2H25cH+44YWIFArPg=;
	b=xIpbVKlJMnDlPSR+KNBxmMmfNNwk3LGoaiVEFhB8jGmelfODQCNcJdm5289NZUZ4FUaU
	 HW35W7C3DfYU5Z8ArqGzES4mwDvhsvvH+SB4RSGPmAMVcK5ke1+droheXbj4gxMOvpb/q
	 eijChZdWPQze6zeS8sU73D33tZPYvCYhxmdsQC5KZxX6b2++LBLJxwLJD9C1Pz0DyCMkz
	 e+kL88S6rBytjYxOi08CZM3wl8bZta9X4lbm25g7NA+zjTwCccAuELAziYL5K/nrnPvNb
	 0gZtyy58duDVzQl4ofH4dHiVj3w15KoXtHCpWIF1TAxDLIc70t7klWoZJE9IDc/cCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQ7+C6oU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E59606A698;
	Wed, 16 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQ7+C6oU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D03971F00936;
	Wed, 16 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444745;
	bh=/Hrxp0FbS2kf9x3vd1EDtT70bO2H25cH+44YWIFArPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQ7+C6oUhIP17cGPT1trUmpOZxC7uapgsHaQ9+g3EpaUAhoJnRdJqgLGPc29q2FvD
	 wh0Vaz/TKC3Ku1TSPaTdWQjSGEmeMJzpNWCth+zGdE8u/jIIiSCOwA/x137UmFg6EM
	 6oEU8SVT+MiWBM9YpxPFOIwRJL46RetXyE49Ftzk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 217/540] ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate
Date: Wed, 16 Dec 2026 15:47:54 +0100
Message-ID: <20261216145252.178836516@linuxfoundation.org>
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
index 6f81707d942cb..51510c26ad1e8 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -5864,8 +5864,7 @@ int trace_rb_cpu_prepare(unsigned int cpu, struct hlist_node *node)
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



