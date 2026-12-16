Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440385;
	b=GNwxNvDiG0Ff6vyZ4Laxt5lOJoXRsvO0uJY7+jMZ5zOZVvMQ9Eactbf0evfjta2eZC79
	 fR4cNfKl2kKl5YYkDVLGASkDJvnqc97fJP1YkAoVn+svg+l+rKxnE8M9wHwCFY9JraAEV
	 Fa6TxyxG3jaDh4zIp0O6Zvotm53rGx5/UB/gY2cNoWIP7xD6uf1QB9BV0STCxE1dSCJzq
	 ExxN6wh7CYdmnpWfm7nbuxN0lC/51WBykPcn04qOdYn+1/nrNNKRSaN4L9S9qtSae5w6W
	 CZbeTSeu5SwvFh8QmbP0Xo/h7AtHqvoC/V9zGszjCYBgWx7AKFNaqD8eoV78mXGqqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gpEI+eL08BPbzXC27xNani79CQzjFkTfIycLj6AJJg=;
	b=2IGY6fTrf2cKakj2vx725rjzs4zUlxBNssSoBMwmp/ddiDYew7c1+n+gZEogOGiEQAGw
	 sE3JIVHgYVHKTyPSrRB1gDQyKUiY9ouPd1cSuINSur4l1Z11En+L3hdS0gmePgu/HXa/z
	 5Q3OawsuSPjTUnnLYd5+6UOO/Qqdz/Np97kGyMntE7k0QCSOFJk8GrOIGc+CRsRW8S6AL
	 5aup9EbEoxanwQp0H7ByDxvq674iye43BwNl6iXAxvhWJd3Xqgb9bg+LjSlinE1OFseEC
	 X9H5Tl1qBZZy2sBU2FrobPonsDulvq2z1GiVXZjILC0SF4guXFMsboIEP4MRQ1pB+AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U0abNXDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37774606A31D;
	Wed, 16 Dec 2026 16:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U0abNXDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A3B1F01562;
	Wed, 16 Dec 2026 16:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440385;
	bh=1gpEI+eL08BPbzXC27xNani79CQzjFkTfIycLj6AJJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U0abNXDTCVX8AQD1THWFsqIdI4cK8O1xqpSmaY81yp7Rus3LkeY9WLt5nZeym76nO
	 +3aW3es1lNZqcVJx12+SqYp4OHQ+bDYTK9INdokN2iKaf+5JgweTAyh+LptAacCuSX
	 nhiwLACWVM8BkzjPa0dc6HZhzf5h/i4roXmECGOs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 048/747] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed, 16 Dec 2026 15:41:58 +0100
Message-ID: <20261216145306.857537094@linuxfoundation.org>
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



