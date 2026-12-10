Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911256;
	b=B6zmtcE/46fjoJC+sdxjCVOP+Y+I/llg53UUG+WTPI3iFRrLjGhhUyiZf1jhjn529H7M
	 9UBbJ4zRCfklFawY/yhm3ER9tfIQ7z974GMku5dda3x2krM2+VuRKBUD3iujDrcLBtyE7
	 BJawp2FziqyMuK+20d66dohcYRY3IBP80x4K8zNJ3CMMytjrL0rjYiaIMdIATW3Et1hAo
	 c69/S2rbog8qsxddVdgsrqacyX93FxUZCQAcLBqOTUQuoUPG4viA9S0JxsbDFzRcxeB/w
	 usThSZg9mdgeujY5/gPZ7aaroqrp28naSkVfulZX84miWobdAHgcYJ9bNtVWrxo3CKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cSn62uGckUBwTS/kZfmqfTyB9P1Rp8tP072MMgZvvL4=;
	b=AVp45zJV8eAJuSCOPo5oNioe0ZhzjwtI4yqlJMA4L5jl2lq+eb9lOhOWGb/FcIOPq8dV
	 F9hmGC/jaw1HaCX6i3j7YsHEJ1t6JYUX+deOKXKjK8VHo8MkytWVbli8meXZiU7Ore/zA
	 mQzMPSZzrkeGBbJpG5RvoCDM8sNAMIgAPlFktPuHOZdgp6C5jJbc5L8tGcX3FO8lZpjAq
	 GkQxwWKNihB145ArLQngBb+cYPuq/S3HbjYs4XpS44YNgarve3otghfKsqJ/uMudSmYlI
	 sT0jKIJ86k52Ydgf3mpLz5/pWCM/dovkPG5oVkShb/QU1hHNpTawLRjs7MLe745L34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DYswhWVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35009606A31A;
	Thu, 10 Dec 2026 14:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DYswhWVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4D11F00A04;
	Thu, 10 Dec 2026 14:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911255;
	bh=cSn62uGckUBwTS/kZfmqfTyB9P1Rp8tP072MMgZvvL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DYswhWVV+ccYDdsUWurTm2uqPlESDTFjPVGERtHNxflGDWPiWSxKBdl+nVxAme0/0
	 f/fau2AaWMKFkhZTMBwIfXqVq1rUgZ149cdbFTjEEIl5JG6Z+LIX9FR6SGrdTGwQP+
	 NcI4bmgnUxxMUsAeI6amXjx8Yzq8Ep6O3uYvEQKU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Pratap Nirujogi <pratap.nirujogi@amd.com>,
	Bin Du <bin.du@amd.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 400/509] media: amd: isp4: hold buf_list_lock while sending buffers at stream start
Date: Thu, 10 Dec 2026 14:39:07 +0100
Message-ID: <20261210134033.977105570@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>

commit 6c6b3f2e6b537ae78a01671513bf8437dc2c1fb2 upstream.

isp4vid_qops_start_streaming() walks isp_vdev->buf_list without
buf_list_lock and passes each buffer to isp4sd_ioc_send_img_buf().
Every other access to buf_list holds that lock.

vb2 serialises the walk against buf_queue(), but not against the
firmware response thread. Once ISP4SD_MIN_BUF_CNT_BEF_START_STREAM
buffers have been sent, isp4sd_ioc_send_img_buf() also sends
START_STREAM, so the firmware can complete buffers while the walk is
still running. isp4vid_handle_frame_done() then list_del()s the
completed buffer from buf_list. If that buffer is the current entry of
the walk, list_for_each_entry() follows the poisoned next pointer:

  Oops: general protection fault, maybe for address 0xffff8e6944d97060
  RIP: 0010:isp4if_alloc_buffer_node+0x37/0x50 [amd_isp4_capture]
  RBX: dead0000000000b8 ... RSI: dead0000000000b8
  Call Trace:
   isp4sd_ioc_send_img_buf
   isp4vid_qops_start_streaming
   vb2_start_streaming
   vb2_core_streamon

The oopsing task holds the queue lock, so the video device can no
longer be closed and the module cannot be unloaded until reboot.

This was hit on a board that is not supported upstream yet, with an
out-of-tree change that made one isp4sd_ioc_send_img_buf() call take
over a second. With the stock driver the window is much shorter, but
the list is still modified concurrently without the lock.

Hold buf_list_lock across the walk. This adds the lock order
buf_list_lock -> ops_mutex. No path takes them in the reverse order:
isp4vid_handle_frame_done() runs in the response thread without
ops_mutex. isp4sd_ioc_send_img_buf() only queues commands and does not
wait for a firmware response, so the response thread is at most
delayed until the initial buffers have been sent.

Fixes: 2ccf48af2270 ("media: platform: amd: isp4 video node and buffers handling added")
Cc: stable@vger.kernel.org
Signed-off-by: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
Reviewed-by: Pratap Nirujogi <pratap.nirujogi@amd.com>
Reviewed-by: Bin Du <bin.du@amd.com>
Tested-by: Pratap Nirujogi <pratap.nirujogi@amd.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/platform/amd/isp4/isp4_video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/amd/isp4/isp4_video.c b/drivers/media/platform/amd/isp4/isp4_video.c
index 856a2a0b4a12..58ea8d6ac3d0 100644
--- a/drivers/media/platform/amd/isp4/isp4_video.c
+++ b/drivers/media/platform/amd/isp4/isp4_video.c
@@ -567,9 +567,11 @@ static int isp4vid_qops_start_streaming(struct vb2_queue *vq,
 		}
 	}
 
-	list_for_each_entry(isp4vid_buf, &isp_vdev->buf_list, list)
-		isp4sd_ioc_send_img_buf(isp_vdev->isp_sdev,
-					&isp4vid_buf->img_buf);
+	scoped_guard(mutex, &isp_vdev->buf_list_lock) {
+		list_for_each_entry(isp4vid_buf, &isp_vdev->buf_list, list)
+			isp4sd_ioc_send_img_buf(isp_vdev->isp_sdev,
+						&isp4vid_buf->img_buf);
+	}
 
 	isp_vdev->stream_started = true;
 
-- 
2.56.1



