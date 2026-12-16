Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443873;
	b=rgMBSs0IKyaJYyx5LTKLd/Gw7zzIV98DzZmX9oH3KLOYgOYSL9nzmIJ1mJxLwFFKTyjB
	 aKXMYRJ7t5paq7W2hbhhoXdai6Tu46NXcGVFmuVt2Ae4UcJ91w70+beGgDZ92/Aj/OMea
	 OEtKoQEdXV6sTR//1ZLCLw6JoccZJkZvo4wNB0uwgTnaj8P1EZtIDwlX3ciaKp8TBZgm2
	 ZmaRmFg1rgJfskU9h32tose98odwvS7PbuTF7t0kBvzOeSgUD0c2JvYuzoHCYh/DXN/u8
	 2NmgjBfZctt1UTm5lsZMt5JBHxQDtP49ZXVAwIayv24utuHNxddrjpRLKPJGreFPwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U7LKwDlAHCwXhFNdROPHGJScKQox2oYdUYwPyayPp0s=;
	b=BrWQk5Jw0vwWLE2x+XOsoWFQ8GhrS+ax6aeMWnUbmcZ7LUWQi1GGHdQrxsY+oI3oKRMA
	 MxyPpSIZ2eN6Cpu9BMcclGXPSilzbqGFuTkJwflDpInz+q8NeALkr95NYi+LT200ostcF
	 p+qg7FDidflNppKiI/AEVyzp4fw7PzoI5fEs4S1jhbxcSAaQH5FnJe+rKHgDaMve1GBDt
	 TOIOixYbAEoo6qnsfpSS+PfDhTW7Lg6pLrLRBsVCps79PHKcenpsoyEjPzBhlbRpNNkx0
	 9WyISrG6aNXp4wqr1L1Lg98TDpfr/xwBZdPsU5dkjR+Ccdv2peZtVq/onvm9a+mPvSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WiSp9qJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F570606A33A;
	Wed, 16 Dec 2026 17:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WiSp9qJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E831F01562;
	Wed, 16 Dec 2026 17:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443873;
	bh=U7LKwDlAHCwXhFNdROPHGJScKQox2oYdUYwPyayPp0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WiSp9qJqFrrerlwGjDM1sem1SjGmqUvqVccMJQY8bAD/+Jh+Htt2VsDG4GlOW1D8q
	 YLVKA1D6WChZz9F1OvEmFqOp4id88BnA8Mk9txxU/V6eqlRB3iIMmNfBQhaIrm+9rP
	 T93cCkMX7gPdUKgmZpXFr2kYU3yNFKF44W5W9vcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Sousa <contato@igorsousa.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 542/631] Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)
Date: Wed, 16 Dec 2026 15:51:58 +0100
Message-ID: <20261216145308.604400515@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1983,6 +1983,14 @@ static const struct dmi_system_id atkbd_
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


