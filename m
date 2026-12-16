Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435354;
	b=U0Bd5s0me739kYbWfkiGeiefgW91eZzhc3a/V5Gw4/MC8voSXeNjx32lRlGzWgNN5+mW
	 /DR2d7ffde418whfKluH4uZFZwHkQwM+2QwHnReP0XY/yIBc5qfUWD2rrXXBNX92vyJvp
	 +FK/fDooIH6RBawB0vdv9O310mX7dze8FFerjrwQID6r+hrjJ3ICHvwCb0lkGLrLi2DVR
	 nNA6ONKwtv1vwXapXzrjeVcoftbJo3oUiJIKze/ASp+tHl5pvVFl4YN4UNB23Aii44T2c
	 7R4CW6xVzfSEshEkrMSoDi9H92JD6phen130+NP19AW+EfUd36wFVftZAtTiYO+raUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LPo0cu2QIZNUKuhUTcag/9o94ODUq7kEluLeg77vf3c=;
	b=HVOI1SYGF92tzU4jSZa6ekVJbfiD0HNN3km6iGQat8TGXfjn7N9ayWPxcqDCNIDZi91w
	 vZrUbvH8PYItsS08KyldwE6d5dU1PgyvTKf7Y13hMCdy7CHS3zMkrM3lkDH8fzGq04OdT
	 nXf9UEFYvZPfM/HDmLGKoMks/cGdGXL6SiMzu72VW0EOQ87ElgecwLKkDSRtiw+3Oniq3
	 MkWiImjd1z1dBVC8z8F6T/zGplPEpM1VrbPVxXtd3Y859miqr5V/B8u2wl7XmOtZVAQGU
	 kPygmJkKsX/WxPzrUqdSi7rk39tya6hXvffaZJehnuQb4aGC/MZhN9/Kdasiv4LdyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y41PPbmU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4169606A31D;
	Wed, 16 Dec 2026 15:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y41PPbmU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056D11F00936;
	Wed, 16 Dec 2026 15:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435354;
	bh=LPo0cu2QIZNUKuhUTcag/9o94ODUq7kEluLeg77vf3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y41PPbmUUMEQcqdOEK4F23k2ZHeFkEAiloHJZYD0oE82gonFw92FqM/Hgs7CjzZSE
	 5QzuTROaoXz5fI/Infz6C+axswxudtRJGF74rjlwqd7REy1vHY1aOXmFAbY42mYQ4H
	 BskbOtNIZRkUZB6Yzc0mxnU23qgIJNKmxaiMb3zo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jani Nikula <jani.nikula@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0671/1124] drm/i915/psr: Adjust Xiaomi Book Pro 14 2026 psr2 disable quirk
Date: Wed, 16 Dec 2026 15:46:52 +0100
Message-ID: <20261216145359.510824830@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

commit b03f2f48069e9a62176e82f732c5645b5e0ced9c upstream.

We want to apply psr2 disable quirk on  Xiaomi Book Pro 14 2026 with
differing device ID.

Fixes: 5e79af5db00b ("drm/i915/psr: Disable PSR2 on Xiaomi Book Pro 14 2026 as a quirk")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9575
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: <stable@vger.kernel.org> # v7.2+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261118110220.77370-1-jouni.hogander@intel.com
(cherry picked from commit 5bb277d94021fc6d19934a11d79333b996213fb1)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_quirks.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -270,6 +270,7 @@ static struct intel_quirk intel_quirks[]
 
 	/* Xiaomi Book Pro 14 2026 */
 	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
+	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
 };
 
 static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {


