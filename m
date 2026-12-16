Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435518;
	b=mdJ0ztZ94mL/2SmsMe8E3Db0k0/7ADPkOK9yniyYnSbiAD36vOHchA8rA0tjLKzIGVqD
	 0QYVnmOfYW4ds9YOrmeeIOYGjZdJkrWK+wANeRL0+4GxCys7YaAqUTSHTdYOyfIRtu9wc
	 03s/g3FhWROe5mEzdpQlSLVLVVRyQggW7wERFg0Q0zL2hOfXg7SfLCGpgp+6TtK9jq4IU
	 Si43E16Nzob+DEcSrdOqdJABT5lQpG90eWsEoJVaPnJfYoWYt7P7PpydTL5UXkbPJR6WJ
	 CQvC6x2Tb3nw0vd17tnX41dVolHeT/onRmp8blUzHNIk8394TybjbJha1NcLrtWM6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PJmwKo0MtlQW+IPXIiw9HiPoQd0oK4S0JASFN/iDfI=;
	b=a+jLaHvYnfLNSlwGAO4ReqgnuI3heCPRckVdpwuUr9bJAoNFZq8Lb3fOghoZQC9nvL2z
	 e+y4qNVnSEz7f0l/Qtee17UyGJSW4MMDUHKlnfk0aSfgLLr/pPAqYlQqUgYWqpH5nhs+L
	 elL65rbIyAYx2ViXvPT4FZrviqbNdj7dSdPqOSrb1A4GlS9bwQe+n18KMihZyr8Izs+WC
	 BldKAIi7ffSEQ1+71saVwHYkP9nfsexFR/yPP9vTNSOEhkp1c0XcC2xs4lJZPVRxyMVMp
	 4ZfV8s3faC52iif3bkCsai2PJrVQikvofzW5Dhbgt+5Nwgn6v2CT16S5pX/vg5adrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBz+WqB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD3C606A31D;
	Wed, 16 Dec 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBz+WqB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5B91F00936;
	Wed, 16 Dec 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435517;
	bh=5PJmwKo0MtlQW+IPXIiw9HiPoQd0oK4S0JASFN/iDfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBz+WqB08yvoCjDUEwQy8jRh2vzZS4p6o99MS8uL3DXmrLXSpFcjHnRmhv0oluezN
	 1+McWEB8Panoc/B38Z3uSUybZ2zMINPrz+vqQMtdLSeZ00JDF08ch1Ij//bFzATA7h
	 QDvmI1Y6n8Lhkl0LOayZLUgp40AutN7z26WQiQao=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weiqin Zhu <zwq939681378@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 7.3 0727/1124] usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A
Date: Wed, 16 Dec 2026 15:47:48 +0100
Message-ID: <20261216145400.995269352@linuxfoundation.org>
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

From: Weiqin Zhu <zwq939681378@gmail.com>

commit 791019eeea1114bbe2554b2fadcac0dec4e6efe3 upstream.

The BEITONG BTP-PG01A wireless controller dongle initially enumerates as
4131:800c. Device qualifier requests fail with -EPIPE, followed by
failures to read the configuration descriptor. After port recovery,
the dongle can enumerate as 045e:028e with only two interfaces, leaving
the vendor configuration software unusable in a Windows guest.

Add USB_QUIRK_DEVICE_QUALIFIER for 4131:800c to skip device qualifier
requests. The dongle then enumerates as 20bc:5162 with five interfaces,
including three HID interfaces, and the vendor software works through
USB passthrough to a Windows VM.

Tested both usbcore.quirks=4131:800c:i and the built-in entry on an xHCI
host. The patched kernel was tested without a dynamic usbcore.quirks
entry. The configuration-request size quirk alone did not resolve the
enumeration failure.

Signed-off-by: Weiqin Zhu <zwq939681378@gmail.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/20261026151003.16869-1-zwq939681378@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/core/quirks.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -640,6 +640,10 @@ static const struct usb_device_id usb_qu
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
+	/* BEITONG BTP-PG01A wireless controller dongle */
+	{ USB_DEVICE(0x4131, 0x800c), .driver_info =
+			USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* DELL USB GEN2 */
 	{ USB_DEVICE(0x413c, 0xb062), .driver_info = USB_QUIRK_NO_LPM | USB_QUIRK_RESET_RESUME },
 


