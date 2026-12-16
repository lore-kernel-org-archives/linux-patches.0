Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445493;
	b=zfHNCl0s+wvax7Ncl6Wepj9oKBdGoDZ9BWkhgTp1pnC3yz808uEx9a6Y+O7KfT2Az6Lt
	 LlMRjxHgUAY/XWm3MwVlQOH/oM196AUvElDzV01559TYOg0O8+GSkP5DAfwD3p7Eb0pvS
	 esHTVatz9pYppPI3OE3qJpZDw378jb/UYz6RZ9VUU9U+4e79CyLM6rILPq8xXu0URgas0
	 FoOynmFcwdVqyXpjr5w8VLs19UEZlfSl8tp+76xCrcWKB33mtPN9LhV5OSjrh/e8siqXR
	 1Nu0PVvvME6vRRyiSx3ZsBs38rTSGPhEsKHkai41otKFMigEBJ2N4VTL4xi6HvHAhuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n54HzgKtNqd0ubKprYob1BBp5CflUAsVR/Bu4eStrXk=;
	b=pCaWWS1xMp37XrVK2J72vfSYzzca8VjZUPJ2IqmcuG73MkDEJkYRdWvylj2yHuAQoKwY
	 zdiepoB2B1E8JwuBW0Fo360NY4WeXG8Qstyq/pc3B9CnzyzPQEjKnFiuKLQnEq/SBGLgv
	 MPDSaLep7g7RoizTDdk96gE4tqNFSgG2iwRFM/qptIJO77EKf4ZgMJ7g8GbGJ2nFBosIx
	 YOZCS/2EARyBlNPfcvDZwNz3HqTd6fZnYZDlBlj0hn7bLRAg8lpqcqC3YHsb9Jhc+b9ht
	 bFxhtcLbAcog4h5BCTzN2kI9QiN3yiRBYSZyQdRN7OYAdXPKdeYiRiGdzuazEw5uWlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fl/c1gLL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A87606A326;
	Wed, 16 Dec 2026 18:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fl/c1gLL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4458F1F0156B;
	Wed, 16 Dec 2026 18:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445492;
	bh=n54HzgKtNqd0ubKprYob1BBp5CflUAsVR/Bu4eStrXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fl/c1gLLlvX5X1BwU5uE3K6JYCY57h9T6mFy2L3hgU4wvUvB5ySAZqc4CVUhNojXD
	 GCMbhhO8Kk10kSyHq7iRJDR1P2a4eHw4e9ZQ3khUgTQ8seYBmUSfEe8bLQTpulYbhI
	 ZaS0n6Z90bqIzUxtorxP3+NzjrBGzjtJQXQVep0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Taylor <a.taylor.4086@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.1 479/540] Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)
Date: Wed, 16 Dec 2026 15:52:16 +0100
Message-ID: <20261216145259.476646313@linuxfoundation.org>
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
@@ -1955,6 +1955,14 @@ static const struct dmi_system_id atkbd_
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


