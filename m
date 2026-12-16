Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435987;
	b=U9ip5o7mbtUvSwXW3hNQpEwXRQo1ijqa6WO+TLivrnYcZEf1rvfV7QcigZOpb4BcUN6T
	 7kPVryu4wo+AbaxKQ6G1mwmL1nNPlttimtQgdBN/UEvVmUAyn0LNnfrManyRb+7F0PNql
	 Jt32r2W8DN0IqVwGhWOuf+Na7SfKZLa7ZClCXFbp5+0+fjOtwkpZIMb3uX7URplMAAN8S
	 Ftq3Ydj1DTqPe/yTFT/onKa4fSYRWlK36S/rTJnT/TiQplBPqwCaa54ytr5UaCaHfkltR
	 46MVJrRVk8ab1uATBuRWoIkCipVssWh9yM3Jf/wSmkJkqPNmZBDZmomUntNZIC4sQIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrzUdQeyvwirBzeGU9mtLYMvIJOZLlWEvk+gmx5hnBY=;
	b=XNan8VEJTzxesWu5n/D9OM8uezLEQdwFQNsMsJyr4TwY3eslyN+ltQZ07g5mou0peJX8
	 1O69+p2ROfiFsrFbQGmZ/TLffewgaEEkjY0SXmPWcIJoHBhN9IK+4ltATRTDs7mwEZrCZ
	 aTt2qvqk8qQOEBwWC8qnbL8Pk5kYhB5q8VNNwzKcmaPCKVZcDoPk73VRYlfqnyrdo87jQ
	 sw7Aq8o5/blsCB3uG/PfFUWGii3WBWVJNMWj8/VJH2nwGxaeeB3+4KuezchK5Wgj6IQ32
	 TsgeRbbewUUVyxJeL8YX1GZJlWl0fnSwpjU3/3d8uSnXgfonXiGls91Hh4Wf4CHstrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrDqtLGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A992E606A31D;
	Wed, 16 Dec 2026 15:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TrDqtLGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A62E1F01567;
	Wed, 16 Dec 2026 15:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435987;
	bh=DrzUdQeyvwirBzeGU9mtLYMvIJOZLlWEvk+gmx5hnBY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrDqtLGn0jaJHQdqp5LY8c2rWuBJWoCMOMEfOTqzGEXGeN9MU3TE3pHpkheuphWpn
	 Y9TKJh5cN061SkidgZ+S8QGjtEMenMEzhXs/++sGWJpC0NapBy6En0CYGhI7OTWjQ0
	 ylEpSuUPvfQ+cJQ1L94m5GYzqidFme2sBwwG8yyY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arpith Alexander <arpith99@gmail.com>,
	Sergey Zagursky <gvozdoder@gmail.com>,
	Jake Steinman <j@metarealtyinc.ca>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0894/1124] media: ivsc: csi: Add sensor node in bound callback
Date: Wed, 16 Dec 2026 15:50:35 +0100
Message-ID: <20261216145405.185460454@linuxfoundation.org>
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


