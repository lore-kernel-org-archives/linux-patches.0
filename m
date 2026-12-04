Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380643;
	b=m2Fx1vsfuHXm/ofnCAd7Q29uvmWYMrKXJCwyuuriEuhIZWARBl6sa+b+aXAgZTQdCNki
	 /JS2QIrgr656UIbw0PlgPKhgSY3nQtdX4HyHx4AXoDFSZbDjqH1cFqcRXRUxNxpFMwBCE
	 LKRCYdsLjOEAX1xprRum8U5zBYV8cC479EjXID1dEVW6XAOiSVJrpMA5ur9nnWNiij/K3
	 8WkTZ190F1Zu3nExzTtU/KM60hcZ8MLzMfF22hhRXRBS4JpKby019kC4WjUoGXrkcSa9w
	 c199YZwatXt0b7ARdEkMbOOx2SrVa2v5uj2VSxMYTXHlxubuAk1l/JmqZfUwyxNQDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xTLIN8K4rntIpdvZX3taWODzo4+Da4jqrxofbV7/Bsc=;
	b=YAmSiVdKH2M4qkv95hA9IUdRVcrhyjPZtPF+0/eLH1hjSshdnUUHp1idf5kxaCEb1sc/
	 wVbQXcI8leOwt+Tve/nlaeupdgOc3/1F4fSl4XD12OGRZm3xbax0ysFTiYZdJVxmZyNwb
	 N7wXnHUE8ZbyERwJ3N3ZskYrCI7n/E8hk2gh225G9SEwycRPjtE1LlM0g9CVkhNq6qRWd
	 pqiUdiI3M8aJWtIEy8ysHlzpkECwStNUpZ8bLmeFIIfMpF6aZHArQBi8WyAqmEgTz3N+u
	 C+oO1S3xMnfqd42gdgCYRmfYm8u7DMd4/9bP909Ev7SA5XGLjrMbq2YTPtnczskxjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FWzRVpzC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538BE606A33A;
	Fri,  4 Dec 2026 10:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FWzRVpzC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27DF1F000C2;
	Fri,  4 Dec 2026 10:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380643;
	bh=xTLIN8K4rntIpdvZX3taWODzo4+Da4jqrxofbV7/Bsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FWzRVpzCTWwN28eV0GSPAKlqDe6XDwXH3J10tWw3cGWwbmt7gO+F6z7c5BUeIToXz
	 t4/IseXey0apWBUEgvqWzThNiK8NvSF9OqaemkpbNe8Frzf5Gjq41Tf7+2vqIXpItb
	 OERgsM7SMsd0EyGzyQNKtN+RbIJ+8eojWW4DWD4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Aleksander Czerwionka <aleksander.czerwionka@intel.com>,
	Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Subject: [PATCH 7.3 364/742] drm/xe/query: Use ordered clock reads for engine cycles cpu_delta
Date: Fri,  4 Dec 2026 19:03:48 +0900
Message-ID: <20261204100644.752679794@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>

commit 65ef9dec511c018bcbe5993e9749c52c26e573e2 upstream.

cpu_delta is meant to bound the time taken to read the engine timestamp
register, but it is measured with local_clock(), which on x86 is a plain
RDTSC that is not ordered against loads. Either end of the window can
thus be sampled while an earlier MMIO read is still in flight.

A reproducer looping on DRM_XE_DEVICE_QUERY_ENGINE_CYCLES on BMG reports
cpu_delta as low as 18 ns, while the MMIO read alone takes > 1.5 us.

Use ktime_get_raw_ns() at both ends instead. Its clocksource read is
ordered (rdtsc_ordered() on x86).
With this, the reproducer reports min/median cpu_delta of 1567/1745 ns
and no short values.

Fixes: 7793d00d1bf5 ("drm/xe: Correlate engine and cpu timestamps with better accuracy")
Cc: <stable@vger.kernel.org> # v6.8+
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Suggested-by: Aleksander Czerwionka <aleksander.czerwionka@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Link: https://patch.msgid.link/20261111090401.975803-2-sanjay.kumar.yadav@intel.com
(cherry picked from commit 146dec4ce1f0794fefe5ad1d549655745358b515)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_query.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -6,7 +6,6 @@
 #include "xe_query.h"
 
 #include <linux/nospec.h>
-#include <linux/sched/clock.h>
 
 #include <drm/ttm/ttm_placement.h>
 #include <generated/xe_wa_oob.h>
@@ -97,13 +96,14 @@ hwe_read_timestamp(struct xe_hw_engine *
 	u32 upper, lower, old_upper, loop = 0;
 	struct xe_reg upper_reg = RING_TIMESTAMP_UDW(hwe->mmio_base),
 		      lower_reg = RING_TIMESTAMP(hwe->mmio_base);
+	u64 delta_start;
 
 	upper = xe_mmio_read32(mmio, upper_reg);
 	do {
-		*cpu_delta = local_clock();
+		delta_start = ktime_get_raw_ns();
 		*cpu_ts = cpu_clock();
 		lower = xe_mmio_read32(mmio, lower_reg);
-		*cpu_delta = local_clock() - *cpu_delta;
+		*cpu_delta = ktime_get_raw_ns() - delta_start;
 		old_upper = upper;
 		upper = xe_mmio_read32(mmio, upper_reg);
 	} while (upper != old_upper && loop++ < 2);


