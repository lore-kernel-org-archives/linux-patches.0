Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868856;
	b=nG1+046u9s859uFZEzvgENtIoB+QpG9eszexoUg4tsuHeAxNph+qEp5IGVgQmBudiIMU
	 s6NLQ1nQ0OjFc7c4xwsBjpboKauM1hZeHnN+lnOwCJ/Lj+AoQdQgFr408TRyVu+udoL4V
	 bYYX86Yv+Y7fHkPvgPy0NFP3AAfz/p4w6Zs6afTSBpjwM9EMjLzzF4cokFtdIe6tX5jlo
	 GBiWWx2Wd7g6wsc2VVzySfdTXYPPpzdF6K1SxNwlCUno6qaiVN0SAMQqqo93tNZ1vqpwd
	 Re8HcKEnsq5xW8VGD3v27F/kk70K953nuRezo89S2Ipj/oDDi/WsIWp/G1s67TyBT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bco3EXUvyROW75AAZDUCYsLmYb2wbU/m2wXZiaJ/zUU=;
	b=w5Nyy6CBCjJ/D82MZA48k/WSklG90GjeDSFLLxFc5DtxaHj97DrvqQR8AeE6D0/ebhtg
	 rOxI28ChI1eb3jm4O2fWLND/yi8eRCq1UzP+Iv2L3cOOfANj4wIWC+S+haqecsmXBIn4Q
	 vZPtOP089J1kcGU6sX8qp90xuLPEtUdnDYorvqsvJC7TUCN6gCQP6RH2Ud7P4/jR3kZ/X
	 JqZKePnP3HwSdiQvhbLh/9SQBmn9/FsLAGVksE0+qXbOgkHW0tPlm4aTl7ISb2kUJFQaG
	 iHRdPo4cmFEnMAOjB0yaY+p9yrfzOGfGhlb7EnTO3yf+2vjogPtqHyGC5OtPyX3qW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUIS2eEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81909606A31A;
	Mon, 21 Dec 2026 16:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUIS2eEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E576D1F000D9;
	Mon, 21 Dec 2026 16:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868856;
	bh=Bco3EXUvyROW75AAZDUCYsLmYb2wbU/m2wXZiaJ/zUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUIS2eEqoij43jDQSm8jLrCTGLlUDBVX65gKzRoZR6WXhNkfEw2tQYb3S30EDzOjf
	 3R4eB/rUK2eBeq3ASCXPKP3vAW8OVpdtOTYHJu8b2olrLzVAKw+kOGqU8LMGbzNsmO
	 s+xl8K62K7L7ocuyMgC85Lc7trU6Im6HirFkR1TE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoyu Sun <shyliuli@aosc.io>,
	Hanlu Li <lihanlu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 162/359] LoongArch: Handle faults when saving and restoring FTOP
Date: Mon, 21 Dec 2026 16:51:02 +0100
Message-ID: <20261221155109.839552547@linuxfoundation.org>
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

From: Hanlu Li <lihanlu@loongson.cn>

commit acd053391ad1e6bd87d83c61b86b390ef9deb113 upstream.

Haoyu Sun reported a kernel oops in _save_ftop_context() during signal
delivery on a Loongson-3B6000. The FTOP store to the user signal frame
runs with page faults disabled and has no exception table entry. The
corresponding load on sigreturn has the same problem.

Use the existing EX macro for both accesses so the helpers can return
-EFAULT to the signal code when the user access faults.

In a LoongArch KVM guest, a boot-time test observed -EFAULT from both
helpers. On the kernel with just this fix, all eight FTOP values were
saved and restored correctly across 64 signal deliveries.

Cc: stable@vger.kernel.org
Link: https://github.com/AOSC-Dev/aosc-os-abbs/issues/18594
Fixes: bd3c5798484a ("LoongArch: Add Loongson Binary Translation (LBT) extension support")
Reported-by: Haoyu Sun <shyliuli@aosc.io>
Signed-off-by: Hanlu Li <lihanlu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/lbt.S |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/loongarch/kernel/lbt.S
+++ b/arch/loongarch/kernel/lbt.S
@@ -118,7 +118,7 @@ EXPORT_SYMBOL_GPL(_restore_lbt_context)
  */
 SYM_FUNC_START(_save_ftop_context)
 	x86mftop	t1
-	st.w		t1, a0, 0
+	EX	st.w	t1, a0, 0
 	li.w		a0, 0			# success
 	jr		ra
 SYM_FUNC_END(_save_ftop_context)
@@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(_save_ftop_context)
  * a0: ftop
  */
 SYM_FUNC_START(_restore_ftop_context)
-	ld.w		t1, a0, 0
+	EX	ld.w	t1, a0, 0
 	andi		t1, t1, 0x7
 	la.pcrel	a0, 1f
 	alsl.d		a0, t1, a0, 3


