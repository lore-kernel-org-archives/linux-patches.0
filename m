Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382422;
	b=wCZPdD+mBYz7fsUcadIovbyihx3iC8iJVDAQsgIf9njanw6YRq4bzUPzM51qvHnaEPZL
	 vlDc9HgsOWUJO0nua9ksE1XXGH55VzaGF4sVrYXu853DYjM+Gup4Smkw4hDPpfXU6FYv3
	 wSDjzTdBvI+VnAAT+FSQOvS2VbYX8Rv8RJwMm7iZHqgBzcUNZHB7ebFr3aibzWt2qtw/o
	 nmIjasJ60Y77rvVDbk5DLGrkhYqUHzMCHbTqjjvcqFeFooMDFrUYXpcCk3VB32wDHsXA9
	 R3D2dChmbxJaVXDOGnCRjOO4XcKrmwFRFIH+Bng2RW/yNDpR76I0jwzpWkBMPyqJEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0RIhMDBbAd+l51YJgnutJMkpf/hwnnSfJK7T343sDU=;
	b=BcVhX7tJN9r+jEYimM06D0h7QED6YHYk+G38wPT1Rt1YpcxR9Y9UG2NQbVLk9HpW8wLQ
	 bkm9JiqYQRitDPKxXee/OnBXRfbuA6rnKYM/Saj4viN1ih8YAENsj2kgG9eXsj8Y08lBJ
	 9/MM+fTPgnTYCKV08QWw6YTxN7EgtuahNWe4Uz9q1pvZZqF3RNCj4WGrCR6lKRuF0BPDa
	 /HVMzOs+CIre9/GbBl44SXRgA0sxz+0QnduwVo3h9rw0LoWhg3WKVmMf0rfDVIZvGL462
	 sry1vq5P9OvAAiQaCF02uGN2ubTAMFuQpuK/nvJ/iQnvaiNx0beFfZCIc6as45jvqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X15+se2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB04606A322;
	Fri,  4 Dec 2026 11:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X15+se2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0DA1F00897;
	Fri,  4 Dec 2026 11:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382422;
	bh=o0RIhMDBbAd+l51YJgnutJMkpf/hwnnSfJK7T343sDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X15+se2a4x9s2pPHdE/jTKEBhCRwtwlWg899h+TChZrXm7/Y7gFsDLsW9kPDvjOAy
	 fbjTASuxixtzE8XkiKFoiUPECCY9sRiDaNgYdxVkHLbmSIqvLOgbURHG+CYC+N+6KI
	 JWk61axB8boXlNYY86fAs9TrZgnFtYBWCmvSYYU4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 445/703] iavf: fix QoS capabilities memory leak
Date: Fri,  4 Dec 2026 19:05:44 +0900
Message-ID: <20261204100639.639218041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

commit 65f6ffb9001bf539aebd478798460477980b60c4 upstream.

Commit 4c1a457cb8b0 ("iavf: add support to exchange qos capabilities")
allocates adapter->qos_caps during probe, but iavf_remove() does not
free it. This leaks the allocation whenever an iavf device is removed.

Free adapter->qos_caps in iavf_remove().

Fixes: 4c1a457cb8b0 ("iavf: add support to exchange qos capabilities")
Cc: stable@vger.kernel.org
Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113004602.129864-5-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/iavf/iavf_main.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -5632,6 +5632,7 @@ static void iavf_remove(struct pci_dev *
 	iounmap(hw->hw_addr);
 	pci_release_regions(pdev);
 	kfree(adapter->vf_res);
+	kfree(adapter->qos_caps);
 	spin_lock_bh(&adapter->mac_vlan_list_lock);
 	/* If we got removed before an up/down sequence, we've got a filter
 	 * hanging out there that we need to get rid of.


