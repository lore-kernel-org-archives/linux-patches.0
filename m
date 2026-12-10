Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913608;
	b=BV74RLRQZWhcVGp/V14QEMzgvY6P/vrDr8ETfVE//hT1QRR1pzyYDF07iU/ttVmr2lWT
	 FC+/xEcsOdqz7hO1YJQNWc1s8f7VeAm4+iA7eHg+INPWEnpV0MXnm/12qMvl2k+XASdlK
	 r8vLGxrokaWqN4F5iqvOSrLX++Wrrf9fTDptsSf6U5PjyH0Tbue/1P7Lhh+H+BGfN+SHO
	 zOeJfPF8FPin1iA638ihxBdlm6JL1jZaMPp2rA5EA2Mz9LoiZjPyN5rJ6SuSV5B1EmfOs
	 wwYMiBZqHO7j5jfTLqjGDNj4xRhkF5A2WVAFUVsioCmWnnQTJuPn8m/5W3svTKoDUGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ytL/DITTFhIG3Y/WXKqUkBw6ZJ1JKGLYbrfXnwWRhz8=;
	b=WGhTPW6NsWpj+nv8M8DGfbg85j2yAG0FzepdsO2ypCGt3PFEZzHb917NbUwwiqLRvt7X
	 BqjFNXZkTCYPOVGLYQWFinKTsjSAzmFcx0X8SO3TgCX0WdVrrMBeP/qPJEQkblT+skSH1
	 GysHt1ECX8i7rJoXgolKHVbfveVbThPTHHbcDf/ARlmHj/Oe575ImpsWLG6WAwGyyB3wS
	 dTiolISsk6tFqpZ2NvuQCDV1d89DY6pvyVc+nZ9hDc6zgIY/n9VonEEBmX+TgxsEMNnVL
	 KA8YljDuEH2msD+KF7IVYKqATAcvGoJLFUA2eTpb2Teg4SW2HbFRYJgY0CcP+z+t/Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OtloU02v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8190F606A31A;
	Thu, 10 Dec 2026 14:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OtloU02v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8391F0092B;
	Thu, 10 Dec 2026 14:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913607;
	bh=ytL/DITTFhIG3Y/WXKqUkBw6ZJ1JKGLYbrfXnwWRhz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OtloU02vTPtZ63YPOCsf0LpVXwOjK8M1ELxfRp1m1UoOOndXepsLcRSJKX7LnHCEi
	 uz1vgie5LBPpUiRO5w3CKscxcnKcJRfKrlOYv+OYafJSrcte4g6NQhqsmzUAu6p1KR
	 vilTfFckw2w8omIIdLo0FAq+08EvYLR7Vt3lhT50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Borislav Petkov <bp@alien8.de>,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 520/588] kbuild: move gccs -Wconstant-logical-operand to W=2
Date: Thu, 10 Dec 2026 14:39:52 +0100
Message-ID: <20261210134045.138194684@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Replaced the separate Kconfig probe with an inline cc-option check in the existing GCC-only warning block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 scripts/Makefile.extrawarn |    1 +
 1 file changed, 1 insertion(+)

--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -181,6 +181,7 @@ endif
 
 ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif


