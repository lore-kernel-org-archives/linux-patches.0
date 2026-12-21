Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868839;
	b=UKWByJV9fhNL7vGoi7+KR+GDDfTS86D7tMCh6uLIc6JH6lestqBLfU8hr7rMyR3zBZhh
	 N/Liqbdy8EqErouQvWjDqM4JmnJWS7rJCoAbxzJ5MpJqDxzyRIE1xOFD5/FPYlObBadf7
	 Zxt8VxJysHbI4syeXuHc5RYQLX32vIt6PabJgnlH/JsdjKK+rTSJpHtRmWSlWJatgjIoC
	 cimNFDnUkCHN6d2a4sl2BoZXovuMGazWyXuukxC0Id/rZhm55OaVeMhIDDw2J6LprvFei
	 Fed9vtCfS4VgzGVrf6QjGRZyiTQhFO3ulxGULqFdjTDdYLVLPSBPLAN/1m/8Zmj1z0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0kI6aIa12JdHfv4mEbEqQCrkTb8AWAS7GLOgYm2M300=;
	b=zO7H1nnP7Kjzr+ipjgxnp2BErRL/GOPDt+s07JavTaemFudw00eOSKvFrrY1q3X1HOYi
	 mOIjEbRxh7n9CWqy/GqnVhyZaTz5sUJcgfAQRAiV59oefKJo1obxcP5iyS5xT16IRJamk
	 qfkzKJQ/KJnu4i2zkQk5d1Bo7vamtfNDJIYdEQul+bmE30PpjSjJmnwNW5DnxLi4dg8FI
	 JmZXt+IgOKGEQOYnft+E2ANzUIU5DLh3JPBsZxq3FTWgLGmi9eUQSXn+sl3xZjhnU7DfJ
	 wr0TwKh4se1BxSwMh0xYzHPMxF05DvEpuODxo35cLD+yaM/evaVoMdIharHTBGihkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAs18fVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B6C606A31A;
	Mon, 21 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dAs18fVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0111F000D9;
	Mon, 21 Dec 2026 16:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868838;
	bh=0kI6aIa12JdHfv4mEbEqQCrkTb8AWAS7GLOgYm2M300=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAs18fVWs5/p1ZJxpwTXlx/eXnbJqPPEPU2xFOfvnbPUHVbYgATyHcCxDqD2TbHZg
	 iX2CjwlSAsoywMPsWvs07KDVpCvnVRlowY/ag1h8IGgxdRKoXdpwMoc5A8IfCLFZbG
	 xpT8plcmpSHd35TWFciAvRDQXttsS+r7nIsrKWkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanlu Li <lihanlu@loongson.cn>,
	Haoyu Sun <shyliuli@aosc.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 156/359] LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
Date: Mon, 21 Dec 2026 16:50:56 +0100
Message-ID: <20261221155109.702735227@linuxfoundation.org>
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

commit 5953ccb509c0118d78de4b41bd9f260964a8d698 upstream.

On LoongArch, get_sigframe() and extframe_alloc() align the rt_sigframe
and sctx_info records to 16 bytes, but the rt_sigreturn() path does not
check this alignment. However, the retry touch logic such as in function
protected_restore_lbt_context() relies on this assumption, allowing
userspace to craft a misaligned signal context and trigger a soft lockup
in the kernel.

Follow arm64's approach and reject misaligned frames early with SIGSEGV:
check "IS_ALIGNED(regs->regs[3], 16)" in rt_sigreturn() and "IS_ALIGNED
((unsigned long)info, 16)" for every record in parse_extcontext().

Cc: stable@vger.kernel.org
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Suggested-by: Hanlu Li <lihanlu@loongson.cn>
Signed-off-by: Haoyu Sun <shyliuli@aosc.io>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/signal.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -704,6 +704,9 @@ static int parse_extcontext(struct sigco
 	struct sctx_info __user *info = (struct sctx_info __user *)&sc->sc_extcontext;
 
 	while(1) {
+		if (!IS_ALIGNED((unsigned long)info, 16))
+			goto invalid;
+
 		err |= __get_user(magic, &info->magic);
 		err |= __get_user(size, &info->size);
 		if (err)
@@ -911,6 +914,11 @@ SYSCALL_DEFINE0(rt_sigreturn)
 	struct rt_sigframe __user *frame;
 
 	regs = current_pt_regs();
+
+	/* Signal frames are 16-byte aligned by get_sigframe(). */
+	if (!IS_ALIGNED(regs->regs[3], 16))
+		goto badframe;
+
 	frame = (struct rt_sigframe __user *)regs->regs[3];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;


