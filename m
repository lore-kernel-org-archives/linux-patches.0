Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917963;
	b=HkJWVUnVMgPp0lEqAxQrh9BLPawuf856wuOVqxU/HhZJm9NT5ierYwCDw5b576QtqBDD
	 LVdHGVmYVrpa0jS+4PsjZFuvdtEmLYR78g7Q5g4+7oZmH87gEvFYzMAIRss/KV5cZm2tG
	 hyPTG226cYKEG8fyPAP5V/wEHTR07c+Kwx7n3Dj3+gxqljMNrG1+kUeCZuBEEtxYCzvBC
	 4eePhdxmv9QnF1R63UXCW7/4emEyjzTkTDPCrxkF6DWo9YVkGBQILcNjI+EW3cqt1MKsP
	 FqhZyhnBvRHrABk/mMWzKngLtJIJ77QacZ/xx29p+4wfLVgANGqeKJ2U7bjjZfl08PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nj+MYtpjsgiLglh+R8x6VoJxhhyY1RVpGsywNs/4i90=;
	b=PThuAnDUvIuS1HFeAB5d0v5SiyjvBDw0dt9UBf8zNPCEtz9VzB8IeWDGBAUIAP9hjhYW
	 oyauPYNahskUMjCq7uSsVkA2fEPUevfiAkTa5YwXqcuj7dhDeQEvfncQzyajq2bntPF9A
	 0R1azGeOBMhDT8xlxX1O6HO0cjM2xvnrikmvEK04aYxLYsbPfZj2l7PyUSoDfunqSJvPZ
	 WiWDOejBaR7viLpsascp51bzme0NgQmRGM+kyWDggvG/yRnjmmnDBBikMTiIkI2Gdd+MC
	 HvMgqp7Yezkrzpd+y56jZqkwXx3r4YCPbSWMZ6RglH8meJA54aCP6CLCl4HsdzYzM8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tqDFfcFq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF23E606A31D;
	Thu, 10 Dec 2026 15:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tqDFfcFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39AB81F0092B;
	Thu, 10 Dec 2026 15:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917963;
	bh=nj+MYtpjsgiLglh+R8x6VoJxhhyY1RVpGsywNs/4i90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tqDFfcFqhag574kdBWNFszrpim5FU+iRLmkm+JKAKL5g7jRkP7V6E3lyVvo3KqC10
	 /q9Fb72S8nKlnEUC3T5sJSaVmk8/tqZ1hcooISRKyChzTRp2CdTzyb9Dr74bTbsKZp
	 NTIPMNpNQOIUFz8vA4hTcxB5yYP/9hR111yf+Wvc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shance Luo <luoshance@hygon.cn>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 6.1 416/443] x86/CPU: Fix FPDSS on Hygon
Date: Thu, 10 Dec 2026 14:40:19 +0100
Message-ID: <20261210134031.130004433@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Shance Luo <luoshance@hygon.cn>

commit 4c2abd86d10720ce4a2330c2ca01cca39bd727ab upstream.

Hygon family 0x18 CPUs are affected by the same floating-point divider issue
as AMD Zen1: the divider can leave partial results of previous operations
behind, which another attacker thread can sample.

Enable the mitigation.

Signed-off-by: Shance Luo <luoshance@hygon.cn>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261119075330.961-1-luoshance@hygon.cn
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/cpu/hygon.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -353,6 +353,9 @@ static void init_hygon(struct cpuinfo_x8
 
 	/* Hygon CPUs don't need fencing after x2APIC/TSC_DEADLINE MSR writes. */
 	clear_cpu_cap(c, X86_FEATURE_APIC_MSRS_FENCE);
+
+	pr_notice_once("Hygon FPDSS bug detected, enabling mitigation.\n");
+	msr_set_bit(MSR_AMD64_FP_CFG, MSR_AMD64_FP_CFG_ZEN1_DENORM_FIX_BIT);
 }
 
 static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)


