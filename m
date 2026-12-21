Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868888;
	b=v1xWVcRUHpFc1lEatC8ZF5ZzkyeYjAqYfiezgEHcNdriVlNULZMKZHFAZfZboruNRDJC
	 BldZR2ZZwvCqmLVLNB5wEOywhV4PuhMtnm4lNI61Rxe0cGcDMaNTZPHfd4w12w7FJJ5JF
	 3Oy2ZJIb9Z+1LYzFQ2fEwS7ivMfE0cuSf8a1YWqj1C96/3Czem+Zo5hbUfLwKMMr0ZhAb
	 /OnTqTOAISnK1Ub8FcubZNMnZmtjLKSSG1WeLJCiRZ7bQxcm7FpRU+Vq69HtEhgWeFOVn
	 ZAgwNsw2GUWcfDcYnpjTpi96C4mxdhYYuNFktLRVJvGuQmo8/MnkxeVuG8AsMEovs2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DGqyIf6AaCWCgVisMyYkijurIpAv+KXFjnZivO9XFOc=;
	b=TB+P2wACrlpxS4vr4Avn1TN3gJQxpP9V88MhKcJF3Zgp8SA6pQSBXotxD1INVU1J0UqY
	 UegcT4oGUhhyYYTZ6pD26uB/qKsj+ib+/O24TauF7mcjp0hOLWrNBCpa5Mx2Sl/y4jx3b
	 2uhLa4xa2LJ3iQqFm5Yc03tISdRXGKB0E5alfKcJQOosp0ZdTmFLtZYu2J5kLxWnE3twX
	 bkPftX/uHZkxMWXzhAKx8E8xmh1h6iQLxHIL/PPRLbUbo3JpMbSAD9rPU2zlPce//ltZn
	 oqYo4uxuFiQnL+AZkztn/4kcsmgdTNUyGoPfofvwpy+YVHT6EbAmHg1YwSqWfc09emg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tWJ1yz+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E82606A31A;
	Mon, 21 Dec 2026 16:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tWJ1yz+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461891F000D9;
	Mon, 21 Dec 2026 16:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868888;
	bh=DGqyIf6AaCWCgVisMyYkijurIpAv+KXFjnZivO9XFOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tWJ1yz+7D3YgAbRRYsXHaCvARZXMxauv2C/EFzcJEvFr38RJamM972cbZ/1Ydoa2R
	 yVhfOlMeBf5+dCTRv8kbBWIrNoBEhFWY1Rxvp1Aolp5+tP+bRvB0rvhTsNwdpz8ZJX
	 TKIIT7WMEq9Yrou3LSHsFzuFHhS295nzCALZ5Mlc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 122/359] vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
Date: Mon, 21 Dec 2026 16:50:22 +0100
Message-ID: <20261221155108.906816044@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
 
@@ -4037,7 +4039,10 @@ static int mlx5_vdpa_dev_add(struct vdpa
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


