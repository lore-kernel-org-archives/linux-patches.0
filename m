Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915381;
	b=phTmTz1eiDQHcVEo8YJszikMC0VaTsVe+ciwQ3bPeTtjB2J5qy2RS20sWdQReWSrZX2B
	 +C+Wvk5EiAiNe/Zvik0KlvWaNuijyLmknNH0kVRiWCm+N61k8bGLwt/lt6547QAB9FSLK
	 +xQj/oO/xpEkGVp59RL4NAml4WfjQRie7zifkfcGTF54VlI5v0arDNIo4PWvoUbAuMltf
	 XTlDKwBP3VDME6R09amDnrfE2WdLk0wFdAHE1fONvpPAUqtDM2lWfF/gaPm2E8dNpj85j
	 EeDZHutbaiQZSkcUcj5KiWNB9zvdkKqCUiKdbd+qKar58weGMFTn9ec9qOkQ9JsMTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FsJZAPabOoEjs7Zaj/tptO92eNo8cByd1Lao6s4DLyo=;
	b=ZL2duW9Bk7eIIICbeO+Di/ANVFfRwhkAhwdNwQXS/drrq8lcJHHhl+zW4mm2mPbeV1dY
	 RR571BmohgMr1U2RezGng2biz1WyAtlgmO5A4YnIAvJxmgWoGbKFLiEOPnDl9d7IQ+oSm
	 D23ChCJiDs5cmXlPXqf5+UsJlqxedy1jh6Wx/XPoQ+3yQ78mMv6fYvETGDT97MJeeh9ov
	 gMjoTfLGXY6MMEsUGTdHYWbryeoYhIJ1LBk4bpBoe+KDeJUls0llCx2xGJphq7c6BLfI2
	 gKSmXrNm6R1AZO7F0enlqkqFaiRbLV3Y+t1mUDAKR5vlgwBwc2mELL51JZFI2ZKWxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X0BsNuex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A850606A31A;
	Thu, 10 Dec 2026 15:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X0BsNuex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF24A1F00A04;
	Thu, 10 Dec 2026 15:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915381;
	bh=FsJZAPabOoEjs7Zaj/tptO92eNo8cByd1Lao6s4DLyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X0BsNuexXzGg5A1aJFOx+FZP35XzdopVUonryC9SRv9CBAcP4wGAR30gXIT0+43Qp
	 MQNVSI2YYyGWvn7ep5atsasBE/6eROL0CTuche2Fezx0668s1WoQvk1w9qvUiNJkKD
	 kyuhfxjXk1e34MSTXNc4dfFC+WZJM6vrS/Ip+n3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 014/502] cpufreq: Add and use cpufreq policy locking guards
Date: Thu, 10 Dec 2026 14:32:42 +0100
Message-ID: <20261210134023.500115779@linuxfoundation.org>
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

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit 6fec833b9d70c54ceacbf7d07665215fbd0cddef ]

Introduce "read" and "write" locking guards for cpufreq policies and use
them where applicable in the cpufreq core.

No intentional functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Mario Limonciello <mario.limonciello@amd.com>
Acked-by: Sudeep Holla <sudeep.holla@arm.com>
Tested-by: Sudeep Holla <sudeep.holla@arm.com>
Link: https://patch.msgid.link/8518682.T7Z3S40VBb@rjwysocki.net
Stable-dep-of: c5bdb8757372 ("cpufreq: Skip inactive policies in cpufreq_driver_target()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 10 ++--------
 include/linux/cpufreq.h   |  6 ++++++
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index fd30060927f32..18666cdf64d29 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2452,15 +2452,9 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
 			  unsigned int target_freq,
 			  unsigned int relation)
 {
-	int ret;
-
-	down_write(&policy->rwsem);
-
-	ret = __cpufreq_driver_target(policy, target_freq, relation);
+	guard(cpufreq_policy_write)(policy);
 
-	up_write(&policy->rwsem);
-
-	return ret;
+	return __cpufreq_driver_target(policy, target_freq, relation);
 }
 EXPORT_SYMBOL_GPL(cpufreq_driver_target);
 
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 03ea59ad0b2dc..eed53fec5f0ee 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -179,6 +179,12 @@ struct cpufreq_policy {
 	struct notifier_block nb_max;
 };
 
+DEFINE_GUARD(cpufreq_policy_write, struct cpufreq_policy *,
+	     down_write(&_T->rwsem), up_write(&_T->rwsem))
+
+DEFINE_GUARD(cpufreq_policy_read, struct cpufreq_policy *,
+	     down_read(&_T->rwsem), up_read(&_T->rwsem))
+
 /*
  * Used for passing new cpufreq policy data to the cpufreq driver's ->verify()
  * callback for sanitization.  That callback is only expected to modify the min
-- 
2.53.0



