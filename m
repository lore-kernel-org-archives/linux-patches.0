Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913553;
	b=JrVKmwcnN27nZYb6PSlpyLWtTfehtypDwM4GR1oNuk7aOg3faTiXUqLfhqL7o/jweT+h
	 75EEDXHHLtu3LWLxV8mzXngs+zIJFeUOLAgbKdBWMzAIu1oCDQBTl41QLCbZkBFlHXc+0
	 cKCBzYS9n8v9IiS26T7PGu+PgNpukxbnVdLZ7ZWJiU5CWO/Ozq0raqh1rsSGGLtMRndak
	 5tIKrYgTJVhOS1QMtC8oa3U8Pe9JiqrAdZHyResrXlbywaofN++jVcrzyzOQye30hVYR6
	 nnFo+siql4vkBQPJsbUHPs8Tlu1RnmYkawcz6tlV4+oaKSIiocGNPCKMFg+sxpBQZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t9d6/zsbGOb7B2kijOtsZUZoPhuz0pnqnSXpUCG2jKE=;
	b=WrAjXmUX+nJF7/GNOm1RcYJLkFKTz6EbIRNd5vCkp/NGQqbal3PYUQGxU6RA+DcmmKah
	 a4FZcroItjKt2zJ4Y+ecvwieX8zz83kRla398ei8vvh6IHP76kSPt+kA1vAOc2CBVCc1H
	 95oFkoUusw26IveB1BtX6XLD9MIdHRTBEfGYF1+kQSw8NkXupGwvYNqj8/ku1oAnb81n3
	 FcMGRSuuQ75ow0Ud8xvBjFDIy5zRHBiU0IpsS7RX+p13g1TMyDepd6mcHIzQWN6raDq1E
	 LpZ6PqSx/7LfvGGnweCP5ndypLzvY9KB7Yt2saK2RsNGdxI05Lri7Dxszn6uHC5bV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOGNJ7Ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C9B606A32E;
	Thu, 10 Dec 2026 14:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOGNJ7Ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EFBF1F0092B;
	Thu, 10 Dec 2026 14:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913552;
	bh=t9d6/zsbGOb7B2kijOtsZUZoPhuz0pnqnSXpUCG2jKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rOGNJ7IrJf7MI0CvZW7cOrIbZPX7cfMus339iEZwkDmkr+bzn5G4KSxwOfFhve6QU
	 bZuMdmbeHPbVOsqtxOKhJrS6IN9rEsMz5JbfuzMt9byC014N5VJ3pLxCoG99IajloF
	 rNzatWhz1xWtqjvRVu0og75dP8U/M8/Ov0Enn+PE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shance Luo <luoshance@hygon.cn>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 6.18 538/588] x86/CPU: Fix FPDSS on Hygon
Date: Thu, 10 Dec 2026 14:40:10 +0100
Message-ID: <20261210134045.574202552@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -232,6 +232,9 @@ static void init_hygon(struct cpuinfo_x8
 
 	/* Hygon CPUs don't need fencing after x2APIC/TSC_DEADLINE MSR writes. */
 	clear_cpu_cap(c, X86_FEATURE_APIC_MSRS_FENCE);
+
+	pr_notice_once("Hygon FPDSS bug detected, enabling mitigation.\n");
+	msr_set_bit(MSR_AMD64_FP_CFG, MSR_AMD64_FP_CFG_ZEN1_DENORM_FIX_BIT);
 }
 
 static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)


