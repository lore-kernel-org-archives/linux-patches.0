Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913946;
	b=jDCKSk/U15Q1MczDlbQJfQiM5zOXnOpgVR6LLMKNpGCEOmVNmMwz1k+y1GhNXw9w3J9l
	 gW9Wr4AFifXT2IL+9mD6y24Qz+XaGRV9Yq8otJVADbGCi1azuuZqzpmm3JC1fnfZ7yppi
	 dx3bvySAvKjX44QXehr7eUJ198ZdwKNx91hs4mFRip/81EbMU1lMXZK4ICz53mQFDYHPw
	 O7MSXDFLVNuhSeavwtnmaB6bO0sEXTcdoeOygL3JWcr5it6gfu205djG4+ziZlM4PtOyP
	 mgbaMfVNKNX4ybaAeavgKW906YHNNNTA6robqLMYBBSn6sOHv+8kwtbzXrljxZrePeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wGCwkn0iWPGMY2B8LSRl+GoPcn6p8bft8/Nb+B1m7HA=;
	b=ys4rdzGiHWtrSYBmzOV72LqWSU7MPGAk8xs6HJB12G+hcFf9reVDsrgTbS7yk38doDoq
	 hkLEm6VvlR2r06b9xP0aD95d7F8/3zbUbEOvYAwolYe8EKMKb4ksv6iRNEDqF9s/QRYnH
	 mUYaSswzmAw3IMKM57RsBZpcnvaqU3PlNe47AqzAUVguY53mVpdVn9Ktq8E0mmQyMXzab
	 JiUZc0VT//K0GBGBcoN6zNwbSy8apwutLyVbcKeJO4cgBX+UgGufvhJSWASrurcK5dMD6
	 q35XGqf0LVC7YE728OKELrR3KLOy8VymafJYGI9bKs9Zz/HHQbNuSm3gvixqMqSfkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wf4WP1EX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E95606A329;
	Thu, 10 Dec 2026 14:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wf4WP1EX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3988E1F00A04;
	Thu, 10 Dec 2026 14:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913945;
	bh=wGCwkn0iWPGMY2B8LSRl+GoPcn6p8bft8/Nb+B1m7HA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wf4WP1EXEl+Qkck0UfKUpsBvYAWH4fmyDJc8zfiK2bqdlVAjdHZH0OGAzU56OiOar
	 ammV+ifsyrKm3AbQ1kwLcDH7CIm8tZ4v9599nx8RmwQJDjy4V8dNhZTkDPJ7LHh7Fn
	 G6ytZnz6Vulj9CdXu7Sg8KP4F8coCO48K61hkUIs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Leon Romanovsky <leon@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 091/592] RDMA/irdma: avoid use-after-free in icrdma_remove
Date: Thu, 10 Dec 2026 14:32:42 +0100
Message-ID: <20261210134034.710636347@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

commit 8a8088b899e4cdfe558428cd6113d45df81625be upstream.

icrdma_remove() dereferences iwdev after calling
irdma_ib_unregister_device():

  irdma_ib_unregister_device(iwdev)
    -> ib_unregister_device(&iwdev->ibdev)
      -> __ib_unregister_device()
        -> ib_dealloc_device()

irdma registers irdma_ib_dealloc_device() as the dealloc_driver
callback in its ib_device_ops. The RDMA core explicitly documents
ib_unregister_device() that when ops.dealloc_driver is used, ib_dev
will be freed upon return from the function.

The ib_device is embedded in struct irdma_device and iwdev itself was
allocated by ib_alloc_device(irdma_device, ibdev). Consequently, once
irdma_ib_unregister_device() returns, iwdev must no longer be
dereferenced.

However, icrdma_remove() currently accesses iwdev->rf afterwards when
deinitializing interrupts, destroying ah_tbl_lock, and freeing rf.
Although the final ib_device storage is released with kfree_rcu(), the
object lifetime has already ended and callers must not rely on the RCU
grace period to continue dereferencing iwdev.

Save iwdev->rf before unregistering the RDMA device and use the saved
pointer for the remaining cleanup.

This issue was found by manual code inspection.

Fixes: 8498a30e1b94 ("RDMA/irdma: Register auxiliary driver and implement private channel OPs")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Link: https://patch.msgid.link/20260914122840.1709743-1-lgs201920130244@gmail.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[ adapted to 6.12.y: save the VSI number and keep filter removal order ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/irdma/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/main.c b/drivers/infiniband/hw/irdma/main.c
index 3f13200ff71bc..7ec58c467e424 100644
--- a/drivers/infiniband/hw/irdma/main.c
+++ b/drivers/infiniband/hw/irdma/main.c
@@ -213,9 +213,10 @@ static void irdma_remove(struct auxiliary_device *aux_dev)
 							    adev);
 	struct ice_pf *pf = iidc_adev->pf;
 	struct irdma_device *iwdev = auxiliary_get_drvdata(aux_dev);
+	u16 vsi_num = iwdev->vsi_num;
 
 	irdma_ib_unregister_device(iwdev);
-	ice_rdma_update_vsi_filter(pf, iwdev->vsi_num, false);
+	ice_rdma_update_vsi_filter(pf, vsi_num, false);
 
 	pr_debug("INIT: Gen2 PF[%d] device remove success\n", PCI_FUNC(pf->pdev->devfn));
 }
-- 
2.53.0



