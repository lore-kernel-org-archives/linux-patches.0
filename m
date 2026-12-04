Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384657;
	b=YBniLMSdTWksexl97pxxCL0XzfDLWUIKOjXQWOJUe2vgsoALWVuasDr/bGP4eITJbwIu
	 MA13LOOnse0TGzIyZv2IZeGRVHAnxIHcwIq97OPMtjBMxBH8K4wDUvwopp6jg1Scda6b/
	 Mt4AK6ElGvfsMoZyOok1qsul/3OTX5WiPfkzWyJgFN6xFNwKcqa1M4vs9U5lT903uvYM9
	 CeU87l4SZsk6Qnyyi4Gk5K6NEDBeTqMfCGFyYjh2Q64Hy3MM8xFqp7BM704F494+04w5Q
	 XHhzu0AVy9x92uH+oZHcKxtEZbGviKoPWe1LLwriazzKeMBOI9x+zvjFrSuBFt2v+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rYjnLJ9z5++khj7SFQrlqgTTDcJ8D7QexzRHPbSSjo4=;
	b=Jf6lqbl142I3ki3DO5iilDDUngaJOonxcNE1bym8F2jPwnmFiswVDOTrRX24nGDwDZdd
	 mEyLqR+BnDbYAGQFxOPc6KfGmSlkA0k/AqCBxsjAug4X7vJ+SVzdXktrxwKIWZrcaR3QK
	 bPaIsgaAqT7dJ8TpTmjvXKVHIUpTlrIosdEwm3vxgXqq607qOWQeF9Z6UOSO09/mSPAv5
	 IlQrIP+w/u5GvosjsQyRtkyV8b7QQ4E9iBjT58fmqcg21ivdH0sj9tjfhdxp5PpHdB/ib
	 AfzZ76DHYF6py3+V/zSXZtTD0omvf6QRItWM/9z38PXEKG0tfTQHTgYcVI/eTQfeQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWJDsUbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B918606A32D;
	Fri,  4 Dec 2026 11:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SWJDsUbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838FC1F000C2;
	Fri,  4 Dec 2026 11:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384656;
	bh=rYjnLJ9z5++khj7SFQrlqgTTDcJ8D7QexzRHPbSSjo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SWJDsUbBA77yTA4dv9TZ3A8YI+CJLBddp/mTBu1JiujAnDoTLGf82CIEhY5BfDioZ
	 2AAfHuIJxv+EKCmkkWMWGhp44bSt5GwuTGAFa2OwZ5wulJwaiCtZ/5VpHdy5tNAqsZ
	 6iSUTxBx3I4VZvd159hb5B6H3DfWQ3MdxbTIbeQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lifeng Zheng <zhenglifeng1@huawei.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0199/1167] cpufreq: Force sync policy boost with global boost on sysfs update
Date: Fri,  4 Dec 2026 18:53:46 +0900
Message-ID: <20261204100707.248268535@linuxfoundation.org>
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

From: Viresh Kumar <viresh.kumar@linaro.org>

[ Upstream commit 121baab7b88ed865532dadb7ef1aee6e2bea86f5 ]

If the global boost flag is enabled and policy boost flag is disabled, a
call to `cpufreq_boost_trigger_state(true)` must enable the policy's
boost state.

The current code misses that because of an optimization. Fix it.

Suggested-by: Lifeng Zheng <zhenglifeng1@huawei.com>
Reviewed-by: Lifeng Zheng <zhenglifeng1@huawei.com>
Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
Link: https://patch.msgid.link/852ff11c589e6300730d207baac195b2d9d8b95f.1745511526.git.viresh.kumar@linaro.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: 3d5720dff09f ("cpufreq: Serialize global boost updates")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index a592d515f75ea..7caf975a29614 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2799,8 +2799,10 @@ static int cpufreq_boost_trigger_state(int state)
 	unsigned long flags;
 	int ret = 0;
 
-	if (cpufreq_driver->boost_enabled == state)
-		return 0;
+	/*
+	 * Don't compare 'cpufreq_driver->boost_enabled' with 'state' here to
+	 * make sure all policies are in sync with global boost flag.
+	 */
 
 	write_lock_irqsave(&cpufreq_driver_lock, flags);
 	cpufreq_driver->boost_enabled = state;
-- 
2.53.0



