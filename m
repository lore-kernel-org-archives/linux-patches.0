Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444323;
	b=n7kuxxPQqOb+wv35WfD0qpirlNnG7+MGFv+MBhd4wBbiB5QMW7pbzi1/3VQpJQbZDH72
	 MRqTNyJTpwOK8jkHEsTycG495bBApN8j+oN86lguA5LVlrfJoZNtk7I3/fH7RG3M8N0Gg
	 gmmg8w/I456M+QEibVf+TNZFG5EgKo9ZH7WCsy3iPUf5HSjjfEOo5MwCRNuN9qXn2dpdQ
	 ki1BPfnzZzFDeNyX6pre3NCIqRqBcwtwhi+huCXpJa9SZOFlT1LdVftXKwbNw+lquW0so
	 8G8ARs+gmfZdymXB0I1UNp6oXuJ3MuYrnkUFGV6EsdxTCHyEGqpyR/A3LcVBdpuR4qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnMCJ2pChxYGYTqa4EnvSGSzpoKWVjyNgHPN28MloCQ=;
	b=DhoIS7z0QUk+ex5YPOA45trxaG+FEFcFy34VRI2E6JqmfE4aW1i7yB770LBCYtffwIqG
	 jD8w9Opo/S5AoqSHksJ9JR4WhOIwsxFQypDPjqAn0RvPiu5TRLlSmZN3w3HoOOWiayJEA
	 27Ekx02ju2CcV0P8uDOrEVf7TGgDE0BVrWnns0X9S12/kl2imrrAsPpObWPKZ8EWtsA68
	 4rA+uuepJ7f69nmxAbkgIeN/bOkpr7/dvCi2LHKJEoQodjQsTto6BAwfeyrAyEAHs929H
	 mjgA0rUkN/GqgK1aCImihavMhOlCIppXDpP50x1kEkDPlVAkStSukZFqkKDzGsDohkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NJM8gFLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA58B606A688;
	Wed, 16 Dec 2026 18:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NJM8gFLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CC2D1F00936;
	Wed, 16 Dec 2026 18:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444323;
	bh=MnMCJ2pChxYGYTqa4EnvSGSzpoKWVjyNgHPN28MloCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJM8gFLD9ixlShELx9Xw9pdHj9Dx9aiROWfhz5spjJf4K4/khkEBn3EtVQ/V/tNvg
	 ukF41ORhJ3IwMEeb05UJYVRdTtVrwUeOAi2kRVQ5xzAe70QZ+7vnWekjYGsm+q/1t3
	 xJZlbnUPQhdZLITtvP9wAuC3FrNEntU0QRYU5n0w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 071/540] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Wed, 16 Dec 2026 15:45:28 +0100
Message-ID: <20261216145248.080242092@linuxfoundation.org>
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
[ sashal: Inlined the microcode check in init_hygon() using x86_cpu_has_min_microcode_rev() with explicitly initialized x86_cpu_desc entries. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 3b8aeccdbc9d5..05cc006b9cab3 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -9,6 +9,7 @@
 #include <linux/io.h>
 
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
 #include <asm/cacheinfo.h>
@@ -294,10 +295,36 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
 	hygon_get_topology_early(c);
 }
 
+#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) {	\
+	.x86_family		= 0x18,				\
+	.x86_vendor		= X86_VENDOR_HYGON,		\
+	.x86_model		= (model),			\
+	.x86_stepping		= (step),			\
+	.x86_microcode_rev	= (ucode),			\
+}
+
+static const struct x86_cpu_desc erratum_1386_microcode[] = {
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
 	early_init_hygon(c);
 
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10) &&
+	    !x86_cpu_has_min_microcode_rev(erratum_1386_microcode))
+		clear_cpu_cap(c, X86_FEATURE_XSAVES);
+
 	/*
 	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
 	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway
-- 
2.53.0



