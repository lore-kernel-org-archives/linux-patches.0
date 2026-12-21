Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869750;
	b=l+lE4eQ729sXr9RmAILKP7i2ONjTJesNC7GXkZnFnJ1fZGNcVGEfPP2Yy9aFTbKejVij
	 vQb1Gut3LZNbnsHTmdIA7PFE2JhMBsCOqRuoMmwcaH55x7A8VhrXOaxyJP/azhHd6kkob
	 eRgR38Fpr95pqPWR0Yy8DK2PIbd03DJhE3iuEfMdy8j91AA2HnV5annBBPKZOUCHlQk8y
	 tpblfbv8by0dTrC4eGWLGFYBgoLwXQK8KBlWiPkMvgCwSyGuTd+XffduuxQYQDdMsNzXu
	 n/fsvzhPl5dC0+j1t5v5ylhD90igfforufvt68airtmnXuSZAe8qFj4Xt/1zGwvXczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ps9RfRrgSvCZkNHjNtnvFYJ3H+0/ZCLAt9knTLrBa0U=;
	b=uuJJufSupeqms7qF7lYjU/OprpB14Xv7R3obVmDVaWd4OEkguaJmE9k6iT4tv3eIy4QZ
	 Vu5b5/OK+XMPzpKePRQLzVsgEzdEVVZ3/TI+MfEqc97uhtqH3+APLf/ZijtlXZbuHZnD+
	 wioyYWJQ8BqoDrjUljT0vvdTdpQYGnMMAlRreKaWfJteRSDU3HZbldHHhE6Fu16rXF17F
	 fgJpVCL3WgLqfLekOtgxMGMpDd+aezi5eNWO2NY8wkWrMBfRIB26PkG+dQKkzPl3rGpOy
	 n8R2bxKe61CS6Pzqj0j/bKQxmMnM0MfPKSoGO+jRTO8GU0n0Q3cueAFiy8FJBZs52qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N80BgLCQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E95D606A31A;
	Mon, 21 Dec 2026 16:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N80BgLCQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04DC1F000D9;
	Mon, 21 Dec 2026 16:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869750;
	bh=Ps9RfRrgSvCZkNHjNtnvFYJ3H+0/ZCLAt9knTLrBa0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N80BgLCQwVIG4Bpx2oIs/u73nj9XnQmzG6v1SlQpfDH9b2AzCi+DCOUFdITCUnQE+
	 YahZDY5TkuKlju0Nx/DrjwZH3FvrGhu0ZADhsw5c1W8EzOZfpqIb2On6S0QLgj8qBI
	 K7vCpgIdtd4wxduhP/UXEJKD5WxPaKHSg89cqTuE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 160/336] LoongArch: Avoid livelock when saving sctx_info in signal frame
Date: Mon, 21 Dec 2026 16:51:41 +0100
Message-ID: <20261221155107.060649107@linuxfoundation.org>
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

commit 9c21493c183c3a7c948024ef34e64e29a2257157 upstream.

In a LoongArch signal frame, each optional extended context (FPU, LSX,
LASX, and LBT) is laid out with a 16-byte sctx_info header immediately
preceding the context body:

 struct extended_context {
   struct sctx_info info;
   struct {fpu,lsx,lasx,lbt}_context ctx;
 }

Currently, protected_save_{fpu,lsx,lasx,lbt}_context() write info->magic
and info->size inside the while (1) retry loop, after unlocking FPU/LBT
ownership. When a page boundary falls between info and ctx, with info
on an unwritable page and ctx on a writable page, saving ctx succeeds,
__put_user() to info->magic fails with -EFAULT, and then the retry path
only probes ctx on the writable page. That probe succeeds and resets err
to 0, causing an infinite livelock in kernel mode.

While one could also touch info in the retry path, the retry loop only
exists because saving the hardware context runs inside lock_{fpu,lbt}
_owner() with page faults disabled, so resolvable page faults such as
COW cannot be handled inline. Writing sctx_info, however, runs with page
faults enabled: all resolvable page faults are handled transparently by
do_page_fault(), so an -EFAULT here is already unrecoverable and should
never be retried. Move the __put_user() calls for info->magic and info->
size before the while (1) loop and return immediately on error.

Found with a signal frame page-boundary scanner while investigating
related LBT signal frame fault-handling issues:

https://lore.kernel.org/loongarch/20261129122728.48472-1-shyliuli@aosc.io/

Cc: stable@vger.kernel.org
Fixes: b74baf4ad05b ("LoongArch: Add signal handling support")
Fixes: 616500232e63 ("LoongArch: Add vector extensions support")
Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/signal.c |   36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -373,6 +373,11 @@ static int protected_save_fpu_context(st
 	uint64_t __user *fcc	= &fpu_ctx->fcc;
 	uint32_t __user *fcsr	= &fpu_ctx->fcsr;
 
+	err |= __put_user(FPU_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->fpu.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_fpu_owner())
@@ -380,10 +385,6 @@ static int protected_save_fpu_context(st
 		else
 			err = copy_fpu_to_sigcontext(fpu_ctx);
 		unlock_fpu_owner();
-
-		err |= __put_user(FPU_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->fpu.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the FPU context and try again */
@@ -442,6 +443,11 @@ static int protected_save_lsx_context(st
 	uint64_t __user *fcc	= &lsx_ctx->fcc;
 	uint32_t __user *fcsr	= &lsx_ctx->fcsr;
 
+	err |= __put_user(LSX_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lsx.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_lsx_enabled())
@@ -452,10 +458,6 @@ static int protected_save_lsx_context(st
 			err = copy_lsx_to_sigcontext(lsx_ctx);
 		}
 		unlock_fpu_owner();
-
-		err |= __put_user(LSX_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lsx.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LSX context and try again */
@@ -518,6 +520,11 @@ static int protected_save_lasx_context(s
 	uint64_t __user *fcc	= &lasx_ctx->fcc;
 	uint32_t __user *fcsr	= &lasx_ctx->fcsr;
 
+	err |= __put_user(LASX_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lasx.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_lasx_enabled())
@@ -530,10 +537,6 @@ static int protected_save_lasx_context(s
 			err = copy_lasx_to_sigcontext(lasx_ctx);
 		}
 		unlock_fpu_owner();
-
-		err |= __put_user(LASX_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lasx.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LASX context and try again */
@@ -599,6 +602,11 @@ static int protected_save_lbt_context(st
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
 	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
 
+	err |= __put_user(LBT_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lbt.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_lbt_owner();
 		if (is_lbt_owner())
@@ -610,10 +618,6 @@ static int protected_save_lbt_context(st
 		else
 			err |= copy_ftop_to_sigcontext(lbt_ctx);
 		unlock_lbt_owner();
-
-		err |= __put_user(LBT_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lbt.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */


