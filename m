Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444350;
	b=Fiao/JLOhyIs9den+aNM6jbGGkYFMapaYckXiD/Tju5svwQv7hc2Ec760192NAct+IcE
	 d4AGZ9IZNjzRUEOp+xUfnieILuJh+Th/QtUbQtdeLKveBhHbYpapTnJcheApaMAEHL1Wp
	 UAo20r6SQl0ae+r3JNVJObNwdMd8hf6mrts3vd6Ft2BUQQLsuwMSXDCy1JI+5Egwe8dSh
	 l/MkeG0v52fLa6UtabfUsJJuv++5d4AgcnmccQGE6F2T0oTXmSWZ/OD4x7effpWy1SLk+
	 ymNxbFpzaO3mym54U//RoLIbtQw1SbRQ1eOmVePK+qTsZT4Miv109Vl7Ph+bCufvIxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xa/LA5oCn24bk3U2BRpqTwZXexPoxBa8zytdpLF3yIk=;
	b=xovx4Jw5WBznHtxSahOJZWciUwHrOgEmDvwuDPLhQuRKX/33vRd/9tB3/8lj61PxAx4+
	 intM8ALj29SWlS98V02B/aGAbaxMbiTLGDf2UNXp2CkQxeYdkBIRok2I7UfYg9GZ17VQt
	 97Lsz2eCWxIKjg3CQRxXlhglrNnW+0zWh5ZGOvk9rupncQdg+8bLPtakXPgghV1/tM33M
	 HAt+hZQpg8DoObzamApWgENKXHZCpMnwWIF1r1CqcrmmwSYeNda8wfqPWHK+fVP7g+bc7
	 mhMKXUGTuyVjx8LUNzwhD3p6tt012JJd94lZMEo05Y+ss6gHGuYsq7oTj8JCGGhbPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qgpRyMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F155D606A336;
	Wed, 16 Dec 2026 18:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qgpRyMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2AC1F00936;
	Wed, 16 Dec 2026 18:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444349;
	bh=xa/LA5oCn24bk3U2BRpqTwZXexPoxBa8zytdpLF3yIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2qgpRyMlZbSRY70Z0AADi43YXRgrPRBMEIN7CAjMms2DsYst/lyUQpOONCsh8X5nt
	 rssLcbOlbmSS7YFNZX4rWSP3pY9WlOj8iqwmkJOifoLwftj4RwX+xPWhmu8xDbE+go
	 3xzmIoeAd05hJWy/jACYOmlfhaZa11bomx14cw98=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 042/540] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed, 16 Dec 2026 15:44:59 +0100
Message-ID: <20261216145247.351921046@linuxfoundation.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

commit a041bdbe1f3a8efa8a527a89c84d3771232b4942 upstream.

None of the users of NEON intrinsics include <linux/types.h> anymore,
and so there is no longer a need to override __INT64_TYPE__ and
__UINT64_TYPE__ in order to make the definitions of int64_t and uint64_t
provided by the compiler's freestanding <stdint.h> compatible with the
kernel's. So drop the overrides.

This also means that uint64_t now matches the type that Clang uses for
64-bit quantities in the prototypes of its NEON builtins, and so the
-Wincompatible-pointer-types warnings that are currently being disabled
for all NEON intrinsics code will no longer occur. So drop the pragma
that disables them as well.

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/neon-intrinsics.h | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/neon-intrinsics.h b/arch/arm64/include/asm/neon-intrinsics.h
index 5f13505d39fc7..43cdf4d161709 100644
--- a/arch/arm64/include/asm/neon-intrinsics.h
+++ b/arch/arm64/include/asm/neon-intrinsics.h
@@ -6,23 +6,13 @@
 #ifndef __ASM_NEON_INTRINSICS_H
 #define __ASM_NEON_INTRINSICS_H
 
-#include <asm-generic/int-ll64.h>
-
 /*
- * In the kernel, u64/s64 are [un]signed long long, not [un]signed long.
- * So by redefining these macros to the former, we can force gcc-stdint.h
- * to define uint64_t / in64_t in a compatible manner.
+ * <arm_neon.h> includes <stdint.h>, which defines some C99 types differently
+ * from <linux/types.h>, so the latter must not be included into code that uses
+ * NEON intrinsics. The kernel's u8/u16/u32/u64 types can be used alongside the
+ * C99 ones, so provide those instead.
  */
-
-#ifdef __INT64_TYPE__
-#undef __INT64_TYPE__
-#define __INT64_TYPE__		long long
-#endif
-
-#ifdef __UINT64_TYPE__
-#undef __UINT64_TYPE__
-#define __UINT64_TYPE__		unsigned long long
-#endif
+#include <asm-generic/int-ll64.h>
 
 /*
  * genksyms chokes on the ARM NEON instrinsics system header, but we
@@ -33,8 +23,4 @@
 #include <arm_neon.h>
 #endif
 
-#ifdef CONFIG_CC_IS_CLANG
-#pragma clang diagnostic ignored "-Wincompatible-pointer-types"
-#endif
-
 #endif /* __ASM_NEON_INTRINSICS_H */
-- 
2.53.0



