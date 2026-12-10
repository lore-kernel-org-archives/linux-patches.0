Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933500;
	b=xzVnh7W7Tge3kIJtuO2Y+htxa0YzYSLT7ebSBjIIbZhBGcK2I+UQO8jZQgpNkz4FNfxs
	 sjjKgry98qMQ5IJGcC63CU2IUK+s6bT3HxRTGy6OOJfHoBOfFbttWcVWdwlOCxqDKUWPO
	 0Lz50H/KjWBiZdfrWCDjrffOSKsJXmg9lN9MqG399E/K5pDeqfpQ0gvz3GqXQIYefRJAv
	 OyOGbv39GDadYCOzQc7nYS4tXYiFoahb/zMgr152DrgXzkdu7p16L6BBJNWH/73X0Wzm0
	 k2lcYrf2EdlBJz3mOkGYbqtLGFHMSHXZVkD0uLZpwj2l+ywoYXktgG9FyfFvMX+8a/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ietmL1P/v6HxcqJLZzZPchgbTo2n1HpSpXcH3OXsIz0=;
	b=Zt5VkHcNCANJqcFTN2yhm/VW2wMUFApEb4rPwhHvKfsbiaoweXMeCdvLdHAWFTbmCGWw
	 qdOBTP/6QQYdPYVZCVLYR5M8qi7hgAvXuYgNL7JwI9cgXAcEmu7YV8PL5bHuh/QRVOyqs
	 CCtua6ChRVmEZzAvCoRMRv0zrFrRTv2sduRiQLv5lLKNtoKmaH8rC9r/QeOPHEuPOkHMT
	 CpdmoQS3pOIZqdBeI1ZeHpelQauV1bOf6hrS3B9woLbQU4GnLjw5LafeJFIchNflNgahd
	 mW3dbe1tEV8CPihD+JJ2nZDWmnRQEyFMb5ibLdTLLbIVE9+vXEZivDNa0C8tNTvuA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QhxtxEqQ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17034606A69F
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 20:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17034606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QhxtxEqQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933500; x=1828469500;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ietmL1P/v6HxcqJLZzZPchgbTo2n1HpSpXcH3OXsIz0=;
  b=QhxtxEqQ3uttxCYLJ68kAd0r01DU/G3EobCQ5otVP7fyRq/NEsTWx4zT
   6JF85K1X/RwTHUMMllzpWnguQDBhvLDFYt4oSoZIKMv0kJ0Cl4eianzXI
   BnMkA3CgVeS3d78qHLckz2KtunrnF2D9vsz0oklD4HE2pJg0OdAtQkwFJ
   y7ckGilLm/ql79TV/QyzTX5CCJrWNtohd6v0HfKrW0PMc5S40meyXs+IS
   Z/Qql5nz8GOQ+fFzz0RTZaAhoiBqPK76DPi4C+TQssfECc2mlxEO2CyyD
   B8Ok6/t7pnjZXgLVgjZu/8OnHyXYH+3oFvQ4Auh041WxEy12pALgUnKsS
   Q==;
X-CSE-ConnectionGUID: uFDYKK/NTZaG7DWHGvtm+A==
X-CSE-MsgGUID: hSJu7hMwSOi4AugMEDcJXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5929149"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5929149"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:38 -0800
X-CSE-ConnectionGUID: 2hMJ/s0rR0yGUZ42z/gpSQ==
X-CSE-MsgGUID: uxN71XEGQ4u+2NHdnlaQ+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17638105"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:38 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: ben.horgan@arm.com,
	james.morse@arm.com,
	Dave.Martin@arm.com,
	fenghuay@nvidia.com
Cc: ruanjinjie@huawei.com,
	tony.luck@intel.com,
	yu.c.chen@intel.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tan.shaopeng@jp.fujitsu.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v4 6/8] arm_mpam: resctrl: Require a component for each monitoring event
Date: Thu, 10 Dec 2026 12:11:29 -0800
Message-ID: <dc343188738e518fa653ce6c8c658b6efb9dd371.1796932700.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796932700.git.reinette.chatre@intel.com>
References: <cover.1796932700.git.reinette.chatre@intel.com>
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

Setting up a monitoring domain looks up, for each monitoring event, the
component of the event's class that contains the CPU and records it in
the domain. Reading and resetting the event's counters in the domain
then use the recorded component.

If an event's class has no component for the CPU, the domain is still
set up as long as another event's class has one, and the event is left
without a component. Reading or resetting the event's counters in that
domain then dereferences a NULL component. This is not expected to
happen since only classes that cover all possible CPUs are picked for
monitoring.

Fail setting up the monitoring domain, with a warning, if an event's
class has no component for the CPU, so that every event of a monitoring
domain has a component.

Keep the check that at least one component was found. It now only fails
if no event has a class, and so captures that a resource that supports
monitoring has at least one monitoring event with a class.

Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
Reviewed-by: Ben Horgan <ben.horgan@arm.com>
Reviewed-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
---
Changes since v3:
- Add Shaopeng's Reviewed-by and Tested-by tags.

Changes since RFC v2:
- Add Ben's Reviewed-by tag.
- Add Jinjie's Tested-by tag.
- Move ahead of "arm_mpam: resctrl: Give the monitoring domain its own
  structure", which now contains a check that relies on this one.
---
 drivers/resctrl/mpam_resctrl.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index e808f7558624..82ede00fae5e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1670,9 +1670,11 @@ static int mpam_resctrl_setup_mon_domain(unsigned int cpu,
 			continue;       // dummy resource
 
 		mon_comp = find_component(mon->class, cpu);
+		if (WARN_ON_ONCE(!mon_comp))
+			return -EFAULT;
+
 		dom->mon_comp[eventid] = mon_comp;
-		if (mon_comp)
-			any_mon_comp = mon_comp;
+		any_mon_comp = mon_comp;
 	}
 	if (WARN_ON_ONCE(!any_mon_comp))
 		return -EFAULT;
-- 
2.56.0

