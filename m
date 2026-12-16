Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433828;
	b=GMXwiSbk5IuAFl/miGeZte+vLcZLCJVZNMrGlvzPjq1yd+WBXlHbw0RnHj42+zyK+FKG
	 LBGBZ3fCRki39ILZD4ibXDVUS0tMJgULwuj+rXKoqb8yuOpfZo37MBHuRQbF9lXw2ic8r
	 7BZ5xOe5MmmNYbyVEUt5I/9OKnyLnMHQIEKKdo4EGOI49u8WYo36slmKGbPdHy+5wNkwY
	 YtKdgflc5M79Z12qwPoXkersIn2th/wvrdysHbg/DciJqMxnrvCrSp2aVe0yC1ysIOayG
	 gcWCSaexV2p7XYiqr/2enjN5ezeuqjwg2vAKaI+wROc7BPvk4HhZfcDRUfQ3t1X5H1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S32WXWC4fLNLPEzbCR0zVpnOKs7rbxQcpV+G5PzC1Ro=;
	b=0dWfDJHyARenHyfXWz2qbtGjxicB9GA4hq+QOdpRAja6uWfr4jPJblDVC+llHOTXloEj
	 m+3+7qVIfOEO56CXgkdzYKhkbgNlLWtME4wT91vmMxclRfPM0KLWbZoEgwvcrHhv+jC+R
	 vxmBy4cpqROJz12MuYs1zjvwtHydCh+EIqeKSd3X9fOEVialKX3sFykUD+uQZSpDnzSu3
	 Znt4oFL2YmxhJ677odIkbKfiVyJdv+KJ+eRnyxS3hv5R75vghqnO9VO1pEgtszA5AWBCq
	 9QZlejHjM3JgQQjadP0rpt5gWeEKgY+9Lldj9GKPqZgOziaBb7YICKCVDmeN/radljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TnEVPVG9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3260606A31D;
	Wed, 16 Dec 2026 15:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TnEVPVG9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515681F00936;
	Wed, 16 Dec 2026 15:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433827;
	bh=S32WXWC4fLNLPEzbCR0zVpnOKs7rbxQcpV+G5PzC1Ro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TnEVPVG98Y92JdzXQSza+ucrbYJzao2ux/aE8iriJ62f+YeOfTk1Q344NwqeTf8Hw
	 mD8uyrnmoPuoV2G36NUsVc4b48Sk3eTCzOctmOMd0zHRMuhBmzKVqmC4WiB/TPB5tP
	 99DJ5wkl0iLkOuqQgqdfm5TMqoVSp9zmC5asoFiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+fbe07bcf949966f3c00f@syzkaller.appspotmail.com,
	Christian Aurich Zanettini Martins <christian.aurichzm@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0335/1124] ring-buffer: Do not WARN when trace_rb_cpu_prepare() fails to allocate
Date: Wed, 16 Dec 2026 15:41:16 +0100
Message-ID: <20261216145350.832888985@linuxfoundation.org>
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
index 31872efb5f4e5..bc07bc57ee1b6 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -8132,8 +8132,7 @@ int trace_rb_cpu_prepare(unsigned int cpu, struct hlist_node *node)
 	buffer->buffers[cpu] =
 		rb_allocate_cpu_buffer(buffer, nr_pages, cpu);
 	if (!buffer->buffers[cpu]) {
-		WARN(1, "failed to allocate ring buffer on CPU %u\n",
-		     cpu);
+		pr_warn("failed to allocate ring buffer on CPU %u\n", cpu);
 		return -ENOMEM;
 	}
 
-- 
2.53.0



