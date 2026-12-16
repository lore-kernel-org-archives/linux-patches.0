Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434967;
	b=FBPuHpbnVgmfy9Kw7kAMoX8Fx/ZsKSWPMo3bDEIsVpNUunjFpfx48MExIpWtkjXHSWzK
	 L/eCGMr+CdqQHRGN26WjNh/ZWWcMXbrY/viYOU/6/SLozIieR91UqMJhedsI4jqjefKGh
	 HTpcQs0QCPKqcunUrJrFDPnhngcrzNTgZNQcoY0zneZuvNfuwsqek+2jflAJb9UqVnesH
	 fhgRes5FJUizsu57AJwZv+/zuHFJroCyq9gvCMzK+QDlZNzF0Pk0DdCH3Vfoor1fkXQ8F
	 uPTe/uiAIOKuJ/sgxieHk2QNSMmj0w7N1xzMGctO+W0c0nHYYfttDfCyXqeXNk7nInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KaAkXZCIWQ/kHO5j7Iwp36z7gAe6y8eUcUeGwHn9on8=;
	b=jiWDB1KhdcMp8PvNRszavbEXbDahPGHA5nK19upzFhqy79oAhbG8lddh++Ht7RwdBKx7
	 N1S7yNjDx3at3y35oaZ2gExVPtzsfxqSBwdZ43dhcdAOkqBwi/3NHtjVSzTBN5cIjzlb+
	 Hckb5TtJRdLNEnIu/4eec7x853XUXYtkmywM8EMvF/IJ04ZrwnEmbn5ldbVUUpTNCfro4
	 dS+Am/hsLJJISa6JwQdS9P0dUVj2lTPBDmmdnjBHBkUA60nYFpDF8CIUAbcg0bg/LPppy
	 3RcdN13JRFsYWlCoJRrrxkNqaRITqRa1iYA6tamxSfnBRDWJO5Bg0G40ytWbdljHZJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzW077eQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE52606A31D;
	Wed, 16 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzW077eQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24F531F00936;
	Wed, 16 Dec 2026 15:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434966;
	bh=KaAkXZCIWQ/kHO5j7Iwp36z7gAe6y8eUcUeGwHn9on8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzW077eQxCtH8tkdq5gsqioQbvixlDHf1+L6gzaELIE4kfyXUhdg5D0Q7e6e+FI7f
	 8aU3RFEgiFFnHUwx9qLnASyCvxHqZp3BWEnCnxt1tnpW/ILtOLoLs1dYR21MYe5h2j
	 bGp1cMrEQxRdWtKnFuABLqHFQ4k3s+5FOB0O13kk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Zhao <shxzhaosr@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0530/1124] hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
Date: Wed, 16 Dec 2026 15:44:31 +0100
Message-ID: <20261216145355.766132930@linuxfoundation.org>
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

From: Shirong Zhao <shxzhaosr@163.com>

commit 5fd7b4348fcc9a3ccdd08fc426a272c1e4837c95 upstream.

tmp51x_calibrate() computes the current LSB as

	curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);

and then derives pwr_lsb_uw = 20 * curr_lsb_ua and

	div = DIV_ROUND_CLOSEST_ULL(curr_lsb_ua * shunt_uohms, MICRO);

so the calibration register write is DIV_ROUND_CLOSEST(40960, div).
curr_lsb_ua decreasing with a larger shunt means that for large shunt
resistors DIV_ROUND_CLOSEST_ULL() rounds it to 0.  Both div and
pwr_lsb_uw then become 0: the calibration division traps, and a later
write to power1_crit (tmp51x_set_value(), DIV_ROUND_CLOSEST(val,
pwr_lsb_uw)) traps as well, because tmp51x_is_visible() only hides the
attributes when shunt_uohms is exactly 0.

curr_lsb_ua is a minimum resolution that only needs to be >= 1 uA; round
it up with DIV_ROUND_UP_ULL() instead of to the nearest.  This keeps
curr_lsb_ua, pwr_lsb_uw and div >= 1 for the entire valid shunt range and
lets large (but valid) shunts calibrate normally instead of being
disabled.

Fixes: 59dfa75e5d82 ("hwmon: Add driver for Texas Instruments TMP512/513 sensor chips.")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
Link: https://patch.msgid.link/20261205043727.18-1-shxzhaosr@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/tmp513.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/tmp513.c
+++ b/drivers/hwmon/tmp513.c
@@ -560,7 +560,14 @@ static int tmp51x_calibrate(struct tmp51
 	 * Calculate the minimal bit resolution for the current and the power.
 	 * Those values will be used during register interpretation.
 	 */
-	data->curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);
+	/*
+	 * Round up so curr_lsb_ua (and thus pwr_lsb_uw and div) never become 0
+	 * for any valid shunt.  Rounding to nearest can round this down to 0
+	 * for large shunt resistors (large max_curr_ma denominator), which would
+	 * make the calibration division below and the pwr_lsb_uw division in
+	 * tmp51x_set_value() divide by zero.
+	 */
+	data->curr_lsb_ua = DIV_ROUND_UP_ULL(max_curr_ma * MILLI, 32767);
 	data->pwr_lsb_uw = 20 * data->curr_lsb_ua;
 
 	div = DIV_ROUND_CLOSEST_ULL(data->curr_lsb_ua * data->shunt_uohms, MICRO);


