Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442096;
	b=WY1UkD/6ZMZNCfOw/DIBDMfOHbxU+DpeCa3Q/ZwEXT7csIHhwlU5CO5rsaSQ4ZzXP4dW
	 Odgy72HA846yGEVmu15wJBkBeBQmZauWxfJ9OvbeNe68unQcYPIPc17+3erWy8B8rmBQ4
	 0h7/9yy9tVIphPQnZUNTQw6LVOgR4TP48Uj2bcF4W8+TgqNVyP77FeWduFrjXT1bvCZad
	 Wx2kAEatS8xsvLr6mfA60R0FKF2p+ISbUj2NqCuwsXcu77uTm48gA1QGoimRr9AQyHLb1
	 0m7zqlPMbHVHTXJeVUUpHObnR2JRlZZgrYzUQa42nwa68zILbcIgzfZ+5fYW+Imxb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IYkzFBWF5z2UaSyWM3P/AQwVlWDhv17vptqytdkIGhE=;
	b=AB70uHEprk8iswN/KxtMCu8SaqyxoHpy7An0IZl+MBNOQWYMeUY3qMhlIfr+PUxVX9Au
	 aD4M/sRGube4m5WpsySuVl+14w6fHpLggVkrNRfZuoYL+iXN1HSA/85PaGhRkkqB2Oo6d
	 lgCXwatrpyHjaqRVoAvg2alovL8Kx0Pxcx/kswdmfN3/1bYtVyRwQ9VFaWbN1E3BBF8A8
	 daKZb6hbZZZg8FfhjdAmtmNeV34LHcUVCId6XpJZ8CbY+RxK63poVt0jPokIOqqoE2aq8
	 9f8aIgwOf+vY2sjojq50Kz16YXvAY16/BDs2anpmZXpN6nDJ+QMZGJvFjFZ/d8PpbbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ihKjpeSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE94E606A31D;
	Wed, 16 Dec 2026 17:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ihKjpeSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF0E1F00936;
	Wed, 16 Dec 2026 17:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442096;
	bh=IYkzFBWF5z2UaSyWM3P/AQwVlWDhv17vptqytdkIGhE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ihKjpeStvNyugumvna3ChWJ1+/dOnFZe8mHpaPpfyaVKq/7tE6Wmx0EvTCpgJ4rqg
	 YbzmtqcgStLys2SZ2TUgRNQ0AdWt9TTxB1/5rN59Dn9e+4kTAdzmBFrFPY5mZavuJf
	 3AmLOouXm3G9y7f+nXHXAa19YtZ4x4IDeUCLJyms=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Valerii Sokolov <valerii.sokolov@pm.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 6.12 658/747] media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()
Date: Wed, 16 Dec 2026 15:52:08 +0100
Message-ID: <20261216145323.174487661@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -434,6 +434,8 @@ static int ipu6_isys_csi2_set_sel(struct
 	/* Only vertical cropping is supported */
 	sel->r.left = 0;
 	sel->r.width = sink_ffmt->width;
+	sel->r.top = clamp_t(s32, sel->r.top, 0,
+			     sink_ffmt->height - IPU6_ISYS_MIN_HEIGHT);
 	/* Non-bayer formats can't be single line cropped */
 	if (!ipu6_isys_is_bayer_format(sink_ffmt->code))
 		sel->r.top &= ~1;


