Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442091;
	b=L7xhCLHoei37i6IeVzsajFfYFqPIwKNlW5lxAJAvWZEn6tF4WfKD+uY5hMxOW5EV8KMu
	 59ROmpQbXUnlnm3oRq9N8vjhAhd6knZHdtOlP2SKv7/TPkzyR2fxykuVKz+wxGYc0zZB+
	 EdiUrLoDQsh+55R/Yq3wFNFgkphLH8HQ+U7HkxbEiBeTJVUN+0ywsAU7h2U4koc3Zc1Sn
	 IzCrlSxBdak49y5lQw9xZTsha/qihFYjzqALEnjb1l30SaAbnhQWQOYebRVv78Q7kNuqW
	 ytGP5GgwrizjmKkWCbOeImtpv6eClKw0nQXxxzwBmOqjDaI8eW50pdINp6i/rmBngZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAmx0teMPK+IIFJaf1dH6XIbguLN1O02M9G08AaiLCs=;
	b=nrD4SMfNtwF0DVAgn/JuiQGokociyiOtUqmPYuU8GzlASN9OvGRi7jyIAsyw2+0XVH3j
	 sA0/iA6oYpg+5DmWvtrhiv7LqM99XxIWZLCuUIcM798q1azgHI83Dqw1+im4Nb0nhr+IY
	 cmVq0lZ8EBcuND0RbDphE+g3LRKvGJUHW9/VRLrJKoBYBx9DjANnZwsVCbHOfnTMhPcTs
	 prAdpnBzvvELD5xeIhZxKSwrnC658IHeXM7SMKCTirX5M+DyMp6RNPqUeEpbk/hwhA9ZS
	 EVnWZj/QJyHtKqEOW/YF/W14Wm4QxN2/ZAGiCff9FUAwdoxPrgAUDYO0YeDYDSlS4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dVM3x/mJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDF2606A31D;
	Wed, 16 Dec 2026 17:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dVM3x/mJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858D51F00936;
	Wed, 16 Dec 2026 17:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442091;
	bh=XAmx0teMPK+IIFJaf1dH6XIbguLN1O02M9G08AaiLCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dVM3x/mJ+U1hsdJXkS5HVvMPLJeOjZFXpL5XN6oRokg2gnxZz8nNXa7ZpS89h3bUd
	 ZiDLAALHxAUrNk314pFlsrU4C/uk0JfNMMJzLWUqoiqaQ1UaCuVKdfNZSRAqz64sIY
	 Y/EvvNXpbgBQInHXumkDkgmdf3sH+EXdg/ip1obg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Valerii Sokolov <valerii.sokolov@pm.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 6.12 657/747] media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
Date: Wed, 16 Dec 2026 15:52:07 +0100
Message-ID: <20261216145323.151537210@linuxfoundation.org>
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

commit 06ace3d487f622b41f80026414c71c1a3d837afc upstream.

ipu6_isys_vidioc_try_fmt_vid_cap() rejected calls with -EBUSY when
buffers were allocated on the queue (vb2_is_busy()), although the V4L2
specification states that VIDIOC_TRY_FMT can be called at any time and
never returns EBUSY.

Conversely, ipu6_isys_vidioc_s_fmt_vid_cap() lacked the vb2_is_busy()
check (unlike ipu6_isys_vidioc_s_fmt_meta_cap()) and ignored the return
value of ipu6_isys_vidioc_try_fmt_vid_cap(). As a result, when a client
issued VIDIOC_S_FMT while the queue was busy, try_fmt returned -EBUSY
before clamping fields or computing bytesperline and sizeimage, and
s_fmt copied the unvalidated user format into av->pix_fmt.

Corrupting av->pix_fmt while buffers are allocated breaks subsequent
buffer preparation in ipu6_isys_buf_prepare(): if user-space left
sizeimage as 0, the size > vb2_plane_size(vb, 0) check is bypassed and a
mismatched bytesperline * height passed to vb2_set_plane_payload() can
trigger WARN_ON_ONCE(size > vb->planes[plane_no].length), or if
VIDIOC_STREAMON follows, program the firmware to DMA a larger frame into
smaller buffers.

Move the vb2_is_busy() check from ipu6_isys_vidioc_try_fmt_vid_cap() to
ipu6_isys_vidioc_s_fmt_vid_cap(), matching the meta capture callbacks.

Fixes: 3c1dfb5a69cf ("media: intel/ipu6: input system video nodes and buffer queues")
Cc: stable@vger.kernel.org
Reviewed-by: Antti Laakso <antti.laakso@linux.intel.com>
Signed-off-by: Valerii Sokolov <valerii.sokolov@pm.me>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
@@ -276,9 +276,6 @@ static int ipu6_isys_vidioc_try_fmt_vid_
 {
 	struct ipu6_isys_video *av = video_drvdata(file);
 
-	if (vb2_is_busy(&av->aq.vbq))
-		return -EBUSY;
-
 	__ipu6_isys_vidioc_try_fmt_vid_cap(av, f);
 
 	return 0;
@@ -310,6 +307,9 @@ static int ipu6_isys_vidioc_s_fmt_vid_ca
 {
 	struct ipu6_isys_video *av = video_drvdata(file);
 
+	if (vb2_is_busy(&av->aq.vbq))
+		return -EBUSY;
+
 	ipu6_isys_vidioc_try_fmt_vid_cap(file, fh, f);
 	av->pix_fmt = f->fmt.pix;
 


