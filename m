Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444248;
	b=QcEmJMCudMtHjOl8QGCXet1TIRivkV/OQxGXc7Z41uRFMehLXkswq0FaEmL48oO26cAO
	 ZKVWbzT4zody+dn4Xx9l5UIgDZv5lGw8svgCglLiN1au5aCpGLX7A9a+jhLJ1s0E5U4yF
	 3PITQogazF7L44VEwZtbmJ94uN5zyffONvPba3Nuih31YXzCKbGLVL8n/1NrO6GpFNkWk
	 dOVsGbido17jbbkQnWGbD4kzpA6MgB9oHmDNYTiWs7VmHFyGXMELTSu4SlVVDMQKT7vTW
	 4zTB1hnpq3pq5mW7Swa+yZYlrgW6uFox98vZrcFMFxScLj7FHuaPvXPWPgJB+NBf0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j0oDeKiV66Y5jKTX9ckpVsPFLh3HiXxLNiQJ3oOQfKs=;
	b=fdv6xoPtD4a6FVr3EEkpA3rP53oLaQc3FMfekMfVmfycNcOr3w+EBXnseTniwON1/bE/
	 SL1sY40184+Ip4wkiGDDqYBgb4B19HlG6vbIU12yYqfAY/vi3BEwtOvdi+NAH9f/j7H6R
	 jb9xa0xfkQkQQw/da14/2BUNeSwrXfrNRU4hRVyeT68nh2zOBdN70riLHFFDyIA5yL9Rh
	 0UFEB1LwxAzSHcJVW/Ratq9j2B+q8w6hCpBhr3jop9C+BBdUaSxdDCcaM0PaP98K8FgKZ
	 WRi4eIMMriPXucWzu1odkSopqvIkupPEabYRziEfqbkY0/GtxRDqm7jIKgOZtodK2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k1bDV+nY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EC960A260B;
	Wed, 16 Dec 2026 18:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k1bDV+nY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E5B1F00936;
	Wed, 16 Dec 2026 18:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444248;
	bh=j0oDeKiV66Y5jKTX9ckpVsPFLh3HiXxLNiQJ3oOQfKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k1bDV+nYFcU02OdDlEQhAGuA8psm5hLOu7h9azyK/RqOa8knMmQBKM5nC/ZRe/Jdl
	 kXxiJQ7PonNuiLD/gvc/ly0P3+kXIhtqNb7RmtLJZCWvM4ZecdFU/NQXVyspj7ekT7
	 TWUZQBmIpPX/BJDbu33BjEn/EOa4W4YcgWbK7Vfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 046/540] vduse: validate virtqueue alignment
Date: Wed, 16 Dec 2026 15:45:03 +0100
Message-ID: <20261216145247.451559824@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jia Jia <physicalmtea@gmail.com>

commit fa2c25b4add57888acfa89e398389e267bff3dcf upstream.

vduse_validate_config() only checks the upper bound of vq_align. Invalid
values can therefore reach vring_create_virtqueue_map(). The split-ring
helpers use align - 1 as a bit mask, so the alignment must be a non-zero
power of two. A zero value makes vring_size() drop the descriptor and
available-ring part and vring_init() leave the used ring pointer NULL.

The VIRTIO spec requires the used ring to start at an address
aligned to at least 4 bytes. Reject values below VRING_USED_ALIGN_SIZE as
well as non-power-of-two values before they reach the virtio ring helpers.

Opening a virtio-net device created with vq_align=0 triggered:

BUG: KASAN: null-ptr-deref in virtqueue_kick_prepare_split+0xe3/0x100
Read of size 2 at addr 0000000000000000 by task systemd-network/1062

Call Trace (relevant frames):
 dump_stack_lvl
 print_report
 kasan_report
 __asan_load2
 virtqueue_kick_prepare_split+0xe3/0x100
 virtqueue_kick_prepare+0x40/0x60
 try_fill_recv+0x857/0x1250
 virtnet_open+0x189/0x460
 __dev_open+0x225/0x390
 __dev_change_flags+0x368/0x3b0
 netif_change_flags+0x56/0xc0
 do_setlink.isra.0+0x68c/0x1e30

Validate the value before it reaches the virtio ring helpers.

Fixes: c8a6153b6c59 ("vduse: Introduce VDUSE - vDPA Device in Userspace")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260830023354.115333-1-physicalmtea@gmail.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index 6f8b3fa69b7f4..565ba59e5f007 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -1462,7 +1462,9 @@ static bool vduse_validate_config(struct vduse_dev_config *config)
 			 sizeof(config->reserved)))
 		return false;
 
-	if (config->vq_align > PAGE_SIZE)
+	if (config->vq_align < VRING_USED_ALIGN_SIZE ||
+	    !is_power_of_2(config->vq_align) ||
+	    config->vq_align > PAGE_SIZE)
 		return false;
 
 	if (config->config_size > PAGE_SIZE)
-- 
2.53.0



