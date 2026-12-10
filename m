Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911154;
	b=Q1eWHKXJ624KzJF8iy0HAB440n9/wYdV4OSwJkwo26+e8Vgl0mHh7dFjQLSBt7oJaw75
	 Wv3B0/XkK1N6Cs7JcxN7RYvWpx9qD+w8SHGDSbzExr7+pCGrswdueEXD03orl6rZ2d/h5
	 ocvzETGChjDSh2P1f3+lQJLI01CuA0+maGSptmut3v8pP6knZXmlSgNqiQOVDdXaRGG+9
	 Tw+NvqyJ3FuNsfZ/cS2wSUg2Vv87o3mW6LmNA/dT3PW2fDOCujnaCx0CyByjCghw4YQDv
	 nH67CjThGdYskm3abYW2XQ1j+qL5fucRL3HzejjbD1Bna5e+Nt+hn/23O4axAZ3YnMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c7jT4Prjf2o5QIHQsojNTGPAECZ7XpNA21wIm5pIFUk=;
	b=MSZ/CFabEFcBTGEo5UD2B+ClGHajpNPsPR8fu8NBZi6O8JziIXj/0ZJLBVGDCc9cAL75
	 Ih4pmYveNRvn73XbTCZdzF/AFdDV1kSfKl5VjARFG0Gou1xH6Hy4U4e8SuorJZjZ9GKnF
	 bbifl8KJ0WQdpJvPu7u8pIv26u2I0tcn6uH9CruXYxAgm9uEnSC00XGsG+ZjGj9xGdaKM
	 RFYvcmEPlCHX+SkGjbwj373ne7dzAvjzLiyZpa0yqc+r/QnQiD1lVqYGIGCoiPcziqUtS
	 GcJxz5nF3Q6TJMkK5CTgdxmNZoYA4d1XG2Bmb+CaVCw0ZzDk0UjVq38wSHM0r01kdKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QHJNFUdR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A4F606A31A;
	Thu, 10 Dec 2026 13:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QHJNFUdR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143701F00936;
	Thu, 10 Dec 2026 13:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911154;
	bh=c7jT4Prjf2o5QIHQsojNTGPAECZ7XpNA21wIm5pIFUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHJNFUdRAiWv92oudRKtqGixFUnx7cs/MMdKHLwF80uNSRk7EgXUW6IJjzfHX6OOf
	 8jaW3SvpGxWZDFaEOnJdNKegBD9dexLK48mtLLB63IBHzCeKaZQViRWWvL5DuSB+Oq
	 H6eI/aXH2dR3iPsagzG0vD50kGnkRlLtJN0q7iLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>,
	Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 328/509] drm/xe/pf: Restore default PF scheduling on failed VF enable
Date: Thu, 10 Dec 2026 14:37:55 +0100
Message-ID: <20261210134032.042804637@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

[ Upstream commit 46addf0c61ca327031ecdf8ca679329ac697c387 ]

When VF enabling fails, xe_sriov_pf_unprovision_vfs() releases VF
resources but does not restore PF scheduling parameters set by
xe_gt_sriov_pf_config_set_fair_sched(). This leaves the PF with
scheduling parameters (exec_quantum, preempt_timeout) set
even though no VFs are enabled.

Add xe_sriov_pf_reprovision_default() to the failure path, mirroring
what pf_disable_vfs() already does on the normal disable path.

v2:
- picked up from standalone patch and rebased (Piotr)
  https://lore.kernel.org/all/20260806095046.1360538-1-marcin.bernatowicz@linux.intel.com/

Fixes: afc480ff55c5 ("drm/xe/pf: Perform fair scheduling auto-provisioning")
Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Reviewed-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Link: https://patch.msgid.link/20261124105009.3431301-2-piotr.piorkowski@intel.com
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
(cherry picked from commit 416ed3945d3fde97f48b009825b2bdc9c3e9a638)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pci_sriov.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pci_sriov.c
index 31abcee552115..3bf9957365026 100644
--- a/drivers/gpu/drm/xe/xe_pci_sriov.c
+++ b/drivers/gpu/drm/xe/xe_pci_sriov.c
@@ -178,6 +178,7 @@ static int pf_enable_vfs(struct xe_device *xe, int num_vfs)
 
 failed:
 	pf_resize_vf_vram_bar(xe, xe->sriov.pf.device_total_vfs);
+	xe_sriov_pf_reprovision_default(xe);
 	xe_sriov_pf_unprovision_vfs(xe, num_vfs);
 	xe_pm_runtime_put(xe);
 	pf_finish_vfs_enabling(xe);
-- 
2.53.0



