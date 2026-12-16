Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444212;
	b=P9U2cmoe5dAwf0tkgtu+TcFvaUD3xDHavMUz4Fbq+rsIwri4KaS/JDj0812whEzacnbf
	 8NjXgbRm4IeOkfUgvW3I2v4B0IAVdI90EA9t1+2Yyu3QXNWIdR4fvJu4fcT87TwRsXbxg
	 iB2SE1nXN8lB7SUGLheJFQCP6ckubClL6yxO41k55cMAyEZvGhV1SgA9tGxsIkA6ar6sN
	 j5L8kWDJSBRdJziL5MkbjwmPsb/xtAwjYPq7ixYQeH30yA0Rlnrb51HoMrflkD2Yd+0mb
	 LRPBYVMaJeJ7p5c3h68ud7XFBYmLBjasp00INHGwniwvVd3pXg1KzabvkHmXxpuWawQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bgFL1MPwVK6c8P8h18o0lFAKtskULNvpOJwemH8e2z4=;
	b=Bz8RWL+k0QL9LV6I011o/h1hlgnaokqaK6l7Mnb9ViFJHJLr5xa/Yq4idnCMlpdxpK4Z
	 HLbjh2haGYScTijJNblbUi+24ndUsG6S798mSIKF3ul3XFCEhYsA2jnLrRlCSlCzhd7EK
	 yPofa3QjJBwSfM2fBBsuF+vXmgLAXEDoTSISnyAAnG11X4aIONUgpp/+g/mvanFi2kENq
	 2U4y8M1UjLOtFXENwy2w3iQkcGwY9x8C6tADMTDBBUEKLGh3gxMAkRGL2oPd5hyxYmye4
	 Rp4iY2CeWj5WeS20mg0piuov6qo3UcNy6c8BB6R/pnMohPASwJwfJQ7/z+4odlupzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vrT624fj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BB9606A324;
	Wed, 16 Dec 2026 18:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vrT624fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7211F00936;
	Wed, 16 Dec 2026 18:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444211;
	bh=bgFL1MPwVK6c8P8h18o0lFAKtskULNvpOJwemH8e2z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vrT624fjQuhbHxyHjaKLLIc5iq+Zw6MCxBoBk+VNjIJWS+rkocJTKS1BTEbaAQ/Qw
	 N66fuGs0+vRjvlpgjlu9/CzBbJSXTBI5x/nl6hNDyDDydZU7KSB8un/COLCqx/Q/YR
	 vISPgE4cvk9po0ajwxbTsBF3xIrv1WHlqi+Xx36Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Borislav Petkov <bp@alien8.de>,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 032/540] kbuild: move gccs -Wconstant-logical-operand to W=2
Date: Wed, 16 Dec 2026 15:44:49 +0100
Message-ID: <20261216145247.103421100@linuxfoundation.org>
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
[ sashal: Used cc-disable-warning in a GCC-only else branch of the existing W=2 check because the upstream Kbuild files are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 0971b1222e47d..7d2b6910ac0a5 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -89,6 +89,10 @@ KBUILD_CFLAGS += $(call cc-option, -Wunused-macros)
 
 KBUILD_CPPFLAGS += -DKBUILD_EXTRA_WARN2
 
+else ifdef CONFIG_CC_IS_GCC
+
+KBUILD_CFLAGS += $(call cc-disable-warning, constant-logical-operand)
+
 endif
 
 #
-- 
2.53.0



