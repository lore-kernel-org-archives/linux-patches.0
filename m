Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436674;
	b=p+7/Wlk2l1rjt1/ZEdIfcfaL+qnDBNRyxgeBSTIhkPv1LxICIjIw9gkTmUeV7r6dJEXR
	 NMMSAOOdgEnbqulOeZ1fUuBwKU8sGT4VQBBWy9eaxiCI+la/vzJoDPlYStWW0WRbEljVn
	 nV89202wLaj3Tmg13rFyQMHlUVhXIrrqEJYOXiqiEF7uCQXK8PrG8tzqgLNEANAqwbr9e
	 NU7QaF1FV5GzCBUVeBZwUtGxxtKuMzs4hv8W8rviZtTypmiAioOR8f1ZxFux2ZbzOE/a+
	 XzxkFrU99J712MoumwpWVVjqLnr9wXmq1f7+Bs89Q1pNneKiOtqfxqeeeR453DCAStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OwFTyah9PebhCdmOvO3TGGO7HcucJgta4/DlVNMHvWA=;
	b=kpQeBz9qnvwow9bR/HEhyZ4htiirzGjI5/YHehCejCCAY8FhW1W3c6N3RYsW5FEJzVHO
	 iJQhm9nyHFHyvaK5d+jTk4+htmi95DhEcit6wu8YE24aEawSSZjNsr4T4/0cA/2H9hze+
	 vVBZB+waCz5/Fu3bdY2gMwAHS5Gf94vRvBXFSlA40glepPPBQ5rujJp21w0eJqm0gUq1Z
	 KgPNjREevwc+IqzQnHc3X++wdy1raJOWyqFoe+R6XYX0DplnFzxExEjhkdqgbxzDXtjYh
	 TG+mEIOPire+04hHb/WcTeENb9yISVRdiuWFAIkGV6FzqjDGRp0QYxxrW4Wi5qWXcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsyrmC3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BEA606A31D;
	Wed, 16 Dec 2026 15:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsyrmC3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A71C31F00936;
	Wed, 16 Dec 2026 15:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436674;
	bh=OwFTyah9PebhCdmOvO3TGGO7HcucJgta4/DlVNMHvWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsyrmC3KyT906wSpe4IFwqGs/a3a0NKHKljxy1qlU83OVu3h+/M0KjdqE3Z63wOxD
	 X9yjgFPx7u+UM1xwcUc7TPfCWfWfeJ0hEUAFrbkIvzsfHFNZM/0+AnFjZHmEaBEq7Q
	 QGrb0O9O2P3JYOZC1s8df/lvkVTl+K07/6Lv1/wc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 007/986] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed, 16 Dec 2026 15:37:46 +0100
Message-ID: <20261216145329.547068691@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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



