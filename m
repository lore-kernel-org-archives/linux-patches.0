Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443876;
	b=ku11lH31FP0WlYlxP/yXw24o/v/7WOZUJYNhJ/hhvGlVksr+f8ucOjhHSg5K/DiHkE6f
	 eo9pof1mo+Ibx/gjVZAMSqcB4IrLYf4XWMOHScSZlQXNf3GKQYivwf1s05oHR/fVJas4I
	 nLYkLHbT5idvuAlEJf9+PAFZ7Ik8S7dMkfgQiE/qKqFnJyuWi8UFxmSjzjup+2PMxC0ud
	 964eYYeeKgYYg1less2TVzyKizNc7GExw512WLB6zvZdLvwAUhZVoch6sq7Iie4lEDOrK
	 bS0y+NkamTkxrsRKEz8KCo2Z/2jyYrXlbz7r9g6MgMGq+DzgFdgdnu5zplIdkVo2feA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/mVt2E3qRWEg1ujCWRuASgRWqcQ9h2dCTNwgI5pREko=;
	b=rolnQugIFq4CWTaP3/WHHcNYpjhkMs5fP2ScvakJ5v/1C66ihyfSz/jUzBG9INIJaMjx
	 1OAo26NDbXkaZCA/oxsHka19BhLt9VDRc5u8VYW9lhGI5u7Wk90Iq8c027pdR3FeHzVtW
	 iIR4zkOCbbq+6PtnYnLJFIKJ+v5e+4Xb2ru4PL0LslraaV2x3p54CjXGU5wg5KaHt12q0
	 4Orv+4Z+3KcyuChGdjtSbwGaqGglvUcon1O4rxZUOzlgqifRjSIGju2F/Y+g+7DuxQtDJ
	 ygXVBUVDwQRKV0olagQf+GIVzlWMmbyKDa0xxp8tqvaC2DikuN2unZp1LQucvMqbWZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XhsITQ8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39591606A324;
	Wed, 16 Dec 2026 17:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XhsITQ8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86E5D1F00936;
	Wed, 16 Dec 2026 17:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443876;
	bh=/mVt2E3qRWEg1ujCWRuASgRWqcQ9h2dCTNwgI5pREko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XhsITQ8Vb2qjYEHIvnRIM1PjLMOAVi8d6f0tIoOXWEFk9blhDb/GBbKk86HRsFSFK
	 KQ5INh41Ze8yVTUjnfjD8OBzW2YQygTegosQUGOIcwlMu/VFwCkS2YZsuuTq0Hst58
	 9DrxImQm84fl8fFjS93Rqk9bJH3AcHOaPsCyOPYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Taylor <a.taylor.4086@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 543/631] Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)
Date: Wed, 16 Dec 2026 15:51:59 +0100
Message-ID: <20261216145308.631295387@linuxfoundation.org>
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
@@ -1975,6 +1975,14 @@ static const struct dmi_system_id atkbd_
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


