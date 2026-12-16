Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439551;
	b=C7GLZ/DWqPg+3bBB6+bHm0R4eWMs1ack4wcrGP6A3yM+XivRm7lXeBeJrKpUO/zMpiUD
	 iS13IczEYIjkJgnwvy+ri2fd/SdE5vk+9/XQqppcPSXl8hh/igCUI1JLuC14UNEO6ppJM
	 1dOPt5ENK7JWwynWos2h/KM+YwDUTmYfwC8u9BD6U1f0x2Ew3avQtDKUUb+HePrN+wQZt
	 cEmHS62s50IUQ6RzTG8UkSDDtE472TuufdEnEyihSV6cqioT7QdhTy8yLGTppqni6VA8b
	 tYOofHPHaz4sHs9ua6cs5Sxmag4RKnBqwKZ1+MKIAOebzHyX69YVIXhxMkUDGQxj4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cvPLhdwlRS8ERlbtDK6tJnNhasdbFgYzYMfZ8GRIiZ0=;
	b=Z3xcIWcfVtAC0IF87WBcwSfaLPpTny7zFw3c3CSFvCXok4agC/jMWoRdpuecKQqrWN9u
	 9DmSJ6l2q/W/XmDs6KmJvEyE21nbAUa5v87ngpHyc1sY5mBoLntXqkWxMZZDx0ojruLYl
	 si4Ek/Fe8FnbkNQ2p47WutyQeUln0Xunb/5HkenPxbDyozp4+4DPQKKHallgjv2Rqt/I5
	 LFSIrdld1Rk0zyiYxjR5NlGZVd02n5iVj+JJqhRtdHN3RMPiUlXK8JitilCRdch+A9+pp
	 LP8KdkKe4Uu6pErW2TlcpCnHjGBsvBmWvIW0+m4BKRRvoGhPgvAeI4kLaEG8r0ygrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MlVI8n4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58719606A31D;
	Wed, 16 Dec 2026 16:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MlVI8n4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA341F00936;
	Wed, 16 Dec 2026 16:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439551;
	bh=cvPLhdwlRS8ERlbtDK6tJnNhasdbFgYzYMfZ8GRIiZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MlVI8n4S1Fi9HLfDchdK7POpkiBiSnISHnFrkWmK9O95esGadZHBh7tnmDwFZrvZh
	 I081Gj7GoJP9C49HunCBbVpMx1RhB6ffoJHzLylG17OHa+EManR4lY+sVK5p2IxnNW
	 umTNloR/iBNgjtQvJv6yLiDpsni5DIQ9mImx6dZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Taylor <a.taylor.4086@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 737/986] Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)
Date: Wed, 16 Dec 2026 15:49:56 +0100
Message-ID: <20261216145346.581171921@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


