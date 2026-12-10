Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911510;
	b=pxlK6fAtEYL1xwxsnEbNoyXKB4ecy0pq0LE01cihLAN4ZtltSTI8rCyM2rqTLdw5vhrF
	 9MWyQWDK1JiehfCDc7xQkJL9R/flcNiYe84oN53XpU7+d2bIHv+5uyOe6VWMewy0pzxqy
	 J5b9Dmqc1u8BD09s9G/9TYa6QtgW4q9JQGmB8BR1DwSne4zR2dQ9tHWSgyjek9ag71Eym
	 Z0yQlcIsaVPptNTUTEU3F+P4J8+KcmA4eRfM6e6qg5wq/GGr6Gdvcy+6ftfrvdRvhlWQ3
	 y8WUgywbrvTUufsr2ASdPAlUMdb3jIBFV6DQ1cafwuni+zFqX8KYpC1cV88/4MSgjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjE/A7+7EC0XfNJ8ZtBPtae9vaAyJpM+3QCDSH1wdNc=;
	b=AKMNZ9V83L3k48RKl0A/GLjkolLkqMUVtlDNyYuNTjjuQQECkJE4YLrRUNCnWBcX5W+x
	 fDcuavINwk0u7Xh25JCx9IAWa38y4RvMYiG6o2cCkOvQV/9mcePTGDi10LFQ0JUE5fjA9
	 m1CF3UiyayJXmjkCKd9xvIGH0/ljV548zCIavQGHhfqT0insalyob4XkhFs5B5OrOr4cl
	 saiF2aH6PXL7/illyQ4nk5IdNkMggdNhEBt7XGEHEl/y3XUcqLJ9KY9LYmpZT9sDRD2Q1
	 KS8JJnOJm1lYp3kCc/nP3DCUqxfhp5Wx4OgzdJLSXtNmpHjlNrRNs7UreQ8FkE1y7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3FMuM1Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAE60A2616;
	Thu, 10 Dec 2026 14:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I3FMuM1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB661F01D6D;
	Thu, 10 Dec 2026 14:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911510;
	bh=KjE/A7+7EC0XfNJ8ZtBPtae9vaAyJpM+3QCDSH1wdNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I3FMuM1Qlsdv99/876R0ZHYTNX7LLS8C4TGi75AWsn8K4VuZOnrepwQOwzhR9C0Yn
	 CY9wtAfkaEpfyH0Z12KvAuHa+eqcXPtrDBfJd/xOiju89jtKFMZeJLimUpjUgOJGmY
	 yIlLUg5Vm/sJBYAqgAhiSJReemZf8g+TMxoRFnDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shance Luo <luoshance@hygon.cn>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 7.3 452/509] x86/CPU: Fix FPDSS on Hygon
Date: Thu, 10 Dec 2026 14:39:59 +0100
Message-ID: <20261210134035.330777594@linuxfoundation.org>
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
@@ -257,6 +257,9 @@ static void init_hygon(struct cpuinfo_x8
 
 	/* Hygon CPUs don't need fencing after x2APIC/TSC_DEADLINE MSR writes. */
 	clear_cpu_cap(c, X86_FEATURE_APIC_MSRS_FENCE);
+
+	pr_notice_once("Hygon FPDSS bug detected, enabling mitigation.\n");
+	msr_set_bit(MSR_AMD64_FP_CFG, MSR_AMD64_FP_CFG_ZEN1_DENORM_FIX_BIT);
 }
 
 static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)


