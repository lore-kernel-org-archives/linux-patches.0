Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381653;
	b=RX5XCWe/gLtY4DWF6LGXul40FeKObewT9rF5JK55uDDlQr0VDcyqMzs1VKeQjVUxXykd
	 1oQagRa9k2+36jz6Ra3O3li23EVsRa84NnzSRwEXMaj6dq8/l3QxJNi6xc9MzD/gB8VuG
	 xGXzV6Cp8gmy3m25PwlGByiUVlO6cx5u/+Vaqxx1cNl+9TZX2qC2uwKOsbhj4SC4gC2jn
	 twbJITLBLGjH6Mv8H96Z9M6OFGWNddhih1lRuUOTgq5Z08mlymRflvwkvGv+dPCvGNSPY
	 PJFjuQm/gEfkXlrPgzdk7MycE/ZzH6hLwxEsN+As0sr58N96gFpA65M4/a2devk9aOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dm37mrb2XYEjzo8qXjPlvIot+xO11BjKcErjv1vTV+Q=;
	b=FjENneZJX+2P32H0p01FSS2JonzZGWj4njJ59+JVjDIlIMVCxVTtzczXMdBPzO/XabGb
	 xhUAMwUnrXtfHCoISzEH61CF1KXiiSBRBpcgKYQI0mcEMUcnVbyygk7xwQ5SIWaP6Ygl1
	 0GXSYB8954vWoG3dfo0NtLqvKWA6OhLUbO23+iijreZtmnFf7k5kI9oyzTIlRemUflJYv
	 Tdb5dH8JjLIGPKMBqhD4wSgoxN0uuRVnq2g7B1rrTxbUOMZI+D+6XUZIDgyoJ/0hyHWDn
	 uzLR2Z8YOmcez/7jUjalCmkHo5ICCYiz3X+Il3aoc1y5Bk7UiIphGCWNhKLbJKcQr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKlDWpUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A402606A322;
	Fri,  4 Dec 2026 10:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKlDWpUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29DF1F000CE;
	Fri,  4 Dec 2026 10:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381653;
	bh=Dm37mrb2XYEjzo8qXjPlvIot+xO11BjKcErjv1vTV+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKlDWpUCuzcBC9mAq7xjaim0PYfSphRt/5JGHS0tfuwMgcdrfCqWdxpdqMtHgansw
	 PC7Y9VcGOsjY4bhG1jdznB5qTJYyJ3OvcATDhf4PcQ2vn7q+daLHAXlXK5h1OJhar0
	 drU148H0+FEYiZTnIwdcQ/6tXMeimZgM9WMi33Gg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 116/703] firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
Date: Fri,  4 Dec 2026 19:00:15 +0900
Message-ID: <20261204100630.892667210@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Julian Braha <julianbraha@gmail.com>

[ Upstream commit 6cc03818814aa98c3584a346b82165f1b561f2b7 ]

Add fallbacks for callers to avoid needing #ifdef guards when
HAVE_ARM_SMCCC_DISCOVERY is disabled (32-bit arm).

Fixes: 35727af2b15d ("irqchip/gicv3: Workaround for NVIDIA erratum T241-FABRIC-4")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261020222817.1231643-2-julianbraha@gmail.com
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/arm-smccc.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/include/linux/arm-smccc.h b/include/linux/arm-smccc.h
index 976c5f8001ff2..c4551e9a5cf03 100644
--- a/include/linux/arm-smccc.h
+++ b/include/linux/arm-smccc.h
@@ -318,6 +318,7 @@ enum arm_smccc_conduit {
 	SMCCC_CONDUIT_HVC,
 };
 
+#ifdef CONFIG_HAVE_ARM_SMCCC_DISCOVERY
 /**
  * arm_smccc_1_1_get_conduit()
  *
@@ -357,6 +358,12 @@ s32 arm_smccc_get_soc_id_version(void);
  * When ARM_SMCCC_ARCH_SOC_ID is not present, returns SMCCC_RET_NOT_SUPPORTED.
  */
 s32 arm_smccc_get_soc_id_revision(void);
+#else   /* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
+#define arm_smccc_1_1_get_conduit()	SMCCC_CONDUIT_NONE
+#define arm_smccc_get_version()		0
+#define arm_smccc_get_soc_id_version()	SMCCC_RET_NOT_SUPPORTED
+#define arm_smccc_get_soc_id_revision()	SMCCC_RET_NOT_SUPPORTED
+#endif	/* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
 
 #ifndef __ASSEMBLY__
 
-- 
2.53.0



