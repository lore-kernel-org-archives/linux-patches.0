Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869790;
	b=vkTLvBQhiTEmi4nffe6WPbLA7peiAHxBnsxLzJ4cN6CXSv2kYmTdskklOVhLfVTk7lpD
	 SgR/zOCBLHqC1cVtsw7SVvL3HVku1v7U9A+0M2+Aty0F3u2AcEyCmBpL/307dSCwYgVgv
	 mFIDW7SBrog85xkAxbR9plonIRI/s4xzBROukh1csLyWjJW5tq2R675CcxMssCVxHJXk4
	 lMjyDUyxMhI2xlYo70IsMYbr1xVkf7NmdI7GmYhfCIe5k3WjMxwM14RWrcfbwjLou0O9J
	 fybvUfu9hvEHH3JhezD/2fqHaMoArghFUsKaWkwqfVuVkEn8sD9NMAGUluPE2r4mPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Uhc1Bsc29icqsPgLZSFaXf9QJNTY8AnVJ4S6wEdZds=;
	b=n2yKQoIc/fHvqZUE2yw9pO+W72Vrws8gMtUPON0zzRpEZGsYnpVwrtB04Y99ZaRKM3pd
	 C3JdpdxoEmwYmYWpchbM9YBOVEqHlPmUBYn0xIMk4f/wafsHL/Tqgf+6rSao0itLqXUQX
	 Y9Um1EffXWXONlHWaUgzYNnFxKULP5BwsJMfsGIS4PutzxckjuDNlaOMbLFq9vVKxVto4
	 Qz4pRkSn/TTfUAC/Cb6ZGYAFWFEgjfqIUBKrSgVB6T1YNKk1Q/jA5yILnBfU1hkqdyTlj
	 nUtgh0PFLiAluhvSDXqmUbYqg0TIx1nD7ykrMTLtjphlVqXx1zNqu2hTEhnCGITfPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K3wUWESA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9BD606A333;
	Mon, 21 Dec 2026 16:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K3wUWESA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6FD1F000D9;
	Mon, 21 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869790;
	bh=6Uhc1Bsc29icqsPgLZSFaXf9QJNTY8AnVJ4S6wEdZds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3wUWESAm1j6uPqj1JZfIIw9lYcnjUYjsGZ63WU+XPs/07pPzxDxOUNUP3VHaQl0H
	 QpuaKS0WREJQ6khX7OKZaVBXYFeA46isP15o2vv/35xkzHDHoi8mAiKYOUQKtGL5l0
	 jtR2W9Fmpm3d04TUYuR6OchKahr2BhIt/o7pSokk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 132/336] vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
Date: Mon, 21 Dec 2026 16:51:13 +0100
Message-ID: <20261221155106.405487037@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dragos Tatulea <dtatulea@nvidia.com>

commit a26b96820b36e81688631374f94a7077dafc21c5 upstream.

When setup_vq_resources() fails in mlx5_vdpa_dev_add(), e.g. because the
firmware rejects the provisioned features (HOST_TSO4/6 without CSUM),
the error path unregisters the vdpa device first and then keeps using
it:

- _vdpa_unregister_device() drops the last reference to the device, so
  mlx5_vdpa_free() runs and ndev is freed.
- destroy_workqueue(mvdev->wq) then reads the freed ndev.
- put_device() on the freed device underflows the refcount:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:28 at refcount_warn_saturate+0x59/0x90
  Call Trace:
   mlx5_vdpa_dev_add+0x3e0/0x760 [mlx5_vdpa]
   vdpa_nl_cmd_dev_add_set_doit+0x362/0x440 [vdpa]
   ...

- mgtdev->ndev is left pointing to the freed ndev, so every following
  "vdpa dev add" on this management device fails with -ENOSPC.

mlx5_vdpa_dev_del() already does the cleanup properly so use that. Just
make sure that an extra reference is taken during the call to avoid
_vdpa_unregister_device() from freeing the device under us.

Fixes: ffb1aae43ed5 ("vdpa/mlx5: Pre-create hardware VQs at vdpa .dev_add time")
Cc: stable@vger.kernel.org
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261123135646.3962652-3-dtatulea@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -161,6 +161,8 @@ static void mvqs_set_defaults(struct mlx
 static int setup_vq_resources(struct mlx5_vdpa_net *ndev, bool filled);
 static void teardown_vq_resources(struct mlx5_vdpa_net *ndev);
 static int resume_vq(struct mlx5_vdpa_net *ndev, struct mlx5_vdpa_virtqueue *mvq);
+static void mlx5_vdpa_dev_del(struct vdpa_mgmt_dev *v_mdev,
+			      struct vdpa_device *dev);
 
 static bool mlx5_vdpa_debug;
 
@@ -4025,7 +4027,10 @@ static int mlx5_vdpa_dev_add(struct vdpa
 	return 0;
 
 err_setup_vq_res:
-	_vdpa_unregister_device(&mvdev->vdev);
+	get_device(&mvdev->vdev.dev);
+	mlx5_vdpa_dev_del(&mgtdev->mgtdev, &mvdev->vdev);
+	put_device(&mvdev->vdev.dev);
+	return err;
 err_reg:
 	destroy_workqueue(mvdev->wq);
 err_alloc:


