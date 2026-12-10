Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914385;
	b=Levwt0En2iMuesqtOVMbPi9BBIwy6QiWdwhJ2HYJ9XkPp5U/cKGHao0IRV7uBO/wOx+l
	 lBs8CLBRfSt0xkLM9X0sSwVXXkdVMV+DAFJYThj0OJqFSMXSbfyr2bAghliTVTJj2j5Hc
	 kL/GPsVOnwevP1JgVt1P5PcAwr7ups9DI1T6aBYFRW3w7XKAKLn9xCWJlG1uHaS311iZj
	 yRtAeZ28hseTrhrcWPCLr8nXs6yDWNPeOryABQnysotGnDBg1aScG9EIoBmXdGgWtRz6c
	 o1RCkMGD6pi6iTr0ylRN6CzaRxbktSm18s1j7cwuYwjxEkDMinE6OepVqxK1jPXGoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=E7kI5jgnrO8H0WzyXubqRuONovQNBo/vizhZ+UMqSIA=;
	b=4XkHRH9bVPKfuz93bBELiwt8HjNe2XdogN0eZdVvByBHZ4580sKo1LDqSXtYayHD5PDL
	 P2aWPJu39x74Ah6nR70AdGye0WKIwDomN4RDBCj67VCNRxQuA4lGhXwkA2TUv3JS0yZPp
	 79zDhtYbM3sqQO3knDK6BRVx8S/FK1nDdx3hbtVVL/aIiFya3LITTMOCu1t/e44cFYiQ4
	 qbx5Pds9aUb1JqIBx1gjUYiFn2smpRYAnPVcc+FwNEnWG+0W1hNup7KS4/mruOmJIqvAe
	 /CrmZcFyL4qsuDngaglfuLyAnHcIusg+wOXSaJLgopYk2rZdRJtcQQxkLyDaBK9O4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S86TluIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79894606A31A;
	Thu, 10 Dec 2026 14:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S86TluIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979731F00936;
	Thu, 10 Dec 2026 14:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914385;
	bh=E7kI5jgnrO8H0WzyXubqRuONovQNBo/vizhZ+UMqSIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S86TluIhs12KwbPR35NX68kBrzAzn8b9w/NyPMKU/VBtzurOZFyIol3DO37G/8fn/
	 wZZ5gW993r6Ve1neZiJ2n5U0HFntdemDqOrorDJzcQbmo3V2YfbjiQRWgmuGJps0Pu
	 TEv53MhzCzi2toG+vO0uM2MqmC5peeKWRaJHadnE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Francesco Valla <francesco@valla.it>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 249/592] virtio_ring: reject a split ring size that is not a power of two again
Date: Thu, 10 Dec 2026 14:35:20 +0100
Message-ID: <20261210134038.812983266@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 92a96d592735c..a1caec073e0b0 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -2892,6 +2892,13 @@ struct virtqueue *vring_new_virtqueue(unsigned int index,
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



