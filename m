Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439949;
	b=ldTBx0kQtU3HtVyh+D/qH6wE6Wjt8xhf+LISyLwRGDAhGUybsIqHCROFNxrmRWGb5Ed+
	 6zXoRDp+RX3EDJ8ZYwq3vgFxD4lL41z1bB10nGFqTIULewDAJ/1XV67lqqbk57KVaQm7H
	 JUoXw+QH9wcc3s0aGNnudE7bHPiC1Wx/hB5L6+bEsdiyC96vzM+Pkgm2COioQvxAkwF/x
	 IPW+ZUujQ9ygC4uZJO4xR8SnA4RIwSYuwolpRv54Vz/TlZjJWJGNPIx45lKJjGsTOSRdg
	 MACiTOcAQ5UMO9jGLyyz/HwRfkc6f1TOALkyRYV/GYSR/dVSk7QFWQ8zG3vWhJxGkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bXhBos5RQ/YQLaOzAmA8M2YbAmg6A4BgZmSF1nmOD4I=;
	b=YrlXGfImJ6PUkZW35ONFnzw9H18f21r+1nUA89DXYFodj2t604TNgSNAD2OwaeQ8eoyE
	 5j69nOQPRf7sXxBvzUEik37u4Bl1FcBv7Xsu8QsL3tAVfy59mnFH2OXoFHiI/9iITm+mK
	 VnrLe1G0FxZTWVVIn3fp1/iNeKd6zrT0dfq5ys4XX7JORF6Nv2UctQYNS6216OxPgVQuR
	 1zIAwlh3WJUt41a3fs9keUBvVUez67aBALo+zxTTsVw3udiwT7lWrucazwgP8FAB8+9DZ
	 jQCRmB+meZP7CTerxN0wfhz3v7oZK6LTgj9ssNYEVIOtUmOH1kMnLfQhxYdCvkzGgYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=klZY7l0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4B4606A31D;
	Wed, 16 Dec 2026 16:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=klZY7l0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1010B1F00936;
	Wed, 16 Dec 2026 16:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439949;
	bh=bXhBos5RQ/YQLaOzAmA8M2YbAmg6A4BgZmSF1nmOD4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=klZY7l0d7fwENt3HNjfmN+cmcriglHf/73SYP6+I3t0lSz4mtX6BYlTXiZKdd6DQA
	 oUcDOuuscYwhXzDZguAxi0lcKO4S3MexMRf2TS4PlgOIsieCP7AlXxlrIR0VlCNqVj
	 16syO5W3e7svDcKWLgDAhblZzFsNTtCo3xEYGKmU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cunhao Lu <1579567540@qq.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 842/986] pmdomain: rockchip: Roll back power-on when leaving idle fails
Date: Wed, 16 Dec 2026 15:51:41 +0100
Message-ID: <20261216145349.107154135@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -616,6 +616,29 @@ static int rockchip_do_pmu_set_power_dom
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
@@ -650,8 +673,10 @@ static int rockchip_pd_power(struct rock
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


