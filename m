Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915909;
	b=BBLlLk5puUMpMamlWgU779ttEJlmcVMfkRQaknCREMhwpIt57BpOBl00TDVBzTTc9sGp
	 esR4izuQDX5pNn58mw3N14km3xrVYEzdL+f0O74zVh3q8iZmAkIDcZS+UK14Z7pwgLKHb
	 wIQ9ombnfJHbWj8J+BQLMjv4KoH4ijMTAxYfJMDk89uw6q5W2Svt4ERm7PXG0GC8ekUfS
	 +z5eAgZlihQ8w2vMF0lrCA4eEtqmKkCV5sH9Q85Sjk2zTy965Rg/X8PjzsDUrzqoatcAF
	 y5ioe9WqXeRd5i7l/sUUt3o3oG113F4w2FS4MbDotNdETvHlXiWefdzoWg+mP36udyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JkQq67eO7E7xN/STe/SCFUJnF+iE6sJFhyEQ+4rxthA=;
	b=hdiYez/FmnqKCKQ9g8EXGBYVajusnRplJ6MsaKBUBxIW1Sm+smmkTJIcC/O337Sk2euy
	 rqxLljqGJgsO0orT+qAWivAD+np8XIYYEEu5kpGqmRsWNzxbQrqNa1JcXiKH+cekBgjUP
	 g78T+7tIBqeiej3XuhV1FidJZnLCAjpaEaz6SJWOmesyhw8auIIUxEjprQDemT74y1mhw
	 6pX4YGI1l7tLAyJJ3lUjIjd5cc8+hxRJ7isrZ918SjSdmGDKwhC+4X8p4Yb/H1W4eEC1+
	 1fEaKn99Vth9nxL7Y7h0zzl8gNmMUBMLmwnflUT8FUeF/6j0iVb7taxH4P/kvo3GXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1u6zwJcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46068606A31D;
	Thu, 10 Dec 2026 15:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1u6zwJcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C301F0092B;
	Thu, 10 Dec 2026 15:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915909;
	bh=JkQq67eO7E7xN/STe/SCFUJnF+iE6sJFhyEQ+4rxthA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1u6zwJcDtj7SkWpJhVWA3uy8x5S9YZNp6s0QfuromDMOmVkWNTuhZuMDhDASkBrkP
	 Ncb+8QiidHhiD92tSKZ7DJvTkdX0wEFTgvDh8mh7MEvHqrnnejVyxCqIko2XzMQLLu
	 7wjOcdQQrfWuhmewQW/zMqruke4FOsJNaEWQ2mSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Francesco Valla <francesco@valla.it>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 197/502] virtio_ring: reject a split ring size that is not a power of two again
Date: Thu, 10 Dec 2026 14:35:45 +0100
Message-ID: <20261210134028.436881478@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 44a6c4d16d9db..2d189b1d12032 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -2889,6 +2889,13 @@ struct virtqueue *vring_new_virtqueue(unsigned int index,
 	if (virtio_has_feature(vdev, VIRTIO_F_RING_PACKED))
 		return NULL;
 
+	/* The split ring indexes its rings with num - 1 as a mask. */
+	if (!is_power_of_2(num)) {
+		dev_err(&vdev->dev,
+			"Bad virtqueue length %u (not a power of two)\n", num);
+		return NULL;
+	}
+
 	vring_init(&vring_split.vring, num, pages, vring_align);
 	return __vring_new_virtqueue(index, &vring_split, vdev, weak_barriers,
 				     context, notify, callback, name,
-- 
2.53.0



