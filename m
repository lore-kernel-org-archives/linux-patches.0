Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384395;
	b=BwpGS6n0pgQhIJRXCvYye2XxeBrHdVKjk2vf9pHO/HtmKKBDvg5TjCnBGE3b5ztzsLCr
	 TMF+WSdAgcOYzbKbdJjR+dpz7fXXpLykj8iS6XaVPouUcxykZR71OV+3A/3d+44q4j6zx
	 mzBl69csAUQj9fT5xfDcaTsYk5rX4TSHMa080p6FMqdcDy4QNIlgGkqxU5dOITaduvwgV
	 GO8HpOn54GFgKEqPdcDI4Zlpar8z34NHKV9vKCrhmUNb2UYeRKKnyrRPstohTZiaHG7Zc
	 Gi9zie4XlKdf1WPcwf5etQakS1br2bty9O20ImFikh/xPLVGLwjqSA3M0gi4jSc/wNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j8ge7YbDygfgW/jZOtGpWliQVOp++M2Zcg3WDp/JF9E=;
	b=vVR0lzqFF2YLBJG3a21X6pybFiMZP3cgA9lfn3Y9BxC5EwGlBZ8N0bDdbFbRE9a1tg8a
	 XOUYVA7+77bMNdPVTxbAswaHatTqcl2bFHEgttU2AG8tQP5qOyJ2Mox6N5ZUxBueo8L+W
	 p+UygMtknCMmPcfp5t9k7R9aWHgUweEjQJ3Wg2FjW8l0cA6uo50jgam6ktnPMrWlr28lK
	 O7TGobiWlWsaY7JCoc1eHfUPaKGkLfDMnB30RaXU7ZrSXO+idE7+IOfqyZ5+Q6MVA+veS
	 D5j3MgbvM5ow+83MsNzxd+S8VLwSoqoXMVc9DZFWyytKUVSaeAU5YOaEy/TSf6qPb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzlTloNu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5602606A32C;
	Fri,  4 Dec 2026 11:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QzlTloNu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584641F000C2;
	Fri,  4 Dec 2026 11:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384394;
	bh=j8ge7YbDygfgW/jZOtGpWliQVOp++M2Zcg3WDp/JF9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QzlTloNuckNjQarSRJ/Nq8gyFH9i78AskoR4Ex8CEToqX+MAQWGd1KEe6wd5JUFOr
	 omNrdvW+HHkScbCIvbMsQ/t6ND+UqyFFol7yKphhekoWVDBipkHoTUnK7tbRc0IyS/
	 xiiJpKGgnT8IX+L3+e84/0W2erMzLxAz1OtjEChA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0131/1167] vhost-scsi: validate event queue descriptor direction
Date: Fri,  4 Dec 2026 18:52:38 +0900
Message-ID: <20261204100705.499091934@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit 3d8c5b714c186d08c8fe8c8cfd1f9b89525ab067 ]

vhost_get_vq_desc() returns the number of device readable (output) and
device writable (input) iovec segments. A guest can submit an eventq
descriptor chain that fills vq->iov with output segments, setting out
to ARRAY_SIZE(vq->iov) and in to zero.

When the host later queues a vhost-scsi event, vhost_scsi_do_evt_work()
uses out as the index of the first input segment. This accesses one element
beyond vq->iov and triggers an array-index-out-of-bounds report. With
panic_on_warn enabled, the report panics the host.

The event queue accepts device writable buffers only. Reject chains that
contain output segments or lack an input segment before using out as an
index. The input check prevents the out-of-bounds access, while the output
check validates the eventq descriptor direction.

I found the descriptor direction issue myself, though the patch was
written with AI assistance.  The out-of-bounds read with an
output-only chain was separately reported by Jia Jia.

Fixes: a6c9af87363c ("tcm_vhost: Add hotplug/hotunplug support")
Reported-by: Jia Jia <physicalmtea@gmail.com>
Assisted-by: OpenAI-Codex:GPT-5
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Message-ID: <20261009-fix-arrary-index-out-of-bounds-in-vhost_scsi_complete_events-v2-1-1f7689a54735@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index a0d407c49694b..95273ef5da9f4 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -477,6 +477,16 @@ vhost_scsi_do_evt_work(struct vhost_scsi *vs, struct vhost_scsi_evt *evt)
 		return;
 	}
 
+	/*
+	 * Eventq buffers are device-writable only. A nonzero in count
+	 * guarantees that out is within the bounds of vq->iov.
+	 */
+	if (unlikely(out || !in)) {
+		vq_err(vq, "Invalid event buffer: out %u, in %u\n", out, in);
+		vs->vs_events_missed = true;
+		return;
+	}
+
 	if ((vq->iov[out].iov_len != sizeof(struct virtio_scsi_event))) {
 		vq_err(vq, "Expecting virtio_scsi_event, got %zu bytes\n",
 				vq->iov[out].iov_len);
-- 
2.53.0



