Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433964;
	b=w55WMTlbicymWSzL+6nNNP4MOpNt9KKgWv/l8+JgQ4RawOq7w5w6krA8s463ZYv/0WOc
	 miMuiSF68a2g7oWsyXragaNZMhBxGza81SzQA5HnEDpEbuGA118HCL7V5YvnkwS2GidLz
	 3exb915CVO7T4228Jx7754gT4IrVwwxAkfbzllLHlLcOiW/1rs9MnWowME8/QXWftTN7g
	 /HgOh1U3+mp1wCVr9vzowglyTowDCUCkZ/eOreRKCk+V1DeQVEEyRjhtzZcJvpqssYWkG
	 1PUVb0E9IBK0UbEcDBY27cq4S92+4Oyt3FRwSVRQH77Fdveq/K3nzQW+ezZuku5iQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IP+pl5sF75awRjIZVdb3Aec3o4PaXgNDv8PzQu+F8wQ=;
	b=jfrylDwE52wnZ0PfmxaKGhnCuHKGUW/otb+9rS+mRQJYtwsQEIfcyw6ecnJQQgEOBV/E
	 F8QwoFkXngpmQEdkDRskAz4b8e+uSZr3lG3mAxntXc8459DSPejR/caQfuPNPw5QA7ouT
	 ACBk7Il+48zR0CbTGJ3BljCu7UyHjcJy/3tNsUZywJinDQ9djZKARZ7HZJdsmjGrGKl3o
	 GcoS5uJJL9U59K8wqV92zrE0rNENFGxhN2osQr5IDdkmo3pHIowt3RGtsEm1C0jWYqynx
	 21VDPBgfB2J6C8ra5SS92LOtlMi8ny0cXiv3YuX+6wfJYZ+e2Wgx242w3mLWwgPl8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LKZdRcmP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B14606A321;
	Wed, 16 Dec 2026 15:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LKZdRcmP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE991F00936;
	Wed, 16 Dec 2026 15:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433964;
	bh=IP+pl5sF75awRjIZVdb3Aec3o4PaXgNDv8PzQu+F8wQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LKZdRcmPY5Rcsy081HA8jM1YIDygzwl5KluQGEEsTcZVGNDTKOPbV+uahS8v6Fl2R
	 eRmY1bClI87sUWgdauoWpBGvGPgpsdrFw07QfYIPEJ3w/KE7oc3igVRLQcATzs+gvq
	 o4LjlE2fmJl3wZEdsjJfMNgl2w/K9cScq4+VNM34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0391/1124] sched_ext: Dont allow unlocked kfuncs from ops.dump() and ops.init_cids()
Date: Wed, 16 Dec 2026 15:42:12 +0100
Message-ID: <20261216145352.194845426@linuxfoundation.org>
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

From: Kuba Piecuch <jpiecuch@google.com>

commit 4fec59cdc2f3cdcdbb71d665b53daf384b36d60d upstream.

scx_kf_allow_flags[] grants SCX_KF_ALLOW_UNLOCKED to ops.dump(). This
allows ops.dump() to call scx_bpf_dsq_move*(), scx_bpf_dsq_reenq_task(),
and scx_bpf_select_cpu_*(). When no rq is locked, these kfuncs acquire
rq, DSQ, and pi locks and may invoke nested SCX ops such as
ops.dequeue().

scx_dump_state() runs ops.dump() with IRQs disabled under scx_dump_lock.
Callers include the hardirq disable irq_work and SysRq-D. With
SCX_KF_ALLOW_UNLOCKED, a debug dump can migrate tasks and run nested
scheduler callbacks instead of only inspecting state. ops.dump_cpu() and
ops.dump_task() already deny these kfuncs. Remove SCX_KF_ALLOW_UNLOCKED
from ops.dump().

ops.init_cids() runs before the cid tables are published and before the
arena pool and pshards are set up. Its only job is to finalize the cid
layout. SCX_KF_ALLOW_UNLOCKED also gave it scx_bpf_create_dsq(),
scx_bpf_dsq_move*(), and scx_bpf_dsq_reenq_task(). Restrict
ops.init_cids() to SCX_KF_ALLOW_INIT_CIDS.

No in-tree scheduler calls these kfuncs from either op.

Fixes: 4c30f5ce4f7a ("sched_ext: Implement scx_bpf_dispatch[_vtime]_from_dsq()")
Fixes: 874fdc0e86e4 ("sched_ext: Add ops.init_cids() to finalize the cid layout before init")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -11395,7 +11395,6 @@ static const u32 scx_kf_allow_flags[] =
 	[SCX_OP_IDX(dispatch)]		= SCX_KF_ALLOW_ENQUEUE | SCX_KF_ALLOW_DISPATCH,
 	[SCX_OP_IDX(cpu_release)]	= SCX_KF_ALLOW_CPU_RELEASE,
 	[SCX_OP_IDX(init_task)]		= SCX_KF_ALLOW_UNLOCKED,
-	[SCX_OP_IDX(dump)]		= SCX_KF_ALLOW_UNLOCKED,
 #ifdef CONFIG_EXT_GROUP_SCHED
 	[SCX_OP_IDX(cgroup_init)]	= SCX_KF_ALLOW_UNLOCKED,
 	[SCX_OP_IDX(cgroup_exit)]	= SCX_KF_ALLOW_UNLOCKED,
@@ -11411,7 +11410,12 @@ static const u32 scx_kf_allow_flags[] =
 	[SCX_OP_IDX(sub_child_ecaps_updated)] = SCX_KF_ALLOW_ENQUEUE | SCX_KF_ALLOW_DISPATCH,
 	[SCX_OP_IDX(cpu_online)]	= SCX_KF_ALLOW_UNLOCKED,
 	[SCX_OP_IDX(cpu_offline)]	= SCX_KF_ALLOW_UNLOCKED,
-	[SCX_OP_IDX(init_cids)]		= SCX_KF_ALLOW_UNLOCKED | SCX_KF_ALLOW_INIT_CIDS,
+	/*
+	 * ops.init_cids() runs before the cid tables are published and before
+	 * the arena pool and pshards are allocated. Limit it to finalizing the
+	 * cid layout; everything else belongs in ops.init().
+	 */
+	[SCX_OP_IDX(init_cids)]		= SCX_KF_ALLOW_INIT_CIDS,
 	[SCX_OP_IDX(init)]		= SCX_KF_ALLOW_UNLOCKED,
 	[SCX_OP_IDX(exit)]		= SCX_KF_ALLOW_UNLOCKED,
 };


