Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917605;
	b=ZnC2IasBQcip+NgYGcUzTRj3bfB+Cz9mw6UG1ZBf6a3bQr8SeX/UNKOCNk7Qytn5EJP6
	 149nczmcdIAGSUteyLs5PV7Em3+cTE4oAXcTaNTsZf7jXtisR5gkyyPCSKVfM83+uZGoB
	 jkTDMh9EAQDpeqRtiM9hGnp2Es9Mq5UiUqb0ggAeJOi/lUzMxN3uUHNdRWHWrTWjiJg6r
	 0tJ0SbB6c0dI5gJP52acp/58L8QFdshFBlccyI9CFPjkdLzk5bSsQmeeF3UXu4M8K/tA1
	 n5aFkfOFPVAmj8WPr2c3/PlkB7DEqyYdWgy/ItZ6f/fTX8BYAPiBKruHMuEI/o47jkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sbvlhzLXfOlzop+vBZVqwxKqyfe7pTSAwnXXTk1XRjc=;
	b=EQwlM2mIJTu2lI739YSah7kMcLWt6j4YK1vd2oq6eXxnp7DsxiAu5tBShAkgjc8B8O9c
	 G/ce89l2OTAtEd5pRNG3dr+FvuNu622bfhCKguOmLDHBathW/g8WdYY/USEMLAuU9mGOy
	 Hob/lFleVhvoy7dqnOBoUD1CeC18t6RJiuAHWzebXH7sFxrU7iVvClo9QIlcZE7g3KXD1
	 dUny8QzM5DymyN1vdr1x1G4u+aZgNn/S11qJSmVIH/WJNNiZTCFF++V62jb2sLC9UxoOM
	 cImVCELIVAQ/h8o4Az+Hjl9Kt4jtowT57fUgKsnjMVATPtY27eC82ZDa3gz41QmCbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ztFf3s79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D711E606A31A;
	Thu, 10 Dec 2026 15:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ztFf3s79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB9F1F0092B;
	Thu, 10 Dec 2026 15:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917605;
	bh=sbvlhzLXfOlzop+vBZVqwxKqyfe7pTSAwnXXTk1XRjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ztFf3s79DT+r2GJfFJrvhw47+IzFWp9+b6br/dtjP00GLIr/hnTLihBso28cbblif
	 fyY/SBPpkns3X2NtlZQZlig6rOaWAKbnqPhTXcJ+jLnjFke8VPvRPJmRedE4IK3m8c
	 zjCQAJXIrQnr7ejm8+2H130VaIvtUeLbNy+ya7Ag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 289/443] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
Date: Thu, 10 Dec 2026 14:38:12 +0100
Message-ID: <20261210134027.794215904@linuxfoundation.org>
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
[ sashal: Adjusted the context lines for the ARM_GIC_V3 Kconfig entry, which still has select PARTITION_PERCPU and lacks select IRQ_MSI_IOMMU, while making the same one-line if ARM64 edit. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index eae221b283970..2b9694d0705e2 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -35,7 +35,7 @@ config ARM_GIC_V3
 	select IRQ_DOMAIN_HIERARCHY
 	select PARTITION_PERCPU
 	select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
-	select HAVE_ARM_SMCCC_DISCOVERY
+	select HAVE_ARM_SMCCC_DISCOVERY if ARM64
 
 config ARM_GIC_V3_ITS
 	bool
-- 
2.53.0



