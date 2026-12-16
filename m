Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442035;
	b=aIV9cCnimAQQqsSWYmcaIglQ8qJHEPHWQjxV+P5RkkDA6OgPCJsTxWjZuyUhqEQhvYAF
	 70AP+ks97eUZ1qHR2zrh7XGyTmCibPY2jITTG2wmFitqTA+Jn0B8Klt691/6Cq3P+EgUw
	 72sw+g5ZM3zOHKDdE6Je45Ba0qB+Sc9VLDiHpTgEV842i8FYz+atnPNIuaba0nHliKsZi
	 lMdJ5a7v4XPtYmclx32AmeAcnAMHo+hDfQGJNRFSzyvWrxyAj4CIwQQbN6RgjhYq2K/AT
	 8PmMWWMgRyq73nTvRcu/UbuFmFWGUnYy98ud9r/6RUISPXa7/dwCMODfd2Vu69RBU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOvPSPhX0hMeyzEHpHp2GNWaNU+mCJCe2CRBaxbmg9k=;
	b=UMjb2dJZmmZFwFJ+VyjdoESYGTHmAFuTgh1JqFjrnGuyef1j+Etbk2jQ5Vfmqs3TOOOm
	 JcWKjyEAhB55VHBBUpW525yxrNF5fusOCIC4YQwjGYda7waBnvzxe+kdzI2sKtfUxMtLe
	 DbuXp3zaTqHmjRATpEO0BbmVWaC6PdcZkvhJNhveloPwyb619aWcaFySDlRWxj+pjRrk1
	 b9XX1SZ7epXV7smlaMGIMUnCkQYpoN7B2kWZxuF5go9AZUAdYNI42flmwuL6rfd/asfBL
	 yeMYQ2oTt1JPCMnaR8plrw37wm50p97EHecIt1Tz9IqatVQYXmbQN/liojUtm+GQHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxlyP4jq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3201A606A31D;
	Wed, 16 Dec 2026 17:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KxlyP4jq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449B61F00936;
	Wed, 16 Dec 2026 17:27:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442034;
	bh=pOvPSPhX0hMeyzEHpHp2GNWaNU+mCJCe2CRBaxbmg9k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KxlyP4jqB2HPOB04Ywc5myTqPxG10qyz+WSlsCf2f7/OOJWe9kEh0boKrJrJIPDI/
	 7SdnMAjFrQhZNVEIUyi/DmmIGSPPasMp2rJmQLZVUyKiunKYlYiRHgaxYnmrGUW/le
	 jTGv+EUI+/RHbYUtuqxlApGHOR+CCqgnkdfndNow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Taylor <a.taylor.4086@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.12 638/747] Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)
Date: Wed, 16 Dec 2026 15:51:48 +0100
Message-ID: <20261216145322.702384722@linuxfoundation.org>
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

From: Andy Taylor <a.taylor.4086@gmail.com>

commit 18bc18b96edab5d0bdeec94a3f4485a2373e8394 upstream.

Without doing this the keyboard on the Slim 3 14IWC11 (83RQ) is
completely non-functional. The hardware is the same as the 15IWC11 that
was already in this file.

Cc: stable@vger.kernel.org
Signed-off-by: Andy Taylor <a.taylor.4086@gmail.com>
Link: https://patch.msgid.link/20261212000516.4243-1-a.taylor.4086@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/atkbd.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/drivers/input/keyboard/atkbd.c
+++ b/drivers/input/keyboard/atkbd.c
@@ -1968,6 +1968,14 @@ static const struct dmi_system_id atkbd_
 		.callback = atkbd_deactivate_fixup,
 	},
 	{
+		/* Lenovo IdeaPad Slim 3 14IWC11 (83RQ) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83RQ"),
+		},
+		.callback = atkbd_deactivate_fixup,
+	},
+	{
 		/* Lenovo IdeaPad Slim 3 15IWC11 (83RR) */
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),


