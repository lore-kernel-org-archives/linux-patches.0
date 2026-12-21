Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869780;
	b=niEnRAGmkJColf9BbCFa/yqscRXhtc4VDv5pAgxhnwlyqVluLQ1sJ1QsfT4j6sLB7d0f
	 wYkquvuYITigkQi0eehvoKaemEfvFS+hj5Vj9I81RNGx9DJYCNY4KBE2rD/pM/U0g5GNU
	 RUe5+UbqOjiUplCIJDsd+gzFCb4Voop3StppfJs05UNBFcFs41tpLElRJ24YDO92CC/dr
	 rgQyUC5PqPH7CVFCEISi2wLtJ4rSe+fGnhzYERoeCHCOFayZ9bn8Xui6ejiFSlz/MunA3
	 /5gRBFoa9QSFc285l3XmXoY6TNOBe5JMtsqlSW5mhO32SA8f2rl+nYkATL6Ffq3GLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=09FG4e617X3njKno3LqGVkhPOUVhMYDyl6oNqjwEyXw=;
	b=3slKeaX0n6x8kOJn/aVALH1hMCLJJldmK6t1tSaTJsOgr8wxgopmMgdvU5JWHPADD7Yc
	 VMBUK6Eb3wW3FS1lWQtDwXIFT15p4eb7kKCYnxy9sX7jQGhW9+Uf/iPAq+fQhqlIJeGqW
	 U6xr64i5sLQvb+rCKxigDwwe6P98nVZTnGsl5p2GSeypcp6mKcX5X1Ey9NUmQGsj1qnTd
	 o/P6hToRMNoQyoKE44T70JcbrAEnChg4uHEFDKyHfGiZo/6c0GMwA/bDCoIuC2k+vv2Y2
	 DGwCEzxTDEMMQYnrajW9hDtvszAJBygN1V+1yonQr0MLAg78qstULTvP8hPa2VRbSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sv4xY0mk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774F5606A31A;
	Mon, 21 Dec 2026 16:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sv4xY0mk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E331F000DA;
	Mon, 21 Dec 2026 16:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869780;
	bh=09FG4e617X3njKno3LqGVkhPOUVhMYDyl6oNqjwEyXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sv4xY0mktvzciUdgaxk+pEjG0mBCSBFyUv2xbytyMI4jUd86fUIPenE5ElU7bg5vy
	 Ra8H1vDvsrJTEQ/bHMRDzKS8DoPYeRSn11m2fLOiZSBPGj2YT44e5pAQzO4ueXBd9x
	 pMcHP7nrNZBgTZKd2yEKDA+4o/JUSVhtRl67Q7U8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 171/336] LoongArch: Probe ftop instead of eflags for LBT sigcontext access
Date: Mon, 21 Dec 2026 16:51:52 +0100
Message-ID: <20261221155107.310654652@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Haoyu Sun <shyliuli@aosc.io>

commit 68924007e279b221d3ddac98bcb55fe92b758620 upstream.

In protected_save_lbt_context() and protected_restore_lbt_context(), the
retry loop touches user memory outside lock_lbt_owner() to handle faults
(such as COW) that cannot be resolved while page faults are disabled.

Currently it probes regs[0] and eflags, but "struct lbt_context" is laid
out as:

  struct lbt_context {
      __u64 regs[4];
      __u32 eflags;
      __u32 ftop;
  };

On the save path, extframe_alloc() enforces 16-byte alignment, so eflags
and ftop stay on the same page and this cannot happen. On the restore
path (rt_sigreturn), the context comes from userspace, where a misaligned
frame could place ftop on a separate page.

Although the previous patch adds 16-byte alignment checks to reject the
misaligned frames, probing ftop instead of eflags makes the code clearer
and avoids relying implicitly on alignment to cover the end of the data
struct. Since sizeof(struct lbt_context) is much smaller than a page, so
probing regs[0] and ftop covers the entire struct.

Cc: stable@vger.kernel.org
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/signal.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -600,7 +600,7 @@ static int protected_save_lbt_context(st
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= (uint32_t *)&lbt_ctx->ftop;
 
 	err |= __put_user(LBT_CTX_MAGIC, &info->magic);
 	err |= __put_user(extctx->lbt.size, &info->size);
@@ -621,7 +621,7 @@ static int protected_save_lbt_context(st
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __put_user(0, &regs[0]) | __put_user(0, eflags);
+		err = __put_user(0, &regs[0]) | __put_user(0, ftop);
 
 		if (err)
 			return err;
@@ -637,7 +637,7 @@ static int protected_restore_lbt_context
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= (uint32_t *)&lbt_ctx->ftop;
 
 	while (1) {
 		lock_lbt_owner();
@@ -654,7 +654,7 @@ static int protected_restore_lbt_context
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __get_user(tmp, &regs[0]) | __get_user(tmp, eflags);
+		err = __get_user(tmp, &regs[0]) | __get_user(tmp, ftop);
 
 		if (err)
 			return err;


