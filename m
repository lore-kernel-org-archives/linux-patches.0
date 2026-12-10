Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916700;
	b=1f0NkQrFGo/bYZuEp1w/gMFtPg9gfkp1PTNpClVKmuvq7w4yH03ZHgq0B2vN6cHsVc76
	 RBFO3EH8Cogk0a6qImgiFb5wLJY8NT5ObsgusgiuU2TlVG/cZw6T2BO3auGyfv4Xea+e5
	 PDL9Oh5KF4hvcqS63+zJFtgfnCpfieL17euz33vrEvwLoYVZd3nT2Xf7nwYNKOlB3K6Vp
	 jUFQAqmZaKWMV0qWIEndq+styBam1Ig+z9oHHkrvZxKkVQ11e2aROnFtAjKzRthfV7w2X
	 WSEqxrsec7yobbmFR//v7slCEIwL7Vo9/81iLxSbv32yqgPSbXW8zGeU/3oD9qVbbfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lvxJh6NmglWEmGYZ0vNqVdp1wKKunRsK4J3S8aI3noI=;
	b=RDzHy/DwnjXKULshFS55kgje4MAqmYIEBFS3imyhp4tlcuFse2+9LEuSwHz+gbXYuEHD
	 70Vv7Q3RHExOTkuB8csBi6oNoz62cN3ISpOsNOo/6IH+z9TbVM+w7gWmb9IohzDE4qtif
	 IaZpHWmuim77vrSiD6YOUPxu8Z10AZKMyz7ZZdMiHm5kdi7K6e7A+IBMz72ZsscTlYjp0
	 LUrJsipCJ2RPjoFTaE+czDhDgBpf5I3k7+71YN/pXA4ytq0q32fP6dKzKk7VY224B6nBV
	 gAZgd9dzXe9Ou3wmUmiSy1fdXG/pViHe2f5+zovCpmCiF2ruiwqskHTRB/eckkofxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muj1dtl1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874A5606A32E;
	Thu, 10 Dec 2026 15:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muj1dtl1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6FB1F0092B;
	Thu, 10 Dec 2026 15:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916700;
	bh=lvxJh6NmglWEmGYZ0vNqVdp1wKKunRsK4J3S8aI3noI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muj1dtl10aRRqg0jXQXLLk4UQ4I1efYigkcOaEdStKrKSnYVOm6k/q6FaqDTjAa8q
	 3KHG02Mm0W06tRrKNkfqCVCVS9KWZYmIGn2Iaw5e/8r9xDSPNItoLuFooUM0S+BpAE
	 ROkULpdzhCuki6/3D1LIVSME0q1QpXn+tbwmwsJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shance Luo <luoshance@hygon.cn>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 6.6 467/502] x86/CPU: Fix FPDSS on Hygon
Date: Thu, 10 Dec 2026 14:40:15 +0100
Message-ID: <20261210134035.494394171@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -354,6 +354,9 @@ static void init_hygon(struct cpuinfo_x8
 
 	/* Hygon CPUs don't need fencing after x2APIC/TSC_DEADLINE MSR writes. */
 	clear_cpu_cap(c, X86_FEATURE_APIC_MSRS_FENCE);
+
+	pr_notice_once("Hygon FPDSS bug detected, enabling mitigation.\n");
+	msr_set_bit(MSR_AMD64_FP_CFG, MSR_AMD64_FP_CFG_ZEN1_DENORM_FIX_BIT);
 }
 
 static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)


