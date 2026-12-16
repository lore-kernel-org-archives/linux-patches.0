Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444382;
	b=bLVhFXIvlwyLpxYFUuJjhVTweDwWCs5GkZ1hJrNKiyNEJlVBZUEhzHgzhbSzsyA+esqM
	 YnIpn8bHFJNh8oSbDMPKXPnb+6jpTeddl9AGFzLUcDZF45GstVtcdlkJMBtcZLxVSgTMd
	 meFHYBzC4JIfj7dCstm4sccbiR2jaCqMXbyoX0h99javYLGlC924qAoxE4FkLsvCOJZoL
	 bnm19gDlvqR6yfgRk6A2efG7MiIWo41Ao6EaH2I2DD+h0m6Kf1+psrwlxfcHMhCmMPVOt
	 3ZALeW5n25pM/fGirQxMtlYBcxMRE4EDZWdmjmQTzDzixYuLeVhqrJ9W6vcaAiZkTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nE/k8NOhD8U4jPfSycbFVjNvgtqCTs5T9FT4CVAHvQ0=;
	b=zGc8maFP3UEpAsrEPj4GZgS5woR/GdCQcm1UYRFZ2na7gvGxW4tPF1jolI/icgq47nLH
	 8LOzRz+psKXim/34IHKUhhBtTxToYFeD2wGf83zMYS6qkOeYdQSv6t4zDELAa9nE5GBez
	 Ez+ko+b/YQb5kuUSN35fWLkoXHp5tV/M3CTbe6w0pirdZTUG0jlo5u0mpHaK+dQoy07ro
	 2SLlg/54h+d8GItv9qUcAEJFUoHKLMU2B5ERsOBVZexNPp7pBbp+cR2Qmf/4xMcQLNFiC
	 VVFezCc6mNWvike+b3VlOORjHfVfoj3NNy22PDM9pu1q77ZiCt8RNa2rltFWVlp054g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wi5ygF1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66970606A337;
	Wed, 16 Dec 2026 18:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wi5ygF1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EC21F00936;
	Wed, 16 Dec 2026 18:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444382;
	bh=nE/k8NOhD8U4jPfSycbFVjNvgtqCTs5T9FT4CVAHvQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wi5ygF1AThzVfWrAX+nYNwqI8SwFMHt/NSWFBFAOygEr/etOm9G26d0FRqRtoEhWE
	 /TYCwew5Xm6FQqKqt/tL49C3EoRusdpFEoNv+rgmEWnufjNVlJ0fMPCMl6DpnmAMsL
	 Aw5ESJM8WCGa+2kab+W2w/hYJrDTl2ZU+3DZMEBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinke Han <jinkehan@didiglobal.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 091/540] x86/kprobes: Fix boundary check in insn_jump_into_range()
Date: Wed, 16 Dec 2026 15:45:48 +0100
Message-ID: <20261216145248.598555699@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Jinke Han <jinkehan@didiglobal.com>

[ Upstream commit 0877c04c701d93b01bcb006b5e81e11e55246e0b ]

The range checked by insn_jump_into_range() is half-open:
[start, start + len). However, the current check treats the upper
bound as inclusive, so a jump target at `probe address +
JMP32_INSN_SIZE` is incorrectly considered to jump into the
optimized region.

A valid jump target must be an instruction boundary. A target at
`probe address + JMP32_INSN_SIZE` lies just outside the overwritten
region, so allow the jmp optimization in this case.

For example, with a kprobe at queued_spin_lock_slowpath+17, the
optimized region covers queued_spin_lock_slowpath+17..+21, and the
next instruction boundary is queued_spin_lock_slowpath+22. A branch
target at queued_spin_lock_slowpath+22 is therefore outside the
half-open range [probe, probe + JMP32_INSN_SIZE).

Before this patch, the kprobe falls back to an int3 kprobe because
the boundary target is wrongly considered to be inside the range:

  0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
  0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  int3
  0xffffffff823ebe02 <queued_spin_lock_slowpath+18>:  add  %eax,(%rax)
  0xffffffff823ebe04 <queued_spin_lock_slowpath+20>:  add  %al,(%rax)
  0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax

With this patch, jump optimization can be used:

  0xffffffff823ebdff <queued_spin_lock_slowpath+15>:  xchg %ax,%ax
  0xffffffff823ebe01 <queued_spin_lock_slowpath+17>:  jmp  0xffffffffc0401000
  0xffffffff823ebe06 <queued_spin_lock_slowpath+22>:  mov  0x0(%rbp),%eax

Link: https://lore.kernel.org/r/20261204051704.GA28748%40didi-ThinkCentre-M920t-N000

Fixes: c0f7ac3a9edde ("kprobes/x86: Support kprobes jump optimization on x86")
Signed-off-by: Jinke Han <jinkehan@didiglobal.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/kprobes/opt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/kprobes/opt.c b/arch/x86/kernel/kprobes/opt.c
index 57b0037d0a996..37499ba851575 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -257,7 +257,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
 	}
 	target = (unsigned long)insn->next_byte + insn->immediate.value;
 
-	return (start <= target && target <= start + len);
+	return (start <= target && target < start + len);
 }
 
 static int insn_is_indirect_jump(struct insn *insn)
-- 
2.53.0



