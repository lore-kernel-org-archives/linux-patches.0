Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869758;
	b=ry58gX+WbAJ04sNXAnKBZMbDkHUKWH9nWG9n6/ESmw72TgJz8Yh9Rti/J9J4rKDsiWTn
	 qTcPf0rJ2TZJD/ZmDUGyjDiIOAsnzkiW5hnvNnRst2ZW8BwI0gcuoLa9xfDS22hnsKDSi
	 Mmsmu44yklZIXZgFhX7UzKPYcIKty+2bsdGbM/sBujyyCTswCcGlXctrhOG+0feYjtcFg
	 H0a3FPYndC3VDRrPcQOOKvyKmOR9maoDtlNKSZQ0WmuJItxfmNUfsy2FNYI0IdV+9S/aP
	 7IEDlE/eL6hOOpi2ZIAUJDVzqkkkb/AL1il33pHQEuXL22V9sROrm8aD2CMBFeCBZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869758;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+/ovUSQxPvTPE7NIqy8FCxy/Wfp44RJPotvdva2oic=;
	b=MYJ0vQhyI0yIhFYD45F0MrwwQSS5Az67rCmr25YnF55EW32dRgdTkv9E5p2g7svv0kJG
	 AwagBt4aHK5AUs2nCen7NJa2dAJS4PEt5kvz3eTLqTUQEhicVcwM+LYaOwoHR0jX+EUar
	 YgLxeUFYwzkHCw+Xio8slalUfbJNIUZeThZFKAmIsf7QkR5KAEwBn8t2FN5sYSBAFvOrg
	 7SLxr+vOkDJ2sjPd6NUpv8mpg/8OR/h0Y26pejlaUxungRWP9ntPtv623DirwyPhGCYuJ
	 iEr+1gqNF/O9eH8OhPlXN6jARhZ7g8D+1ms6VjfVjmprLUbAy7BVDpJIQvMzpVRTrEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lXV6UKBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E154A606A31A;
	Mon, 21 Dec 2026 16:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lXV6UKBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511991F000D9;
	Mon, 21 Dec 2026 16:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869757;
	bh=J+/ovUSQxPvTPE7NIqy8FCxy/Wfp44RJPotvdva2oic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lXV6UKBMi8gtotpSBsJissBEFOonGZ9hYWL1I+vrQILav2TR0Kh7WcNgvq+hDOGyO
	 5s31sKAi3PrDJhOHEKYR00Ge/nSf5qYqrMRH20bnBJwyEYA4agHlJc9mz/iZ0IiZzE
	 vmf075CJqvbXRzIS/sTp4we9aq9aVHRGmcTDCR9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanlu Li <lihanlu@loongson.cn>,
	Haoyu Sun <shyliuli@aosc.io>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 163/336] LoongArch: Enforce 16-byte alignment for rt_sigreturn() frames
Date: Mon, 21 Dec 2026 16:51:44 +0100
Message-ID: <20261221155107.128352499@linuxfoundation.org>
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


