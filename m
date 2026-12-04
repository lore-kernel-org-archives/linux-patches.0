Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382641;
	b=CbS35ztbsnN2nuhDxC6+xsPTjpK4F4/aGj+lCOryLmk0aqZXB63rIp7yI+yPY3C7kPlM
	 +lWMZLUSjTRBMfe5SG0YRIywRTFBp3rWwAoiKbPoIvvHO7jjLAbPiWbWdq5XBJR4CE3ix
	 tr+RAPEk2PrcLAwb7bsZkKP6gtINYhUcLm8+sov+BRdPOXGRoKqrZO65QFo1EJZOXBYSg
	 AxVrOOc9CfUMRdd6cHtRGkkdW5rPVkCrs3zFcujrAtT2JSLp5ic2JFBb1CV/lbESEKZlN
	 aZ7XZjxZA/M8IEbjFuG5XVG4CBpVcuVaPPEAWQZSCDIDrYmrQLxjxlHpliXehWwSlbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRSzXOfGaUQX9fhQqC4rsKR0LMzpZopCGHYrOxH4g8A=;
	b=gBpaFjSBCy7oiN3QhrYjYO93NM/wJ8bd0fW8nrpkNnGYzXmTNkp8Ov5bJc7cyCFfUy5l
	 g7nWk8AdJ8Bm0YFoggETVqR5vsz9xlrxC6T39c6+KjahnlLHmmyK1lzwFB8hb8TwGLUf+
	 jMmPYMOaNwZh3lKu+BDlg26qNDC2W7X172bNbYjiKXHf9STTImex/5+sIogFBJAUl3olK
	 lK442hunjQAyz+/OllxuT1OgtieqqvTP8sGEewFIXTNhsJiNpR8GJNEsZ6GRnHfbCENPY
	 eo2zM/mUP0APThlkciVzYSAOG5tPJul6w3YONVGjZ+LrFBXwYPU9JqwOrHxb1je5Sjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a13BjCs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9300F606A32C;
	Fri,  4 Dec 2026 11:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a13BjCs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38141F000C2;
	Fri,  4 Dec 2026 11:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382641;
	bh=XRSzXOfGaUQX9fhQqC4rsKR0LMzpZopCGHYrOxH4g8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a13BjCs3fid4LaPLxB3obSuZuQO/DG4XZsaVReqs5It97LCqkTA4RI+RvLznse6jc
	 /34EVr5ZICRTi6pyQefITfr81RuUgqzl0LWhc+vk7jUzip95FZC29EA4qKxc2lYrLn
	 jP+TZRRv6DxD7F1drTgp3hTJ2ttGA7xsK+yHCR+k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Jack Wang <jinpu.wang@cloud.ionos.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.18 500/703] RDMA/rtrs: Register client event handler after capability check
Date: Fri,  4 Dec 2026 19:06:39 +0900
Message-ID: <20261204100641.104809807@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit 90d95fbc1bcc8464f6d8c6891c62bad4c0dc2d58 upstream.

rtrs_clt_ib_dev_init() registers dev->event_handler before checking
IB_DEVICE_MEM_MGT_EXTENSIONS. If the device does not provide that
capability, init returns -ENOTSUPP and rtrs_ib_dev_find_or_add() frees
dev through out_free_pd without calling the deinit callback. The embedded
event handler therefore remains on the IB device's list after its storage
has been freed.

A later IB event walks the dangling list entry and accesses freed memory.
The issue was found by static analysis. A focused out-of-tree test module
on an x86_64 QEMU/KASAN kernel temporarily cleared only
IB_DEVICE_MEM_MGT_EXTENSIONS on a SIW device, exercised the real
rtrs_clt_ib_dev_init() callback through rtrs_ib_dev_find_or_add(), restored
the capabilities, and dispatched IB_EVENT_DEVICE_FATAL. KASAN reported
an 8-byte slab-use-after-free read in ib_dispatch_event_clients(), with
both the allocation and free originating in rtrs_ib_dev_find_or_add().

Move the capability check before event handler registration. The check is
a prerequisite for successful client initialization. Registration cannot
fail and init returns success immediately afterwards, so every installed
handler is now owned by a successfully initialized device and is removed
by the existing deinit callback.

Fixes: 667db86bcbe8 ("RDMA/rtrs: Register ib event handler")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Link: https://patch.msgid.link/179378222423.73361.3247716499619173751@jaeyeong.cc
Acked-by: Jack Wang <jinpu.wang@cloud.ionos.com>
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/ulp/rtrs/rtrs-clt.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/infiniband/ulp/rtrs/rtrs-clt.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-clt.c
@@ -3167,16 +3167,16 @@ void rtrs_clt_ib_event_handler(struct ib
 
 static int rtrs_clt_ib_dev_init(struct rtrs_ib_dev *dev)
 {
-	INIT_IB_EVENT_HANDLER(&dev->event_handler, dev->ib_dev,
-			      rtrs_clt_ib_event_handler);
-	ib_register_event_handler(&dev->event_handler);
-
 	if (!(dev->ib_dev->attrs.device_cap_flags &
 	      IB_DEVICE_MEM_MGT_EXTENSIONS)) {
 		pr_err("Memory registrations not supported.\n");
 		return -ENOTSUPP;
 	}
 
+	INIT_IB_EVENT_HANDLER(&dev->event_handler, dev->ib_dev,
+			      rtrs_clt_ib_event_handler);
+	ib_register_event_handler(&dev->event_handler);
+
 	return 0;
 }
 


