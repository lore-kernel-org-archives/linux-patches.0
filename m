Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915595;
	b=mZdefr++jEbBHi83DoaLR4EXPoxoQI+IWFfWlBAO3sKmK6KbbgAGVWEsk+TV73pX1dON
	 TZrkItO+fd6vYcf+BDzgDQ984lIjFff13ZZguh/1/jnhObgdRsc6Z/Y4NqaF4IBZL66/C
	 41gVTDvQxp3V2LHLNz9ouHeBxf/qgmTFFEUUx9g3bszZ7T4+YMlBF1QxeI+QWkmwYbVBB
	 b/1LmafsqHfgv36oNI8q/lG8nUApAXz6f5YuB9ARdSNPnSLI66li3qPpYKQsp/EUWsEiH
	 eftPn9o8OxgVXPISPJguti8LU1hkfIxmxurcsrKUdXvBGT8qXxR91g1z+n472UPl80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9mgwG3C9Dk5vNrBxjjCS3sLoPwQzU3upM//+XBaV6zk=;
	b=R6Twv0JuzZurU1G9+TehTPZM9ikCYWOJ0PesYcW957+T7Nkm/Fotal0OE/HN22CYBU0A
	 dnITyUwxyEDREWv77HRN3JO+Jxa5DT3veZJuNfaPwmpnfcEzRysKMtGgNPGofhk6QgTec
	 KY1WSyf78JoW7Gq8JwED1HynEF4OiMgmpirzv5+BT5ZEpS5RU4nUzosAm0tTMHzyLyNx2
	 fUWituNgM51v6hX8WL9TOEikmL7pNxktRk2QnzI1EyBNjRZSN1mT7trerRq3NlP6zVV26
	 1rXWcJa3RkvdYmd9YaJKtneIyt5kXrAl93YZYvoeuNFsARj3nsWtvlCB3Vkrl+BiP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjE4+1yc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E61A606A31D;
	Thu, 10 Dec 2026 15:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjE4+1yc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EE01F0092B;
	Thu, 10 Dec 2026 15:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915595;
	bh=9mgwG3C9Dk5vNrBxjjCS3sLoPwQzU3upM//+XBaV6zk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QjE4+1yczox/5xG9E2uzgzjMio7PavY/MDIjRw0+NTXZc7U+ucGAJPPkBjQFPLvKU
	 C7TbQ8KwwLHdxxKOHKqq3/vdciuGcRF2DaPUgXK+hDD1Wy1sN9D/OHSUJCXF2P1yBB
	 763Ot4RfESU/jEWRBHrbxpeLXiNqz+OY94wewWms=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Michal=20Such=C3=A1nek?= <msuchanek@suse.de>,
	Vincent Donnefort <vdonnefort@google.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 088/502] ring-buffer: Do not check si_mem_available() before deferred init completes
Date: Thu, 10 Dec 2026 14:33:56 +0100
Message-ID: <20261210134025.533895802@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the hunk to an older __rb_allocate_pages() that compares si_mem_available() against nr_pages directly (no subbuf order shift), so the added check sits at a different indentation and context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ring_buffer.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 28e23cd1341f0..046133424ab43 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1636,8 +1636,17 @@ static int __rb_allocate_pages(struct ring_buffer_per_cpu *cpu_buffer,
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



