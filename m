Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933500;
	b=SVj1oGTFqevaCavSNpAU6hCW/8HkSszsO+7iTQsSCXr6ySGvAdig/g3p/AEc/gjUQ/HS
	 qyIzw4zIkS6oWsTcvAVFZcHegFREHzTjXywKF3SE0n16AnIkR9kZ3nrrsSyETOWF/snpz
	 rJ8i/zG0ouGLEmDVAnhnLNk49Y/fOqMYXG36WJAQ2m0/8sqtD4MNsXBCq+kR0dEsh7Yot
	 U018McXsP9N46EoJJguZH/I87HPiu8Z1xcGP4d+WF5+8iYhPIDuI59BgZS7cX3kxmT/b0
	 1DJ38yfv877p4JbrdpMTH6LhKCaG4HfEH4BRvumZKk/LHE667PbVsK5CWrHJhO90pTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0ZCePPqpqHO4nJBXYR7QHlA644+Xmkyx9X3d2tZFLU=;
	b=fHG1U0xG7yygxW594Q7KRApwcw22ZRyUlBtOV9QFZgJ9US1CGJ3gWTjJ2J6nlZGf1+X9
	 jg5bhZbE3verTiciwmMS+GgkERmB4pIC1nrtx3yMro6pxRQsAxQ69tHLfXgr0/00dOSAt
	 WNE+qWi9NspX9ILikH8Oe75Fy6TNlQnB2tP60zdCJG0urDByrDcUm9WGy7rh5hzGF9EsF
	 Z38LaoZol3kPN5rzKATC5Tgr3rOtJ4JjwSK4DnSlIjMLNQLftR7YdzdLritbAhsgNYqwp
	 pd/H5XeA4AMJAOwo1qvZTm04h2nYA3U3CEOv2TfL6eKJWxeunFdD8Hnp9KVCnQyrW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kvHZB+3R;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D2A606A31A
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 20:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kvHZB+3R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933499; x=1828469499;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V0ZCePPqpqHO4nJBXYR7QHlA644+Xmkyx9X3d2tZFLU=;
  b=kvHZB+3RltvucSGhg4vtM0+I+1V4MhAmY/knbQJpmTU7SociwLiHXQw0
   Wk3xWqRxU9pxeWWLCjIwQrjR1DiBjsu9BSoWRMkzQ+EdmZZ+asVO4AZg/
   j2HMyIj1wRb/sWKOq0JMIrsYo+ng0fGpPsWKrPvcB2JIxSUqT+IvWfIQG
   p5FDb7w/x0aWryF2/Qt4l+9++SUOuuRgB0S13szub8uozz6vuTCojADVZ
   NxhtDgSAr0ECiDl/muIV6YP6dXnJM+uHMiNrrsTMERh0wLcKCuKj2iLiV
   FIIrpcKxMgFqtsjs7qHLlTyl7sc0QjpCR+r+LBqmQ+RjzNl+9YWBZS1gL
   A==;
X-CSE-ConnectionGUID: PUKjlSZCSgWmOGYl60vWrQ==
X-CSE-MsgGUID: UgqOGj7dSGa3/7c/bVf9+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5929112"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5929112"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:37 -0800
X-CSE-ConnectionGUID: rwdqBuU6Q22N0k7rCIPaQQ==
X-CSE-MsgGUID: JYqkkzfqSHWLIFLVe6xX0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17638081"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:37 -0800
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
Subject: [PATCH v4 2/8] arm_mpam: resctrl: Use find_component() when allocating a domain
Date: Thu, 10 Dec 2026 12:11:25 -0800
Message-ID: <9cbd5b74e4e5c148b49f617ffa2387810b4e736d.1796932700.git.reinette.chatre@intel.com>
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

mpam_resctrl_alloc_domain() starts by checking that the resource's
class has a component whose CPU affinity includes the CPU, and fails the
domain allocation otherwise. When the resource supports allocation, that
component also backs the control domain. The check uses an open-coded
walk of the class's component list, while the same function uses
find_component() to find the component backing each monitoring event.

The open-coded walk duplicates find_component(). It also holds the SRCU
read lock until mpam_resctrl_alloc_domain() returns. However, the SRCU
read lock is only needed while walking the component list, and
find_component() holds it for that walk.

Replace the open-coded walk with find_component().

Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Ben Horgan <ben.horgan@arm.com>
Reviewed-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
---
Changes since v3:
- Add Ben's Reviewed-by tag.
- Add Shaopeng's Reviewed-by and Tested-by tags.

Changes since RFC v2:
- Add Jinjie's Reviewed-by tag.
- Add Jinjie's Tested-by tag.
- Shorten changelog. (Ben)
---
 drivers/resctrl/mpam_resctrl.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 242dc1552b89..a6dcea58502f 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1632,21 +1632,12 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	struct rdt_l3_mon_domain *mon_d;
 	struct rdt_ctrl_domain *ctrl_d;
 	struct mpam_class *class = res->class;
-	struct mpam_component *comp_iter, *ctrl_comp;
+	struct mpam_component *ctrl_comp;
 	struct rdt_resource *r = &res->resctrl_res;
 
 	lockdep_assert_held(&domain_list_lock);
 
-	ctrl_comp = NULL;
-	guard(srcu)(&mpam_srcu);
-	list_for_each_entry_srcu(comp_iter, &class->components, class_list,
-				 srcu_read_lock_held(&mpam_srcu)) {
-		if (cpumask_test_cpu(cpu, &comp_iter->affinity)) {
-			ctrl_comp = comp_iter;
-			break;
-		}
-	}
-
+	ctrl_comp = find_component(class, cpu);
 	/* class has no component for this CPU */
 	if (WARN_ON_ONCE(!ctrl_comp))
 		return ERR_PTR(-EINVAL);
-- 
2.56.0

