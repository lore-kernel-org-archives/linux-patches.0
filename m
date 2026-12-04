Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387305;
	b=egXtNB8iTQYKC8NjugLCow1bZFRjK5/EZsYdKwxTEsDM0HX3/ChWTQL6OpyUTYQBsF7w
	 OBzaM1MHdiZQ9cIDTXtE6agfaJCxxdPbzQmT/E6F5K8IcCSbz9hze4Ep+lpvYHcoSCJSf
	 icAcsdAFvrzmso/+jee0OmbPzb438rFLNPDWgGyKy0nk0x0aEl0TAjOw2V1wNKI8I+oCc
	 L/wnFDl7OiJdEm5hTBMSa8r8C/rwOxgVLmBRSGkbUan9WrfP4LMZ6JnjhP4BDdm8sUdN3
	 ADNr0SG+9lLXO/H++ZTBn1/8zs1wjEYKM+MwAri8U67dmdztJIaj+4jnLVHMD8B+8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NS2P0hhSNjZLJPt5tvEm3QdMu9MArcpJugmHBsHHsMA=;
	b=iUEEPCu8VuFsdJeWlykSYq/WqZuykcRJe7kIUCnw4Wwu5dlEF50//ZmChLhh598EUaF8
	 U/EXEGHo7GXoxsZlKjVDMMMkC6t2eE2JTPmP0xdkzfj+r8Q0NVSFucwcCyJibWHO/WZYa
	 22fWN+MTs00/7iA3cDoqymW5yQpVrfzJ3FO2wYSVkF1ZJ63F4ilTlh0axu1eoqTVR+swV
	 ELUjDAriD+6guOToGOBdo/BQhzHD5d+Fa2rxHnU065Y2EAws3xyr2Y+4cybwGVMudtiVM
	 BakmEi/INkDxz40er7BHgtp2OR/7Aw1tHlbqR5o6l733pYUR108hsKlkWbgaLvXhTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LpG6SJ46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC180606A338;
	Fri,  4 Dec 2026 12:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LpG6SJ46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2634F1F000C2;
	Fri,  4 Dec 2026 12:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387305;
	bh=NS2P0hhSNjZLJPt5tvEm3QdMu9MArcpJugmHBsHHsMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LpG6SJ46CNikOjMcuO7ADmZYl2O7s/jpYkpF5a05nZu9AEX2drqJxNV/aMrv3unyh
	 rfn6rzJ6sKqTS82LS0Yh3KlTILDBY53BKEDWe4uvQGsTL6XghWV2DgJBrwxWVO6uY8
	 I9NU8jI/1TnDQO0K88xQQrAz7kCdlsJqBttSCuKo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lifeng Zheng <zhenglifeng1@huawei.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0150/1059] cpufreq: Return -EOPNOTSUPP if no policy supports boost
Date: Fri,  4 Dec 2026 18:54:41 +0900
Message-ID: <20261204100648.099365484@linuxfoundation.org>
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

From: Lifeng Zheng <zhenglifeng1@huawei.com>

[ Upstream commit 77cf053b041fe13d1fdd2e572e16ee7776ff687d ]

In cpufreq_boost_trigger_state(), if none of the the policies support
boost, policy_set_boost() will not be called and this function will
return 0.

But it is better to return an error to indicate that the platform
doesn't support boost.

Signed-off-by: Lifeng Zheng <zhenglifeng1@huawei.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Jie Zhan <zhanjie9@hisilicon.com>
[ rjw: Subject and changelog edits ]
Link: https://patch.msgid.link/20251202072727.1368285-2-zhenglifeng1@huawei.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Stable-dep-of: a0cde2b601bc ("cpufreq: Preserve global boost state on failed updates")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2744,7 +2744,7 @@ int cpufreq_boost_trigger_state(int stat
 {
 	struct cpufreq_policy *policy;
 	unsigned long flags;
-	int ret = 0;
+	int ret = -EOPNOTSUPP;
 
 	/*
 	 * Don't compare 'cpufreq_driver->boost_enabled' with 'state' here to
@@ -2761,6 +2761,10 @@ int cpufreq_boost_trigger_state(int stat
 		if (ret)
 			goto err_reset_state;
 	}
+
+	if (ret)
+		goto err_reset_state;
+
 	cpus_read_unlock();
 
 	return 0;


