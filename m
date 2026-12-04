Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380985;
	b=cguMl/EYq4ifbQHCNYzbP7DzH+OZjPgdRA1DulXP73us0ZoP3HXI34x63QNdjM8CP8AE
	 NHjA4l039d3CVHPyIBvGtQ5K2wSQd2+aSfqa9oDiC/Pl7mcXUDz+ftABRkjnUml5DKvRy
	 ASbaowgKT7Y3xDqCDiRYjocZ8YjzS0sXIeoaJDQ1Sj/AdmIhjTOhAIhn3zHMqDyoPTZ14
	 bUv43fxTk/tV2FtcHdZfslWO7wSnTsCUepV4XXHZvgXqTCI1Duu55g2+qSK0aUUfw0gDD
	 r2NGgRNdVwov4EWVUo2NtpqhjmbvBWxKjz0VVUz1Tf/4FWgZ1ZTk53CAhOYMXlJaHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZDBnp+M8guG6jOBEtcOcBb6WX9hmQzDIIsvzefo+Io=;
	b=KLyeQEQO4CfX/ok1HwESI/Dz2VYVkMMJIruufy/DyFjL/c4L1DYR7zbyuYj4T/CnLGe1
	 YeTFQriaiROO2O+yQVTHSjrFqkDZDs/BW8znwgEay70djC0uWrWz8BZccFDR3551neO9Z
	 RiXlRkcGGdvgBPGJJTJunF3Jj22fL6ve+ji1TOEVHrSpPNWQKqtB8LTKQw3NsdHQMpR2O
	 otOkvogBpaIhlm2T1ms7r6yFG1m/lWJ6bdybS86CUyKOKsoQMfEI0/SFFCNPUZQsCDtCM
	 YSx9e98DwaUTdIIyOJsjB3+SqakbMYbHO2Zc4AnkHOlMNIefQFaNaOmynM0ajmVR5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qlEXUc2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71127606A332;
	Fri,  4 Dec 2026 10:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qlEXUc2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C712D1F000C2;
	Fri,  4 Dec 2026 10:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380985;
	bh=WZDBnp+M8guG6jOBEtcOcBb6WX9hmQzDIIsvzefo+Io=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qlEXUc2XG1wtENZn33MTXPPf70n5+O57SEqA1eawBYFdy+cuJt7aljJaR99RPB4Kd
	 ugnDi8pXDeLldVnXxfbzNDxT6/ON58sd4tL/UeTWTZ5nOLfbTMFNi7QOEJv4FFryr1
	 C82GoncZUGvgjFPOLK7Ew+0wx+oSZWz7ubHM6TR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 508/742] Input: trackpoint - add new TP JYT_NDT device variant id 7
Date: Fri,  4 Dec 2026 19:06:12 +0900
Message-ID: <20261204100648.636531631@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Yuan Yao <yaoyuan0329os@gmail.com>

commit ce8010f11f3ea62f8675e9bc921ee485aef82019 upstream.

The new trackpoint variant id 7 is found on Lenovo Thinkpad X14
Gen1 laptop(Product Name: 21XMA006CD), it belongs to JYT_NDT with
confirmation from Vishnu Sankar in Lenovo. now it's incorrectly
probed as Generic or Logitech PS/2 mouse.

Add the variant id 7 to match the TP_READ_ID command return
value, probe the device as trackpoint correctly.

BEFORE:
input: PS/2 Generic Mouse as /devices/platform/i8042/serio1/input/input63

AFTER:
psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, buttons: 3/3
input: TPPS/2 JYT_NDT TrackPoint as /devices/platform/i8042/serio1/input/input8

Signed-off-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Link: https://patch.msgid.link/20261113112202.10304-2-yaoyuan@linux.alibaba.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/mouse/trackpoint.c |    2 ++
 drivers/input/mouse/trackpoint.h |    1 +
 2 files changed, 3 insertions(+)

--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -25,6 +25,7 @@ static const char * const trackpoint_var
 	[TP_VARIANT_NXP]		= "NXP",
 	[TP_VARIANT_JYT_SYNAPTICS]	= "JYT_Synaptics",
 	[TP_VARIANT_SYNAPTICS]		= "Synaptics",
+	[TP_VARIANT_JYT_NDT]		= "JYT_NDT"
 };
 
 /*
@@ -285,6 +286,7 @@ static int trackpoint_start_protocol(str
 	case TP_VARIANT_ELAN:
 	case TP_VARIANT_NXP:
 	case TP_VARIANT_JYT_SYNAPTICS:
+	case TP_VARIANT_JYT_NDT:
 	case TP_VARIANT_SYNAPTICS:
 		if (variant_id)
 			*variant_id = param[0];
--- a/drivers/input/mouse/trackpoint.h
+++ b/drivers/input/mouse/trackpoint.h
@@ -30,6 +30,7 @@
 #define TP_VARIANT_NXP			0x04
 #define TP_VARIANT_JYT_SYNAPTICS	0x05
 #define TP_VARIANT_SYNAPTICS		0x06
+#define TP_VARIANT_JYT_NDT		0x07
 
 /*
  * Commands


