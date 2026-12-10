Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911314;
	b=Vur1Vrod4ZWeJnCR1q2CzBD4uzGSid+zDYcLGzRbWzS3divjbHCLZc05VGuVeCpWOdDw
	 n3iM8ZB6uN45ZnMQC0TLKW9IOk3naEz22htvGb30M9lk8dS/sEVhXtDenica5yAbaqLQy
	 cByKdTWrfosRZQ7jFZAS61HXTdsa4zXASw18KZ+r7xLWNZbWeCYpLLY+fu+McjUn/1gfU
	 jXNRJ0FB8vFEpNNPf385vB3B++AFp9bjQZ2UPR72aKHW1xasTIQmsHiGRC9tPoPm5RH8C
	 Q+ElX0wZMINcV9nBFf+IsvIpGl+8qZOxuEqW0sQYcT6tsA+EWkiTlnwNMPHlYKh2ocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/XRM5OUvlkjQySFOGIf2XaCkL/+MYdZzT24honwo+pw=;
	b=1UKcg5vesOucdP8sf8Ghv8OGqs3IdDbAdmdmMzcvwNod0Nk/TORsLx/IBMdgeifewbbK
	 B7pMKLSPPbV32UXVPEpV3fhs5IPmFsew4bTTVVoAsnKWHd6Dqu8LFbETBcXfwwggPrt5L
	 Ewk9qNu+xaOiSFhpMsuT8UhfZTrxC9jKc2NO3DXjzFYy5L0kzawdkVk5G8Cmwk7UhaE2G
	 0A9cN//P3zxP7jeoZpLwshMRulek6b++NtOED/3qnWkUUf8JR+GwQ4sVUC6PFvpEa9U1d
	 7JqqPpsupOJ1BKObJZnKUxjXqLV26BDdMRNbyILoXKD6u3jKOQn3fvSJpfd5eLZpzew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Z/CDZ56b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887E4606A330;
	Thu, 10 Dec 2026 14:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z/CDZ56b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFC01F00A04;
	Thu, 10 Dec 2026 14:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911314;
	bh=/XRM5OUvlkjQySFOGIf2XaCkL/+MYdZzT24honwo+pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/CDZ56bsbVvbXc3zJUu6u9mK+Cscpt1kMq4PFme0E+st7qcEaWhnQveMfK0j+cTf
	 6edFiG5QOGabUcTOzguKWxW5/mWI/yBBUtoht+7nKZQ9+zKWpF9G+49UyGr7IvoeLr
	 28gV8aXawf+/zXqhhsCvMWD2VLImPIpnmJ3l9YCo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Borislav Petkov <bp@alien8.de>,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 423/509] kbuild: move gccs -Wconstant-logical-operand to W=2
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-ID: <20261210134034.592036995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Vineet Gupta <vineet.gupta@linux.dev>

[ Upstream commit 4d8996081dd19c177c44a83e74715ddf220e3452 ]

GCC 17 adds -Wconstant-logical-operand to -Wall. It warns when an operand
of && or || folds to a constant other than 0 or 1. Unlike clang's version,
it also checks constant left operands and operators that come from a
macro expansion. With CONFIG_WERROR=y, an x86 defconfig build fails in
prepare0:

  arch/x86/include/asm/cpufeature.h:72:36: error: use of logical '&&' with constant operand '4194304' [-Werror=constant-logical-operand]

The warning is meant to catch && written for &. Kernel history has no
such catch. Of the 13 earlier kernel fixes for clang's version, only
commit dd7fe5d9fd6a ("rtc: max31335: Fix comparison in
max31335_volatile_reg()") fixed a bug that the warning found. Commit
394b52462020 ("drm/i915/gem: fix bitwise and logical AND mixup") fixed a
& written for &&, which the warning cannot see. The other fixes rewrote
correct code. In GCC's own tree, the warning found two sites since it
was added, and both were false positives.

Disable the warning for GCC unless W=2 is given. Keep clang's version,
which skips macros and constant left operands.

Suggested-by: Borislav Petkov <bp@alien8.de>
Link: https://lore.kernel.org/all/20261104160722.1637541-1-vineet.gupta@linux.dev/
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Cc: stable@vger.kernel.org
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Link: https://patch.msgid.link/20261105175748.3057520-1-vineet.gupta@linux.dev
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
[ sashal: Replaced the Kconfig check for -Wconstant-logical-operand with a cc-option probe in the existing GCC-only Makefile block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 scripts/Makefile.warn |    1 +
 1 file changed, 1 insertion(+)

--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -167,6 +167,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif


