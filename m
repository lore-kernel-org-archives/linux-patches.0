Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436359;
	b=43C3EmUzE1RJ9t4Spf1H5c2/92yEw0le3rq8fUH1Fvwhy9w7P9ym5AZ1ugH2YJi5ri1u
	 f1ssUwcSnLAje1sHZd8vIlfPbFWDjdpinCkhnsSwcXcWwhQFe8UzVDDBKlnPJJIusGIXB
	 eA6pnQT7Pj4wS82JfORivrYb293M+VgE7uaKgGQsaaC1HQyH3+XgXdg7uQciPzxByhPEP
	 dtK840wPlUoA6Rpl+8yR4zt3xgMW/dVxI88OxiV+sYmhSnJUq4eO/PWAKadJrVt2fbNXu
	 o/BhvpbXFu+EtUkuFN6gYja0DwCnJwmT3xIlQhb32fmtWe09XHp7ycA29bRfppz0P8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=30LkbUxKA394MYkKlW3FKyB1eTc5gSMTWVO42Yt2kzA=;
	b=JKH0BXhDwWmHa2hbBJRqTg4Tot7mLqPoNhMoZ1ktAfjhlizqVzWbRLJP2pz8w7eKFCye
	 Aq242+ym0KNbjR/xHjKoQv8Hcl2SH3ndc/ZFrb3QTbsGTwbO9Ah62pIKQJD8YMuf7mfSF
	 somFt96zy29FB4imkwe8f8NQHPwujt6P200OKGv8SWC3C67SKS9QNbIrpJtL1LE/ytCyT
	 xXoOTAOYuQeRa4LIcJcijgW+fkuxvT8P34/FiSztmYInK73Vuhc9L8kRSYXIoBAJq8vOS
	 BHDY3VO/4IBMnMd5yFIdpelwcZoHZPODLQ+gRo2YSKc6DUp9fTtYiFQdC2zqGn0yVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgpfQW+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA406606A31D;
	Wed, 16 Dec 2026 15:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PgpfQW+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281261F00936;
	Wed, 16 Dec 2026 15:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436359;
	bh=30LkbUxKA394MYkKlW3FKyB1eTc5gSMTWVO42Yt2kzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PgpfQW+VjJEVGGktJbi7pNFqDZ4a+uV/X4clEdlZD5a1f+/0ycis+EO1PFxwkdxza
	 P65v/UsVaPijAlgnAb92toASIifnCr6+zu/f4CPGzfTd3soBpSs8utP1bueYD1eZAM
	 I6DQTfz3+NoKJfT8l2BP7XgAlU5CIrt/NLZhnLng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 7.3 0990/1124] perf/core: Fix perf_pmu_register() sysfs race
Date: Wed, 16 Dec 2026 15:52:11 +0100
Message-ID: <20261216145407.591518466@linuxfoundation.org>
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

From: Peter Zijlstra <peterz@infradead.org>

commit dd1e556d9a5aef3e731fbe31ae43d9b4eaf05c1b upstream.

Only expose the sysfs files after fully initializing the data they expose.

Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -13069,12 +13069,6 @@ int perf_pmu_register(struct pmu *_pmu,
 	pmu->type = pmu_type.id;
 	atomic_set(&pmu->exclusive_cnt, 0);
 
-	if (pmu_bus_running && !pmu->dev) {
-		int ret = pmu_dev_alloc(pmu);
-		if (ret)
-			return ret;
-	}
-
 	pmu->cpu_pmu_context = alloc_percpu(struct perf_cpu_pmu_context *);
 	if (!pmu->cpu_pmu_context)
 		return -ENOMEM;
@@ -13093,6 +13087,12 @@ int perf_pmu_register(struct pmu *_pmu,
 		__perf_mux_hrtimer_init(cpc, cpu);
 	}
 
+	if (pmu_bus_running && !pmu->dev) {
+		int ret = pmu_dev_alloc(pmu);
+		if (ret)
+			return ret;
+	}
+
 	if (!pmu->start_txn) {
 		if (pmu->pmu_enable) {
 			/*


