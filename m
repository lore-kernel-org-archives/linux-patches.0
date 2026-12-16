Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435996;
	b=Hl5JBRO+0eR2pU7IAGy/IezUPMbGnpNUoi3r4dQlvdUZwsGVN5CxQEPnPUWEMnhC4DEL
	 YtbLC8d40Kjgywb08akSJ1loOeVrIqyuEELNTSKC4coAW+DpU5lUTnSNgJI7PN03Ua6kG
	 DFFftKAZJggtMwhc/OfSTuCIZOwU+siyn43apJ0HkPa4PkRgHip6JGAZuAmNvkIPXfDVP
	 MW05Htmz7st1C1ZRHDhF1YTGZIY0uWyuQdcUyzLuqPVEkKOf8V7MT1yUsTgwQ4hlc1dlq
	 ByzDBWfjY7nPdI8D04MDOadEn0zTaRR8AprRrbz7/wQsnUsm5dKqw8U+tQFrLC/Pxsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435996;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L1aU7ANHcoBQkUonbiPtnuW4zKQNBBpEOTrLAYkkjSM=;
	b=CsdLXg6JdxuKwfGZ7HsaRnng9J59sM/Cb1+5Xe+5fMk3TqHN1azBG2WBp5ky6BKiYR6B
	 BDkeL8pZGpaGtq4ZGqkZTptOGhAXRnbv5oOyFSTVZ1vQxclmz5l5m3niC++8dyoDZsgJG
	 VLPoiUcqZhLFCl+L9EMYFWPtpmvZS7hYOO+/ZLIqQQj4NUHpApGPcpgpkIA/XEFAMyb+w
	 c02nvLboalwncJXBEAaX58SMANjdQMC0yEmzY2DpvLffjc7iCYuhiFI4LrBmCoWivTlMq
	 jDSq38OOGoGi5aboJqvosZis9ZHzDK5aXh0wHZwec/Q3fgPO1r14wnY0UknJ/nCprbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lpywgut+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10823606A31D;
	Wed, 16 Dec 2026 15:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lpywgut+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B321F01562;
	Wed, 16 Dec 2026 15:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435995;
	bh=L1aU7ANHcoBQkUonbiPtnuW4zKQNBBpEOTrLAYkkjSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lpywgut+VBPpMvAASdLRtCfluJgyFsdIQo0G1WB4eNGUDORyHh44tYBhhlEYxDmaR
	 8gqbSKHt04qrgGxU7o7YWvKwqledODtSeVWG758UR93+w88QBiSWpqSbPhm90FjfKH
	 e6XEmWuk0v1MEZXEVIehkOxeXU49HlqkqMckHXC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Valerii Sokolov <valerii.sokolov@pm.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0897/1124] media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()
Date: Wed, 16 Dec 2026 15:50:38 +0100
Message-ID: <20261216145405.259550750@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Valerii Sokolov <valerii.sokolov@pm.me>

commit b4fdacb0244b87fbadb230819a0a42a5b1ecb324 upstream.

In ipu6_isys_csi2_set_sel(), sel->r.height is clamped with:

    clamp(sel->r.height & ~1, IPU6_ISYS_MIN_HEIGHT,
          sink_ffmt->height - sel->r.top);

However, user space supplies sel->r.top (__s32) without bounds checking,
while sink_ffmt->height is __u32. If sel->r.top is negative or greater
than sink_ffmt->height - IPU6_ISYS_MIN_HEIGHT, the unsigned upper bound
sink_ffmt->height - sel->r.top either becomes 0 (smaller than the lower
bound IPU6_ISYS_MIN_HEIGHT, violating clamp()'s lo <= hi invariant) or
wraps around in u32 to a value larger than sink_ffmt->height (allowing
sel->r.height to exceed sink_ffmt->height and storing an out-of-bounds
crop->top offset).

Clamp sel->r.top to [0, sink_ffmt->height - IPU6_ISYS_MIN_HEIGHT] before
aligning it and calculating the allowed crop height range.

Fixes: a11a5570a09d ("media: intel/ipu6: add IPU6 CSI2 receiver v4l2 sub-device")
Cc: stable@vger.kernel.org
Reviewed-by: Antti Laakso <antti.laakso@linux.intel.com>
Signed-off-by: Valerii Sokolov <valerii.sokolov@pm.me>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-csi2.c
@@ -432,6 +432,8 @@ static int ipu6_isys_csi2_set_sel(struct
 	/* Only vertical cropping is supported */
 	sel->r.left = 0;
 	sel->r.width = sink_ffmt->width;
+	sel->r.top = clamp_t(s32, sel->r.top, 0,
+			     sink_ffmt->height - IPU6_ISYS_MIN_HEIGHT);
 	/* Non-bayer formats can't be single line cropped */
 	if (!ipu6_isys_is_bayer_format(sink_ffmt->code))
 		sel->r.top &= ~1;


