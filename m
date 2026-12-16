Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442565;
	b=KWFrUFhHAHNbmoA1wQuqnWmOZvi73GQewIwBY56zZDHax8R3TZXh2ZRSb+II6DndjJ1r
	 KtNvrDExugfl4F15VjRZhAkglFG5vRwDfZxLAb3MtHzmI++WNgzNeLZDbXQwUkrLaN0ZE
	 FdpKkigOMVHBoUYCpWUxIw68l0E/zeHx1gN4CFbJffcvvhzNEhMsBCGXVUEnyCJtyiEqB
	 oALl0/xZ1jgIKwuQg3HG75tWAoDwEsS3V/yIh2swT3PoLYUZXdXA2caQJQQhnmkhClB5y
	 d15rW+7fy5fwZ6JHMIehvu26x23pHOx+dgSUBSzw+IR4lWv9+xtFpRil16olTtibTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d2aUbmUdMfcVV9bDNjH2C+vzCypui0OnCjT0CrGMhQY=;
	b=vuJHf4r1zNhgOg1Ru8OPihgxsiQ7FjTB6GGJzzfZatQ2vNMjRkd8ntroDFlg5YvkmDVN
	 iYNFsrCmDB0YC7g1qxWRyPNohCfD9gC6YB4HyEEWBG1x92SxFhGccIsTgxWpgdJHexq6W
	 BNRk56efoBSuEmk2UJK+U/xwAzYs6d5iNBawk4o1tyldiOPKPpXjSgR4lC1sk80UpW4yH
	 dtLB8JaVzlf31QY3ljIVAVVFZeK+06eT6HfZy2nh/GJC5LGNzkTnsUQXCtpDP5g0C40vC
	 RgoVgTN0jID4O+v5x8oZsNkkHl+4qitC6yGoIZY/DL/+TyWUcdKRSxv5mwTHnQo8/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NOLFKl64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7175606A31D;
	Wed, 16 Dec 2026 17:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NOLFKl64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046CE1F00936;
	Wed, 16 Dec 2026 17:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442565;
	bh=d2aUbmUdMfcVV9bDNjH2C+vzCypui0OnCjT0CrGMhQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NOLFKl64Fe0o/akltOeQzYGQnKnhDlFnwDvR0UR2YZnwvGzvMkyUeAI2FoNXBWzvv
	 C146QbmkIvGIIByqeARj5Vkwsdzh6A//l42gPN4AE+NguqLXHZO+gzwodBaU98fdks
	 UXj1SW1ZaSV6x+N8G0G2t16/FotIPAymGDPBHQfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Borislav Petkov <bp@alien8.de>,
	Vineet Gupta <vineet.gupta@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 033/631] kbuild: move gccs -Wconstant-logical-operand to W=2
Date: Wed, 16 Dec 2026 15:43:29 +0100
Message-ID: <20261216145254.812657629@linuxfoundation.org>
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
[ sashal: Replaced the Kconfig-generated warning flag with an inline cc-option check in the existing GCC branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 570f64e2ddf10..32cc196356349 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -194,6 +194,7 @@ ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-initializer-overrides
 else
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif
-- 
2.53.0



