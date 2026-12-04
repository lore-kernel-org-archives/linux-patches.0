Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386650;
	b=ikP4/jGlXYqIqVtPAvtUC/0qvn5LXZ6FKCzbPcVyp3V2yJgPVenIwJ8bmEegQWT6VWau
	 NpeIbICVEuAZHlUW5MVJBK7XR3YeE+/t3Nee3Z56pmUA/k9XHnwtI159jhOxDaOl27rfD
	 B4isSu2jth6vEnUm932IjKOnEi/Acqw9PgQ+sNkYcO1/lARwU+ul2OWLs8p7qgcxtQx06
	 2wyWGUsAihz6q1kRbE2oFXKaDN/CUXdvrF7/H/0quNFBQjBk8WRPW0tO/Rd8sBE4C6q5J
	 tOW4bSrwKunPjzZ4gSkD7COynuc8dyyrL9BdUOlZMcVfZsHQsLVwlP1ROFer7lGScHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PaIhyBb3aurE05ajhoepG+z98lRSBAeuH64cL6QuJK0=;
	b=MS5y1/cZgUrp7p+gxbMO5uizoBItJ53pXXh2TpeaD6ezmHnrHqc+PsepbBVNTTNHNCcd
	 CUZI+5PEhNC18ndBKqa4ZHTyOCa++HGZrS5vDbUxJFVfbaiMBZVOQlWK6eUCagu3Oo/K4
	 RESor9K75rQ8x7tPYw6ZhdTmDoIfV43m5H3XEDJPW7X2U7BcO0a6BT7Gql4lLkSBQMP4V
	 yaBIAf1NPYVred2I/D4FCpZIAzbzZ8L0V+9TLXCaQ32FMuGA/38euxRv8nhg7BVKCISxH
	 XwD7JL0YH6PSvwRugmBNGqCmDEUwAqnyfI02dZS+1ukSxWCoAD/bhf0FLcboJSI6hHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=diHdZ5NB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFCB606A32D;
	Fri,  4 Dec 2026 12:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=diHdZ5NB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0AE21F00931;
	Fri,  4 Dec 2026 12:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386650;
	bh=PaIhyBb3aurE05ajhoepG+z98lRSBAeuH64cL6QuJK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=diHdZ5NB3WCBOkWLLQJ+1D2zh7T6jxjpQTBixmVYH5mvAmZ9VnuSmIbnIvL6Lh7ha
	 ZLLLKfC4zXhLAAjRp6vzZhqqofY1gJ2HYF3L9lVw5aKOJ+c5zN4V/Fb7Kz42dox3Le
	 y7RxThA77IdbpZlES0ttK+eeMgyoGx6+Sme+I0MY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 1053/1167] Input: trackpoint - add new TP JYT_NDT device variant id 7
Date: Fri,  4 Dec 2026 19:08:00 +0900
Message-ID: <20261204100729.624382053@linuxfoundation.org>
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


