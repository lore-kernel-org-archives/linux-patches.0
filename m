Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441770;
	b=bPFIk2vzpYuX+4fb0ye6kL91sPAeF8KV2e6dwQ24tE4aSdajGouJ4/2B/2fbOm1zETk1
	 /rVo0QvneThNeYyLu6dDkzu1GBCuQ1zHzGazT7VKqVP7HhMogxvLbwqMG26AzchDRUppD
	 LIzznm0LaaZrR3QjyaRU9yYtb/wxkF1KtAOEd0MXiF+rY/8gmMQ4kMpZiUgimh6/5bdgk
	 C5it3gfaOwnoL2h3rkwIPcoXOJoTfBWcOcj9JyeiHLvbyRKMc/as451EjG3NzsBtC47gU
	 hwHUk+YqQDLA32s8xmVUCgf+gmshzLlAd4qTU6LU5DBx8rG5Vr2Tj9p8sMtnBDIzWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PX73eMwJaAzPGoYYXAOWHsqC1mm3fw2rQXJHdShMGlg=;
	b=R9xeWhdj1X9YWK04YK9tAQItlUyR0j3eKFEWdIcMuHoookcXK/kWS4orSMJzQtceZJvs
	 VJeMfsh/WIezSCdtC43kUj2VkfeKng+whveh2HX0F8DxtvnJtXAhOhgkfEvlZ5bfLMag7
	 nx4AFB+E4TrTm6LcZMEgCuayZguldzdUwKs6ORiEczxYSbWLp0zV1ko/IbwIdlvoqiaEv
	 DmEpYueS5jSTdjrfhW1KB/Y+sjNhEiK3MSmgkPbypLTpkk7X5nwde+jtb/bfLorvuf6TA
	 TG2RadOvjr3MpvkDrYxpo7TirdzQbciBGpnuZgBInOyprCJhG9H2or56DbU/yNIO5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDs+PrFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A2F606A321;
	Wed, 16 Dec 2026 17:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDs+PrFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8DE1F00936;
	Wed, 16 Dec 2026 17:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441770;
	bh=PX73eMwJaAzPGoYYXAOWHsqC1mm3fw2rQXJHdShMGlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDs+PrFrSZrnf22e/5eZ6UCW/eIoB0TG9JrlkKx9g/v3yqmnJ1kKfA/380DiDvJpT
	 Z1WBrEl1V+1MdbPEZdhsgsNoq1vuw+kFLq7NFdr4HAg5Do7zosluyRYp4HGT451N0Z
	 tRZFbd4zWrKLRI20E5VUNQwtgAIou9kPysRuDl9Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weiqin Zhu <zwq939681378@gmail.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 542/747] usb: core: quirks: Skip device qualifier for BEITONG BTP-PG01A
Date: Wed, 16 Dec 2026 15:50:12 +0100
Message-ID: <20261216145320.428702391@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -632,6 +632,10 @@ static const struct usb_device_id usb_qu
 	/* GameSir G7 SE */
 	{ USB_DEVICE(0x3537, 0x10a0), .driver_info = USB_QUIRK_WINDOWS_CONFIG_REQ_SIZE },
 
+	/* BEITONG BTP-PG01A wireless controller dongle */
+	{ USB_DEVICE(0x4131, 0x800c), .driver_info =
+			USB_QUIRK_DEVICE_QUALIFIER },
+
 	/* DELL USB GEN2 */
 	{ USB_DEVICE(0x413c, 0xb062), .driver_info = USB_QUIRK_NO_LPM | USB_QUIRK_RESET_RESUME },
 


