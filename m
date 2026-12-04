Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380025;
	b=g+kXD9QuvFIH47iFA9lGn9/mbXnabPRC2Prvg6bW9+U292fBFa289BPhdM4mtTBFePc8
	 gTYZ3AGtJ2Cq2QHDqNYoyWCxZg73UbYqDCU07EZsRtzvYznP8ZbJdjAf4JSP/9kMwQuQn
	 xUxZC93ZjEsELkIFy5APJvrrwMI7T6l+GmYOdfU/ypE/6OQkw6JHilJF9Lft7Ov9J7KAa
	 mBfG7S2M7LfxBzkcHNU02ZH3jV4jI+5pUNmK8gjLmmE7ekgmug827yytvMV2+MWnYfqB2
	 ICdg/j0KVAwqqmq4w6/cFLyAuUXOQJEnjr6D0EToiybYR3UYfrQyF1tyUGedbFphrhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kCFaJBWeiV10FCcInLtMMP4OVs/4jKtYyy0YX+SzLAI=;
	b=DrT/XV582L01QpSjb8O+jByiu3QPFpJht6Cv7Q3fFp75TEnCNm+0l/yy6Kuwusdu6Jgb
	 VBrqFAEUSb1+EatGb8lhdZKJBH3yoF2ZMmU6T4QVv1IcnSHEKth3wu0QCmGMF19z2NIv4
	 YAJUjLIcOa8OpFVELWRZq3vaUm0tIx5TIdcC8YvQzGzw7EGvVg3iOUJBLPve3oMakcRZ1
	 fnNki0ELSvy1XNSjixo39dQqzxsodGR/d4d0dfDg86aYw6YrCSjH0MW/L7fSvLWqrrV3B
	 J775+sk0HKYONIxBO51DxhzKMxxfrhy9FhVo26iDucSzgRRfqtXArBepHM3UzCWP8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rdrbYYAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F93D606A322;
	Fri,  4 Dec 2026 10:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rdrbYYAk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FC01F000CE;
	Fri,  4 Dec 2026 10:27:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380025;
	bh=kCFaJBWeiV10FCcInLtMMP4OVs/4jKtYyy0YX+SzLAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rdrbYYAkwIZ0pncxljdKE6QeQ1NV8Fxd79TH8gfZ++qLUbbUN895hH5YivN/PAxOn
	 N/yciOMu9eQ7w5dW1NTEqSMTJ2IlMUlsuNvMnpM/UzVQNgdbqH6HtV84f/dsZGpFrO
	 ArmQLoK88FQa0p6i936bDisaJaJlca0OKhOyimqs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 054/742] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
Date: Fri,  4 Dec 2026 18:58:38 +0900
Message-ID: <20261204100636.512057862@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Julian Braha <julianbraha@gmail.com>

[ Upstream commit 40b097fdfd00516ba9a568ccc10e9f166358ddca ]

ARM_PSCI_FW is always enabled for arm64, and the GICv3 driver only
uses HAVE_ARM_SMCCC_DISCOVERY to identify the NVIDIA T241, which is
arm64 anyway.

For ARM_GIC_V3, let's only select HAVE_ARM_SMCCC_DISCOVERY on arm64.

Fixes: 35727af2b15d ("irqchip/gicv3: Workaround for NVIDIA erratum T241-FABRIC-4")
Suggested-by: Marc Zyngier <maz@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Acked-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Link: https://patch.msgid.link/20261020222817.1231643-3-julianbraha@gmail.com
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 01f8415f62fc7..0f3bbf14c8432 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -37,7 +37,7 @@ config ARM_GIC_V3
 	bool
 	select IRQ_DOMAIN_HIERARCHY
 	select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
-	select HAVE_ARM_SMCCC_DISCOVERY
+	select HAVE_ARM_SMCCC_DISCOVERY if ARM64
 	select IRQ_MSI_IOMMU
 
 config ARM_GIC_ITS_PARENT
-- 
2.53.0



