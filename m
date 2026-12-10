Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914085;
	b=wqK9buG6tyE3ra6a4OlbwGzpLQ9j+UeBU8dUfvApD0KfVmMrfqwIVRAMcr/hwdiGtlV0
	 gcVEAkJaaQaauOm879hUCrA60BDXLwuLlXTPIkgB+/F7lvJzbkQU52d3+RnfcR1LX/PSz
	 MXa6oQ2MO3A2w8L0UIinpGL4xQijiCs+xnqQwtWE7AJRX3QvFUljgrg/CL5pfxDSvRn/M
	 hrH6BlP4OghwDHdO/f1QKZaRaQfoYRVhdO2mkndNpti7F+YnfCG6L6ZLS2AxIQ+/HZTq6
	 Q8HgQUD02bWH0X1bnXequpmDqXnVkXA34n2zCpmQ+pc7bW2QMikwqhVv02yDVxSFgGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j4IjJ7CYegpmt2AaoS7DHRXVfq4uLMJtPey8S9jKgy0=;
	b=aJ7jlxFGI3ZwKF2/7ZZjWN15p5O28T3igL3c5fEevKHIxP0GAYEpOaDdmFhfh6jignqR
	 JuLS3z/tA4OvLLmh+YYDSzVnTBbdzq/Yu7P2jSSPhRrX1pNbmMwOkNYYrBNdV77FUibvX
	 Ki56HZ4ohKYSYkvZZr3Z9xwnQrfaJ5i1bUgcOGTXbvBEv7GMIjvkUZEflIq/yf/j5bHY6
	 XDYI3pkoWDi1MU/rhTKEgjoyYPYEp+6hpk6NugYAhNiIZ03jwWFvX/wjeQZElIedOCcjF
	 iziTym/3ANytON/d3mYv+fnpVqhK0kZlh9gJ78kxpo07EdP4xAwT4UeqdyrEXrgUvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hv14owIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E051606A32D;
	Thu, 10 Dec 2026 14:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hv14owIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC651F00936;
	Thu, 10 Dec 2026 14:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914085;
	bh=j4IjJ7CYegpmt2AaoS7DHRXVfq4uLMJtPey8S9jKgy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hv14owIe8d+JbNj18D22Px/fGbEoLW1oUFSD1VnvSNykuEj6XkNWy+6UF/ngaILY7
	 Mk0rUB2EYS3/VLWuPaKU2w55uxNUAXgyemeWcbxgeNlx1QkhHI+pLXehlRctdPaHav
	 dN1XQJrTbPFlg+fdDph9XvLVMnhBcA3l5OjfBWfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 103/592] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu, 10 Dec 2026 14:32:54 +0100
Message-ID: <20261210134035.006546544@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: adjusted context for an older __rb_allocate_pages() layout, where the si_mem_available() check compares against nr_pages with less indentation instead of nr_pages << subbuf_order. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index a203c19cebce2..1d2580f923cf9 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -2150,8 +2150,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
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



