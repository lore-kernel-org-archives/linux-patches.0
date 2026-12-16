Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442590;
	b=RL+7zB3eNjBeekQgRcEZ/IR4loN9sTRh8JEoHuUxB9uxSSHMpWedMK8ZP+GWdJE7U07h
	 cTg4QStIYNPs4mPwG37VaIHLHQ6eKBDeN4C4I0f1ikpZ53uDtdrAofnBBE9rboybK4WSK
	 lWmOREdREVfUlx4uN+8Lz/6JAniWhvA8HtJofxaooBqoAE89a8q8/njd5tnesFKlYziKs
	 r0pLh/RsCEGYlJjDYA/ujXtYvLUfNA+cGVx0lXlFWS+2vfTryHJatjmIWXLAlfW2e394d
	 2EjnUh5EBJ7eH9jfxjuJarB64WNV2ibK6T3L5shS3v7tmHEHpOyL7QBHgBaFGnsHp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fQDG989hlzTXwmDqVGl2SmLsfogNCzjzeRHUlBvzIs=;
	b=Wyuxzyg7ir93hhunvJCO+TClJgrcyOHQFXGotps9wZXpyH1qrskIE+b83WjJZAY/ADWP
	 r6lSlW1dLZGmt2AplILCTWQCWyOtvAZHhdNFhCoJeaeHDQ9HcxZUSyReDFV+cWfsxQKkm
	 bTxMuvot1Cy4tjeHvzvwFndoyDP5BmLorJP7gCSQUJxEATt1ee5rkL9J3p7sUP/2WZ8GM
	 ZJ3Lp292DhpTxkZaPQldRVavTfNF6xxAx8mNbk/ERHIjkbAs5Ai0u58UB/nYDUAR23CP4
	 XmF2Dl4q3Ua3vfr7cZHMuQ9ikEWcK8scg4M5ujw72pdznoi5jzm19yTUNc+ltbI7C/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDDTEolX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D592606A31D;
	Wed, 16 Dec 2026 17:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDDTEolX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E234B1F00936;
	Wed, 16 Dec 2026 17:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442590;
	bh=7fQDG989hlzTXwmDqVGl2SmLsfogNCzjzeRHUlBvzIs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDDTEolXQ/0XVghNwhy3RfPtmXyzedMFqSngUCZR27RVf0fB0TbGrfUMc+COFykjr
	 Et8TwmZap8rxGE4SlPPFU5wn06g+xSLp/G/xSam4CUDR71Kl6KDJy2Q9p1ttQ0YzW4
	 23uSyXo6wQ9D4Q65rnMvHgAeVfo+oI2HcAMpHBLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinke Han <jinkehan@didiglobal.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 091/631] x86/kprobes: Fix boundary check in insn_jump_into_range()
Date: Wed, 16 Dec 2026 15:44:27 +0100
Message-ID: <20261216145256.497472730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 517821b48391a..5e15c73fccb82 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -257,7 +257,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
 	}
 	target = (unsigned long)insn->next_byte + insn->immediate.value;
 
-	return (start <= target && target <= start + len);
+	return (start <= target && target < start + len);
 }
 
 /* Decode whole function to ensure any instructions don't jump into target */
-- 
2.53.0



