Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439085;
	b=WP76nrKd9MNK+FTA5UUHGpk6frQxVQCn9H3+WQ3ASioPnJMWBmDwxLQAoA04OhlsexQ7
	 yGIqzw8BncD5vrggSJCKFrMxbu9MH82wSe/HjoUrYJVjx7yaELCuSR2ClnrSl9QxwfRhB
	 qERgEkODzPmiFhKw9RXzrHggZe7UKHc2DDKDss6ZjI+8foynLUBEDPkSjSYqTCIdapsk6
	 uGgkEA8An3/9fH3Bvphu0oOpBOEHUhU9w6nmzMJ5MtXuuxnoD4za9b8u4aw75dzIvNjon
	 1topGPzGHkMcBcPP945J2AoTtMPkqKsJsBwkaHZOLjEit8/kGoetr0O5uykdtgqwVBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+o8RZxPenhc5y6JVVOKOr8bKABvd/BQGroTzrmINHj4=;
	b=DI3os7j06lqaQ+QOj+ieEYkP+k2zzn0u//en4h/XTXCW56GOf1c8MnJu+VzSgWNCJT60
	 uj5Z4Hg0JlYi6HKPE0OjksQyzw1wdWduNBHeg7kdZGOXto7epjTMVkK7+fD2q7W4JOKgu
	 udVa3grgMzzXR6mldeIMwH/CHGUt9+3HtvaA9JdDXtY6VhWD7QjKhWAMl95d3m/ToaMOv
	 H7L94ngLQ/QZaKclB6DRi7FRv6l0xkcZBAlaaH402RhHpCaCzwHFYOXKg2bUMdR4nzzj8
	 bDK0unJgL9rMsUK7nCnpnarRqomDY8gJYqQgURq1gb9aJzimaeWHiN7L0k6XWqra1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TLxKOyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB0E606A31D;
	Wed, 16 Dec 2026 16:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1TLxKOyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A1211F01565;
	Wed, 16 Dec 2026 16:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439084;
	bh=+o8RZxPenhc5y6JVVOKOr8bKABvd/BQGroTzrmINHj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1TLxKOyGx9JAQrC4v1pOBVUhUChiHJHoQ/a0tA7v5Ce73RxkkDubz0yVWBR96qQYQ
	 6AShITRgszCtyyxCJVV6g/TdXOFctegQ4j6OqbU9ZdTlMujg//g3dVOINQfK+I5Xo2
	 xCN4UdenO4TvAPSzJMUCylQ6PH8jZ6D2tdFoLS74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 6.18 572/986] drm/imagination: Dont truncate the layer count in max_rts
Date: Wed, 16 Dec 2026 15:47:11 +0100
Message-ID: <20261216145342.620310508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 502ea48d0d8fa5dd0c31dc449efb3d82deef8efe upstream.

hwrt_init_kernel_structure() stores the 32-bit args->layers from
userspace in the 16-bit hwrt->max_rts:

	hwrt->max_rts = args->layers;

hwrt_data_init_fw_structure() then allocates the SRTC and RAA objects
when args->layers > 1, but hwrt_data_fini_fw_structure() only frees them
when hwrt->max_rts > 1. With layers = 0x10000 or 0x10001, max_rts ends
up as 0 or 1, so both firmware objects are leaked when the data set is
destroyed or its creation fails. Any user who can open the render node
can do this with DRM_IOCTL_PVR_CREATE_HWRT_DATASET, and the objects
grow with the layer count.

Make max_rts a u32, like args->layers and the max_rts field of the
firmware's struct rogue_fwif_rta_ctl, so that both checks see the same
value.

Found with a static analysis tool and checked by hand.

Fixes: 6eedddab733b ("drm/imagination: Implement free list and HWRT create and destroy ioctls")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Link: https://patch.msgid.link/20261121-pvr-hwrt-common-v2-2-9f53bdf954de@gmail.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/imagination/pvr_hwrt.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/imagination/pvr_hwrt.h
+++ b/drivers/gpu/drm/imagination/pvr_hwrt.h
@@ -74,7 +74,7 @@ struct pvr_hwrt_dataset {
 	struct pvr_free_list *free_lists[ROGUE_FWIF_NUM_RTDATA_FREELISTS];
 
 	/** @max_rts: Maximum render targets for this HWRT data set. */
-	u16 max_rts;
+	u32 max_rts;
 };
 
 struct pvr_hwrt_dataset *


