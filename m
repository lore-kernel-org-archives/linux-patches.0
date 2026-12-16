Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442551;
	b=Kja9/SqMxZgG3bSJ/AZCE+j9v9vvt4o8pvfUNpUDFi0+78/Z/v7wZYPIuAfNQib73gzl
	 T1zDkFXWzlKhc2gG3waf1m5WM8GdF400JRtwOoBJjL6ZvWaf7OBkgTW5dOTBZGRr8U9lW
	 cT25XkTk5pJ8FVJlQ/VMNIRVJnT04/e9TiTRV5YUY5C+0z5scm3PhcOl/DpVNDXxFcJYb
	 EmqRGeieF1+f3aeNQ7jP7UHJXoaRPtntxp2ihEEKT65i1NmJ1yekWZ9QMTNqvxpKAhipy
	 jPwLkNLArk9NduwBN4D8rDMs2mfuH5MhoLp7H5Nn0A6knex/FR2r6QqeDgfwi+yhATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TTx3HF2t+p8qKIwFCkt+VfZVPgPx0MxZJjbCSlr3zII=;
	b=oxHwtVs7bh3B+NPU0mJ1QofBH537FyeUdZqXzGoZ7QR1Gxv//eY2wfdBxGlGQOjb9vsu
	 oY4FyrjAtTLDF2p9kkw9u0k/VFTPsq+gY+MI9vqY7ghU20H18hvuKRwIcBSt5VO21AQMH
	 3dhwoWo4V5tveuOpnB/QpG4euURBw/uUFGJLBPQNl68muCSoVffndYg1B+yoY5jmDH9Sn
	 5Uh13TBFDpkp35rxhhP8mQlN5Pp8i6jZY12Dj+qnZsuPV3Hd8ZTiR9PtAcZLX42vPwkuW
	 zyjKtnbmXBdqhePTyEuEt5+g8lSXhrQd3Pig1caP2L0m/yiLUMKcZSrRC2nUFdZdNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OBWI5h8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F68606A320;
	Wed, 16 Dec 2026 17:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OBWI5h8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242021F00936;
	Wed, 16 Dec 2026 17:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442551;
	bh=TTx3HF2t+p8qKIwFCkt+VfZVPgPx0MxZJjbCSlr3zII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OBWI5h8lrpJxic++SHoj1rK9xo8Eso+QHR06bcdnoPQuNlvMEoOyj6gS6XQEdjkIb
	 NxmVIJ2ggpruAKKfCEaa5rFBqyEwp3Nh8uSW4r0CQACjFPTYsssfteGEKAyJcZFC6Y
	 P+Onxa9FnQkiv3kpxjvuAPCudAfw0LM6zPxymrGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 038/631] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed, 16 Dec 2026 15:43:34 +0100
Message-ID: <20261216145254.949748709@linuxfoundation.org>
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



