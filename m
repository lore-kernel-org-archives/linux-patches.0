Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439816;
	b=KN2kE2+bK2gPUsyeqX7pAPWMy6qz8f6yAtJhWk9x3dwVrB6MZuRKVJeE7NJ+jHur3d0U
	 UYBiXXrlPY9Z2ekRyAyY8eDThvvYrQ4GVUpmX6KfmPlHhbRWOwZmwrlLXaX22qhVu9U/O
	 NXrKKhmEHqgS35lDs4Mbo1YH5yIf+J/U3wDoDCxTDAuRvr1OEA5CX9yNACtmelTXg4WRT
	 pv02eZGQfvMSatdTgS7nIg75mX1aOSZjCw1d7TvG0tIx4uVUsR6LEtlxLXvghbdjv0NeX
	 yKgDdgqneV1qTm0H35jEDhMB1QRFa2prZny0B/KIuN8u3qDVup2DwuwXlBmiHHL8qvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nVLET6QKwkXqTCSIWMAEykFILl6cuW8h9jSKFCeFBic=;
	b=KG61+BxAbVgiRGK7diOT7xHMXOFx6RAV2KUVybRnrlv3IEICulkRT6V1YtRMeIcmht4m
	 JxhYAhzVioea87Rr8Au2PySCoO2xeVV8uMzTGpps0NRkOCcewGIdm6twZbdPKC7vxgr9f
	 MlABJqhtvtS8GEqHKA00Sn0DzTjQhSXVsKY5i0j5CqDqoC2YdRuEQfGT0qRE7+atUh0qx
	 Kw9JhIN1i3Fm2Foe+F2lI/kgl0PBs6DZVsfL396KPGczNLtaMW4AlNfhB1aUu+3akS7jJ
	 joKz5HmkW4Yc6qyNgm6xeot8aW9nOU6LN2ijws7tXzT5TTl7GyM/3vzHyOwkBonKY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pdYOzbtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A12606A31D;
	Wed, 16 Dec 2026 16:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pdYOzbtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFCB1F00936;
	Wed, 16 Dec 2026 16:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439816;
	bh=nVLET6QKwkXqTCSIWMAEykFILl6cuW8h9jSKFCeFBic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pdYOzbtGX5+5BcWE3YNDQdJQr2YGgYnP4xXpuG1ZwLuWtQaLb+MR156enKLmdV7QU
	 ObGUvJPAJIri0SQG2JkyCKmmO6K0gxVgQ3DXYrCRMWUL5tMJMPZvJYWouPF3KRx+sD
	 nmfkCHFVAn0sHzaK5GZLdjmG0lHbsgiGKdRSiQSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 830/986] perf/core: Fix perf_pmu_register() sysfs race
Date: Wed, 16 Dec 2026 15:51:29 +0100
Message-ID: <20261216145348.818991168@linuxfoundation.org>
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
@@ -12883,12 +12883,6 @@ int perf_pmu_register(struct pmu *_pmu,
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
@@ -12907,6 +12901,12 @@ int perf_pmu_register(struct pmu *_pmu,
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


