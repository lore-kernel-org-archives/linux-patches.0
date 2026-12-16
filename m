Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436293;
	b=aoeFvGlGw6+ayR0JBf5jFzVSQE4uznoTKg5N4No2YHJXw4TYIS/lCIJQdkDicuxVirg7
	 SLnDgr/00SdRtx+mma/6TDHtOK4gRck7RNRa/LWUbK7lPa78Qn64xlW5M3FX34NUmC9Uk
	 GNmkN+CHlSSbay6/sKTIDl8fIyKFmUqM4YJWLHFB9fWLwVDY06kGRk8DieEns1xUNKcBk
	 +f/a10lNDlpK1Fx1R5q9SwphcmHGZOWcpBhdq/gUZ/+Vym4kBS86K7dieWsZ0S19ggm2g
	 /+4OUze6vKeGc6MOW42bleakuAlQfX728P4U3GbWgU4D6V4ssGlloBiynrqo4P5PdcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ap90fohSVqw/RtnVH2QkBQN2YzB+vSgx1DeOPv2YY2o=;
	b=JsT6IgVNdq3T9L3sXq7MUpmArxZBVDPfki5sCty03dm1a+huiiyWA7vIYPLuKKYI0Qw1
	 S0tkFLUoEuB67s5O5D6f3Xx4PxwRa7/jhPLG75eJmLdTf01P4DSaK6IRmaJ7ZWQQK+EGV
	 7hR/xxNd4T4Ya31Yq3jvd8CuqG/4QVcc/GelfRVtnbO/xsugfulBRR1F/bhplDDR9/Zny
	 hnWggtC7Wyu9HiGQR44B/pHR+auRTqaN2+euMGg6GUy/qWNj4UkBGDnSCH18SnwcUJq2s
	 fN/00xlgx2BbypsL3x6ZbDdc9fanVEyt2jLkxt4AUZDoUY6mKMBABVx2vQ5tQ/3Px0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j+1hqhBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80847606A327;
	Wed, 16 Dec 2026 15:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j+1hqhBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921021F00936;
	Wed, 16 Dec 2026 15:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436293;
	bh=Ap90fohSVqw/RtnVH2QkBQN2YzB+vSgx1DeOPv2YY2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+1hqhBK/P+kCuT4fbjWf5Z6bLZ92RptjLMFaTkIxJtYKs+7kG2xcA2k2Sqz10Jni
	 4vugu0JtWYNh4Qc2GV6B16RU7CKkAFUCyi949EJGRELJF6N+sTgHwZHGPIMzjZGrWx
	 GPL3wBVl4zl3TjQPA8qAsFW6qClhPdSpDuJOjZt8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cunhao Lu <1579567540@qq.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 1004/1124] pmdomain: rockchip: Roll back power-on when leaving idle fails
Date: Wed, 16 Dec 2026 15:52:25 +0100
Message-ID: <20261216145407.926939686@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Cunhao Lu <1579567540@qq.com>

commit faa6cd23f6269990b09ec63849239aae5cdb238b upstream.

When NIU idle exit fails after PMU power-on, clocks and the regulator
reference are released while the domain remains powered. genpd treats
it as off and may power off its parents.

Request idle again and, if successful, use the low-level power-off path
before releasing resources. This preserves saved QoS and notifies
firmware while retaining the original error.

If rollback fails, resources are still released and genpd may power off
the parents.

Fixes: 6b2690df3f03 ("pmdomain: rockchip: fix rockchip_pd_power error handling")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/rockchip/pm-domains.c |   27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -648,6 +648,29 @@ static int rockchip_do_pmu_set_power_dom
 	return 0;
 }
 
+/*
+ * The caller holds the PMU lock and transition resources. Use the low-level
+ * power-off path to avoid overwriting the saved QoS state.
+ */
+static void rockchip_pd_power_on_rollback(struct rockchip_pm_domain *pd)
+{
+	int ret;
+
+	ret = rockchip_pmu_set_idle_request(pd, true);
+	if (ret < 0) {
+		dev_err(pd->pmu->dev,
+			"failed to idle domain '%s' on rollback: %d\n",
+			pd->genpd.name, ret);
+		return;
+	}
+
+	ret = rockchip_do_pmu_set_power_domain(pd, false);
+	if (ret < 0)
+		dev_err(pd->pmu->dev,
+			"failed to power off domain '%s' on rollback: %d\n",
+			pd->genpd.name, ret);
+}
+
 static int rockchip_pd_power(struct rockchip_pm_domain *pd, bool power_on)
 {
 	struct rockchip_pmu *pmu = pd->pmu;
@@ -682,8 +705,10 @@ static int rockchip_pd_power(struct rock
 	if (power_on) {
 		/* if powering up, leave idle mode */
 		ret = rockchip_pmu_set_idle_request(pd, false);
-		if (ret < 0)
+		if (ret < 0) {
+			rockchip_pd_power_on_rollback(pd);
 			goto out;
+		}
 
 		rockchip_pmu_restore_qos(pd);
 	}


