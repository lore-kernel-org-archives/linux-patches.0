Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384397;
	b=YuDiq9a94TFFM26mQO7erZMm0Omw232XmFqo8xMBvP8FGp1wcqw6zWp6I7NvVMw7Yycy
	 Vdv7NAZey5qRgN7ZVEjFhZl52AXCMtmbVXqxAigla6fJDBj01iUlU7fAVaZpkE1BW/Raq
	 M/722Rlqgi98Dpm8CdSvq7YnQGkROSEGATtXF9EndTa6SUqqyd9wx1TChMuetPrN5D7YE
	 sLoZIe6PziXwAS5BLkx7zTqQqJEg6/Kl/dImyLdSUTJb2Rs+MbCBAJ6rFvPr6bCaUeg4j
	 5dJl/G03Kx/XajtVEGcItjiHycz6r+N8i6Y086UkUQHuc+1GXh0jq9evaAU2fbcuWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UlwLOQ4DMsqn3q7SS9ONarOvvytcy5nchwjdQv2Hn9g=;
	b=tjrmXXGAk4B6QoRwKCk8BkYPOGOyI6caxJ9AFMdYGWvETZ7IByeBjMnIi1oMitDCiMbX
	 L3BEG0kA31ZIHA6mpF4gpGDzuhDmuptDZ3Fqk/EnINHKcn8BcTXlCce+3uViClr+ktZQ1
	 E1YyE2PXsK+NSh0YwiJQsgFAlqoj3ucGMANY2/6QATDFTMTNQVKGFIsgPYJo2KzMMQrpt
	 i75GUstol3R14Kdn48/p7uCxAtJBcPW9Ho2Ebv5VltjKSosh2K0Bij0Vsh3YZnpGePNtq
	 xWjV3q5E8gqxk+G6/KOEQfT6blu+G/QDK95W4Ou06zTS7HGRCwKZwltYuW9/0b4gdfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKy6LfpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1F6606A32C;
	Fri,  4 Dec 2026 11:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKy6LfpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D311F000CE;
	Fri,  4 Dec 2026 11:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384397;
	bh=UlwLOQ4DMsqn3q7SS9ONarOvvytcy5nchwjdQv2Hn9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKy6LfpYBqEKkoRWMoeF5uXW7R+2XYWjklNAnZx+Qqw0Cmuhrmqiu5p68gTNTioAb
	 ivAaTWMxnY+CCi1O0zOmz/V4S5UkRExCiCEvF8dCLIUiKsNWQoKvwjQM72L65jR3cO
	 UY2xkECDJm0GCokrDuVjrg/RKwwwSVBNi3qde9vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0132/1167] vhost-scsi: reject delayed virtqueue setup
Date: Fri,  4 Dec 2026 18:52:39 +0900
Message-ID: <20261204100705.523459677@linuxfoundation.org>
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

[ Upstream commit a543346b96a174fcee6812ac2764acc8dc993358 ]

vhost_scsi_set_endpoint() allocates command pools only for I/O
virtqueues that are already set up, but publishes the backend for every
virtqueue. Userspace can complete a skipped queue after attaching the
endpoint, then kick it with scsi_tags uninitialized and trigger the
alloc_hint warning in sbitmap_get().

Delayed virtqueue setup is not supported. Leave skipped I/O virtqueues
inactive and reject changes to the vring size or addresses while an
endpoint is attached. Userspace must clear the endpoint before changing
the vring configuration.

I found this bug myself, though the patch was written with AI assistance.

Fixes: 25b98b64e284 ("vhost scsi: alloc cmds per vq instead of session")
Assisted-by: OpenAI-Codex:GPT-5.6
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261010-fix-warning-in-sbitmap_get-v3-1-33de562d1359@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 95273ef5da9f4..7b55a9a9248f1 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -1782,6 +1782,9 @@ vhost_scsi_set_endpoint(struct vhost_scsi *vs,
 
 		for (i = 0; i < vs->dev.nvqs; i++) {
 			vq = &vs->vqs[i].vq;
+			if (i >= VHOST_SCSI_VQ_IO && !vs->vqs[i].scsi_cmds)
+				continue;
+
 			mutex_lock(&vq->mutex);
 			vhost_vq_set_backend(vq, vs_tpg);
 			vhost_vq_init_access(vq);
@@ -2113,10 +2116,16 @@ vhost_scsi_ioctl(struct file *f,
 	default:
 		mutex_lock(&vs->dev.mutex);
 		r = vhost_dev_ioctl(&vs->dev, ioctl, argp);
-		if (r == -ENOIOCTLCMD)
-			r = vhost_vring_ioctl(&vs->dev, ioctl, argp);
-		else
+		if (r == -ENOIOCTLCMD) {
+			if (vs->vs_tpg &&
+			    (ioctl == VHOST_SET_VRING_NUM ||
+			     ioctl == VHOST_SET_VRING_ADDR))
+				r = -EBUSY;
+			else
+				r = vhost_vring_ioctl(&vs->dev, ioctl, argp);
+		} else {
 			vhost_scsi_flush(vs);
+		}
 		mutex_unlock(&vs->dev.mutex);
 		return r;
 	}
-- 
2.53.0



