Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387308;
	b=KCDoS9uB2qgn0UXgjtBDul2hdJyV49I9jaqGDMYGXdi0YiKmEEzXXZnjPDftiNDunmtZ
	 G9d3/ZdD/2ARpgF/MQ5Pbfz7NXoV39Og5waIjcOZxAqjgPC8zS5VqJuBgKp2XXSbfu32z
	 /kH33HNwHimFM3F3+PbfQAbYzwm8TTE8ZIAY5SIoPgpilQvo/Rdn7TmcaA8MCAYaXsHnI
	 XRu8qFF1uNXfIifIuPHCSlqUBCXraUztIHgB++ff9he4/q2xb+L0crTKeDS9EWFlCIYnL
	 v4s/fmCCVyHZG/KzyehRebcTcOvX07KxKBC4d0ZpCua5eFTlgtSwBfn7P0KAzfOTYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8JEzWpBaNBv5E+mRh06gDqeNjpqt4vy+hhJ1Cd6ng3M=;
	b=UF0YplAmRxmBHnAhOgpPqFu/vM8iLZQtTO0XEMAC0hrnt7CQEaMYLIV/UkqT+adi/mv6
	 mk6hxJll9CopH76Oxv4mptzLMnCj8FTcOzsaFf00hv6df+NGZ2gFHzAJ15BB9aQat+SXa
	 J6di9WPDCOIaHE8udzzUf2ANSPsEWKKCBVogvBqiBWaX4gdvmteAAJ7CzIIIFayrnUJGy
	 NNdGhXLQ40//JJyJddZnMDgtWDunh258vhjsfpkkLeBRwt/05AfJXGGXSAVOqD5flQhXo
	 WVXotqtE9bL5ilyNsRkEbC2rCreqLzWA/WHes89vvdsb6OdgBXWdeqejx2AbIvAFiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gnBzX9GU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40C0606A332;
	Fri,  4 Dec 2026 12:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gnBzX9GU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7125B1F000C2;
	Fri,  4 Dec 2026 12:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387307;
	bh=8JEzWpBaNBv5E+mRh06gDqeNjpqt4vy+hhJ1Cd6ng3M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gnBzX9GULARjV5OwWwExcYvugl1+GYNoNgmfJ2W1T9LqyH/0hzzgedG6ps/Q9NEsU
	 tlz6UphcWkr62/t81THW+6B3uMNAqi4R4+WLKCu3uGPDQOqiyJUIpvjuDudRCB4myS
	 ycoBgFUuAZztsPtUfXpcX1RTlr+fobwDFxCFkxHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Loehle <christian.loehle@arm.com>,
	Pengjie Zhang <zhangpengjie2@huawei.com>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Sumit Gupta <sumitg@nvidia.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0151/1059] cpufreq: Preserve global boost state on failed updates
Date: Fri,  4 Dec 2026 18:54:42 +0900
Message-ID: <20261204100648.125854092@linuxfoundation.org>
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

From: Christian Loehle <christian.loehle@arm.com>

[ Upstream commit a0cde2b601bc32b76d61e50141c619790e5e2e41 ]

cpufreq_boost_trigger_state() restores the opposite of the requested
state when updating policy boost state fails. For example, a failed
write of 0 when global boost is already disabled enables the global
flag without enabling any policies.

Save the original global boost state and restore it on failure.

Fixes: 121baab7b88e ("cpufreq: Force sync policy boost with global boost on sysfs update")
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Sumit Gupta <sumitg@nvidia.com>
Link: https://patch.msgid.link/20261105215223.1263415-2-christian.loehle@arm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2744,6 +2744,7 @@ int cpufreq_boost_trigger_state(int stat
 {
 	struct cpufreq_policy *policy;
 	unsigned long flags;
+	bool boost_enabled;
 	int ret = -EOPNOTSUPP;
 
 	/*
@@ -2752,6 +2753,7 @@ int cpufreq_boost_trigger_state(int stat
 	 */
 
 	write_lock_irqsave(&cpufreq_driver_lock, flags);
+	boost_enabled = cpufreq_driver->boost_enabled;
 	cpufreq_driver->boost_enabled = state;
 	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
 
@@ -2773,7 +2775,7 @@ err_reset_state:
 	cpus_read_unlock();
 
 	write_lock_irqsave(&cpufreq_driver_lock, flags);
-	cpufreq_driver->boost_enabled = !state;
+	cpufreq_driver->boost_enabled = boost_enabled;
 	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
 
 	pr_err("%s: Cannot %s BOOST\n",


