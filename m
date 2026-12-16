Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440713;
	b=E1u7Hb/NmmkTo7v0EWNWi5KWrXjJH5hdNL+QThVuiV1cX+4BGQyIxZyeq1VLZx/HeBB8
	 OjaAFXx/dlsb6gKxMIU2cjP1ZGeqr5tnTOwoUoXrA4l9DmzcgfPwHEiaBEG1Em+HZlFk1
	 nUcUOLvCiGw47GroU9FAGaKwYoWc/tVkHxnzcqQWMWdwh6tjnTHG58KWA2ROQmfHp3zyJ
	 5DopNLUVMuaBCwszdTlA21EmXYnM9ahrASBGV2dqin3NaRexWdh90dxEXjZ5MZ5YhOGL8
	 tLYcb4sUxEBbJcuwaCneFbEFQokiA0O9CA1FY+f0D81L8HNYCCEBPpmqM4h9rxAN0jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3E97YnzSWttu+l3KK+foxZ40h+R8lty8FYh6mnjFhSM=;
	b=AD1FF6lM4IlJzYtICyFWtOeGCfXt4HohsJZm7jZhLHpv3WqN+ovCX9Bb8G0ED6Kp+VW4
	 sDClxaRsC0kTEPCveO7XjhgjUIGqNquDVhcWP0HfyPmbrd23CR0GrZcj4IQi8CEEYmM0X
	 /EFjHPkcUPPGZF65ufpgWrVhp6qugSL75ZHB2ZRQryaOtp61q5UiT0TWzdEF40BaFkC6k
	 AjtKiez1ws1SO9j+VttPblRBNc23u+ZzLkhfnUykdgNszY+IuWTrgC4/ddnZKf3gZXMZg
	 c7yYBLnko5zXBulQ0WydNbhqEXvJBOx2P/g4YaLWWRp2TtInhBywz66ymqBFvhywHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5HTTYVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998D5606A320;
	Wed, 16 Dec 2026 17:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p5HTTYVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EED951F01562;
	Wed, 16 Dec 2026 17:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440713;
	bh=3E97YnzSWttu+l3KK+foxZ40h+R8lty8FYh6mnjFhSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p5HTTYVbj6IXK7qhNrPPPscQSA1JLRmzzt1Br3JnTvrXJ/K5LNK2m9YmMc9Z24dH8
	 3/MMKHiKWW3I4LrrJH/J37n27oqvWSwAqXp28ls6CeUZPN7dfcIIFH3TtzPx686RZy
	 HWvEsGr82Cy3u7sn/1XpcSittR6eAjzSnd95Kvgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 166/747] ice: lock VF config while changing its MSI-X vector count
Date: Wed, 16 Dec 2026 15:43:56 +0100
Message-ID: <20261216145310.163273963@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Przemek Kitszel <przemyslaw.kitszel@intel.com>

[ Upstream commit 3ce88c9ab2caa47497304451bcb34a00db43cb3b ]

ice_sriov_set_msix_vec_count() rebuilds the VF VSI and rewrites the VF
queue and interrupt mappings without vf->cfg_lock. The PCI core only
makes sure that no driver is bound to the VF, the PF can still reset the
VF at the same time, e.g. from ndo_set_vf_mac() or ndo_set_vf_vlan().
Such a reset rebuilds the same VSI under vf->cfg_lock, and one rebuild
frees the VSI arrays that the other one still uses. Reproducer, with one
VF that has no driver bound:

  while :; do
          ip link set $PF vf 0 mac 02:00:00:00:02:01
          ip link set $PF vf 0 mac 02:00:00:00:02:02
  done &
  while :; do
          echo 33 > /sys/bus/pci/devices/$VF/sriov_vf_msix_count
          echo 17 > /sys/bus/pci/devices/$VF/sriov_vf_msix_count
  done

The first MAC change already oopses, with RTNL held:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:ice_free_q_vector+0x16/0x140 [ice]
  Call Trace:
   ice_vsi_free_q_vectors+0x20/0x40 [ice]
   ice_vsi_decfg+0x59/0xc0 [ice]
   ice_reset_vf+0x38f/0x5a0 [ice]
   __ice_set_vf_mac+0x10a/0x160 [ice]
   do_setvfinfo+0x5d/0x450
   do_setlink.constprop.0+0x57f/0xd20
   rtnl_newlink+0x4a4/0x9b0

Take vf->cfg_lock for the whole change, like the other paths that
reconfigure a VF do. It nests in the device locks of the PF and the VF,
which the PCI core holds here; the reset paths take vf->cfg_lock without
any device lock.

Fixes: 05c16687e0cc ("ice: set MSI-X vector count on VF")
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/netdev/20261126094321.40071-1-poros@redhat.com
Signed-off-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Link: https://patch.msgid.link/20261202124956.18277-3-przemyslaw.kitszel@intel.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_sriov.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index 9dacb33f37dd5..c97a89fda15f3 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -1095,14 +1095,18 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	if (!vf)
 		return -ENOENT;
 
+	mutex_lock(&vf->cfg_lock);
+
 	vsi = ice_get_vf_vsi(vf);
 	if (!vsi) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -ENOENT;
 	}
 
 	/* No need to rebuild if we're setting to the same value */
 	if (msix_vec_count == vf->num_msix) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return 0;
 	}
@@ -1141,6 +1145,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 		 vf->vf_id, vf->num_msix, vf->num_vf_qs);
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return 0;
@@ -1154,6 +1159,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	vf->num_vf_qs = prev_queues;
 	vf->first_vector_idx = ice_sriov_get_irqs(pf, vf->num_msix);
 	if (vf->first_vector_idx < 0) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -EINVAL;
 	}
@@ -1166,6 +1172,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	}
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return -EINVAL;
-- 
2.53.0



