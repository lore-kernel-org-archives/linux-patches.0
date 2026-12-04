Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388836;
	b=yep4YQUV/AoSV5GJ0+p2uSmftIzWdCPwhme4aUugKF3YGwmyXndSpa8st2ToL8N0Yjsm
	 xtzP2aiNPsKeJiDsDBCLzm9F5/4MAv/7eUakQAwKke9lH+Ydmop1mU5FykNMiKgau/xyH
	 phdMp7WZEy46m2n1L3gJTbw6HIXXhZhQQKk7Pdn28UlYMehbOQWO74/kkGLuMlLi3N7C5
	 /3cBpSi7xqWqaDWOuNQqmT+D7LjDK0YmXa0+DWM5jSOWiCQgmT6Mkt2PbS3X3bLDsKpBZ
	 CbNCdK5SKnQzcaRJxPu5gHHWt23nftpvdgr23yb1vbG+PLCODSKTvP2ytCkBIKPfkng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YQNasRTnlVt6OY8h7JbCZvUKsM1NH6kWnfrmmoxGix0=;
	b=eKE/wzwjBkRtqZfJEZKGL5q/EsvVqDRppVBfskF12clwW+OYR/epUXutWWR4zsSyVXTl
	 Wy4WwjNKfHui1ASFWvFqxVW+FiDUrFkv6MphFIxn8TjvzHF4OSIB36L1Om8cQFjI11aHq
	 07mpyniDQ6DQLLMeEMPsyFpGEJ7Vx7At4dhc2qukhD+xhaRpn5KKDKLM5akMFXwy6U4oU
	 8xseybUuJVfrFz3ZzMngkcsPTcLKJix2bvjJlJPXwo23xHoFv8q5d3T1oG773RJjEQL7N
	 l/7YHtD1V7ZI9f1QzzCpgiZU7eSttjtzrjZ311dIG+MDjB4/30bYGAnultwJ1gGaRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iru0N7sO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C26C606A330;
	Fri,  4 Dec 2026 12:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iru0N7sO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD191F00935;
	Fri,  4 Dec 2026 12:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388836;
	bh=YQNasRTnlVt6OY8h7JbCZvUKsM1NH6kWnfrmmoxGix0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iru0N7sOqp5yxoj8qSjlNtXJpWj8xmA/R80D2inUzxqIKQkjtAmo/KvXoNVqBGRkz
	 O0+POsAwUdsZkRBQ5fNIkugmOZyRtgK0D0qb5xWHg5XuxVu0kWM+0WLxeS2eJwykgR
	 s6bexKgt5Hb9GHc6sLPT1GKhsBoVhX6MKrdxcy6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marc Zyngier <maz@kernel.org>,
	Julian Braha <julianbraha@gmail.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0771/1059] firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DISCOVERY=n
Date: Fri,  4 Dec 2026 19:05:02 +0900
Message-ID: <20261204100703.981420879@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 2d1d02eac500c..0b101007880c3 100644
--- a/include/linux/arm-smccc.h
+++ b/include/linux/arm-smccc.h
@@ -202,6 +202,7 @@ enum arm_smccc_conduit {
 	SMCCC_CONDUIT_HVC,
 };
 
+#ifdef CONFIG_HAVE_ARM_SMCCC_DISCOVERY
 /**
  * arm_smccc_1_1_get_conduit()
  *
@@ -241,6 +242,12 @@ s32 arm_smccc_get_soc_id_version(void);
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



