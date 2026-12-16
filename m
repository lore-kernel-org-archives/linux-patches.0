Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442360;
	b=CNY8Wn5RP4YHLrrzRC8oLahCQzJu1iceW2142TTkIIEZR236AwNgEGYtPxShPrDpZr9g
	 QiD+Ail+HclHJO5YoNiutPXgRyw9Nvg39cD3wLHRx/j++RKFeZddXY/xMJF7/XutYZFkF
	 l74NJ4+3R6ZOd+w34Sw+bHT0MxhyCjWpSkWKFmiYX+6BfHQ0U9lldnGL650RdUrYjXo5s
	 4gLaON8wBkgdhCGMxt4yN3JYxkExzb5LZELeoTI5ftVqFaouOuhiF9siwbYLvNmzjoos/
	 Ig5vM0V3YZ5g3EVz5QpPJRcFlmY4mH7Cdv3MnyfMTacK4pxTllx7Ge/tg/BT+n+Daag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H0qvTRoUt8hZ/NUjP50d4mjbguXK8aX1sQog8GMOwbE=;
	b=DkpnQ+4ireHH6jKri7n0HNhXPq1FDYFNT1c257cnIWTjA3MZcmUKDrMKHg+w4G0TpJme
	 MI3Cy7ZWkeFuDrH1Cey3UE/5hnnAHMNMqD1j82pSudsx/Gh3XgCrAQp66m5jhXvLnimUr
	 q/UADaOXLmcHZMPuYeFNwxgAWPK9zCEVuQnrJlPd/i9bqQ/WClkOJXewQc+HXlH7pnyD+
	 2DpuoW+1rKLb0jH5aGwosT+Hv0OUszK0FOQNzUP11aDnlFxXbUK6zrFSV8gd2wdsswGY0
	 GHbi7Sr08+UMyt5RI8tz8amKtUJBGgemnZ/zaPiWHBFAJp+M1l6z5ujKo3dkNPbbyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2APj5vXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CCD606A31D;
	Wed, 16 Dec 2026 17:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2APj5vXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91BCB1F00936;
	Wed, 16 Dec 2026 17:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442360;
	bh=H0qvTRoUt8hZ/NUjP50d4mjbguXK8aX1sQog8GMOwbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2APj5vXpHNwnYc1+Sqo0CIb/tmqShOd+F8q69rmw4eipV8ha3aDvgyZgkKIcQ2wHo
	 ZF0P4UoXJO5CaXMYTvw5N5oX9gSjqwIQZokntuAdPikeeb6tKA0oVB00pbsEKW02NL
	 kpgEHdaNrtHsUpnH4YTnNWDvK9AsRMfYny6ZJkNc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 719/747] perf/core: Fix perf_pmu_register() sysfs race
Date: Wed, 16 Dec 2026 15:53:09 +0100
Message-ID: <20261216145324.596653413@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -12008,12 +12008,6 @@ int perf_pmu_register(struct pmu *_pmu,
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
@@ -12032,6 +12026,12 @@ int perf_pmu_register(struct pmu *_pmu,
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


