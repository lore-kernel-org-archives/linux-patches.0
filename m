Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912225;
	b=ZMfGQOcAdoZkZWk2Zb+jqtzj9k6ZOqlcWXICuKeFU1q98wIQKvVQDEOUK5vbJtxRULK9
	 hCd/LKim7RZo27spKEEek9qo4xjI4EaUqEx7NfS9SSS7hExqJ+q9uvVNj63dz+pRKJXZd
	 CNZqTkrmrRs1URtuf4w1ahElTfITB/do+2UfkKfQBDnWGrEjvYREWGZpJK1rjeSSGJLiA
	 JR0NumWBnQOpMHSeLBVz7uxpHVluaeWAi6V2pEutA96onODikm45hmqpxxXvRQiwXLmdE
	 h///lwws1DOmtuyFpAbqw8hkNvrP4jVjIIgpI+VCBbp9weErDAiZ8stDVQKgs+2mawA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zyu/iaSsn/THMWqqAF2/rlkFaf+Mfm15MucgE5hcVv4=;
	b=wlLFvs4AmP9PZw00BScLcSw31FsCP8NtnUxbY1P+FhnzfVjT4zA7ve3vvn4pAHTCEqUX
	 zbG+Jc2FvlaCpk6jNtXGdahw7woyNjVveWUUmnxlCoTXRcNrTcV3AV1BufqGW1kBepl3R
	 /EWBo3UapjTx7R2O9k/wU3mP3x3thDl23TarGuigpC4hzntZZOLijG4dl4jnk2ZMtF8tO
	 gg2wxAADRjbk6+gqUfUGJjCItGq0RHWCJFYnvbJs1WU1Az6oAJOk43NkqSyUlIToKRugV
	 lgPklQhkwC/1SI7dRR1d6OcAK3nrdcv7MQ7Bazo5xyH2Qf07o+BaR5qvmeXfENklq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CiSzurzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44AA606A31A;
	Thu, 10 Dec 2026 14:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CiSzurzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231DB1F0092B;
	Thu, 10 Dec 2026 14:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912225;
	bh=Zyu/iaSsn/THMWqqAF2/rlkFaf+Mfm15MucgE5hcVv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CiSzurzjJPxVAAczjWoYoQ5oZFUSzKUeS+pYtStMdLGhZfBWggUyTRvIrj+04x09R
	 tpw2FfLA5EdqOfLi3cSFfwxWHCNmb0plDX65KBy17D7DFZ0sqzzmh2mQ7p+p1bhCJ7
	 baYwQ9YOV6tVtXvFLpFURml2/6kQmDeghUB6kA5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Francesco Valla <francesco@valla.it>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 240/588] virtio_ring: reject a split ring size that is not a power of two again
Date: Thu, 10 Dec 2026 14:35:12 +0100
Message-ID: <20261210134038.253560296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Stjepan Poljak <stjepan.poljak@gmail.com>

[ Upstream commit 2449b912a6d200ec09c25dc597ec42d22d2eea56 ]

The split ring indexes its avail and used rings with num - 1 as a mask,
so its size must be a power of two. Commit 2a2d1382fe9d ("virtio: Add
improved queue allocation API") moved that check from
vring_new_virtqueue() into the new allocation path, which
vring_new_virtqueue() does not use.

remoteproc calls vring_new_virtqueue() with a ring size from the
firmware, checked only to be non-zero. With 100 entries, for example,
the driver would put buffers 4 and 8 in avail slot 0. The device would
look for them at slots 4 and 8, possibly reading the wrong data.

Put the check back for the split ring; the packed ring has no such
restriction.

Fixes: 2a2d1382fe9d ("virtio: Add improved queue allocation API")
Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it> # AM67A, rpmsg with R5F
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261112154927.4004184-2-stjepan.poljak@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/virtio/virtio_ring.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 5c0139f3b9811..63cf2a837e658 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -2916,6 +2916,13 @@ struct virtqueue *vring_new_virtqueue(unsigned int index,
 						    name, map);
 	}
 
+	/* The split ring indexes its rings with num - 1 as a mask. */
+	if (!is_power_of_2(num)) {
+		dev_err(&vdev->dev,
+			"Bad virtqueue length %u (not a power of two)\n", num);
+		return NULL;
+	}
+
 	vring_init(&vring_split.vring, num, pages, vring_align);
 	return __vring_new_virtqueue_split(index, &vring_split, vdev, weak_barriers,
 				     context, notify, callback, name,
-- 
2.53.0



