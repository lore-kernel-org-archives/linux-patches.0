Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387347;
	b=sDA/yV1WACLP4zvGiwOP3Vvos8lQHbd/XJFSoA7Jd2ze5RRuwyhuBqQnDJUAi8n9IZq6
	 WP2CaWjMXnACqvfB1m9uXupNNTpIuVnMhHhBRAgv3GlbcyZMlNu8MHzidBOaUcPCWid+y
	 WZki8KXtxd+eGEu7ItMCR+amjXnEuenR2OWt50kbYnG16ejuE3Rd6AgJpXG8GPI8hxZbe
	 clq0gsffLmEGQ9qJ8IKdKQy3lfZvXPCgrN9sbKFza+wyCVXN7mOM/YZqkIDWowz9J68EB
	 WCE870lEM+vhxUV9rTBpTZVn46ax8voqg7jabik03gmuMcOgnUfqkytvPpcH51EY4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1qSzBPzGQG8fZJTnZ6YlwADqr1vEqdblYBSXYHYw2pI=;
	b=0fjjPEZbU7EIedgFuT45T8iamavYxd4ntIFyPGlfAeS/0/cB4wKsM9XggoXSGF8mmU6d
	 FdSfCfGdphZPF4Kal/LvV684yqR6qqH3leZo5AQLyU6wPmt5CemzThQRQVALPhh9z0a3S
	 bRdA3Wk1tI2Sb8JMBhotlKNEqTcLmR1j8bE0aBblhDNsVb8R+Sih/7JNc2Lhn+uJygq5W
	 G+RVzUTogolKPVder7FhhlFzcngsVynqC/xAOh3MOFxx4nhApNty6Omoct3cLn8ufNnR7
	 SoEoA58EH5I9kgqV2avUPN5mJyye/b0kRfgp9GL4VU+2sEhUL3XQiMq15Ohi0jdXFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueiLmqFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704AF606A322;
	Fri,  4 Dec 2026 12:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ueiLmqFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7DAF1F00A06;
	Fri,  4 Dec 2026 12:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387347;
	bh=1qSzBPzGQG8fZJTnZ6YlwADqr1vEqdblYBSXYHYw2pI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ueiLmqFK/oZYfmNdUlYIKTG9qrbBCozTIkS94H16PKrdvD30hQPB3PT3yTQRvxPyL
	 gz7NF1NxbS5jFaH/KA8DhGDqlB1kSBC2fwSvEGK46Icr9kws6/vKaYY0/kYI2mWx0i
	 LjF/Z3QxEMMhTqeI8n4GxVatdfWJ3mlzcuhqji4Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Beulich <jbeulich@suse.com>,
	Juergen Gross <jgross@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0207/1059] Xen/gnttab: improve error handling in gnttab_dma_{alloc,free}_pages()
Date: Fri,  4 Dec 2026 18:55:38 +0900
Message-ID: <20261204100649.640566215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jan Beulich <jbeulich@suse.com>

[ Upstream commit 2b66f2cc753243a6adb3e9a5c038b0fc59ba7ec9 ]

Both decrease-reservation and populate-physmap can succeed partially. For
the former this may be pretty unlikely, but clearly the latter can hit
both out-of-memory conditions in the hypervisor or denial because of the
allocation exceeding the domain's allowance (there's no interaction with
the balloon driver here either).

In gnttab_dma_free_pages() we simply can't give back to the system what
hasn't been re-filled with backing memory. For gnttab_dma_alloc_pages()
both parts of the overall region need dealing with differently.

While no present caller of gnttab_dma_free_pages() checks its return
value, also don't use -EFAULT there: It really is an out-of-memory
condition. (In gnttab_dma_alloc_pages() -EFAULT doesn't look quite right
either, but I couldn't think of a clearly better error code there.)

Fixes: 9bdc7304f536 ("xen/grant-table: Allow allocating buffers suitable for DMA")
Signed-off-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Jan Beulich <jbeulich@suse.com>
Signed-off-by: Juergen Gross <jgross@suse.com>
Message-ID: <20261110095605.369848-3-jgross@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/xen/grant-table.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/xen/grant-table.c b/drivers/xen/grant-table.c
index 60f13c012ff29..01950a51c151e 100644
--- a/drivers/xen/grant-table.c
+++ b/drivers/xen/grant-table.c
@@ -1098,6 +1098,24 @@ int gnttab_dma_alloc_pages(struct gnttab_dma_alloc_args *args)
 	ret = xenmem_reservation_decrease(args->nr_pages, args->frames);
 	if (ret != args->nr_pages) {
 		pr_debug("Failed to decrease reservation for DMA buffer\n");
+		if (ret >= 0) {
+			/* Free the part where decrease didn't work. */
+			size_t done = ret << PAGE_SHIFT;
+
+			if (args->coherent)
+				dma_free_coherent(args->dev, size - done,
+						  args->vaddr + done,
+						  args->dev_bus_addr + done);
+			else
+				dma_free_wc(args->dev, size - done,
+					    args->vaddr + done,
+					    args->dev_bus_addr + done);
+
+			if (!ret) /* Nothing else to do? */
+				return -EFAULT;
+
+			args->nr_pages = ret;
+		}
 		ret = -EFAULT;
 		goto fail;
 	}
@@ -1131,7 +1149,12 @@ int gnttab_dma_free_pages(struct gnttab_dma_alloc_args *args)
 	ret = xenmem_reservation_increase(args->nr_pages, args->frames);
 	if (ret != args->nr_pages) {
 		pr_debug("Failed to increase reservation for DMA buffer\n");
-		ret = -EFAULT;
+		/* Can only free what has been re-filled. */
+		if (!ret)
+			return -ENOMEM;
+		if (ret > 0)
+			args->nr_pages = ret;
+		ret = -ENOMEM;
 	} else {
 		ret = 0;
 	}
-- 
2.53.0



