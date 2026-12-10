Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917229;
	b=KoQwlut1INjzcQirCjkjTR6+kk1MVwJygMjRKpvne0phlGiWHZ7DtOL5fvkHWh6tGdTU
	 uy5wiZd0HfJm7Sv7PMiMJjHpcYrvOtIyK/pa6qzeFh4A9eik9aMrggFWaO7WgWiLOntDv
	 jZgE4z4qu/tFbV9mLKyc3WZ8oy7KQjSlQ8DRkmHhpXRFeHQQlOtgGO9IPR13pWoOJiG/Y
	 uwTTB0oeMfqm8XfHBSGxG25lO6SPpPx7FoTiWzlgqkfXR4HnrSUkAT9uAgphVx9DMwAxz
	 FOeWJ/mKi9yP8R3woQdtGM8R1DH0O+vn0NUYfRmusQ5AhVO8LGO0GdlebhJVUvqwGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jZLdgjeA0gl+nGl/UtKiG6JFvoqNyr8NRekTPVL5yfk=;
	b=aREltGTGaesz5+YbFlwK9zWW9vx9K7CsviOmONlM+IWGV+mVqMA9xgre4VeCW8fq4b1e
	 EgEBQCWiINZzAIYyi8PNMP+VtMrDkpOn7+Pn5P/bjbzH8zZ7Dw1d8t2/vcQ9c+ot8dpRC
	 q6qnvnQTe+xu4zQXtKJvHwDPt6XurRlHT8hiwaq7d6J2+TcE4Trmh5vW/IqNtOGS+3hpA
	 DUaemjyJi0q/k6Bumy6+DLGIJS25aQ6t+OxDqrUfs8OmwWCvo7swdN4u2wEtw45BXeKJv
	 09fLwaMpR5wZx0S/od5c4tcmuGbzUsSjLba/1K9hDArsyRwFCPii+Ae6BtlCRb0Wg5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cBVxkqCy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1EE606A31D;
	Thu, 10 Dec 2026 15:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cBVxkqCy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BE61F0092B;
	Thu, 10 Dec 2026 15:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917229;
	bh=jZLdgjeA0gl+nGl/UtKiG6JFvoqNyr8NRekTPVL5yfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cBVxkqCyF8+TIrrI2VlPFbEcI7LU4246Xv5BEFMlFOcpu5+U8QgwahvU+KUvI5u9S
	 qObbo0HKeXHSlaDfKkuZ6JS+1QW/ewXrb4x1jwum/rLphcvpa/SEClu1f4d1WnQRzZ
	 zKLESZv1INkY9pjixQ7S4MmUi3gzzPkZWQq/GtXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Francesco Valla <francesco@valla.it>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 157/443] virtio_ring: reject a split ring size that is not a power of two again
Date: Thu, 10 Dec 2026 14:36:00 +0100
Message-ID: <20261210134024.237506509@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index dda4d229ef651..41e3178aacc98 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -2714,6 +2714,13 @@ struct virtqueue *vring_new_virtqueue(unsigned int index,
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
 				     context, notify, callback, name);
-- 
2.53.0



