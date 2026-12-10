Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915384;
	b=Ipzu1ocjzSshOL6Nsu7313fO3A4Qa3GiVEn/mPc8DzEijfyBmRXIuOfV+0AjP9UDlymu
	 zynrDaxssGo362eL2b8TqilxD/SvFWIeo4K6qMXsdmb1HXGPif4c4tGnvbZuhMis6VLty
	 +qp+aw3iu4Yv6ARdNO6epDgTjm0CtQ9OnyI6Vjoj0qMjF0+6S/3woHx8PcGNdGp7oaKng
	 t/PlCOFHLvQtORzMoJSeTexxoSpgrgPArgKMCVLa8JoGTg315A2H0aGqab+rK9GqQALxL
	 civnM+k9pqGt8/83w2jKkIUXU2AEoAh9efmCHLRgLis+LZKKmUODoiGv9MvvOs/zlpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ooJ4AcHIoPE12bhZ8bsOMc5VlSXUgXJI/qlfkkAy9KE=;
	b=oERhN9HkF3yxh5tkB+3dhjQfFITqnETHZxlu6TEpFqDv3coCHpZE1Ssc2f9T9cQGFb9i
	 A46CKcHgUCy9QoZRZjOGQqaXmklmVI+ZCcQbSPqGwd03U10gB9W5E7s+e95pwXxbchcKD
	 d+Jrc3b87bxMIpxF8AtVu0cj4zN4Xr4YpiQhYy6S/B8k3MbSu0bDy9cbIdDhig4y5OJXz
	 XLlnjPPcJBmS94etl07Shj4c+eAyHHWPJGOTS5nw3TjRw/zmuGW60HmfdPG6TcHiiL2w+
	 W5SQW6jTLP0XNnxokSXpkgoOqCiBj+U2GZrN8aOKNOh8fV2CuNGCKo3OHmoU3GVgUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVVa3CSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88370606A327;
	Thu, 10 Dec 2026 15:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVVa3CSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941201F0092B;
	Thu, 10 Dec 2026 15:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915384;
	bh=ooJ4AcHIoPE12bhZ8bsOMc5VlSXUgXJI/qlfkkAy9KE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sVVa3CSqFYI0620Zvdz1i8xXthvk3yfBoL1Ia6irWeOQXLtgWgMdkVKA5X2zYIQ11
	 npK1FYMYixgzLUAEAQC8kWVY+NWX6tAFwQiwtV3gBUAKzn800x4ZUHW2B1GriIoOsI
	 bLLmA/5mslBlrjf8ySqqixo2Io5gI1VdVqP3iN5E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 015/502] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Thu, 10 Dec 2026 14:32:43 +0100
Message-ID: <20261210134023.526931382@linuxfoundation.org>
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

From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

[ Upstream commit c5bdb87573726d3a10c58bb3ae09daf017be2297 ]

A policy obtained with cpufreq_cpu_get() may become inactive before
cpufreq_driver_target() acquires its rwsem, which may lead to a NULL
pointer dereference:

  CPU X                      CPU Y (last CPU in policy)
  cpufreq_cpu_get()
                             cpufreq_offline()
                               __cpufreq_offline()
                                 ->exit()  /* frees freq_table */
                                 policy->freq_table = NULL
  cpufreq_driver_target()
    __cpufreq_driver_target()
      __target_index()
        policy->freq_table[index]  /* NULL dereference */

Before commit 2372784542cb ("cpufreq: Drop 'freq_table' argument of
__target_index()"), __cpufreq_driver_target() returned an error if
policy->freq_table was NULL. Since the offline path clears it under the
policy rwsem, which cpufreq_driver_target() also holds, that check was
sufficient to prevent the crash.

The race has been reachable in-tree since commit c210063b40ac
("cpufreq: mediatek: Add opp notification support"), which added the
first caller of cpufreq_driver_target() that can run concurrently with
CPU offline.

Address this by making cpufreq_driver_target() return -EBUSY if the
policy is inactive after acquiring its rwsem, in analogy with the checks
in cpufreq_get(), refresh_frequency_limits() and the sysfs show() and
store() callbacks.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261104153042.3987338-1-zhongqiu.han%40oss.qualcomm.com
Fixes: 2372784542cb ("cpufreq: Drop 'freq_table' argument of __target_index()")
Fixes: c210063b40ac ("cpufreq: mediatek: Add opp notification support")
Cc: 5.19+ <stable@vger.kernel.org> # v5.19+
Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261110135814.621355-1-zhongqiu.han@oss.qualcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cpufreq/cpufreq.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 18666cdf64d29..7a8c4628b4a9c 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2454,6 +2454,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
 {
 	guard(cpufreq_policy_write)(policy);
 
+	/*
+	 * The last CPU in the policy may have gone offline after the caller
+	 * obtained it, in which case the policy is inactive and must not be
+	 * used for changing the frequency.
+	 */
+	if (unlikely(policy_is_inactive(policy)))
+		return -EBUSY;
+
 	return __cpufreq_driver_target(policy, target_freq, relation);
 }
 EXPORT_SYMBOL_GPL(cpufreq_driver_target);
-- 
2.53.0



