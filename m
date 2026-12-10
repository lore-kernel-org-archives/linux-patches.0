Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916824;
	b=XEH0vyW8YHhlc2P27MyoS44y+aLI/pkngbtLd6LA7g3mHS01dFL9vUhA2SQ5ZeBIG1kK
	 Kjm4XMjeTSvx8pFqWdSrf95oU+i/91W3LtLAjYW5FA19zvxo3+sAxrW/7ZRraHuKU8O25
	 3n4adGJeTAsZdi9E6xgHCvOfjGvHEdDv5RnBnEXhagi/jX+QmWIR7hBPoYDX0KInBZ/pD
	 gcxDlTunBUlr+ZjXXJ2Xi6pqz1BbEurrm/MNedbJpZPASePq5KVy8bPVTFfGH1GZIFg6Z
	 cAmN8ivSULjs7Pw79Wycv/UNuoBNVjF9Uar6QzeoljdlrD0M031FNZDeU73An+1SE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916824;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wg8uYeCY5TRWZviYiS06qq6DEX0fsqGxGoAY6lRtNSI=;
	b=YtT+wl8eiGCTL2Q0Zb4135Lf85g+j7iCDej7B3JFlLhdBNIPG89yR57z1fMR6QOhhm/l
	 OU71Mh/3QQxIif2XwTvSOBixc3euf7qHYMpfkgE9/Rx5gaOc5KbDYRAVoVACM9hqW+B2W
	 A4Cz/ScS5HgV54JTzZGW/a1HYXZ+I2b+ifmNSOCtQT1z03YmgS21P5sNJQsrCI01ymBm0
	 MQELkcOB3G4+xTIXZaC1ZVmukiWTe2RCKL4Y44XNDUiPwTVPy9s83mPXwpA9stWd9nR5p
	 dqK8gz5cJ0kYFHrSgg8jEGIjzNLG39lQ33bM3dBePvWdkBapED/U/1fzWBDEeYtjKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YhMzLO64;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DAA606A334;
	Thu, 10 Dec 2026 15:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YhMzLO64
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A3E1F00A17;
	Thu, 10 Dec 2026 15:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916823;
	bh=Wg8uYeCY5TRWZviYiS06qq6DEX0fsqGxGoAY6lRtNSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YhMzLO64J1TJn3gVB8CQDiarfdGtG9ZdGkdokJYhk5jydm9lrVkWODz9z3I240N+m
	 AlZqZ6hnPz9SR5ZaSbr+Y48dKqz4wZJj/tdACfBfQhDEvVeD2ynIcCrfqB9XQ9awa9
	 AD0PJFWHG2oGvOyi2sqZ+oiEduj2qIn2e/DxcHeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 013/443] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Thu, 10 Dec 2026 14:33:36 +0100
Message-ID: <20261210134020.192636414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 8fda458d38bce..67de4897067d5 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2395,6 +2395,14 @@ int cpufreq_driver_target(struct cpufreq_policy *policy,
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



