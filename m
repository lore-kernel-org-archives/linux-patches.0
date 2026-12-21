Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868771;
	b=uXliyDRFBpslcpVvuf/Ki3ca4zy54bfbl1fgUI0IHVnYnQimK1PrOVkrJDverFO+fggb
	 lmc6xmfjyQS28cV3tqKXA5YgpkZ311MXUH/rkn1B+VrBcNK5LLvOyPP2j/klIWIW0yAwx
	 r/3mj3c18nca89DDmOE337qUzOOhS5A6BpXNBHQLumzFJxKZMFfFN+Z0Gx8pWg3OPJh5W
	 7KgXwF9/Ro4pan6SREJeGSOEXtnaJMNngz7hEzf3hgMNFYE3SoJvzhZ/qLn3UpGjr3Hf0
	 YSM0uXstva9z5ly6H21ECV5eK8KfMEn70rJtdQjo2E9h16QtfNhura6+q3m3v0FFCVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aIxoqHeNyhEAWtXY90etX3oYiRmMaLQkK4guo9TT22Q=;
	b=pOkNqx57y59EPAWijPkBeCG9C1GkCzpIMNmwk7jYGBFGHph6smTHo1xl2z+vOe1OsfhR
	 01fqeZzB93ta/1lYZ2vud/rigIAIBU6Pl2SjG8KhWg/1TmrnYomOwR4Nux1f4wrm78FLD
	 uDoRLZZBRy8OjBCn2fHkF1ufrGdQKyqgUA4KSVqO7pGcNAY35atzlXmNK4/xmjUsPi/z1
	 i85WHUmKGb6N2lvVQN8r1Z4G2NPoG4E4xe7Mod06ckzhFzXb4Vab2lQGflxd3+hARzy/A
	 tpbmO3o5MS17opyfgZklNuix0gnRKCzT7/3sZHizRxGT6YeebZijTFs2Ns4LCf4AGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y4eTjarL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE16606A31A;
	Mon, 21 Dec 2026 15:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y4eTjarL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE71D1F000D9;
	Mon, 21 Dec 2026 15:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868771;
	bh=aIxoqHeNyhEAWtXY90etX3oYiRmMaLQkK4guo9TT22Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y4eTjarLMMLkEjTrL/apTREvfYuNzOVdfHTPYHY8N/7YJ9jAH0BDZz3zRnIbCqfSn
	 wm/MF6LcnZANZQSxkfFF1GBDrJHi749KXqjOMxIASr4w/j2rYqXF2E/4zsuliBQ/lk
	 /3Y5WSzTG3YPD2hMKqyXp+qER6w8CtSmrVgyekMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 7.3 123/359] vdpa/mlx5: Increase the maximum virtqueue size
Date: Mon, 21 Dec 2026 16:50:23 +0100
Message-ID: <20261221155108.931636688@linuxfoundation.org>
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
@@ -2959,7 +2959,7 @@ static void mlx5_vdpa_set_config_cb(stru
 	ndev->config_cb = *cb;
 }
 
-#define MLX5_VDPA_MAX_VQ_ENTRIES 256
+#define MLX5_VDPA_MAX_VQ_ENTRIES 1024
 static u16 mlx5_vdpa_get_vq_num_max(struct vdpa_device *vdev)
 {
 	return MLX5_VDPA_MAX_VQ_ENTRIES;


