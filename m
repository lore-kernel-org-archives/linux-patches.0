Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435993;
	b=4Lnoch+4tylcCDXTLyJUDWqwf1fUCUsCx2I4tQgR4WIynbV2eEJ7jmvJZvy0kuRDpcuv
	 XndkvwMK6JL9ZHL0vBNefulols5mi8laTqqGPrWIPKxqtGNw3SIOLreQX2MvaIGHkkxaM
	 3ezBdcG+GuOLDQb4YfpBMzNijbIm9xhFFYStknrF8Y/YB+9RO1aN4pJEhwiO03HSTHgcL
	 VydQ7ONqiHaiD7X9CdNTKEJcYqGkMTxiPUAeLmiMN3avlE2XID8qwotsDCET2NWNYQSia
	 36FrbfFsI0Sbus0GqSTm43VH5xr2v1GBqjGwK3c514NbwECtjC0BKJydKr/5//ymiHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RtHgYvtUXyk4W61ok645KevgUvdffCaUrb2VK4Ilnew=;
	b=f/FbWe+zpzhKMo4WaAdgCBjEFcf2wvNpzUrD4m6SPZSr7oKby0Kz/uye883jKXeOhv0O
	 stqJYDBddhXFFTpBHfM6THhK6CR2hq3/xZ3lqTXvaw/PtJB+IITPMZOfgZe19Hf9Xy9aG
	 uHXkqDcFNNV8NMKEdPOyJWNSNlVr5iwuugi1jjs1tx/r3IVB7zJtmhjJgxMouidcbs5eR
	 D3/0/qIZbfjUTqPUljDXOuRRL3WufnKe9fn79wjGHk72sIjC/ApqN6mSDiv+zx3wpCq4i
	 VrKir7LtwsLgA5S4RRjygkVWKJjYQq/XJiCFGueIBLACuecQkF55aLu6P8Y/WTcKT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DqfOAVAE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BE9606A329;
	Wed, 16 Dec 2026 15:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DqfOAVAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E881F00936;
	Wed, 16 Dec 2026 15:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435993;
	bh=RtHgYvtUXyk4W61ok645KevgUvdffCaUrb2VK4Ilnew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DqfOAVAErbE2DqoGHomfrSvQgIHKaJfQ1BGATqeXQ45WDbuR1Zsy9s7W4IoC34aMF
	 N/EcBGOwuo0jjW0sa3eosN7c9dZkF1BqTozdp5/qV5MXppnpo/274eVi6IksV7vrYf
	 r/LRK5MeVQvVQK0x0CIkZu/UYyz/5haXSmGNVktU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Valerii Sokolov <valerii.sokolov@pm.me>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0896/1124] media: intel/ipu6: move busy check to ipu6_isys_vidioc_s_fmt_vid_cap()
Date: Wed, 16 Dec 2026 15:50:37 +0100
Message-ID: <20261216145405.234788906@linuxfoundation.org>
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
@@ -290,9 +290,6 @@ static int ipu6_isys_vidioc_try_fmt_vid_
 {
 	struct ipu6_isys_video *av = video_drvdata(file);
 
-	if (vb2_is_busy(&av->aq.vbq))
-		return -EBUSY;
-
 	__ipu6_isys_vidioc_try_fmt_vid_cap(av, f);
 
 	return 0;
@@ -324,6 +321,9 @@ static int ipu6_isys_vidioc_s_fmt_vid_ca
 {
 	struct ipu6_isys_video *av = video_drvdata(file);
 
+	if (vb2_is_busy(&av->aq.vbq))
+		return -EBUSY;
+
 	ipu6_isys_vidioc_try_fmt_vid_cap(file, fh, f);
 	av->pix_fmt = f->fmt.pix;
 


