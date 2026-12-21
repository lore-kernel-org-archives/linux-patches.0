Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869793;
	b=zKgAZC/1iIR+f4NbK25MuLKSfQ8NwOM63etRfolfllDzNfgXj8b556yfSDYCJYGHxr9m
	 rOyg5C2YXtIeLiEmESshwFDZu9Nfxt8JGY3DxPOHE0dTWTFac1nRMwD2xXEfAp4CK250f
	 OG8wkbDIjxAZSTzqNPPTJML7fquayTOnaJTz4u6vHpiVvbglThCfL5Ac+kM1VesU67ZvQ
	 fw0D4AfUDI7xfblzTDEqi3VrwZL/CodyFl/3iECMulH7tSPa5fB3OWNUY7N46ek42TWIX
	 kUkKJY8GpK72FpjtMs6T7U4vwQ3YU1D1kpFM4QiUESzZtXG/88ers8Yy1NSR/uzEQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BX+pEAzhGcGjDLq2XTxn79HUrPDV6JOuRBiKAzsLGhQ=;
	b=v2tt4xBbwTNvllR7txYP8c2YSPuYUCrQfzlLRMhbscXzmZnDflI3UX4N7FFKrngZPuH8
	 1h3IZadKUPjtY6x6zgMKj4JSKxexMRVw8nYM49UPuahzcciig9UUhvzITfDgDeCDhiqQ0
	 JE38adrMe3HA2p/cQ+RlwwODEJ30RyR8z5FjnvHaaczopobU5n6zaAZmBsFibwQS6uh2n
	 x5YLnuEsrUGnOOSK6BLtp0noDEUfpPt5jqLJ0MuBTcZfS9Md3O88LfvUWapOmkX1X1yGP
	 /TsJXLI7g5ioWf/NLzmxucU50xkRUHmpREL4qJ9KasRmcln/9Jvs7y9mWaZNNGN+/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esidYs5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16296606A31A;
	Mon, 21 Dec 2026 16:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esidYs5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F4E1F000D9;
	Mon, 21 Dec 2026 16:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869792;
	bh=BX+pEAzhGcGjDLq2XTxn79HUrPDV6JOuRBiKAzsLGhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=esidYs5LsZaELGyi1ZUzdnBEsyhfgGSocaL1HYPGDRvD5rocLnW0QBx5HzlwTF57M
	 zZu+x86Lsb6Q835VYqGFyzD+C31lZlaqmanXrREnA2yTa0bNM08iI/ejRra8aO+Rvd
	 cTu/Ej1D+YWcfr2NjWu4ixwKDpqhe76Dt72LM/LA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 133/336] vdpa/mlx5: Increase the maximum virtqueue size
Date: Mon, 21 Dec 2026 16:51:14 +0100
Message-ID: <20261221155106.428999619@linuxfoundation.org>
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

commit a58dcd2348ca95acac3cf49a1e217ff83e78c81b upstream.

mlx5_vdpa has always advertised a maximum virtqueue size of 256 through
.get_vq_num_max(), while accepting any queue size in .set_vq_num(). The
hardware handles larger rings just fine and users have been running with
1024-entry queues (e.g. QEMU's virtio-net rx_queue_size/tx_queue_size)
since the driver was introduced.

The commit in the fixes tag vhost-vdpa enforces the advertised maximum
on VHOST_SET_VRING_NUM, so configuring a 1024-entry queue fails with
-EINVAL.

Advertise 1024 which is the max that qemu uses today. The device itself
supports more but doesn't advertise it in any way.

The Fixes tag points at the vhost-vdpa commit rather than at the driver
because that is where the mismatch became user visible. It also keeps
this change out of trees without the vhost enforcement, where virtio-vdpa
would otherwise start creating 1024-entry rings instead of 256.

Fixes: ccb1dc7c527f ("vhost/vdpa: reject VRING_NUM larger than device max")
Cc: stable@vger.kernel.org
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261123135646.3962652-4-dtatulea@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -2948,7 +2948,7 @@ static void mlx5_vdpa_set_config_cb(stru
 	ndev->config_cb = *cb;
 }
 
-#define MLX5_VDPA_MAX_VQ_ENTRIES 256
+#define MLX5_VDPA_MAX_VQ_ENTRIES 1024
 static u16 mlx5_vdpa_get_vq_num_max(struct vdpa_device *vdev)
 {
 	return MLX5_VDPA_MAX_VQ_ENTRIES;


