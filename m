Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386577;
	b=V6d6pXuZxTEkrkabB+SWxj9WcwzIjfG4edWSSLIMHKOmgXgi2DViYKFQ9/2ILUeAGY7u
	 FTspUuPjHyYYtBaKt+thaV7boCJFo7NPEzB4IrPOmCcXYPN2NhE08maUo/LQBAVGvBsv0
	 nyqduqlBoVOWG0d4C020EWDmHI6TkLhW/b6ha48aZpjdgKH9BkKKZWNIjSpqQtZe5Uoeg
	 IjwI3QBgZpbb/yF0Ao6OmcSbg3LfVVKJyFSAo0PT/DkAFLPzXQjcGHS3QjzqKpbuACv9G
	 jL7Q1P8sDqV50nmvZYCX0EdNZq1MkDGN1FudDEu6kCCP2UHTMqwyul52k4ZmacSwYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F2b9cKYVjad8Z3i1nqt3M6A070vTaXvgS370hCvcUHg=;
	b=jzC6OsmUQhr5JtDi9jXTGCfsGdfwSOP2vzhCYewzUNpI0GelfYO2y7bcuL7YU9qw0v4m
	 andmTqggXILVbdAu7wRgthZZrsTn6OeAThaUjTlZm52FfWZxx25ZdCOMMaG/+yVagUr0g
	 5/HwUrSnp+GIHVNabRxcq6VBTZnDu31mH9L9Jg7g9KIKoZ3/AXUtDgghkR2BgIoCdWfv5
	 B3dFevo8YD2yB4qb03i5JBkRc+kq2YqxPGzkRDpyD29n6SooZGvPQj4/zeRJ8bzqtym3p
	 zr4soqb++I0NOVdWqLHXqxZn+1uUrQ9l3t2Z9G02OuI3Kx+tanwSV/oN1v7+UwYxTxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CNHSHYb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BAF606A322;
	Fri,  4 Dec 2026 12:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNHSHYb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589931F000C2;
	Fri,  4 Dec 2026 12:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386576;
	bh=F2b9cKYVjad8Z3i1nqt3M6A070vTaXvgS370hCvcUHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNHSHYb/ueib09uRZxJX5U8nq976KBAr3hFtJLLLoL3PHq4tGAOj0i99DL5Qe7myS
	 OtdomUypZjaPOUf6+v/3GavFjHzVpFseKZcQNEecpI62aiLfXtfxzvu15sxwQKdI3a
	 x2GidVm8GyoIU/84nYngv1TXsTK23XLRas2Mnsus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: [PATCH 6.6 1020/1167] dma-coherent: serialize reserved memory pool initialization
Date: Fri,  4 Dec 2026 19:07:27 +0900
Message-ID: <20261204100728.776029249@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit 494f40ffabcdc8d9fa4012b2c972690f25a0a40f upstream.

Multiple devices can share the same "shared-dma-pool" reserved memory
region, in which case the dma_coherent_mem structure is created by the
first device attached to it and stored in rmem->priv. To avoid the
potential race, serialize the check and initialization of rmem->priv
with a mutex.

Fixes: 7bfa5ab6fa1b ("drivers: dma-coherent: add initialization from device tree")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261026095423.966856-2-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/dma/coherent.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/kernel/dma/coherent.c
+++ b/kernel/dma/coherent.c
@@ -7,6 +7,7 @@
 #include <linux/slab.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/dma-direct.h>
 #include <linux/dma-map-ops.h>
 
@@ -333,10 +334,18 @@ int dma_init_global_coherent(phys_addr_t
 static struct reserved_mem *dma_reserved_default_memory __initdata;
 #endif
 
+static DEFINE_MUTEX(rmem_dma_mutex);
+
 static int rmem_dma_device_init(struct reserved_mem *rmem, struct device *dev)
 {
-	struct dma_coherent_mem *mem = rmem->priv;
+	struct dma_coherent_mem *mem;
 
+	/*
+	 * Multiple devices can share the same pool and may be probed
+	 * concurrently, so serialize the initialization of rmem->priv.
+	 */
+	guard(mutex)(&rmem_dma_mutex);
+	mem = rmem->priv;
 	if (!mem) {
 		mem = dma_init_coherent_memory(rmem->base, rmem->base,
 					       rmem->size, true);


