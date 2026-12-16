Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445487;
	b=YO4vscwRwuSQAzQDfS4OAwPfnpfxCCSxUrt2iG5Nhr+7xR2DSTpaMCW1/9F8wodSnReH
	 qJLymZ3PPhWjYFkoOtyje5XZ3a0XgOW9ko/ndKgOqBQIz2EQKjWnqFnTD9/YhkIKxzyhJ
	 /7Lw4/GOI0Gtpxq1/jMK11wRJIdZzvvwt8YPBkijvabiHZq8KUX4f92Anb8E2tA1y3n5M
	 kwq9cHni9cKjv8qfH7L0JqNYPekaH/rS2VVz+ZRwS3rfhxFFpB3/56ykVHBGFUU1Z5h/G
	 edLbE29aLuhDzfPLbfmEMX3LemB3mE2VGbeOK6U+8rATY8yHCw2ySvvCZVrf8BKLA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rZ042yO/Sx0FFS987cV7a/DR0e00ruCho4hZJvoEqW8=;
	b=UVhgU4xxjmU88vfiMey1mZO1KfMPWpVo9KZcueLHyEv+3dHdAdgsenrbWIwyXLrb+q0m
	 VQJ1Q0YQslHK7l6Gs0PaJTVCDLyn3d69PBenNOQBV+L7H8qVpxIyk0EO53Of0irnBy1lB
	 Yb57qLBOAQSrTPoAAPlj/YUPuZecGJ/VbaUx4TL4fQyp+IbDq3aciVoguYB6a+9MbnrZI
	 sC8V+isfuWaMoPPif430wmqc41Hwo9woTMt/lekOKyhf1tL3V+tvAuTnjNOHgOT21uYIQ
	 EHzlio4Hnc3LFHrmVYS8xL9R2QsLCnXZgisDBhSl52zD8yx58rKRfUhNHCPK/s0lEkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7YwXzuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E76A606A320;
	Wed, 16 Dec 2026 18:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=v7YwXzuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC591F00936;
	Wed, 16 Dec 2026 18:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445487;
	bh=rZ042yO/Sx0FFS987cV7a/DR0e00ruCho4hZJvoEqW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=v7YwXzuyBsa4TYxrRubOZf7iOTojYgsIRHLVav6oNQn2Yqpk7Y/kUD2kKfyIhjaj8
	 6ruJRdAaZAOlOWzVdeGR1wsAL/yhfaKK57Ag3OKv8lB064Ktq2dmVNctuvzBH0C924
	 k8lfwgtOGWVywxpbEXKRU3BVpn3sdrArIBigYwsw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Sousa <contato@igorsousa.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 478/540] Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)
Date: Wed, 16 Dec 2026 15:52:15 +0100
Message-ID: <20261216145259.451860635@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1963,6 +1963,14 @@ static const struct dmi_system_id atkbd_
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


