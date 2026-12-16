Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435985;
	b=XPkQKDVtCsZzUaLNBprQMwXbJ2ifKnMJw/CXRuwbgqk0CLSlWtPweA4wUMCOdhEtUbnh
	 kiUoGfOLgoq/Tjso8+AOCYLikFlE5ehgN6HFmRTCS2ZqOND4M7I/Whtnc7yWaQ7EJuHgh
	 T+reid0O2q+RYiyIBPDcLgsFypUnmoPBm13CtoDSjjlYRbkhUwzeAxhg3kwDvkdMIfsBN
	 AI22Fr7zVg6GPuh0rcZEnNAppZzZ4C4JB2y4q+sJ14JkYdIEjPn70Ka3vfAdQ5RB6GR5D
	 kmtg876Jfy+86F8Qpp+fSrnQaPlh7+RIRdmjZ7sXglOpfpMfyk0waVlWCV5l3reIryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVOck/CSG0mn3pTrRJEa5GwpyhKe3MmKs9JIZjkDmSM=;
	b=Po0yuJMZCEz6VFxOs3AXEor2uggjcGNCg3361QGJEin1BXQXSYIqDHlRjzW3NrVaYlxG
	 Ue+3cATkcEQ65DTpwjQklZGKtf6yZxuPWfFKVuQhIbrcwPXcK7Q+eWvpXiiRD/XXW0ZaY
	 NK4UliPqzuIM3ww44Q+zkUNKxLeGGJNDt7/RPYf5JMAQhBnIy67vtI+KFxvlJePrm61c5
	 r70W40FrM/WlssG+3r21tVzJ5vnmX3/Iizr4n7HQn4yhHZRZ/8xP6ImDuibeMryySpxMA
	 4s6fENmOz0Nepm97zTSYIg/1wDEA/4HDu5z6Kq8o1/Eq3ZnZEx3qliW8Sz4WFYvPTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rNaSylsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA80E606A31D;
	Wed, 16 Dec 2026 15:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rNaSylsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520B21F01562;
	Wed, 16 Dec 2026 15:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435984;
	bh=mVOck/CSG0mn3pTrRJEa5GwpyhKe3MmKs9JIZjkDmSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rNaSylsqNj3EMnBlAIVYvU5DFEse155AafBjpNS0GLEv02gIKx2k7BVregO6dHQTN
	 u52t20lTZ2ipFSBpGWNt857tC44I52jBCfI6vf9QSpuVLr1mHYtYyJ/TUnqTH+FUIH
	 TYDcaXReo2uEc1jTUkakznjeMbiSbMwCn8QmfK/A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Caspar Adriani <caspar.adriani@proton.me>,
	Guido Kraemer <guido.kraemer@uni-leipzig.de>,
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Pratap Nirujogi <pratap.nirujogi@amd.com>,
	Bin Du <bin.du@amd.com>,
	Sultan Alsawaf <sultan@kerneltoast.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0893/1124] media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path
Date: Wed, 16 Dec 2026 15:50:34 +0100
Message-ID: <20261216145405.161763160@linuxfoundation.org>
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

From: Caspar Adriani <caspar.adriani@proton.me>

commit 77b61b23d71479769014bd05f6ead45604d4d7fc upstream.

isp4sd_start_stream() takes ops_mutex with guard() and, when
isp4sd_init_stream() or isp4sd_setup_output() fails, jumps to
err_stop_stream and calls isp4sd_stop_stream(). That function takes
ops_mutex again, so the task blocks on a mutex it already holds. Every
later open, close or ioctl on the device then blocks behind it, and
only a reboot recovers:

  INFO: task .v4l2-ctl-wrapp:38440 blocked for more than 122 seconds.
   isp4sd_stop_stream.isra.0+0x43/0x1d0 [amd_isp4_capture]
   isp4sd_enable_streams.cold+0x8b/0x26c [amd_isp4_capture]
   v4l2_subdev_enable_streams+0x1ff/0x360 [videodev]
   isp4vid_qops_start_streaming+0xf2/0x160 [amd_isp4_capture]
  INFO: task .v4l2-ctl-wrapp:38440 is blocked on a mutex likely owned
  by task .v4l2-ctl-wrapp:38440.

One way to reach the error path: start and stop a stream, then start
it again without setting the format. isp4sd_uninit_stream() clears the
subdev pad format on stop, so isp4sd_get_str_out_prop() fails on the
second start with "fail to get out prop" and "fail to setup output".

Move the body of isp4sd_stop_stream() into __isp4sd_stop_stream(),
which expects ops_mutex to be held, and call it from the error path.

Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
Cc: stable@vger.kernel.org
Signed-off-by: Caspar Adriani <caspar.adriani@proton.me>
Tested-by: Guido Kraemer <guido.kraemer@uni-leipzig.de>
Tested-by: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
Reviewed-by: Pratap Nirujogi <pratap.nirujogi@amd.com>
Reviewed-by: Bin Du <bin.du@amd.com>
Reviewed-by: Sultan Alsawaf <sultan@kerneltoast.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/platform/amd/isp4/isp4_subdev.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/amd/isp4/isp4_subdev.c b/drivers/media/platform/amd/isp4/isp4_subdev.c
index a108d90ace2d..08512f060af1 100644
--- a/drivers/media/platform/amd/isp4/isp4_subdev.c
+++ b/drivers/media/platform/amd/isp4/isp4_subdev.c
@@ -745,15 +745,15 @@ int isp4sd_pwron_and_init(struct v4l2_subdev *sd)
 	return -EINVAL;
 }
 
-static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
-			      struct v4l2_subdev_state *state, u32 pad)
+static void __isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
+				 struct v4l2_subdev_state *state, u32 pad)
 {
 	struct isp4sd_sensor_info *sensor_info = &isp_subdev->sensor_info;
 	struct isp4sd_output_info *output_info = &sensor_info->output_info;
 	struct isp4_interface *ispif = &isp_subdev->ispif;
 	struct device *dev = isp_subdev->dev;
 
-	guard(mutex)(&isp_subdev->ops_mutex);
+	lockdep_assert_held(&isp_subdev->ops_mutex);
 	dev_dbg(dev, "status %i\n", output_info->start_status);
 
 	if (output_info->start_status == ISP4SD_START_STATUS_STARTED) {
@@ -786,6 +786,13 @@ static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
 	}
 
 	isp4sd_uninit_stream(isp_subdev, state, pad);
+}
+
+static int isp4sd_stop_stream(struct isp4_subdev *isp_subdev,
+			      struct v4l2_subdev_state *state, u32 pad)
+{
+	guard(mutex)(&isp_subdev->ops_mutex);
+	__isp4sd_stop_stream(isp_subdev, state, pad);
 
 	/*
 	 * Return success to ensure the stop process proceeds,
@@ -836,7 +843,7 @@ static int isp4sd_start_stream(struct isp4_subdev *isp_subdev,
 	return 0;
 
 err_stop_stream:
-	isp4sd_stop_stream(isp_subdev, state, pad);
+	__isp4sd_stop_stream(isp_subdev, state, pad);
 	return ret;
 }
 
-- 
2.56.1



