Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433041;
	b=CaGrUHj3Q9hFZs20iEiCUEFHG6uPUdVMffZT4q1uYVAiBtsezY/GVjWELNN1ClHbW10N
	 xQsEzx6PEtkaTAAZU4aZM07S63uabxsNYb1t8L7QOHOFpfqNKjEj98BuXrkuRpLuqee35
	 nLYeWXorwVqdvLrEmV3fG/Cev6ri2zjRqb5H7wqaEYzkHTyLXHHS/oEtOWCxdO4KmGTG5
	 HDBIoGoJE2C2IkSDcuiEF04OD12lo5HDoJOkeC8ygVix43g9bnKEUKgVthZz5LrHEeQMp
	 MW6wLHfpJs7QIvV5KIj9pRVmsia83VxoIWKPVL3Is8090qviLabJjo3aEuPH3uetxow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bbu4mh5cyERlwZPRt8LM5g1fGFEfYYatUV3iJboop6Y=;
	b=T+rkdKC1ACZJXi89myZpbNIjJkt2c4lNQyV779qUVLD8a2iRwYvMHlJ7M5Ua3GGBx3Lk
	 U7d1wzVyt7VSFAIXC3lfl55oTr0Pz+PEGqaqaTIy9j/T+LLzdkNOtzqZDd0ARTpsND45/
	 k4CHB0NO59BBGUoM+N5F/GZ3D/7EFU8QVy6R7uQGH8fDcg3vtJs1gb3xXCPOSEI/e586t
	 qGFI2446b/9Lu0VEzitbtwDTPM3ykFJEXS7t1hGhsbSSv3qu8IGnuTYvWc6PtTAUgtMDI
	 6gj1HhzXxtWwdmzPNsKd3+xJufZXYxjAxki4v6QhrsD8wh7NkBaQw8uabmjMw1fq9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T5NuKrXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAF7606A322;
	Wed, 16 Dec 2026 14:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T5NuKrXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E71F1F01567;
	Wed, 16 Dec 2026 14:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433040;
	bh=bbu4mh5cyERlwZPRt8LM5g1fGFEfYYatUV3iJboop6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T5NuKrXecWG97IsPgyFDcX7ZDEAG1SurcVAyV3HPvQim4tnQN3uBm8kouGx7oGeDC
	 KeL+2ewktzkHv3hLY4yjRMg0lFPE1/FRtX7q0IZz7ToidEbc6PoNd0VqRX9zlJ4zNR
	 2uk/bKBAXazphxjjJQ8RKNvS0CFzAh51fqB7K+mw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinke Han <jinkehan@didiglobal.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0062/1124] x86/kprobes: Fix boundary check in insn_jump_into_range()
Date: Wed, 16 Dec 2026 15:36:43 +0100
Message-ID: <20261216145344.214628027@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 3f8fea52619f9..a920ecb99381d 100644
--- a/arch/x86/kernel/kprobes/opt.c
+++ b/arch/x86/kernel/kprobes/opt.c
@@ -252,7 +252,7 @@ static int insn_jump_into_range(struct insn *insn, unsigned long start, int len)
 	}
 	target = (unsigned long)insn->next_byte + insn->immediate.value;
 
-	return (start <= target && target <= start + len);
+	return (start <= target && target < start + len);
 }
 
 /* Decode whole function to ensure any instructions don't jump into target */
-- 
2.53.0



