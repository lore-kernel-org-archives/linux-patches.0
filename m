Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382433;
	b=IPlUMvZwdXLiDsj1qXnzt9U4K2JBO6Kz5Jm9rE/41gxSFGuKBh/7I14Fqh8+PeNxG+tt
	 cj2apr6woQd+i083iULYRGzn4AuHWU/YyNnGa2v1HEfn4D+DaeK5lwZdEOCR3d++H5H+o
	 4LEJMzI57PfaXNhuU5C+v6NNjD13CkKUSDopjTuv39t7KmU+Cupeg7XkbxRtvpkbBgXV1
	 mnF94doXPNkyc8lWspjvHYg1YY1vRaRqTeB32fryBl0K59cX55hFL9sFF+S8Swu4alyRc
	 DsP++OzsaZUyhApoNUV7yqzplZm4TvPV2c+RDI23ES3mKSGBH0G5vqj+IE0pMIvgPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=82sN29N+3CBdt6O/Zz9lgDdQ/mKGc8MBpivEtqXTWAk=;
	b=tPaWLLeobrqLshz9XNtr8Bxv2YbuCKnAQ0ypryxI1kR/zDeA8lojTadwELTwpjc5BWKL
	 XzfGShYDrNFYIWMp4TU1fIccgS1lwLEIEOaTR3xvVJGbI4AFdJ6o6SNhx8U/KoxCxUuUW
	 PhvgJzwxMmN76wXnsz8k6MnvtVoc5S1gRYguqxeaiDxrhr1M1Cm4bkJUKoJao3W5Q7wzo
	 1E1acs/0fQt5MlXuTO2ouD7rNUMyMsMqhS8SodoCUUQtxgnQ5zWGsop1XtgZD6hhqCxYE
	 uV6Sa1zNBLlbeYtfpuHhOwt1vEopClYUxUkAONejVmYVnT2S5gB70FRUbCdt0DJii7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xvHIr936;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18EB606A330;
	Fri,  4 Dec 2026 11:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xvHIr936
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19C031F00897;
	Fri,  4 Dec 2026 11:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382433;
	bh=82sN29N+3CBdt6O/Zz9lgDdQ/mKGc8MBpivEtqXTWAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xvHIr936lGwxsoHgL9P62zmmgkzYLEJHyYF6TBj339sADdjLA8WiMlGrbh5Xncejv
	 YKOoJ1El4VdTjpM4D6CE++zfukJvUQLnP0DKCfN8PQjd6O21Pql4RiYxKVTrkqYd2o
	 jEFaunCxjqj496dKL8uu8LbvNH8ZIbs6hFwyTBOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.18 410/703] cpufreq: Skip inactive policies in cpufreq_driver_target()
Date: Fri,  4 Dec 2026 19:05:09 +0900
Message-ID: <20261204100638.739132922@linuxfoundation.org>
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

From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

commit c5bdb87573726d3a10c58bb3ae09daf017be2297 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpufreq/cpufreq.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2450,6 +2450,14 @@ int cpufreq_driver_target(struct cpufreq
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


