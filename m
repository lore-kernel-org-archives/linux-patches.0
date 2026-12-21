Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869763;
	b=ra00ttzjU0IhoiMfi7r/Bu77/EvBAknfhmsp+bNvky8wNcBha6VQNvLfUMhs2PkyZGtt
	 Owy8ft2cJ6vFTeZ++ad2i3wGRD5DQNJd9gLT1TjxjuRBnEaLUublHHZELKhSoV3D7uV3f
	 HlKWSwd/UlBf8kTh0QIGOVYJM4tb3L+IZHZsISLsfnFq09nfd9ArXzzh82acsKEly2HK3
	 yZVZtKT/OzDr299+2cioiCPhfPM2RpCO3fBySvtYW8YL+miN5nUuJtgTMucHHaGRJP9iS
	 Jw55j+dcLhP83PNdeg+5SQV1dJDPkK9rcFyjZ8mYBrisCGymt8Be2fz9Vq2n0ZGgd9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dN3nAJuE2VJYPV2u/VlT80Y+jczTsLQ0WivUDpWJepo=;
	b=GNeTEkxTX8VfeYqkvBQZb9YcYh6BXibliUbRyDtMjUzJQT09L4fdRgEV23Bn3i4+B0qu
	 KAuWOfgy5sP2lY1qTA98PCtGF+gNtfmstKuu5h957mao0eNYBgftE/Us7Yg3dpzQo1udF
	 vLKwI2LycJZzRRYqdgJZ5cPt1katsMZrga5W3KaEVHYd+77n7QaNBVdhHtRfIIlmbgVqN
	 6zbu4RklH9t6gTcLLcV00BbQAnLjspGNatqEgNMKI66tULoJoAbb5RNc8u6dLFFl0fr9x
	 ArDs79H+aII/ZHUdmE5Wlim0kDOVE20YJD5uyCVEDE6Evq763lxq8tsCEdiER4GYIgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0J9t13K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1761606A31A;
	Mon, 21 Dec 2026 16:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a0J9t13K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E82E1F000D9;
	Mon, 21 Dec 2026 16:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869762;
	bh=dN3nAJuE2VJYPV2u/VlT80Y+jczTsLQ0WivUDpWJepo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a0J9t13KLBs0A6ejkVbZ0FsXW0XR9/d5GyBnf4ngaBG37yy5myB8vwMW6APvs7d5Q
	 76XMMVmIG+jC7ttbyNuvU6jdpJMY9uz8DVLNOQ9suKCa430Oxdg0sPffX/DyCzTzGQ
	 bkkW9wsG3L2BaWPEePSwU1/8fHRquAuJsD+XtOqs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	George Guo <guodongtai@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 164/336] LoongArch: Fix breakpoint slot reusing between single-step and hbp
Date: Mon, 21 Dec 2026 16:51:45 +0100
Message-ID: <20261221155107.151595116@linuxfoundation.org>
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
@@ -1056,6 +1062,7 @@ static int set_single_step(struct task_s
 	} else {
 		int err;
 
+		bp->overflow_handler = ptrace_triggered;
 		attr = bp->attr;
 		attr.bp_addr = addr;
 


