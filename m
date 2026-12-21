Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868841;
	b=tBhMdZIGmYVf8SacRnAt6841tJQgn/AfmwhmVm9ctqOLF4NJZMoIDOcEsBWwF7+1TLYc
	 s4iadllpOyneegSYM6S9JUxC+kIa5qIk2yiI/DwiiWNfugbRbgJOh1ABNq51nWfSzfh2E
	 3sZa9HCi6/t0FePsow7indqO9UJ3mu6dO+m6jDZzFlvcYH/gY0MRTWoM+7kFvtmvzZCfG
	 YkYfGh4DiW9yRcm0GteVUKN86N+8f1225V9Ep0Bgo9E/ctvIoW02S6HOfZOth6aYjmmaw
	 kTdPuZ/1Qybo1OW7uzbNeppWsnO28/yulAmLx0KEpy142N6XScUO8y2uPexHDNtXNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3A6pgQn54Od8FW2JgN/e5nWIjxNRgh8615osT4aldXY=;
	b=z+Bv6OQNl44w2LWSXBe85DdLa6cK7pQ+uHeiT8+xlFNVOX0647YGlcRauPrGa+4utou8
	 WwOMRiwwXhGvvDlz1s/1WAqr/rCDCLPyLm5roqxYBBEhdSfjswlCe8bkWl/mHCQBaW9/0
	 lTNfsRucOd2kwmR3Fktrd0daDhiH5nAAiJ5qqwd16qL2EkVrKD0o68YaJyHN0W79Xote+
	 P8Hsm1Ri81DTnsOhEJaWp3/pDPrXTOqYUXeDHlyHCR7r/xKQGvHcIC16vn7rIf9pc0u+R
	 TPf77IMlkGGatv5IX+dMayIQ1bAI6104rJWDzhBGOZ6cis1wA/eCOpfPv68hcc9qMpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+7kJPz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF137606A338;
	Mon, 21 Dec 2026 16:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+7kJPz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19DF1F000DC;
	Mon, 21 Dec 2026 16:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868841;
	bh=3A6pgQn54Od8FW2JgN/e5nWIjxNRgh8615osT4aldXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0+7kJPz9J6hkFLXF4FR7D/gWxACNK0TsFdA+IYVk99pdCTrtZEUnWySceguFtHy91
	 YR+pnTQ2QTSeMxe0t5fqAwGWUJK5eq/Rr8T4nKcg+S3ax9u+8sIXwaKbobnJFUurRK
	 aGGH6lEWgrrhq4sGjxFqKE+ngXhYFxj0xp0lbUL4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	George Guo <guodongtai@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 157/359] LoongArch: Fix breakpoint slot reusing between single-step and hbp
Date: Mon, 21 Dec 2026 16:50:57 +0100
Message-ID: <20261221155109.725104322@linuxfoundation.org>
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

From: Tiezhu Yang <yangtiezhu@loongson.cn>

commit 1b8c296c50fe3ede86f8ca1d49022b1864be577d upstream.

On LoongArch, ptrace single-step and user hardware breakpoint slot 0
share the same perf_event slot (thread->hbp_break[0]).

If a debugger single-steps first, set_single_step() creates the event
with ptrace_triggered() as its overflow handler and sets the address
mask to "TASK_SIZE - 1".

When the debugger subsequently sets a hardware breakpoint in slot 0
via PTRACE_SETREGSET (NT_LOONGARCH_HW_BREAK), the existing event is
reused without updating overflow_handler to ptrace_hbptriggered() or
resetting the mask. As a result, hitting the breakpoint later will
not deliver SIGTRAP with TRAP_HWBKPT, and the address match range is
broken. Reset overflow_handler to ptrace_hbptriggered() and clear the
address mask to 0 when reusing the slot for a hardware breakpoint.

When switching back from a hardware breakpoint to single-step, only
restore overflow_handler to ptrace_triggered() in set_single_step()
(the address mask is already set to "TASK_SIZE - 1" after calling
modify_user_hw_breakpoint()).

Cc: stable@vger.kernel.org
Fixes: 424421a7f34c ("LoongArch: ptrace: Add hardware single step support")
Suggested-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/ptrace.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/arch/loongarch/kernel/ptrace.c
+++ b/arch/loongarch/kernel/ptrace.c
@@ -535,6 +535,12 @@ static struct perf_event *ptrace_hbp_get
 
 	if (!bp)
 		bp = ptrace_hbp_create(note_type, tsk, idx);
+	else {
+		if (!IS_ERR(bp) && bp->overflow_handler != ptrace_hbptriggered) {
+			bp->overflow_handler = ptrace_hbptriggered;
+			counter_arch_bp(bp)->mask = 0;
+		}
+	}
 
 	return bp;
 }
@@ -1061,6 +1067,7 @@ static int set_single_step(struct task_s
 	} else {
 		int err;
 
+		bp->overflow_handler = ptrace_triggered;
 		attr = bp->attr;
 		attr.bp_addr = addr;
 


