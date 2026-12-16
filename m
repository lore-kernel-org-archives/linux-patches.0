Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440347;
	b=WR5JUWYtT+SlB1iZmOev4qaGhgM/+Uxkx5OiIksNBXMZC5W7fspqJzvLMPlvrh+5Lr2p
	 18uz2rCc6YDPbhI6/p5sUiBAn9mc6BO4m6UN24yrCGn8yvHi05255/EtvKrp3JtG2AKuu
	 t9m8zYhDOE5y+Zudf6H2veSHKwXyRuBI4liz6/JOk9jSulsCvLKjUcyTrg/mq8mUp+1mD
	 HVMAWZWT1VQsSRTHIh4rgpV1tCW7qaproW+nFv5bxNeQHXp+y4hBs0jCHzJXCIIWRwrwQ
	 QYcDkA5bYzYXIMFbzYqCHgGReQICrhpEyCoBBCZvlhuEK9EO8NgMYsaSfkcc2eQQNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibTRXA2p32koiJ68JKX/heSnHDDR7dWKyHTvo+mKwzs=;
	b=f0mHXJBIen0cgkKpxKNg3CPV7/Jl00WD1K7qzhNofuNa0G59ZF8eoKY7YItz9375civP
	 ysJpRGnqe+kC0RlqKW6ASLz0BIfpuPttdXif43+fFRTOIO6N61d3TCsr2CjShgRiWRCll
	 ThuKXekcEtoSN0MLMVFyANUdd9t+cCIVzSBPHdRcafOv452yYGahndqBDM/f1gBliwgT1
	 ghhuOjM61acjmNscS/znHwhwFdmQ40jYmehCrbuzQ00nlwW5a1Y4ojMwNbV8H0sluB2dc
	 +T2SLuPvmGhBspA7tvUj+0HYFXWoSw7TUj0FETAsWF8D1NcoppvVCNXZtAXxyfu9kRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eejg0MYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7782F606A31D;
	Wed, 16 Dec 2026 16:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eejg0MYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7602A1F01562;
	Wed, 16 Dec 2026 16:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440347;
	bh=ibTRXA2p32koiJ68JKX/heSnHDDR7dWKyHTvo+mKwzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eejg0MYCCg5Ilg0sTc5BhowRnTLSII4kiAn7Kfmqbo2EkqspfHmG3wG5KFJJZn1Xf
	 rPYybwcn/ykAEJhWN+9YV6Aa9wJEx9OzkXtgwkEvfbHRF0F8dLocfbNTamBUWJog/F
	 gyFK+jXA4zu5Jh7yZ/uk94uz2blrat7LsWhCy7v4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Borislav Petkov <bp@alien8.de>,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 036/747] kbuild: move gccs -Wconstant-logical-operand to W=2
Date: Wed, 16 Dec 2026 15:41:46 +0100
Message-ID: <20261216145306.525050693@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced the Kconfig flag lookup with a direct cc-option check in the extra-warning Makefile. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 5652d90352320..f1cd2f4292dbb 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -181,6 +181,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif
-- 
2.53.0



