Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382297;
	b=GOFPBFNzETbYbB8Rj3uEm5VdD5BmwMgQz9fT6t2kxamq8gDYZ9lEmax0wiWd6P8M1TDM
	 ru2iH077/K7JxyYOeWxmMtMuVqkjzQItFWoVwhXaqzXbsoSWegO6EvDfHa982LPfgAAtq
	 MHD/8cjocF0Sgfpua7JbH6Yqbz5HTXV2fDU23fSeOMvyS9nlTNltypN0AyHFxJRc0c/o7
	 RiZcbgyyCQwvAOgplryptsleEjO+tfblPc0UTid42gZDnSDHeoUs5gu5VVBoGBVfTYOSF
	 n+ssU9qXowTW5JmDHT41u3IV230pH5aXpZo/m+FamYXPdYgWSF2Qm3WkAcmpPb7h0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=griSrCsxgh7o1DRnJvI0GTgUC0loSlRX5Pt4dPqeoFE=;
	b=S5JQqBy7EYcP/si9JMxVeOSlROI1lHDQElcgQMe6RM1Pa+F4709090XNUNaLy6P2Hh1I
	 fLBYJ545QA7gt76idquGNFnZoRnrvdNLzFW9zXW/9OLNX3fCfSqhrMtdOxwwHPemCOuzE
	 kQb3COVy+rg/bmIlbap+8TAQL9fTSpqqcbduLdgASQpZFxfBxSONXyRFhwo5vMOG5VbEc
	 JI6JwARJjyh90I24lzcpnSC8KzV1eqByH3Tmd9NW1XrAOedpyd96nzO9bJCVCGcePonOZ
	 tZMGrcjUB5K5WM/1QmdtRr4rrgUzGLMfY9pOAjd8e0vB1eRIgMUbO1FPRJB3vcfOdmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eNYgH3B9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BECC606A322;
	Fri,  4 Dec 2026 11:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eNYgH3B9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F186A1F000CE;
	Fri,  4 Dec 2026 11:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382297;
	bh=griSrCsxgh7o1DRnJvI0GTgUC0loSlRX5Pt4dPqeoFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNYgH3B9Q3o4g+k6w4bx8yo16baStUrPQNR7lCYr2TRuN1io/KOxqLb+yGn/oww3I
	 2uVsDLLVlcBlqyAS8EuSU7Wnhq1FtGu4qphbe7cGUHxLKgIomnESwH78DjBQBgBsKV
	 8ECSS9A+TdLaTcrfw9iRXMSlli2X6ztT6Mmn/AQg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vineet Gupta <vgupta@kernel.org>
Subject: [PATCH 6.18 392/703] ARC: io: work around GCC PR127718 in __raw_write{w,l}()
Date: Fri,  4 Dec 2026 19:04:51 +0900
Message-ID: <20261204100638.262725232@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Vineet Gupta <vgupta@kernel.org>

commit 603b4fd69b4e77770761ea03451e2164186f8590 upstream.

The __raw_write{w,l}() accessors use inline asm with an "m" operand for
the store destination. GCC's ARC backend lets "m" match any legitimate
address, including the register-indexed [b,c] forms that only loads
support: stores only have [reg], [reg,s9] and [limm] addressing. With
newer GCC (late-combine in GCC 15, combine in GCC 16), a writew() with a
scaled, non-constant offset gets

	stw.as r2,[r0,r1]

which the assembler rejects:

  Error: inappropriate arguments for opcode 'stw'

With GCC 16 this breaks even hsdk_defconfig (drivers/net/pcs/
pcs-xpcs-plat.c) and axs101_defconfig. allyesconfig additionally trips
in drivers/pinctrl/renesas/pinctrl-rza2.c and drivers/video/fbdev/
s3c-fb.c.

Work around it by passing the address in a register and using a fixed
[%1] address in the asm template, so the compiler can't pick an
addressing mode that stores don't support. This is the minimal fix.
The next patch drops the inline asm altogether.

Link: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127718
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Gupta <vgupta@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arc/include/asm/io.h |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/arch/arc/include/asm/io.h
+++ b/arch/arc/include/asm/io.h
@@ -133,10 +133,14 @@ static inline void __raw_writeb(u8 b, vo
 #define __raw_writew __raw_writew
 static inline void __raw_writew(u16 s, volatile void __iomem *addr)
 {
+	/*
+	 * Not an "m" operand: GCC can pick a register-indexed address for it,
+	 * which ST doesn't support (GCC PR target/127718).
+	 */
 	__asm__ __volatile__(
-	"	stw%U1 %0, %1	\n"
+	"	stw %0, [%1]	\n"
 	:
-	: "r" (s), "m" (*(volatile u16 __force *)addr)
+	: "r" (s), "r" (addr)
 	: "memory");
 
 }
@@ -144,10 +148,11 @@ static inline void __raw_writew(u16 s, v
 #define __raw_writel __raw_writel
 static inline void __raw_writel(u32 w, volatile void __iomem *addr)
 {
+	/* See __raw_writew() above for why this doesn't use an "m" operand. */
 	__asm__ __volatile__(
-	"	st%U1 %0, %1	\n"
+	"	st %0, [%1]	\n"
 	:
-	: "r" (w), "m" (*(volatile u32 __force *)addr)
+	: "r" (w), "r" (addr)
 	: "memory");
 
 }


