Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868864;
	b=tylnHI8qaMWSAcIbok2fyW9yw+iVziC4uH/QFUH6A48VU5/xX3DpEtKH18X4EPIn9QGI
	 1F+ZsLopdV2k/oxIPxjcA46iXI7naC9ht6XpNCbs6Y2mxwQKKcc8yLD7sXueArFd9f4i+
	 /hAQCmycTA4lAHcInugmQn7QqV7ZaQcOkKzdsFxcWwMJi19sJp+8pPhN8blnz9aGM5TZ8
	 g3ITxw4cjw3MTkkGiLSjDaGINTyv1Wt8SSI+rwleGxkk2b7KB7tdFwAEB7clk/nXucgYJ
	 0MMevNzTUk1yAzvrNeeLuN1CCtx0vyFKVQMTHlAbv6C9UH8aSDR95jhGy8JQCVK83dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jtbjdt6Kt2GWscWIaWC8oc1uTp9a9XYL2i+Ch3jjhYs=;
	b=b6hgouEGMOnrGdQTCvxvSlePGMlHvLcq5QuEd7yDYnZCGKL+PM+DftkSTX9J95qREwgC
	 hDz2jRsV+LPAP9yXq1SucBgPKYpil4ooOtKJ5pLp99FXv5cG8itK6aMXX+qLsAPStJ5HW
	 RJOIrG4LebBGCeebIj/hnJgmLxMU744ej+wVF4vZs556gVNPTjR++Je9+xk7e/rS6E6jp
	 5rP9LwTLE5xdyr0dcMQgvV7ISPwkC3bKAtuhzoeLgLJmc/PnyrFePEO83THgRV6N9VaDG
	 rzWEOBjJDAg7nXtnfScVKWm7NJvCvCvV+hPdBQ769ztG6WybgbMP7F3SXl/B1UpAEIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fjqN6Up7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6C0606A31A;
	Mon, 21 Dec 2026 16:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fjqN6Up7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B59E1F000DA;
	Mon, 21 Dec 2026 16:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868863;
	bh=Jtbjdt6Kt2GWscWIaWC8oc1uTp9a9XYL2i+Ch3jjhYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fjqN6Up7hcW1TVjy0lz66D6QGUMiNUnmpqmwO37G0m/IW3rbPl9TwoOHlzkuIW7Te
	 9YEsSRSD3crRXfW8nWxbXUGoNxbf72NsGUPTDqNfF+pkfPbUyO/PgsCGXcpleLqSKB
	 NnZb9PMsCIbdbA29znBow9BhYqUE3K3WXG8IJvZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 165/359] LoongArch: Probe ftop instead of eflags for LBT sigcontext access
Date: Mon, 21 Dec 2026 16:51:05 +0100
Message-ID: <20261221155109.908645865@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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


