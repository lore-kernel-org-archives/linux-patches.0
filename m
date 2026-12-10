Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933499;
	b=HLc/ga2lpbW4CxNPUEUA+92xZB4zL8+FrPUgNAMZxdODITf+pK+fN6/le/pAhDNI6CFg
	 c6kRHNFJSKAeOppwZi89Ped+4E9ttasQzehK8mk7kSNO7v6nH+uCFbQCLlCgmsYq/3brb
	 Unh6gC3QZibz8qY1GkMexL4CeiO7Rs+3UbRU24C1gvRb1wVSCoJr7xBVvhHNKfqYZFdhV
	 CcZipaS5wd6hD1lE25xbI9ztGXd6/2U9iGVjWjMuOpnV1GPwUMocOR6tbj22Fi4zT1rLl
	 nfguK0rj5YabYkiBXNicUIFZ8uEgbaXjZXLvxYsb6hG7oUHucSQpKTxFYfjzin8euuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1VwQrS0IY0mAVck6HxVruRhEZY030O7Wci1zcAEAWgo=;
	b=EFE1It/zGKER+1S1VnVzm3E1iRhYuMglfGCkDVNPWnxn9jNfeEJiWxH6mZgI0fScU/Ef
	 lwHf9OSmN6u5clTg+ZBNDcVMTrl9EmUzCIAbEpEG2KzbaOi/kiLO2Q38K7ViXoSpHXf4J
	 l163Uvcf73tMtx6opcuv3NyNyaREv7cM9aUEa2PJM8WRcCpLujOsu+b1BWhiU08JBtTen
	 rm0rNk0CvFpE8oAMAF0HUl4oDhT9R3dse8ZWLeCGTjD7u9/OEVHYthu6VpFRuwK6ReOv0
	 XM/ItcSZ7hWLmWSGhKtoGVPcBVBG+J/A9W+omNPrX+PNgoejBBDg7PQ9Sa/ItOu75Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5HcUVWT;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E5A606A32D
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 20:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5HcUVWT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933498; x=1828469498;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1VwQrS0IY0mAVck6HxVruRhEZY030O7Wci1zcAEAWgo=;
  b=P5HcUVWTwry6tP8nfBT15y06B8fGZ8p2Zp0OedbmAWrS59PE4SvQxnkZ
   bA2DFbXl3f1Y/EkJk71526JML0W4HWSkilpxYtELMG4H+1SF+kJU1ZMGY
   AmaoWX/ebn/5c8KncxzQNihr/wTua3kJDqFnDUmDa5xT9ded6cSypJMoS
   2givGPab8Xxx/VAgGFFpg0rdRCDwVVHG/PUWvIqVakpaRS8pm2m8qje7g
   hHWXa5lkdUObp7z5QknSL8YtJqHqwS+mbewp7ajGA8gVoklwj9PUtNoZv
   /zxd8YJ8rZDV5J43wfkieygAGs3Q10HaS8EWJRccOwvJ2nGbsLZbCPZV6
   g==;
X-CSE-ConnectionGUID: kE2KBllfSBWdLNVm0W+HTg==
X-CSE-MsgGUID: bIuAxRQmReKMJwFSHrysNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5929103"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5929103"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:36 -0800
X-CSE-ConnectionGUID: L+qxIx7iQKCfRprwY/gy2w==
X-CSE-MsgGUID: hhBNeli9QqaeT9uBKMX1fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17638077"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:36 -0800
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
Subject: [PATCH v4 1/8] arm_mpam: resctrl: Add a helper to find the component counting an event
Date: Thu, 10 Dec 2026 12:11:24 -0800
Message-ID: <434ef098b8127c21fe0efebca0bf1821a7a75b06.1796932700.git.reinette.chatre@intel.com>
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

resctrl_arch_rmid_read(), resctrl_arch_cntr_read() and
resctrl_arch_reset_cntr() each find the component counting an event by
converting the resctrl monitoring domain, or its header, to the MPAM
domain that contains it and indexing that domain's per-event components.

Each copy depends on how the MPAM domain embeds the resctrl monitoring
domain, so all three have to be kept in sync by hand when that structure
changes.

Add find_mon_comp() to do this lookup in one place and use it in all
three. Leave the checks of which events each function accepts in the
callers since they differ: resctrl_arch_rmid_read() only reads cache
occupancy, while resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
only handle bandwidth.

No functional change intended.

Suggested-by: Jinjie Ruan <ruanjinjie@huawei.com>
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
---
Changes since v3:
- Add Ben's Suggested-by tag.
- Replace find_mbwu_mon_comp() with find_mon_comp(), which only does the
  lookup and so can also be used by resctrl_arch_rmid_read(). (Ben)
- Rework changelog.

Changes since RFC v2:
- New patch.
---
 drivers/resctrl/mpam_resctrl.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..242dc1552b89 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -510,12 +510,21 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 			  CDP_NONE, closid, rmid, val);
 }
 
+static struct mpam_component *find_mon_comp(struct rdt_domain_hdr *hdr,
+					    enum resctrl_event_id eventid)
+{
+	struct mpam_resctrl_dom *l3_dom;
+
+	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
+
+	return l3_dom->mon_comp[eventid];
+}
+
 /* MBWU when not in ABMC mode (not supported), and CSU counters. */
 int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 			   u32 closid, u32 rmid, enum resctrl_event_id eventid,
 			   void *arch_priv, u64 *val, void *arch_mon_ctx)
 {
-	struct mpam_resctrl_dom *l3_dom;
 	struct mpam_component *mon_comp;
 	u32 mon_idx = *(u32 *)arch_mon_ctx;
 	enum mpam_device_features mon_type;
@@ -529,8 +538,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 	if (eventid >= QOS_NUM_EVENTS || !mon->class)
 		return -EINVAL;
 
-	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
-	mon_comp = l3_dom->mon_comp[eventid];
+	mon_comp = find_mon_comp(hdr, eventid);
 
 	if (eventid != QOS_L3_OCCUP_EVENT_ID)
 		return -EINVAL;
@@ -547,7 +555,6 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
 			   enum resctrl_event_id eventid, u64 *val)
 {
 	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
-	struct mpam_resctrl_dom *l3_dom;
 	struct mpam_component *mon_comp;
 
 	if (!mpam_is_enabled())
@@ -556,8 +563,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
 	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
 		return -EINVAL;
 
-	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
-	mon_comp = l3_dom->mon_comp[eventid];
+	mon_comp = find_mon_comp(&d->hdr, eventid);
 
 	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
 				 USE_PRE_ALLOCATED, closid, rmid, val);
@@ -604,7 +610,6 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
 			     enum resctrl_event_id eventid)
 {
 	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
-	struct mpam_resctrl_dom *l3_dom;
 	struct mpam_component *mon_comp;
 
 	if (!mpam_is_enabled())
@@ -613,8 +618,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
 	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
 		return;
 
-	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
-	mon_comp = l3_dom->mon_comp[eventid];
+	mon_comp = find_mon_comp(&d->hdr, eventid);
 
 	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
 }
-- 
2.56.0

