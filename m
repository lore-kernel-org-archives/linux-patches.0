Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435982;
	b=bJYrVcQrZWV0TJsKb60Q8fEdax8ZJbNDmECQD91Eb1NVDWFY9JpMfXmF5/tUGEpae8A/
	 G4yEM7meL3yGLn0tmRCnDjU6O1zXtZsDsjHNAw5KD0uZJP7Td/QXsuwkzjYZzSm2FS8so
	 0hj9qmWjeJzDCMY8gQY26VVSeXr4g3FrJCUJ76bXzsQ7N4YGFN8d8fLm5rLPjzwRhCtgK
	 V/AZYkxFLvMehjAF7swHFwr12TAXUeegezRD4HRi3MpyrQIGlgP31V3i1udTyuAwE/slE
	 y7SCpqSl9ce1JjkW/nTT9KvFKe55R4FW2oCTOnRkpIv5pKyxVSkhjZEo7jPdv04Cycg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDmAPnqWpUS+OXK3yFkRMzlwBA4CmzM7LtyD91+IuAM=;
	b=aCKqGq4BHNMggdODTRrBeyPyjQcUJw0q/5BAa9o98Vd4QkiW0Ug9paaIRmg76Lwcctpx
	 cW0BU2jocr5h9piFhq4FGNOjQQ01tmMlsd2wOTt9O2mnNvKCxUVPx1LqYk+lhOjvWUox/
	 nUhW/2gMa06C8TJCWPwrNG//rodgH94Ig/Hj/l4aYZpkLBMv1I5ULM65LgEawIYfpDfAW
	 OKneX5Vn5AxhfJcDpspmY4+lt7HXzq53weLi0bPUnxOs+t5ThAQnKJxtuGXGzWH8o/59k
	 q42PIawPLq3v7ITvUyvcb24YlVoVKK/KENG2HxNZdZqYk5NclfLwCJzP/mt9ufnBLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW3wlpTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAA6606A31D;
	Wed, 16 Dec 2026 15:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DW3wlpTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898CD1F01562;
	Wed, 16 Dec 2026 15:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435982;
	bh=LDmAPnqWpUS+OXK3yFkRMzlwBA4CmzM7LtyD91+IuAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DW3wlpTbnz6brr7h0CZ4NsNqBbLblELOdfjPYZSQjLZZ9mOhgBdBFtalwd5KKkXeT
	 L+ngKgFlpxLA9J+vVgv/g9VDIbQRMcyZFi+sbs6ThvWrGveqcbd8sS2ORg+rbykPGk
	 rB/vo+kFZljoOyyYnNIUYBTiBntSO2HY+nVGM5HI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Pratap Nirujogi <pratap.nirujogi@amd.com>,
	Bin Du <bin.du@amd.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0892/1124] media: amd: isp4: return capture buffers with V4L2_FIELD_NONE
Date: Wed, 16 Dec 2026 15:50:33 +0100
Message-ID: <20261216145405.137124527@linuxfoundation.org>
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

From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>

commit 37760be5a04b538bbd25099000e37d3208c27efe upstream.

isp4vid_handle_frame_done() marks every completed buffer as
V4L2_FIELD_ANY. V4L2_FIELD_ANY is only valid as a request from the
application; a dequeued buffer must report the field order of the
image it contains. v4l2-compliance therefore fails the first MMAP
streaming test:

  fail: v4l2-test-buffers.cpp(419): g_field() == V4L2_FIELD_ANY
  fail: v4l2-test-buffers.cpp(1280): buf.check(q, last_seq)
  fail: v4l2-test-buffers.cpp(1735): captureBufs(...)
  test MMAP (no poll, REQBUFS): FAIL

The ISP only produces progressive frames, and the format ioctls already
report V4L2_FIELD_NONE (isp4vid_fmt_default). Use V4L2_FIELD_NONE for
the returned buffers as well. With this change that test passes.

Fixes: 2ccf48af2270 ("media: platform: amd: isp4 video node and buffers handling added")
Cc: stable@vger.kernel.org
Signed-off-by: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
Reviewed-by: Pratap Nirujogi <pratap.nirujogi@amd.com>
Reviewed-by: Bin Du <bin.du@amd.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/platform/amd/isp4/isp4_video.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/media/platform/amd/isp4/isp4_video.c
+++ b/drivers/media/platform/amd/isp4/isp4_video.c
@@ -72,7 +72,7 @@ void isp4vid_handle_frame_done(struct is
 	/* Fill the buffer */
 	isp4vid_buf->vb2.vb2_buf.timestamp = ktime_get_ns();
 	isp4vid_buf->vb2.sequence = isp_vdev->sequence++;
-	isp4vid_buf->vb2.field = V4L2_FIELD_ANY;
+	isp4vid_buf->vb2.field = V4L2_FIELD_NONE;
 
 	vb2_set_plane_payload(&isp4vid_buf->vb2.vb2_buf,
 			      0, isp_vdev->format.sizeimage);


