Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911502;
	b=LFMqkwfRIappIeWXxc0QfjSeuujW9cZ+3tCkaGTCjT1VoLF1YUGfXy+Gb6hSNMPvP8gM
	 sNX+vOwLZG8Q2tnGs8CbTl0I0Z3NiOirr/ysUkzZ9amU+2Ut7DpjeFGrFi6tACTFwoDSK
	 rO37F8svXRzlWRTt788w9CxXztdqZ1HABVnTQdG6SoTVrc5babgjKyoslGGY8T1PhK4+D
	 9E0SP/G52djGskj4mSHSl6ue5+mdGkv0OYwdoNSNSNPRmPFng6KI4g/0B/7wiLAC34Jzs
	 pgBCQqt7JpPE/EQ32hR/MpJ+jr7NS5eQBhIt0SwuzjpVI4UYKR3iH2v/JWZWGA+B9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3WNseLNGV1imFaFg779sYsUnVp9U73z86KQF4RLExw=;
	b=Y+wFLKYy/rCSmgyPbvIMgu1RZvsZYN773kSSWmkPE/W0aT7K+pXJZle8OTHsrmYnElqc
	 JpmUsVyF6wJuUR329TfPePw+BOCmXaSE4TqRNOEEN35qTc+36E3lMQREZ3p1yEhltzjJX
	 HHyP7kC6WehSkjw126+zx/dHA6+Hb/hVO/Rirp/y5YxdYyNrt4HwOeLoGVtxdC3bfHO3J
	 jAOmFyxFg+OjgsAkJubkbNuGQSywpHmasFTarIkYt4MZtYLu8Nhw4WYL2O09vmPSCtmjT
	 T/O1F+FVIohyllgQRTqXZAFLlam9XlrqlttvoYif4jVir1cZgznlZ3U38Oguc7r1BLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WTgyMxCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D8A60A6F60;
	Thu, 10 Dec 2026 14:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WTgyMxCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283041F00A13;
	Thu, 10 Dec 2026 14:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911501;
	bh=+3WNseLNGV1imFaFg779sYsUnVp9U73z86KQF4RLExw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WTgyMxCshX6vY9Q/DaPy8URbQDvE2MrGriSgfCFsCD5qbjJCAlTr2A1b1QRC9jeZc
	 BCRT0RPaCPGGnOMbkrcug9BVDSPVwbzNn+FSscoakpjpwMV9gF1KgnatYjDYem84UM
	 vfq2UpmmFdQuZZ0TH7qnKjkQpeHmmjz0yndWezkA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tina Zhang <zhang_wei@open-hieco.net>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Zhen Yang <yangzhen@hygon.cn>,
	Qiming Deng <dengqiming@hygon.cn>
Subject: [PATCH 7.3 451/509] x86/cpu/hygon: Work around XSAVES Erratum 1386
Date: Thu, 10 Dec 2026 14:39:58 +0100
Message-ID: <20261210134035.305506304@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tina Zhang <zhang_wei@open-hieco.net>

commit d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/cpu/hygon.c |   29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -10,6 +10,7 @@
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
+#include <asm/cpu_device_id.h>
 #include <asm/cpuid/api.h>
 #include <asm/smp.h>
 #include <asm/numa.h>
@@ -170,11 +171,39 @@ static void early_init_hygon(struct cpui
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
+static void fix_erratum_1386(struct cpuinfo_x86 *c)
+{
+	/*
+	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
+	 * certain circumstances on affected Hygon processors. Clear the feature
+	 * flag only on microcode revisions without the fix.
+	 */
+	if (x86_match_min_microcode_rev(erratum_1386_microcode))
+		return;
+
+	clear_cpu_cap(c, X86_FEATURE_XSAVES);
+}
+
 static void init_hygon(struct cpuinfo_x86 *c)
 {
 	u64 vm_cr;
 
 	early_init_hygon(c);
+	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10))
+		fix_erratum_1386(c);
 
 	set_cpu_cap(c, X86_FEATURE_REP_GOOD);
 


