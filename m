Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439607;
	b=1U2C7UoyhLb9SpQDiEz7Lbx3I1HIPFl/WVtXX4doIrUKeoOntEEZbLDXemfZGrIVqIjC
	 jG8tUrqDcMBHxzlBydJudJVAS2Ua2UYtCm2/kF6hP0ac5BupHmE7U5b/v1Jm69PDETaOS
	 MCmYIw0JAlwUs7wfx5+i9hJvGrWvBtUWSoDCJ2+q/ekq/RBz0AHVoxbU0/T4SA0R8SZkm
	 HAD7EpfVBtdNQhAh95DsbRRSb/EiSiYBorI6LA0BxguaMSmFoG6FNS4h7oCCIeO/RCGCN
	 HEzm5t2X+pmX5ZqLOMq68Wt32MSSiXTT80MFFjXo0OGiVPzVRnsHEfcIrlh4mFZdTXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xvgCX8dBimZITCcg2jn/Si5GCJ6bZPA6z4eddZYlsQA=;
	b=ZxkjB+Gi+HFWzrq2iDXOoK3Xz6vx+n5t7wALF26VeqjUgEnyLKLM2I6SkUhz7zEN38pd
	 htaOLK779j6aLpoh4mHEDj7EnLje5uGVddCVbkuOVEwikLU+GBC9wPP4z+8JQcv6mzZcL
	 1stZumPO/Xiue7zyvpy1mOtZPtZKc5Jtt8Wrckr3dGNm5AvMyqOHNzwgZPPcR/QtVgUgE
	 cCikN3AimfJmvog19SQ1OC3eBlzVtw946wvKmP4IXbvMpLX1s5CI7ma0yrwnhtF5PW0un
	 MXAdeA1xzTMvRg7AIgpaT0a3TkMTpVrBesI2Y3mDAGrScgiP4dYUB+yuMguhPiG05Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoyDnJki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEBE606A31D;
	Wed, 16 Dec 2026 16:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoyDnJki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3B351F00936;
	Wed, 16 Dec 2026 16:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439607;
	bh=xvgCX8dBimZITCcg2jn/Si5GCJ6bZPA6z4eddZYlsQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JoyDnJkifdzMlRUOwWQBtysPXmDlgQMzXVNmr7pIq7LBJTVQ+VHruNxSlyUkUB1KA
	 wsnwiP8HBv8MIFQ+Z9SX/D8EzATvCfG9mLZ9uDPrz34gpElUJTJnEd9fHTttZgDptx
	 VPNmnoBczOnhS87mo83xQ2uu5A88efZ6w00ilisg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arpith Alexander <arpith99@gmail.com>,
	Sergey Zagursky <gvozdoder@gmail.com>,
	Jake Steinman <j@metarealtyinc.ca>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 6.18 755/986] media: ivsc: csi: Add sensor node in bound callback
Date: Wed, 16 Dec 2026 15:50:14 +0100
Message-ID: <20261216145347.017484422@linuxfoundation.org>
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

From: Arpith Alexander <arpith99@gmail.com>

commit 7260f78c05051fdcfaf337eb1ebef69ec0436c3c upstream.

The IPU6 ISYS creates sub-device nodes in its bound and complete
callbacks. A sensor behind the IVSC is bound by the IVSC's own notifier,
after the ISYS's bound callback has already run for the IVSC, and
mei_csi_notify_bound() doesn't create a node. Unless another device
binds to the ISYS afterwards, the sensor's node is therefore only
created by the ISYS's complete callback, which runs once every sensor in
the graph is bound.

Commit 4fdb0342f05e ("media: ipu-bridge: Add Himax HM1092 IR sensor") added
the HM1092 to the ipu-bridge list. The HM1092 has no driver in mainline
yet, so it never binds and the complete callback never runs. The OV02C10
behind the IVSC therefore never gets a sub-device node.

On a Dell XPS 13 9340, libcamera then fails with:

'ov02c10 3-0036': Failed to open V4L2 device '': No such file or directory
No valid pipeline for sensor 'ov02c10 3-0036', skipping

Register the sub-device nodes in mei_csi_notify_bound() as well, so that
the sensor's node is created as soon as it binds. If the complete callback
runs later, v4l2_device_register_subdev_nodes() skips sub-devices that
already have a node.

Commit 7456b40bc992 ("media: i2c: cvs: Add sensor node in bound callback")
is the CVS equivalent of this IVSC fix.

Fixes: 29006e196a56 ("media: pci: intel: ivsc: Add CSI submodule")
Cc: stable@vger.kernel.org
Signed-off-by: Arpith Alexander <arpith99@gmail.com>
Tested-by: Sergey Zagursky <gvozdoder@gmail.com>
Reviewed-by: Jake Steinman <j@metarealtyinc.ca>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/pci/intel/ivsc/mei_csi.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/drivers/media/pci/intel/ivsc/mei_csi.c
+++ b/drivers/media/pci/intel/ivsc/mei_csi.c
@@ -30,6 +30,7 @@
 #include <media/ipu6-pci-table.h>
 #include <media/v4l2-async.h>
 #include <media/v4l2-ctrls.h>
+#include <media/v4l2-device.h>
 #include <media/v4l2-fwnode.h>
 #include <media/v4l2-subdev.h>
 
@@ -513,7 +514,7 @@ static int mei_csi_notify_bound(struct v
 				struct v4l2_async_connection *asd)
 {
 	struct mei_csi *csi = notifier_to_csi(notifier);
-	int pad;
+	int pad, ret;
 
 	pad = media_entity_get_fwnode_pad(&subdev->entity, asd->match.fwnode,
 					  MEDIA_PAD_FL_SOURCE);
@@ -522,10 +523,14 @@ static int mei_csi_notify_bound(struct v
 
 	csi->remote = &subdev->entity.pads[pad];
 
-	return media_create_pad_link(&subdev->entity, pad,
-				     &csi->subdev.entity, CSI_PAD_SINK,
-				     MEDIA_LNK_FL_ENABLED |
-				     MEDIA_LNK_FL_IMMUTABLE);
+	ret = media_create_pad_link(&subdev->entity, pad,
+				    &csi->subdev.entity, CSI_PAD_SINK,
+				    MEDIA_LNK_FL_ENABLED |
+				    MEDIA_LNK_FL_IMMUTABLE);
+	if (ret)
+		return ret;
+
+	return v4l2_device_register_subdev_nodes(subdev->v4l2_dev);
 }
 
 static void mei_csi_notify_unbind(struct v4l2_async_notifier *notifier,


