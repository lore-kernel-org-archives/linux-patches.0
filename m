Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439657;
	b=I3gYYlz2kCCDcmGEFt58/WTj0z2M6BPrVUPOKe945VoYg6wIesOZV1uN7LQaydrojjp6
	 ZnoXkGKCJCO1nJ9kji2ozj39z+KkpwVrzZha3ChxpTsXNazIAzIFsCgS/ajgGUL6T5WWe
	 quzoaimBAMQmgPsiWPP//vVq9jNA21LTSj7hlD7ZC/5blOjRv0TAUoMgefjXz/nfzQvok
	 +u2aYxFiuGxU0C7OZUbrno42ebnchGpiavrbwbUO8EmAFUkNZnUuZoPXX9bP1n9dp2OyA
	 rtTWKCP6cmT7NxPPHbyapV3nO5RGnVjfunpwq4FpROBf+dOKFN2vZ9JUszjOijciMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmdigEenaHggVF5QPnF70OXhi6OR+hJzaB9KUFFQW2U=;
	b=Vae2bXN37goPIz6fM03G7PHLnu16XsaKSR6vhSiVCUUao6O38ba16GeGIAqKeiFPB8xH
	 jPKsDDLfYoQnh1Gmt9wtR8ndpvlM2ud+6bYxVTZ5STEBMLeKCWm1sIsc5l4iv0uwt7kLc
	 iJHSIJIrCXuZkZyB2hIzHJkI4xbBexSrHdIsDldK8Q8SzNWYz2ND+ztYXIKVRfTeRm/Jl
	 h2PClwA5Hn9G92onv8aNXdswi0lQVf/aMqwvSRWNxOZCwGUGvcBrWqRfjk13bNIWlJ8US
	 pm8NVpCLLizRrTYQcl1jb8Ibjp0hPLcRVavuVkdDXdK/VAya596n1XJrvpjU+VAxozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cr085TPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10707606A31D;
	Wed, 16 Dec 2026 16:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cr085TPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F9A1F00936;
	Wed, 16 Dec 2026 16:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439656;
	bh=bmdigEenaHggVF5QPnF70OXhi6OR+hJzaB9KUFFQW2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cr085TPq0lF6ieJnxn0GLXD/uagbNFybhJTqGIUSP/8/iBhQoHXiMgUTfABUsfONw
	 Ofe+Z8EcjxcfBsCyTG2YtX4NQoxN+Sq+umbtpMiO0oSS/PLTKiMtMrz1Ids/qJ3G8i
	 +77BWWCnDfUfIr7vqSbhOCmBGV77CB0D0+BjcmnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Valerii Sokolov <valerii.sokolov@pm.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 6.18 758/986] media: intel/ipu6: clamp crop top offset in ipu6_isys_csi2_set_sel()
Date: Wed, 16 Dec 2026 15:50:17 +0100
Message-ID: <20261216145347.090814640@linuxfoundation.org>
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
@@ -428,6 +428,8 @@ static int ipu6_isys_csi2_set_sel(struct
 	/* Only vertical cropping is supported */
 	sel->r.left = 0;
 	sel->r.width = sink_ffmt->width;
+	sel->r.top = clamp_t(s32, sel->r.top, 0,
+			     sink_ffmt->height - IPU6_ISYS_MIN_HEIGHT);
 	/* Non-bayer formats can't be single line cropped */
 	if (!ipu6_isys_is_bayer_format(sink_ffmt->code))
 		sel->r.top &= ~1;


