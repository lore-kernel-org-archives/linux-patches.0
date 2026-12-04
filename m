Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383245;
	b=yV+/xzVU54DComTxFvEf1AIXLDxDD2huaZawrobCtyNHMAD8+Z+xuE5qzBAavNbM8ISM
	 //N5aZqiHBUnVgKFSXjkzb7MXmA703fr8eOoS1DK4Y/Na3m94Az75pQygyjD+StcgUd1O
	 Fts2ESyig/6Qe7qamWnHaZSwYks/AVS8xzzqFtgjp/+rs+G5yfvCGbOjZbrlUYg4HJ/UE
	 XrazKkjW+g4mVCxCBrr13fDxQhx1CFb/a6YsKuygLuQFF9MHLDPGOsNmgxjEMHNoRKZdQ
	 Hcn+9pu/YhSQmhog4vZAGLSdtM6AJCzOGVF2hRmKISn9fqo72e9s12mpCNVYx5hu3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383245;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CgJuc2dGiv6wBa7c61oHl8nPVmvlwsGowOFQRs6hc3k=;
	b=nZTzbvXedcQZaZrlTvly35lMNf309U+25ib5kUaOOeGNJSWUrI1G5B9UKQ23IqthOOFc
	 H8ctl64DGFO8YN+67BD+G7XiK7CUKZJ2fOkHHFHinmU3xbcPN+tDWPa98Rgtr6nuOnoz7
	 TQY4lkQ3clz6SmPYYhkFD8YaON0c207tcdmqDoUMsKwXxcIQtmzaK10xAclT1pyIs0Qw+
	 SYoO57PzO9miYVhLxNgAIDzJ+QuM/aKRPMQDwofjc/TT5JPX2Pl4SGX73At5lx+l7DqmA
	 OXKf+kZNlG/M8hNqQsHF1ZtJIoqtoeVjk4Vm1FTI0BMQcLO6He95qGhD2/p9ITJleIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuGEa9Uy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288A8606A330;
	Fri,  4 Dec 2026 11:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cuGEa9Uy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7981F000C2;
	Fri,  4 Dec 2026 11:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383245;
	bh=CgJuc2dGiv6wBa7c61oHl8nPVmvlwsGowOFQRs6hc3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cuGEa9UycdPcJsTfNXm8SFhep1pN72wpa20IZcMjSq7UmZR2ETJafGWdMoj28Z24Z
	 XH/SskxNLsO3hdmRJ5re6RXyClPJvxSn4UnOn2nONifNTSAZImnjOkXwndaIJI4sdc
	 sd625eO3vAFUZqUusSCf5tp3y+Xac9lxuLdX4c20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 145/555] firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
Date: Fri,  4 Dec 2026 19:03:08 +0900
Message-ID: <20261204100613.475128977@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 67f6fdf2e7cd8..df868fa0edbf3 100644
--- a/include/linux/arm-smccc.h
+++ b/include/linux/arm-smccc.h
@@ -293,6 +293,7 @@ enum arm_smccc_conduit {
 	SMCCC_CONDUIT_HVC,
 };
 
+#ifdef CONFIG_HAVE_ARM_SMCCC_DISCOVERY
 /**
  * arm_smccc_1_1_get_conduit()
  *
@@ -332,6 +333,12 @@ s32 arm_smccc_get_soc_id_version(void);
  * When ARM_SMCCC_ARCH_SOC_ID is not present, returns SMCCC_RET_NOT_SUPPORTED.
  */
 s32 arm_smccc_get_soc_id_revision(void);
+#else   /* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
+#define arm_smccc_1_1_get_conduit()	SMCCC_CONDUIT_NONE
+#define arm_smccc_get_version()		0
+#define arm_smccc_get_soc_id_version()	SMCCC_RET_NOT_SUPPORTED
+#define arm_smccc_get_soc_id_revision()	SMCCC_RET_NOT_SUPPORTED
+#endif	/* CONFIG_HAVE_ARM_SMCCC_DISCOVERY */
 
 /**
  * struct arm_smccc_res - Result from SMC/HVC call
-- 
2.53.0



