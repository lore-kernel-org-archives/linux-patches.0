Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913819;
	b=KFgHMZzFBeRY6gfMkRZQIR3XEcYBf/6Of45cxw8kQW2+vs+8DuZry2HHe3aSQgvlbcAc
	 zun+xNfAtDYgLLMsp9rGWMd19XALKVYq/+VEWZKoZ6cY94GK/m4CftGbGx21vzib82zsd
	 GtgGEuO98G7sB6UWe54ybe0Pmfe0NVRRciTcDVSyBAizWiPwpEemZrggu65Sc8P3o4KP5
	 7zRTo2HbHaPYB7lCg3Q9bLS/MIaYQSKFtQsAj+ix/cxQXdQyS3qxzOsgDvxjNVQ2bpbfm
	 Xi36qJZ1aeTkRky7OLtNjNsj1+q5ezdTSjGJeza+IuBYLVaFseE3IPnaLkCz7oHhxKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=20ZVpBN5aXC+1356v7CWjdp/oxfmF9PXFOXASsVk9jM=;
	b=UFp1k/LGS6jao2FZZNWwofx+saCp92391XV7lEoRaaNphX4WqyiVr+xDdW7BWhfEUm4V
	 O8u2Eh2xK/CnNrLcJ2N9sdH2FcDmxLkpZHGVuBpqwxkgr/5GouIc+TWazyiRn6lXvwdeF
	 NgyAwhyuPqhmboPyeaout0XCsFKj7Xl4AuhtoyNNdtYhYFPKNNE92TPQDQIPBD1Q2CXAO
	 /ltVHtnaHrhnR026We2xUCsZ9WdhGwgOJK3MTM3kAXgEKFEDCDB9YanqUZnqfogTGVQCb
	 ndlIPkAXghaf/wtT3z41MlRBBFW+dtpz15gkaRLE0gMUDy6BNhKXx94N0Qa8W1RuzGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PL90RDac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DA0606A31D;
	Thu, 10 Dec 2026 14:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PL90RDac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F811F00936;
	Thu, 10 Dec 2026 14:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913819;
	bh=20ZVpBN5aXC+1356v7CWjdp/oxfmF9PXFOXASsVk9jM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PL90RDacPdtobI0spXQb0n44QYRjgcZ3yg9hUfBDg0aToW9+AfISl2hWf6Pkla1Kx
	 qrnwXE2xE+wqPjDdeLC/robxTxIoXzOhLvdwBiqhk1/ZtckCgzbdZBwx2PF9HtGfPB
	 FYfMssubJ18WXEitHj+FqdqwmkOUS5vgdS2GV+fY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Aleksander Czerwionka <aleksander.czerwionka@intel.com>,
	Sanjay Yadav <sanjay.kumar.yadav@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 046/592] drm/xe/query: Use ordered clock reads for engine cycles cpu_delta
Date: Thu, 10 Dec 2026 14:31:57 +0100
Message-ID: <20261210134033.512387439@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>

[ Upstream commit 65ef9dec511c018bcbe5993e9749c52c26e573e2 ]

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
[ sashal: applied to __read_timestamps(), which this tree has instead of hwe_read_timestamp(), without the xe_mmio conversion and the hwe_read_timestamp() move ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_query.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 46e37957fb493..15a93962d39ee 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -6,7 +6,6 @@
 #include "xe_query.h"
 
 #include <linux/nospec.h>
-#include <linux/sched/clock.h>
 
 #include <drm/ttm/ttm_placement.h>
 #include <generated/xe_wa_oob.h>
@@ -94,13 +93,14 @@ __read_timestamps(struct xe_gt *gt,
 		  __ktime_func_t cpu_clock)
 {
 	u32 upper, lower, old_upper, loop = 0;
+	u64 delta_start;
 
 	upper = xe_mmio_read32(gt, upper_reg);
 	do {
-		*cpu_delta = local_clock();
+		delta_start = ktime_get_raw_ns();
 		*cpu_ts = cpu_clock();
 		lower = xe_mmio_read32(gt, lower_reg);
-		*cpu_delta = local_clock() - *cpu_delta;
+		*cpu_delta = ktime_get_raw_ns() - delta_start;
 		old_upper = upper;
 		upper = xe_mmio_read32(gt, upper_reg);
 	} while (upper != old_upper && loop++ < 2);
-- 
2.53.0



