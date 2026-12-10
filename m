Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916332;
	b=M5yEQBQGOi1JzdycHki13UkuNqOdI2S7ZTjIPyF+V0H8TfTPNy7zQwNt3IbET8yYW15S
	 tB/OurVEoBwCpny89xLGv0eTLhD3ZR1OMAIYAKvz08Jw2Ebf6ApY1bxGP2et/Qpu8mYzl
	 ABvsPgHJIr9Qv2LsN6/8jza8igZPsRqnNJl6WmcQQKzL0mZqmbVbcI9Gi3w17xtOZ/eQq
	 sbCA+dhHJh01bB0PWTKI4isozKYPWun8J48Z0o6NgqtzxSelsdjy9YxpAZNVgi9vMhvUg
	 YmifCH5ZzTU4NX+hRmhyRbVOPiKDsUZTEtNrdJiBZ9L77AtU2fpuMCI6t+XOqkP1Hvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQqRJZMunE+JrOraI1tuTEiSfI8ElzQfi1mj8GOwaag=;
	b=sJc0BtxSGDava+gTKkIjhYvIjiu4cekFztxQCyqDmCczRqeRHoHMalTUz7y5SHLB0ojA
	 5if0iQKQxWUDMa3NR+JLNrau/+fdOT6QY5ViTBc12fF3aTSsJffHzamXke3kczguxl+Yf
	 I0kP0F6k4DRD7lxshlFFM0/x6y9lETcJzxkMrMBRwTYzjILGGXPg1b+GWei3zvKAewfA8
	 5yK/G/DBe/m/v9t6L6di5pUI3SiiXfSJ+cFWcPCXRh3kjHcDV1aAd1At/loDP0zimzdu4
	 ij7S+ne9e34p5IyqxwhIo/qcelYMgEyi25sRKKlZGVK+c8jhRh9JRGwHxOtvUxZd8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgwlOLgq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60C0606A31A;
	Thu, 10 Dec 2026 15:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgwlOLgq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33791F0092B;
	Thu, 10 Dec 2026 15:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916332;
	bh=fQqRJZMunE+JrOraI1tuTEiSfI8ElzQfi1mj8GOwaag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgwlOLgq+x/BsSj0W9VuNXkccVliHRdrqwu6r9FXInVZsSIvJ6gMMrKliHq3ntPlI
	 sifHjMJgNzxbmeDeZRU5Rsbi/w3Egl4N9o396W/xikJV1zoQBwYgPrjV0PVPmAA/UJ
	 zTllyfRfcxbZPgwaSjPMemW4mbNdMZfLPKEb16/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 338/502] irqchip/gic-v3: Select HAVE_ARM_SMCCC_DISCOVERY only on arm64
Date: Thu, 10 Dec 2026 14:38:06 +0100
Message-ID: <20261210134032.135949314@linuxfoundation.org>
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
[ sashal: Adjusted the ARM_GIC_V3 hunk context to match the adjacent PARTITION_PERCPU selection and ARM_GIC_V3_ITS stanza. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/irqchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 4ff91df769478..9ef7f19547fd2 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -36,7 +36,7 @@ config ARM_GIC_V3
 	select IRQ_DOMAIN_HIERARCHY
 	select PARTITION_PERCPU
 	select GENERIC_IRQ_EFFECTIVE_AFF_MASK if SMP
-	select HAVE_ARM_SMCCC_DISCOVERY
+	select HAVE_ARM_SMCCC_DISCOVERY if ARM64
 
 config ARM_GIC_V3_ITS
 	bool
-- 
2.53.0



