Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384652;
	b=mco/2qL+Cq2uNL4ZagPNozVRDdfsgbMR4kMoq2WL/hlt+wxa5igTKOXmv+CXnbYy5qRP
	 DSyC5ombeTMbQt3mRt9MwpWO5wxUEOBYohbMCyHfR9CTI69nrP3pIV+FfVeOPvNQgqHAv
	 5bTL9eci212Hr67eliEwMNRJy+2P/ewnHxxhvtkxr5KGsHdLWzfBkpfEZMk7uYuS8i0v1
	 06ogc2YdPNF9qCcsAZ17ihdEb2kfz/ilBXlPCzYXeani3uE21O6sSdz9BB+6xNTgYUokj
	 IymN+0rwL46IzYQGe0hkTTKX+LBKUK1oB3O+7cJezmr/6S148L+qKYavHtO/VCKBERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9W7MYsBJ5BXip20AEWTJG4AMXdZCUZaZotkiRCZYVCY=;
	b=Tgzvj6MqlkthHMF+dJRjU+bdnuONo1zzhLEL/EepBVD+iHQKbUg2RgaHFlapJp9SRMsC
	 9t+zFWpEkl7Y6lcrY6DSfV2TM3UXpHqn6i+FN4nFmNVJkaXKVgTASuLh0Va+RvF2c70vQ
	 2C8lOgf0MkqxvXwJGOsSuBgwj+sFxZEe9LO5Dl09rXMr2aa+PhY+RbDOinUg2g8l47XSA
	 VmZirzVFwOqZ+ALyLsvuJyn0hxhbTEYAy3yIy9qv8R4yWqnghHYExyRLyT5gfk1CGV8ko
	 nWFh+mEwJ43keLZF1Q31KzgiMptb/BPCrQwLMoSYtz3Px63iF5Ky1EKKtuCJPLnbo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQiYBuJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E15D606A322;
	Fri,  4 Dec 2026 11:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iQiYBuJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9971F00931;
	Fri,  4 Dec 2026 11:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384651;
	bh=9W7MYsBJ5BXip20AEWTJG4AMXdZCUZaZotkiRCZYVCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iQiYBuJhGNt1ClP47+QonXyn9cUWiGDEnQYoGXk9Dtg1zQbWpJxmloa9G14SAQ9DB
	 /he/A2e2qif8dA+kma9ZSRlcsb1OSGhVo+0kbKbCPAQywZSafvra9cZfsfuMO0y1vZ
	 mFwxrZaDma3nN14A10JXR1ZrbMjr/jPqHUbuEyfc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dhruva Gole <d-gole@ti.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0197/1167] cpufreq: make cpufreq_boost_enabled() return bool
Date: Fri,  4 Dec 2026 18:53:44 +0900
Message-ID: <20261204100707.195861199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Dhruva Gole <d-gole@ti.com>

[ Upstream commit 43c0226c9ba56ffebdef9a858dbcf6eb0d376291 ]

Since this function is supposed to return boost_enabled which is anyway
a bool type make sure that it's return value is also marked as bool.
This helps maintain better consistency in data types being used.

Signed-off-by: Dhruva Gole <d-gole@ti.com>
Reviewed-by: Mario Limonciello <mario.limonciello@amd.com>
Link: https://patch.msgid.link/20240627060117.1809477-1-d-gole@ti.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 3d5720dff09f ("cpufreq: Serialize global boost updates")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 2 +-
 include/linux/cpufreq.h   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 7dfd152e802f3..fb4c02a6893bb 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2869,7 +2869,7 @@ int cpufreq_enable_boost_support(void)
 }
 EXPORT_SYMBOL_GPL(cpufreq_enable_boost_support);
 
-int cpufreq_boost_enabled(void)
+bool cpufreq_boost_enabled(void)
 {
 	return cpufreq_driver->boost_enabled;
 }
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 445b68efe49fe..afb7e1ef705dd 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -799,7 +799,7 @@ ssize_t cpufreq_show_cpus(const struct cpumask *mask, char *buf);
 
 #ifdef CONFIG_CPU_FREQ
 int cpufreq_boost_trigger_state(int state);
-int cpufreq_boost_enabled(void);
+bool cpufreq_boost_enabled(void);
 int cpufreq_enable_boost_support(void);
 bool policy_has_boost_freq(struct cpufreq_policy *policy);
 
@@ -1200,9 +1200,9 @@ static inline int cpufreq_boost_trigger_state(int state)
 {
 	return 0;
 }
-static inline int cpufreq_boost_enabled(void)
+static inline bool cpufreq_boost_enabled(void)
 {
-	return 0;
+	return false;
 }
 
 static inline int cpufreq_enable_boost_support(void)
-- 
2.53.0



