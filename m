Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436709;
	b=0utHmVUEJurjJdMRpPnknus18RO+WtzNIMDpOsTlQVVolOg488aU/98uT9x9Y+o/CMA6
	 5jwv1YahnNxGHkH1mNpAGJ4oUwd3/Nmkgo0V+GdLtlyTFxVSIDALmIiRnYA2ZeqeClhnf
	 bP2ZRW2C9Ql+oNe8EU20VzGs9xbd//uWOV30gmJfFu9jfByPUlHfwANfU7V+5dLXpvMDW
	 A5EkOrUGWnAHBRxNZLcvyKug236MmcAwgt9vEcRDQgSINB1xNQh2IGuSTgjzzq1KUM7KX
	 q/SR7Bjqaz5ujT8o0sqn4iWczvQ6Jni7mEeoGOnW9Sw8e2PUvgn9DXodxiDzxExnCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=syqcgASEER0R+KdQDQhFlG8WhGsNBZfI33pq3+RZwzs=;
	b=sLoC2Rv8ifmXFYu+nyryc+2KhzAOXBtmXDMuu8931OqygrapWmd1wBqIDLjZZAO6Brhg
	 jhMlstsADDBR7vInVbW4cYNYF/xsKFMgMC7QxfJij9CHRXvPN54Ynw/qOsDLB1pXUDmyI
	 kDVTnHyGBNHLigkxU3Xx9ulua0rkDv+td+OXeaXGgoMyj1T2YMn5/Obiz3yytBX+m/SuV
	 +cxd+MLh1NC2YqHiklcBUFSMutvhqfJSdJFunFZI81O65RFQUeJhWUI5c2DgTj2TXdK0e
	 hzrJQvvOXCohI2362pLd/xeI866eY2FC9uFwDKQtZocOrib3eiJifTu7iqkHEgbKhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="FNp/lDxl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E05606A321;
	Wed, 16 Dec 2026 15:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FNp/lDxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94BE1F01562;
	Wed, 16 Dec 2026 15:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436709;
	bh=syqcgASEER0R+KdQDQhFlG8WhGsNBZfI33pq3+RZwzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FNp/lDxlZfFcQABVosTS8MdofR4vAYOl9oRdvbnlnOI2rwD+T8n68+/OGprFy4Nev
	 ngxnOZf4uwcUfEXYJWqG7FmHlOerR6sed48Gm5MNAR9luMh8znVUD976yhRGaZEccH
	 Gt2K/TQ3mqYKwY3od5pbAU14xdPPv7aYJmIyD6nc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 031/986] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Wed, 16 Dec 2026 15:38:10 +0100
Message-ID: <20261216145330.264216957@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tina Zhang <zhang_wei@open-hieco.net>

[ Upstream commit d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9 ]

The XSAVES malfunction described in AMD Erratum 1386 also affects certain
Hygon Family 18h processors. Under specific conditions, XSAVES may fail to
save XMM register state, allowing stale register values to reappear after the
state is restored.

The failure mode is documented as Erratum 1386 in "Revision Guide for AMD
Family 19h Models 00h-0Fh Processors", Publication #56683.

None of the affected processors enumerate supervisor XSAVE state components.
XSAVEC is therefore equivalent for their enabled state components and is not
affected by the erratum.

Family 18h models 00h through 06h and model 10h are affected. Other Family 18h
models contain the fix in hardware.

For the following model and stepping combinations, the minimum microcode
revisions containing the fix are:

  Model  Stepping  Microcode
  04h    0         0x9040000f
  04h    1         0x9041000f
  06h    0         0x9060000f
  06h    1         0x9061000f
  10h    0         0x91000004

These are the only known steppings for those models.

Disable XSAVES on affected processors unless a matching model and stepping
entry identifies a sufficiently recent microcode revision containing the fix.
This allows the x86 FPU code to use XSAVEC instead.

Signed-off-by: Tina Zhang <zhang_wei@open-hieco.net>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Zhen Yang <yangzhen@hygon.cn>
Tested-by: Qiming Deng <dengqiming@hygon.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261127003818.1208038-1-zhang_wei@open-hieco.net
[ sashal: Inlined the upstream helper’s check in init_hygon() just before the existing code clears the 3DNow bit. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 5526209a48fa6..881801e95e2e9 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -168,12 +169,34 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
 	set_cpu_cap(c, X86_FEATURE_VMMCALL);
 }
 
+#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) \
+	X86_MATCH_VFM_STEPS(VFM_MAKE(X86_VENDOR_HYGON, 0x18, model), \
+			    step, step, ucode)
+
+static const struct x86_cpu_id erratum_1386_microcode[] = {
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x00, 0x9040000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x01, 0x9041000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x00, 0x9060000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x01, 0x9061000f),
+	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x10, 0x00, 0x91000004),
+	{}
+};
+
 static void init_hygon(struct cpuinfo_x86 *c)
 {
 	u64 vm_cr;
 
 	early_init_hygon(c);
 
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10) &&
+	    !x86_match_min_microcode_rev(erratum_1386_microcode))
+		clear_cpu_cap(c, X86_FEATURE_XSAVES);
+
 	/*
 	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
 	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway
-- 
2.53.0



