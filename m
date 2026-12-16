Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442143;
	b=0zmJ4N4jHTWtcjEVuKTZDlQ8i1Xpho6U0ISRGvSlmyKQlu1Xt5TVqR2IhwfALttHp/66
	 zxEF3Xy+qXywvK/kqEha4WxKmNFwR+6K6oMEgF6LF8RB2DfOqGcV/nYtjplNuBIYyLW7q
	 CY7rVGXPm4fPiY0WsetxbadfwzEelAtftHdFEmmCG5K3B65LtiTAf6eY7UZCNA323zBy8
	 52Y5CDHK+a2DyatA4HLPWMn/xGMqMIBrOYXIF/02/DUcSyK7PXd77D5ZE5D1VwKhB20DZ
	 zDTbz+7j7j1P4WniRHGs29NvRtwpn19FEbwGhn6mkNRiXCJ8LM4FFQG/2xdPFASy6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKjexYzztdUhq4b1A3z+jmqfZjeK9I6m01Ngm8kfQGA=;
	b=1eHmblW4qht5zzrm1Ycl8YVB5J5rnz/C/zvP6trZ+sFHh8ZxjrTd+9k9tqKpq7ssqJKZ
	 KSyT45ew3/QSNksJPKeNrGaSXTrJXD2PFXa1GyBut+o+oNDkg92o1ErPBCgnZHYBjPZqu
	 /NedohZxgQgsJDfOQgN2JkMQp80Ed3p0LnZFhrFipEfC+ybm1QGfj6qYeS6WeHtQfYKCq
	 EfjQIdojz/iEBN8qW0OMRVowldJSEUlkX3S0rWk+nY3Uc5FOI8P3Oz0HDX2uCZIqeC7SY
	 3OkNLPYPpwMYAtdWjg91GPWSXVJYIQQq5E6L7MuuvLGvGcTnUtLJGWWzH7RODp+dH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mh+LWHvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C3E606A31D;
	Wed, 16 Dec 2026 17:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mh+LWHvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022891F00936;
	Wed, 16 Dec 2026 17:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442143;
	bh=xKjexYzztdUhq4b1A3z+jmqfZjeK9I6m01Ngm8kfQGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mh+LWHvXWaMAuXFJisB74aW0tsdH5Muk/mC6TgYmNql9T1AsatAUd32dBQ5L2Okf9
	 OjbEmRBJ73v/aY7NebUyXENt5Hl26tfyScBDnawE7ZmVJDA/NZMnXvMYYKqz68PkW+
	 g3oJuuqScHiIY/lwE1RKDPh6duD/jqq+62zNuiWw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Sousa <contato@igorsousa.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 637/747] Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)
Date: Wed, 16 Dec 2026 15:51:47 +0100
Message-ID: <20261216145322.680316610@linuxfoundation.org>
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

From: Igor Sousa <contato@igorsousa.com>

commit b4700c019394f0fbd37cf638fd1a945de1e97d14 upstream.

The Lenovo IdeaPad Slim 3 15IWC11 (DMI code 83WA) requires skipping
keyboard deactivation in atkbd, similar to the existing "83RR" variant,
otherwise the internal keyboard won't work unless the
i8042.dumbkbd=1 option is passed.

Added a DMI quirk for the "83WA" variant using atkbd_deactivate_fixup.
Tested on the hardware without i8042.dumbkbd=1.
Fixes typing and keyboard LEDs even after suspend/resume.

Cc: stable@vger.kernel.org
Signed-off-by: Igor Sousa <contato@igorsousa.com>
Link: https://patch.msgid.link/20261118013902.10467-1-contato@igorsousa.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/atkbd.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1976,6 +1976,14 @@ static const struct dmi_system_id atkbd_
 		.callback = atkbd_deactivate_fixup,
 	},
 	{
+		/* Lenovo IdeaPad Slim 3 15IWC11 (83WA) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83WA"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
+	{
 		/* Xiaomi Book Pro 14 (TM2424) */
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "XIAOMI"),


