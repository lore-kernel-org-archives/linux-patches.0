Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435912;
	b=Me4/iMXQDA0s+pXfGMYYZBcmxFITVjZVnu1L6HFgo+6RH+HzwIJXwQzOOD4b7ALcW8DG
	 uG0QqglKxj3ltfCfD/bfHPUaM/eUOxPjwfG67Xzo43zUEMGcephtjM4Ft2kE2Y8fkgZen
	 5SyfJVE9PZtU+4kE3HmxbCPNTpCYlVDJ/qpFOQi6wSDVZ6DmcbAXi51fzybPm9MeDZbpJ
	 26cuR34RRyhfH7J+4FJhijVfm1iwPflkU4rhTxyNada2WCAm8xWJScDiHyD51JJeozU2d
	 hzZx9h/s0CakRqW2cvAzy0R77zgA8OnG/kWq7ldZRjZ/GH5lvrCoIMd4YnuA23JX9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O148JEE+hVnapAp9N63kLM/JMgwHYS/b1O/w7RymgaA=;
	b=eQz0KPa9Z9efin7oyWDl4EnuZTqR/l/YhZWJDgsd8/kvF5+e7HWubna9enIAK3pDwd3Q
	 u1XoB0lBUR/xht77YwbzXtKrJiWELEZ9SwMl9EQFxuxSD61gAqwJ/7Gn+kxe/40ymwReI
	 jGkWzHGXUCfHG7qZDJX0cwEuAssp2JXd4Lp4m4IlumZA4OthdV1K0V3DmfWV7JAIBdsaf
	 LdUmjgCHIKCqs/WN2oNHpxeBG6hMY+hIB3R17emPtOf7DRfZQvc5Tbk01cNSxoAIP6ofE
	 uWhVVGNHnQww+S3QhYd9makjnQdpHuotN9cFNIXuEwM4Fjsg5XRpOF6/8DGjVqUJIBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=awkakEuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCEA606A322;
	Wed, 16 Dec 2026 15:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=awkakEuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56061F00936;
	Wed, 16 Dec 2026 15:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435912;
	bh=O148JEE+hVnapAp9N63kLM/JMgwHYS/b1O/w7RymgaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=awkakEuw9IDEYZb3r14b/qWHSzcJekU8tfeJB7lJ6DZgUNbliy+0Jo0xQ+TBWbZ7R
	 gcgNBNOPvh91+ZYhkfLSTxHAx9tlP2rEKuFvBuBakeDa6pMx9sxctwY4yjPPmDuyYv
	 FTap3tiT5bcfWkx3iSs/3Q2rbH4YKT0bc0gOwm3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Taylor <a.taylor.4086@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 7.3 0869/1124] Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)
Date: Wed, 16 Dec 2026 15:50:10 +0100
Message-ID: <20261216145404.599942804@linuxfoundation.org>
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
@@ -1939,6 +1939,14 @@ static const struct dmi_system_id atkbd_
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


