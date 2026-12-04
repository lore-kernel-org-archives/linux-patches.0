Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382447;
	b=Ube+24ZELWZ/5FX3bAnIZ3dkhdSpTYhC6pbcFehro7um4NfNXWwDsSEXDA9e+Y/gHcl+
	 q2cbK79gV4V75s7KXwCA4smYr2guMWFWlE4oJ1kmtlKHL/VSXcKLp+SBFkPRiqZL62sbj
	 uHfbca998Knr7LszbgNer63u7urFM3TCvsMXRBkJS2SLhHCUdik4LYqjcvbHodqM9rrA3
	 JQbgeAQy2LFouwN6QoYclILe+41mwJE4ZrMavafajtHmo2XHhXqGugj4Y5FcWsHSYEEqE
	 9rsfD6C3hCqw4xVgIUg00uajc9EAHWKzisvCMsAWxkEtxru/9pg5JYZRPfQ/cvlO48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neMGswSEsQntFYv/b73FBGrhzy8GIZDwsd0hQAU40Ek=;
	b=iZUjBc2bWX5hOdKpNv48/vLtP5dcWfH/49qIyRpC/m6k8m34zglvfGaCPgnDQ/qEdl/z
	 ID3M89m3YdRRHqqkUYiJWGuNGxp8VNKwyg0f8a/vbZ0Tuc3qywzyTJV73Z/XyoTIKW9Q3
	 c8h53I5f2kiYU4kMfrk4/LZcFMifX68CgSHbtxqcfb5FY565tXZJnvardMkF1ntXL4Jmw
	 Cj1ZV1O4Jgv0kGdjzjLyMZ+trwDQNb6juc0R+ockkZAOOpBYn4K0XLysBNfnDlgbrD+SF
	 5mpzwvpDg4wPuWTveNkTW2rDQcVc7NxwVnASa6pTPh9j16xPU6Uk9vQoklVITfV97Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xfNuZZaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBB1606A330;
	Fri,  4 Dec 2026 11:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xfNuZZaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA8D1F00897;
	Fri,  4 Dec 2026 11:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382447;
	bh=neMGswSEsQntFYv/b73FBGrhzy8GIZDwsd0hQAU40Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xfNuZZajPyl43PyKrTLc2wQwRpQrri89bRya6dyo+myqWREp+6umd5SPNZipBzmC0
	 bPjSB4b2P7eBMS9az/i+5dNevVTIFuUySqnUsw5K+r4k+XGZ37agZIZ5QL8QLk6J9R
	 DY/vtsy1n4nFG6xDMvdP839lzm2RaENG+wm+ma4g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 459/703] Input: trackpoint - add new TP JYT_NDT device variant id 7
Date: Fri,  4 Dec 2026 19:05:58 +0900
Message-ID: <20261204100639.995518573@linuxfoundation.org>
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
@@ -23,6 +23,7 @@ static const char * const trackpoint_var
 	[TP_VARIANT_NXP]		= "NXP",
 	[TP_VARIANT_JYT_SYNAPTICS]	= "JYT_Synaptics",
 	[TP_VARIANT_SYNAPTICS]		= "Synaptics",
+	[TP_VARIANT_JYT_NDT]		= "JYT_NDT"
 };
 
 /*
@@ -283,6 +284,7 @@ static int trackpoint_start_protocol(str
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


