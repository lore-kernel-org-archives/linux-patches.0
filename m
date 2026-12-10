Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915225;
	b=jCy42ibCbNU+j8Haoz7E85ZPLymLnH63rIulpNwo6ti6Kkq3aIBqH0XnFyr7v4h6ZGSA
	 2P6honTinQ3Ozoor9R0ScfbG9jIt1Gmo7/tLoDX4Bhk+7krqdVXWRLeCT5NQY5b05o9af
	 8monkCDfRJiRGnmPSeppwV5nC8rqQZkS5kuJCrLK6fF37Z8m0ns/Bty9HVg4RsExNR7hs
	 lWJG5lzeXSG1gGwFwJyKWMXXNhlgUKAuuX/KBFqTeKYZIsVFqhXQVz29YtebARcidjrZe
	 nbrBhMMyuyZeExvbfUmK1AgdSgug5SKHNA66pYh9Ftck1/9hD4dWjH4F/W5J05D9i7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WUpPKqCgj0bKCIFD44gl/jxMv9PlLD1I8lZ7sRFnuxY=;
	b=lhrdy3/xiBWWeTG0pQYYzFN/10W0gC2KrWNGWQ5gUSSHuycGR8gp23gHT55XllZ6zAc4
	 xNDVudFTMt8aa5qdrT8xU9pcxqQrqE3z3wC0P2g6CeuGAYUGrOV+c3s8pC00jxBq9gxF0
	 Eaj+VMVCmqywft73O7a0JUXFsmzlRDYSkIMRnuCXuX5BEzCE3wUx7hYlkcr+7W768zDEb
	 L9cgPD3MWkAtHCQzks19UrmYVRHM28dQBsTbczw69IpEgKoskVfu4RDI2RE0JoU/o9rcL
	 mbqj0ULnQ3op51MAUeWDHhFD5N4VDRgrmyi9TDRA/D1g8awM14HDaBcnmCIX7ly9Dfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqPZTRxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53B9606A31A;
	Thu, 10 Dec 2026 15:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BqPZTRxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C561F0092B;
	Thu, 10 Dec 2026 15:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915224;
	bh=WUpPKqCgj0bKCIFD44gl/jxMv9PlLD1I8lZ7sRFnuxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BqPZTRxJMgPxWWyB0ydGfh9jOFZHbL9+tHm63neFU5HUcW+Oacnnhq+rm2iyOI/hw
	 oVaA+bLzGuW/tShA9KUVUqcRfvZekmtk7mFys3B8b1PRAoW4+Tt33MUtveWoGh8Tw/
	 xlL1SL0Tf9jymt9MQftT83EPhY9lusVQB5FZ/OmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shance Luo <luoshance@hygon.cn>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 6.12 546/592] x86/CPU: Fix FPDSS on Hygon
Date: Thu, 10 Dec 2026 14:40:17 +0100
Message-ID: <20261210134046.029376225@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -231,6 +231,9 @@ static void init_hygon(struct cpuinfo_x8
 
 	/* Hygon CPUs don't need fencing after x2APIC/TSC_DEADLINE MSR writes. */
 	clear_cpu_cap(c, X86_FEATURE_APIC_MSRS_FENCE);
+
+	pr_notice_once("Hygon FPDSS bug detected, enabling mitigation.\n");
+	msr_set_bit(MSR_AMD64_FP_CFG, MSR_AMD64_FP_CFG_ZEN1_DENORM_FIX_BIT);
 }
 
 static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)


