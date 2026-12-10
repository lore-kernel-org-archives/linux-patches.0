Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933499;
	b=2cRMXtUE0FYYnq8tZ6lteN/Ruykkal7UZFk/kpfNY3n2Sfq0Qy8nZCvSxuvbZ/bIt3JL
	 MuN4qs2nOXOoXoRFD3bkzJ45oI1HFl92XZt/WH0J4Iz0EhC5H6Vs/Hc31UNHN0eET1hhg
	 NKLOllAzfF48W3MaimveR1kPGOQ2+BjUCv7zTEj5CIOudOwLJr9h5jxCYrkVg7GzEZokp
	 IAk6RMWCXVxSENHDhfW1240e5ZdjPrx+3ReM0MwXI9gPcZFswjNGEFGNtcS9x5uG9bLU2
	 vXeO0xt5tbErpvWYzbbP7/E2E0rds2Z7pqyQVa9wzwG+2HFPoZ7mYD4EDxY+5SHnVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BVfD52+nqmJj+IR3Zt59oCIpjZB+a9LzucYjGhOMTMw=;
	b=ql7iMZMe6WubY2uDryd+4ON0ZfU0WfLWyyFmE/MQ8gQU3wOxEGQ3uD9QHxuxo1VyVOQv
	 +J5ruon+PjSmGhZDdvGPd3ov0GMkPYLFaOfIS4f+ato61hgJewtaDS5q3JItlFCD1q4ug
	 dc0kXdTyO8xCYZYgASU9N2IgM+zq9UVmQmj87CGl8N18uNBdgj3YM0uqb2t9rz6ctPqvW
	 sTbRuW/fwOyZfWk/VSwthXsupVkYu6dJWukOOvtgjypf/Oe895hGpRjfssPXauiXyxi2h
	 DvcOJJcQvoHd3c6sFuTvoO5cjVEu6iKzYwDa1Yf5J9GJp3zQVqnzy1cn/jkrhlpSrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZEceXoY;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83556606A330
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 20:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83556606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jZEceXoY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933497; x=1828469497;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BVfD52+nqmJj+IR3Zt59oCIpjZB+a9LzucYjGhOMTMw=;
  b=jZEceXoYiV61ifBrRWPXKcYJThMFF+cGHh+RHe+G/Mo1FimA+vvv5pCi
   XaMAt0+6zb9nag/NvDfmxLGNkRMgLzUhMQaJTdUIQs1/4wsOKvT9M/oH6
   4EAcAv5LU38bwaiTDSVLsaiHQ0Tsao3pLg0OJjzsKk+yAzXtWKrq3g7mr
   cq+I7+oWA2AIzSJDzkTfT7AFcyZKZTuoTLPAA1TcuAis+iUyfx3LZHL5G
   Ryp94KOCS+0n+GIurZMEOTb0UiEjO0MMeq/bZyAv8fKMACodH5TNYBg5s
   +RfX+2pks/+rw283mjfZJ9I7oNSOKeYizI7/1qLWwsVuY6xLIi8yraL3N
   w==;
X-CSE-ConnectionGUID: BUJqTTidQgKjkupx5yUQ1g==
X-CSE-MsgGUID: hWiSbbh0TXmdBSjFEsUc+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5929093"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5929093"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:36 -0800
X-CSE-ConnectionGUID: Z+R3/1zzTbWDg8Nyy55Exg==
X-CSE-MsgGUID: 8Dt0PghCQ4+AbuDOxgYfkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17638074"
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
Subject: [PATCH v4 0/8] arm_mpam: resctrl: Separate MPAM domains
Date: Thu, 10 Dec 2026 12:11:23 -0800
Message-ID: <cover.1796932700.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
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

Thank you very much to Ben, Jinjie, and Shaopeng for reviewing and testing v3.

Changes since v3:
  - v3: https://lore.kernel.org/lkml/cover.1794283825.git.reinette.chatre@intel.com/
  - Rebase on top of v7.4-rc6 since arm64's for-next/mpam does not have
    anything queued at this time.
  - Replace find_mbwu_mon_comp() with find_mon_comp(), which only does
    the lookup and so can also be used by resctrl_arch_rmid_read(). (Ben)
  - Add tags from Ben and Shaopeng.
  - Please see the individual patches for their detailed changelogs.

Changes since RFC v2:
  - RFC v2: https://lore.kernel.org/lkml/cover.1792443633.git.reinette.chatre@intel.com/
  - Patch 1 is new. It adds find_mbwu_mon_comp() to replace the duplicate
    code found in resctrl_arch_cntr_read() and resctrl_arch_reset_cntr(),
    as suggested by Jinjie.
  - WARN when domain allocation fails. (Ben)
  - Squash three patches into the patches they build on. (Ben)
  - Move "Require a component for each monitoring event" ahead of the
    structure split so the check it adds precedes its first user.
  - Fix the mpam_resctrl_get_mon_domain_from_cpu() function comment that
    still referred to the control component.
  - Add tags from Jinjie and Ben.

Changes since RFC v1:
  - RFC v1: https://lore.kernel.org/lkml/85ca29e89eacf12cfa7071249419e7cadb8f0691.1788220029.git.reinette.chatre@intel.com/
  - Give each type of domain its own structure instead of duplicating the
    shared one, set up each domain independently instead of undoing one
    domain when setting up the other fails, add additional verification
    checks.

The MPAM driver represents a resctrl domain with a single structure,
struct mpam_resctrl_dom, that holds both a control domain and a
monitoring domain. On a system that supports both allocation and
monitoring, one instance is created for each domain and its two
domains are added to the resource's control and monitoring domain
lists.

Holding both domains in one structure requires control and monitoring
to be done at the same scope, and ties each control domain to a
monitoring domain. This does not fit the proposed support for multiple
controls per resource [1]. There, each control of a resource, for
example a "min" and a "max" memory bandwidth control, has its own list
of control domains while the resource keeps a single list of
monitoring domains. With one structure for both, every control domain
would come with a monitoring domain of its own, which does not reflect
the resource.

This series gives control and monitoring domains their own structures,
set up and torn down independently as CPUs come online and go offline,
in preparation for supporting multiple controls per resource. Along
the way it stops failing CPU online when a domain cannot be set up,
and adds checks when setting up a monitoring domain.

  1     Share the lookup of the component counting an event
  2-3   Preparatory cleanups of domain allocation
  4     Do not fail CPU online when domain setup fails
  5-6   Preparation for separate domain structures
  7-8   Separate the control and monitoring domain structures

[1] https://lore.kernel.org/lkml/d258a32f-12d5-464d-abe9-4720fb3e44b3@intel.com/

Reinette Chatre (8):
  arm_mpam: resctrl: Add a helper to find the component counting an
    event
  arm_mpam: resctrl: Use find_component() when allocating a domain
  arm_mpam: resctrl: Rename ctrl_comp in mpam_resctrl_alloc_domain()
  arm_mpam: resctrl: Do not fail CPU online when domain setup fails
  arm_mpam: resctrl: Split control and monitoring domain setup into
    helpers
  arm_mpam: resctrl: Require a component for each monitoring event
  arm_mpam: resctrl: Give the monitoring domain its own structure
  arm_mpam: resctrl: Rename struct mpam_resctrl_dom to
    mpam_resctrl_ctrl_dom

 drivers/resctrl/mpam_devices.c  |   2 +-
 drivers/resctrl/mpam_internal.h |  11 +-
 drivers/resctrl/mpam_resctrl.c  | 338 +++++++++++++++++---------------
 3 files changed, 189 insertions(+), 162 deletions(-)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

