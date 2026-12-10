Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911543;
	b=1j96CRO09Fj1K5cGzrW3lv1Jek+OBej6kbhAlm6bkB/1khAbJ9npz98xQ+kfAYJKqK3J
	 b4TsB9+BzDUxxi8uxXh+V/H+wj7ypjUe5j3ijw390xtRPLV31hs3qFU+jEVpLUeXa1P9O
	 Abz69dagR5evFhWBjzT06eJ9t4imqNoA14OHslj1WUjpdA4oY5VDNDTAXA+HjqHJrwXOp
	 mKvXJNzUI1XHWye5pfTwsojNKI8U6A+wqD+lYWOdID11MJ1bQdIr7E6mbnfAI2qRsCowf
	 WkUPMTR6ngpJ0Mjh1x3+CM9Sro7UhNq1lAvUv5dsfVsBXv2oGamwF3KAWj8hVGlXi0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911543;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wPhdnlpBCgXTMXlWsnEqVuGMYg3sdGM2cxtHg2rid/k=;
	b=3R8pxN3YYv2qFc/eqIf+XoSUaJqVDOdEZ4/8FtbXq7K33wUCl/tov2kIN0nDmK0gErBG
	 i59jjwHxVWGCrf8REKLoHw5JnYSPBO64YzD/2+KM/Xggh5eyUF5xfNYu11f0OxJWgkGuS
	 QH0We6x+wrGKbH5l+7R00RpEPlCyP5nagQspc+Fw+Fs7MNWUYBqvQNy7miTsAfv+XU5u0
	 ciQIFRWcoBGk2seb7t4Y9x9grBHm4Y1jfs8sKUjyZrIUCE4+gWi3nxZSkOhVP8UTVljM0
	 0Vdl43/HDKiUJBOolK+Sap9KkHYN5yaNfUBHxPmGcni+ZO1lbdxTtDHhypJ6YPGGvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ks2/BSNq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D69C606A338;
	Thu, 10 Dec 2026 14:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ks2/BSNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22231F00AC7;
	Thu, 10 Dec 2026 14:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911543;
	bh=wPhdnlpBCgXTMXlWsnEqVuGMYg3sdGM2cxtHg2rid/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ks2/BSNqT8rQ0lEij8Qc6LGcVNg6Ow7jRvtvz99SDw6lzIcQah1V0Tnkq7mX9yUcs
	 DUKKovUrbfmIXSeFy60mHdtXjKUlpRInGJiQPsApoD3JNFVZb+tP04rGecYt1SAe5d
	 zGZQmRNYEjzOcs++MUSILmOp+RyFbKccDOCTlgTg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 504/509] usb: typec: mux: tusb1046: fix oops on accessory modes
Date: Thu, 10 Dec 2026 14:40:51 +0100
Message-ID: <20261210134036.717224413@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -43,11 +43,17 @@ static int tusb1046_mux_set(struct typec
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
 
@@ -60,7 +66,7 @@ static int tusb1046_mux_set(struct typec
 		goto out_unlock;
 	}
 
-	switch (state->mode) {
+	switch (req) {
 	case TYPEC_STATE_USB:
 		mode = TUSB1046_CTLSEL_USB3;
 		break;


