Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913685;
	b=iCJ6vm1EIC4qQPyUa2JhMENk8ICaLEmATsafJvWS3cG99YmjrOy/eSOMlitDGwaZ31WX
	 GhtheQdxKWZDZP/WiehlcjcJun0xiPGFoW9G+qzFITqm9YXqNxQDWmGxluHHJ03uIOatY
	 NopcIN9zhph30bpTQlBXfNSLUo9PmzvPea3WUOQbW6Fk3hF9GvjpnRkYJ4jfKe/i7j9yr
	 JdtuIUtod9rNBE7z0kk4zZTi+G4OCh/CYlS+y9VuHqYbF28upTzi/WP4o471YCJthQvuF
	 HlvKLaGnTSsbdyuE3bir267JwYd2R9EHNod7OFwjVelHK/AvvGzHak7C7IwOrJc32Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W8Zi9MEWPkr+YoURTdx25GMNRfgC6ZKDSqlnCSqLZqo=;
	b=lPUsE6vQzsBOhtPh3o+kjN8Z915w/LDMtcNyA42j5JmaH6cBH5T1K+yqtVTVwu2Jr4iD
	 Ep8VNjjQLr6o+YM7E3cu05hiMnZN73pS8g2gobzXQ9LQzsn2Gpznv77V8lDj0+lIMZW6W
	 MNnxPrqo9VE4hhmyQUFBMXYOmNUlWdrdk7gN+JWUh6cOm5YPzKNjb4w9A/sezXa1Tt6pH
	 msKDqzG9Rj3gzLG4/T4AM3REnQaXxqcDzQGN1Cb567qy4V3XnZbBUwjUA0hg5DLerCYJe
	 4oiq0n7lEOJg1WpZTDV3qQ7sTHZWitkC1NQeXi78fDtaD6wyaYBWWc98WxXhKNYqNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UXiswUFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B190C606A32F;
	Thu, 10 Dec 2026 14:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UXiswUFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132FF1F00A04;
	Thu, 10 Dec 2026 14:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913685;
	bh=W8Zi9MEWPkr+YoURTdx25GMNRfgC6ZKDSqlnCSqLZqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UXiswUFpBfHtU63+WK25ztGwATMaHpP3z6/IW1vt0dUozawoSH9Xk2CIY7BO3OB4t
	 XcHWrcRT31jm1fo4/AdN4RgWgjHf4tvGcuhThWp5gdWi8gKBj1T2B42sq0iPoLmge4
	 J12p6lTWtRmzRuXYPMLp0S5nv2jR0fRVlyc8zWEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.18 585/588] usb: typec: mux: tusb1046: fix oops on accessory modes
Date: Thu, 10 Dec 2026 14:40:57 +0100
Message-ID: <20261210134046.685644278@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 0baf734efbcc833225e087a4b71bce5c9f402beb upstream.

typec_set_mode() passes a state without an alternate mode, and the USB
and accessory modes (TYPEC_MODE_USB2 ... TYPEC_MODE_DEBUG) start at
TYPEC_STATE_MODAL like the states of the alternate modes. TCPM and UCSI
set TYPEC_MODE_AUDIO or TYPEC_MODE_DEBUG when such an accessory is
attached. tusb1046_mux_set() then reads state->alt->svid: plugging in an
analog audio adapter is a NULL pointer dereference.

The numbers must not reach the switch either: TYPEC_MODE_AUDIO has the
value of TYPEC_DP_STATE_D. Without an alternate mode connect the
SuperSpeed lanes for TYPEC_MODE_USB3 and disconnect them for the rest.

Fixes: 7c561b8c3e83 ("usb: typec: mux: Add support for the TUSB1046 crosspoint switch")
Cc: stable <stable@kernel.org>
Cc: Romain Gantois <romain.gantois@bootlin.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-15-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/mux/tusb1046.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/drivers/usb/typec/mux/tusb1046.c
+++ b/drivers/usb/typec/mux/tusb1046.c
@@ -44,11 +44,17 @@ static int tusb1046_mux_set(struct typec
 	struct tusb1046_priv *priv = typec_mux_get_drvdata(mux);
 	struct i2c_client *client = priv->client;
 	struct device *dev = &client->dev;
+	unsigned long req = state->mode;
 	int mode, val, ret = 0;
 
-	if (state->mode >= TYPEC_STATE_MODAL &&
-	    state->alt->svid != USB_TYPEC_DP_SID)
-		return -EINVAL;
+	if (req >= TYPEC_STATE_MODAL) {
+		/* USB and accessory modes: not the DP pin assignments */
+		if (!state->alt)
+			req = req == TYPEC_MODE_USB3 ? TYPEC_STATE_USB :
+						       TYPEC_STATE_SAFE;
+		else if (state->alt->svid != USB_TYPEC_DP_SID)
+			return -EINVAL;
+	}
 
 	dev_dbg(dev, "mux mode requested: %lu\n", state->mode);
 
@@ -61,7 +67,7 @@ static int tusb1046_mux_set(struct typec
 		goto out_unlock;
 	}
 
-	switch (state->mode) {
+	switch (req) {
 	case TYPEC_STATE_USB:
 		mode = TUSB1046_CTLSEL_USB3;
 		break;


