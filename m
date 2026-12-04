Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382965;
	b=qTHTvB2m9mhU9rUyQiF+GD9kdkxKDQVJvwOJSriKnIH6LoIJ6SEpelFsKtXd0KPyJ7rf
	 +7Hypgp6gUfzY1yB8N/Bva6YTClkS92Yjk/G+jTKOz6io7nOBD9Xn9QE4O59Qcvkf2UK7
	 Iwqm+3V5pQOKugoqpTk2H2ksyn3iHxE2nO4aEi5zZRQsZZwZR2vDwURqEKvi9OqWxfbg1
	 3HDcHjbMP+9MXmFNNVb7cHN98ouo2w7cQmgwAadz+j7i9msVWOXYs+VzO2aSTxC8YyvuH
	 X/lpjawUUcvUfvFTK14ozB7lTUm8wAcZIVq2My1Tv4D7KSKtfVJJlbtK+CCCAzSxnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YQk2ze6uiykb91uV8AmO3fdu3zebQIXONwqpKVW3SVY=;
	b=ziTVH8Jv2q2w8SrhbkHV5SNchZ1oze/EFWzAAY8cCGG85Ww0Ctg2xjeTHTImuYOnfAlK
	 QgtJmgje8awiDmf+Tre+IkA4US7uawKBCoWa7f0KZl/Vw8OMSoymzTRlzgBolqcp3wPfK
	 t5tXwqxMQizjTSPYyPMXi1wmCzwl70xDWq6yGbfHXqNcuv+v26I8twCzwt3Cr7XOE68Av
	 IPi6q2ewJqKlBk3AEQoY1+1vrOgpkAssA8Ykcwoz+Fu9/bro1NVdMJfrbMAQNGOK6UC/9
	 G1LR1XUWRJt2msKoJ0LSoMaVwAXPUotIviQRXwPDsRl5e+hMhWhNSs4v1AS5MB1FTXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hasBBaQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9514606A32C;
	Fri,  4 Dec 2026 11:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hasBBaQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289451F000CE;
	Fri,  4 Dec 2026 11:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382965;
	bh=YQk2ze6uiykb91uV8AmO3fdu3zebQIXONwqpKVW3SVY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hasBBaQFM067E02vHVciAB8SNW/U+OjAFq39dGRK5QZMV3JlsS77eHhQjuOD47hIX
	 7Ls/3rDvnD1JkZXBCxVoEBZfVHfHSNrq7mraj6WNlYpfp44Pqp8SnNEh4wSrqU4CH7
	 Vy6xwHNcJHjf8VGLKrZapv5c/lDlxbQnsuYE1Qqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 667/703] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Fri,  4 Dec 2026 19:09:26 +0900
Message-ID: <20261204100645.538409260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the fix to this tree's flat si_mem_available() check at the top of __rb_allocate_pages(), without upstream's branch chain, subbuf_order shift, or deeper indentation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/ring_buffer.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -2336,8 +2336,17 @@ static int __rb_allocate_pages(struct ri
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
 


