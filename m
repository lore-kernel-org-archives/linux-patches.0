Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916982;
	b=GDuS5m5ebcdRTeqaLIOzmb/tY6HXyhKoPGxF9qPyERzxPpsnLbl+34e+ZgWEzwK2KEal
	 gtewCxd4pG92l89FlFmAz9Ynr0JkxL3+E1qfwhE2JWK2nymsiX72+XZw4iPV2RmrxNNZV
	 B5qc70EYSq+vWhdwCYmuml8LrG8swJfdmZ1owcWx/MmPadLW8Q2JtzMnMq81toV0LFOXI
	 v+VrE56rR9a2pjO48uvN7wEbYAKPqfBLx4go8MrrVzvVSv/x9oLhJ8bHKQNd+Oz8SECcZ
	 oHzDfVWR7ynTKIVNGCqG4Ibgkm6dT4beTj91sJOErGGo89EJdDg7DVbUI9+YkfDvD0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GJ6WA7ljfaWdmIPQIx93cAJz8/pJ9n6JtKcYRCFk+sI=;
	b=qEsYs65HILCWNDK+OUmX31vir4NV9Nhq+g/9QOI9qunZUnTiOMVOBnmvW8MznNp6r+fG
	 FXp4r4slNM5fH5xhiDYd0OZZzI7lVVAv/SRsrA7WrTz/l3byPICZJyUoHRWbD27z9I+0u
	 Ox4RfchtAp3UJTlD7p1ujezcaHuSOUx4VVPnbGUIRNC9CAu9+B5JKLI4D8dUhYSVt1sUC
	 PmRoruFhcBh4QLnkdfmiefDf4mFeWilAB++go8Q5IxMJ0Lrv9XbSkyoMktHRpgLHBcV1t
	 mc+ZtgB/Aqma4ojMaHyThk6F+X3ap1DL4rczFCbW0juzRFn2paviyjwnqTaA1n/CmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcfcnWXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B67F606A31A;
	Thu, 10 Dec 2026 15:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcfcnWXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFABE1F00936;
	Thu, 10 Dec 2026 15:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916982;
	bh=GJ6WA7ljfaWdmIPQIx93cAJz8/pJ9n6JtKcYRCFk+sI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcfcnWXQ9FKNebQ5w1Jhdt7GRIw2XbfvMQGM7FDRQZA+xoxiMOeWGJQDeF5AjMa3l
	 oifXkOG0VJDjS5+U23cUy+dCQWzddWbA0akmFYWwUY8BupeXIhNomIJP3V7pEpQgne
	 OadhnOtzZoFj7VhygicMMr7+t6gazZG8ApO1WJE0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 069/443] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu, 10 Dec 2026 14:34:32 +0100
Message-ID: <20261210134021.762986987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Amit Machhiwal <amachhiw@linux.ibm.com>

[ Upstream commit abf7185109d3986c1f945641d2fb20e44527f7c6 ]

With CONFIG_DEFERRED_STRUCT_PAGE_INIT=y, only about one memory section
per node is initialized early in boot (16 MiB on powerpc).  The rest is
initialized on demand by deferred_grow_zone() when an allocation would
otherwise fail, or later by page_alloc_init_late().

Until then NR_FREE_PAGES can be close to zero, because early allocations
(SLUB, vmalloc, ftrace records) use up the first section.
si_mem_available() is derived from NR_FREE_PAGES, so it under-reports.

__rb_allocate_pages() returns -ENOMEM when si_mem_available() is below
the requested size.  This check wrongly fails the buffers allocated for
the boot CPU in early_trace_init() and for secondary CPUs in smp_init(),
both of which run before page_alloc_init_late().  The resulting boot log
shows:

  ERROR: Failed to allocate trace buffer
  ERROR: tracer: failed to allocate ring buffer!

Skip the check until SYSTEM_FREEING_INITMEM on
CONFIG_DEFERRED_STRUCT_PAGE_INIT kernels.  The allocation itself still
fails if memory really is short.

This is the second half of the fix for the early boot crash reported on
ppc64le KVM guests.  Commit b3b974008388 ("tracing: Do not initialize
tracefs work if tracing is disabled") stopped the NULL pointer
dereference in __find_event_file() that followed the failed allocation.
This patch fixes the allocation failure itself.

Cc: stable@vger.kernel.org
Fixes: 2a872fa4e9c8 ("ring-buffer: Check if memory is available before allocation")
Link: https://patch.msgid.link/20261118183235.63310-1-amachhiw@linux.ibm.com
Reported-by: Michal Suchánek <msuchanek@suse.de>
Closes: https://lore.kernel.org/all/arYskzbiaNzBR9MD@kunlun.suse.cz/
Reviewed-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Adapted the hunk to the older __rb_allocate_pages() code, where the si_mem_available() check compares against nr_pages with no subbuf order shift and sits at a different indentation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a36f1e411d3b2..6f81707d942cb 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1648,8 +1648,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
 	 * memory. It may not be accurate. But we don't care, we just want
 	 * to prevent doing any allocation when it is obvious that it is
 	 * not going to succeed.
+	 *
+	 * With CONFIG_DEFERRED_STRUCT_PAGE_INIT, si_mem_available()
+	 * will reflect the actual available memory only after
+	 * SYSTEM_FREEING_INITMEM.
 	 */
-	i = si_mem_available();
+	if (IS_ENABLED(CONFIG_DEFERRED_STRUCT_PAGE_INIT) &&
+	    unlikely(system_state < SYSTEM_FREEING_INITMEM))
+		i = LONG_MAX;
+	else
+		i = si_mem_available();
+
 	if (i < nr_pages)
 		return -ENOMEM;
 
-- 
2.53.0



