Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436788;
	b=thf68uP5qQU6sYubpLHhYyeCEFSzwiH3DWB+yB7yFjXgdfOb6a6LY4BzzDIFU13iHsiU
	 S0Y/ioNM70fjD31p8F8KA2VVMJf3MXyHCq1tbP0tFdd8jbnGQR+4rvKph7NFWQ4bhUMNt
	 oFAY0PX8pnmhroArDePmTGDsMb5cMH+Qlv03ta8/1cE871+93TItb5dPOdZA60omLKM9r
	 9hZjnsIEVoyyG+1TGxp94JLARGYUCpOfAiExmVyrrL7tmVlLbI0sV/okeLVpp4lolGDMA
	 XEzhBKz3hKrWmim0Ffqf3jFaj3lCV8bOwJtNreZzGlkSIQlw7TkcrETaR9xbsL2HnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBz8Awk1NDADj+MRqU794NzI81sgSyu+0LdJOI2ClOE=;
	b=Y9Yi693hm2ciW0CGIuYpgNvLXE+agijcuxcYBz0wfvI5f4VA3uoz4qlR4L2ite0HB/wS
	 sFp0SfFfWwofCGHq6cDsUlpN8TzycFeqwKuoiV0evCtuwmNTUGeiGni/ea6napnaoWGLm
	 Rf7EvOarjtte2Ui6ta84IWkfmJlcs7pGozpxHHBcnGI+Fxcc50sYG1kU7s1y+6xVYAJg9
	 fz4w3MJFziznglcjvB2u8mB0sY5P9lAYdp/0aZ864oo5XBTOYrnp3m84Fy5XSXaJrcb/W
	 IWNnfE9Qb9k6LjVFm5U+uK+ekl9ttqrI0Y29wro7qcseryVeCYMAMR5i609s4fRkeow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l7nRKiSo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E64606A31D;
	Wed, 16 Dec 2026 15:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l7nRKiSo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D531F01562;
	Wed, 16 Dec 2026 15:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436788;
	bh=UBz8Awk1NDADj+MRqU794NzI81sgSyu+0LdJOI2ClOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l7nRKiSoT61Qr+uo96qkO/Ww6JG06ulChvc+F6CeuZaezF66GLDe87Zhbu+Kiu8u0
	 7v6AEGwkjE/zsbJa0iJHKOeeh4onddRVll+hq87F3fvk2OYMMTI4g7Fha9xAY1yvxx
	 u3eox2P2XfDHgBRedj9TYyxfrrB/H/afmW5agiCU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 021/986] cgroup/cpuset: Dont access cpuset_cgrp_subsys.root in is_in_v2_mode()
Date: Wed, 16 Dec 2026 15:38:00 +0100
Message-ID: <20261216145329.948722086@linuxfoundation.org>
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

From: Waiman Long <longman@redhat.com>

commit e06b678e3b4e12fdaa0b51a7a5a54abc5dbd6469 upstream.

After seeing the patch [1] to guard is_in_v2_mode() with RCU, it makes
me realize that is_in_v2_mode() may be called in a context where a new
cgroup filesystem is being rebound with stale cpuset_cgrp_subsys.root
pointer. Avoid this potential UaF situation by adding a new cpuset_v2_mode
flag which is set when the cpuset_v2_mode mount option is used. This
flag is written into only when cpuset_bind() is being called with a
stable cpuset_cgrp_subsys.root value. The is_in_v2_mode() helper is
modified to read the new cpuset_v2_mode flag instead of accessing
cpuset_cgrp_subsys.root directly.

[1] https://lore.kernel.org/lkml/20260929084124.626693-2-arighi@nvidia.com

Fixes: b8d1b8ee93df ("cpuset: Allow v2 behavior in v1 cgroup")
Signed-off-by: Waiman Long <longman@redhat.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cpuset.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index fcbcd5b449edc..e0aff0b48fe33 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -88,6 +88,12 @@ static cpumask_var_t	isolated_cpus;
 static cpumask_var_t	boot_hk_cpus;
 static bool		have_boot_isolcpus;
 
+/*
+ * Set if "cpuset_v2_mode" mount option is used
+ * Cached at bind time and not lock protected; accessed via {READ,WRITE}_ONCE
+ */
+static bool		cpuset_v2_mode;
+
 /* List of remote partition root children */
 static struct list_head remote_children;
 
@@ -340,8 +346,7 @@ static inline bool cpuset_v2(void)
  */
 static inline bool is_in_v2_mode(void)
 {
-	return cpuset_v2() ||
-	      (cpuset_cgrp_subsys.root->flags & CGRP_ROOT_CPUSET_V2_MODE);
+	return cpuset_v2() || READ_ONCE(cpuset_v2_mode);
 }
 
 static inline bool cpuset_is_populated(struct cpuset *cs)
@@ -3957,6 +3962,8 @@ static void cpuset_bind(struct cgroup_subsys_state *root_css)
 	mutex_lock(&cpuset_mutex);
 	spin_lock_irq(&callback_lock);
 
+	WRITE_ONCE(cpuset_v2_mode,
+		   !!(cpuset_cgrp_subsys.root->flags & CGRP_ROOT_CPUSET_V2_MODE));
 	if (is_in_v2_mode()) {
 		cpumask_copy(top_cpuset.cpus_allowed, cpu_possible_mask);
 		cpumask_copy(top_cpuset.effective_xcpus, cpu_possible_mask);
-- 
2.53.0



