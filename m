Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433235;
	b=i6nyS4/mPW3cdsDnt1PInWtdz0y6zaCOjwmmg49nFtEGnxRHOriaKHm+m6pQlpkIh3c7
	 3owHodd7GnkSCjxvGauMPpQhlOzfCtNJTZoMs4BdO0FBDTwun6o+/NDiQxp61+uHjw14m
	 CqLy7vas7kehQES/2B+kbvr2cIzZtChKPJ9ebQM5LfUtRpkwfxe+A5SsC480s56s5vzAV
	 Shlzbxe2i4Bi8WhQdm0yGQZdPDZFuyC3ECkeLgaQ2Df3F88dMwe4n5x37Hvk2V3oapYoK
	 P2fVbtglnGqZ9mEhY7OxDMPK97usvXwJwes/2IlHU9jUrC9OjCk+sxkv2cZXU7n5tGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QLjBxG3ioh/5IHCQ06xKhXCP/f8MdMpww2B3mjdVaU8=;
	b=rI2bHcMyViM1K8q74avkCYd67ZeGTzYDAPYo4jKPdsxQ7SE/OcK4lKfnTeSTrwCYvwan
	 pZlPa1Wr9NKN33S4LUVe3FNhrvyQrNzrdGsQrjZKFqj39YHul9nnvyItq2fc8KlyuHsOJ
	 7kstwt2Mvdf8X3tut04XB6dHAiHabA1ugFXLD4hYfnUPuNddhOd93ShWaBnyZPiLnk/sF
	 At0b5nnSdOxSw2X9Yeay/COVIGQP/BLEGXCr5/dMkuIkLXRZvGLm422fCPxXSNnauEzVJ
	 m+PmtyuST82vMbEN+N8A3O40YDA99J3dAtp2k7DwUqG6JZJHQLy/DECeXTvP8iJGbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IMRqtloo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C928606A31D;
	Wed, 16 Dec 2026 15:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IMRqtloo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53BB01F00936;
	Wed, 16 Dec 2026 15:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433234;
	bh=QLjBxG3ioh/5IHCQ06xKhXCP/f8MdMpww2B3mjdVaU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IMRqtloo+c2NS6zNg/ZgIVpFLRaKqHhi8JiQcLJjbUBJoo2I7Of6YqzEydoKEUIAi
	 hPlP+b3iBZZRacvP6GmReE1R9frlqAdJp4Tfddx6kvcQ3PbRwEgfO/0SkvG9jp0DPu
	 sMqbQjFnSwi6Mdw4u95Fza0fBeD7fhQWVv2b78+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petr Oros <poros@redhat.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0133/1124] ice: lock VF config while changing its MSI-X vector count
Date: Wed, 16 Dec 2026 15:37:54 +0100
Message-ID: <20261216145345.927677697@linuxfoundation.org>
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
index f893dff39aac6..7488a8c1c01ff 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -957,14 +957,18 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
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
@@ -998,6 +1002,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 		 vf->vf_id, vf->num_msix, vf->num_vf_qs);
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return 0;
@@ -1012,6 +1017,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 
 	vf->first_vector_idx = ice_virt_get_irqs(pf, vf->num_msix);
 	if (vf->first_vector_idx < 0) {
+		mutex_unlock(&vf->cfg_lock);
 		ice_put_vf(vf);
 		return -EINVAL;
 	}
@@ -1024,6 +1030,7 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 	}
 
 	ice_ena_vf_mappings(vf);
+	mutex_unlock(&vf->cfg_lock);
 	ice_put_vf(vf);
 
 	return -EINVAL;
-- 
2.53.0



