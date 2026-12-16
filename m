Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439997;
	b=lQk2g3E+/frFw3cgrOlE1KIUO+WgkcAPcj+GPbcOaLvMJ00yDsDr424KrPK52Gvpggp6
	 EO+NPgZ0SNXTlUiV2t/ZZrKNK7P1TNQ7Cis49pUwQwEF2zEMSh1Zapo2gY4BkTMuiPOod
	 G2qR6thlhYxTvang23ZEW4bWkKNlM6nUhunxmwfu6a/hQZ2I/YlpIfzfWo98X3sE7DDBB
	 HVzumCsUeb6NB9JGjxvbbnjDPf1uamFFA2ux6a1o8wGOkaXjmVhCF+pq5wRAkTE8ACmRJ
	 fIQVhafdYNmpQ1vWqoyTb1xcRe8LAgKj4ScIQfq+Vkco3lh1UyPgf48pLuqHnGexUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oDagO1IXTn8uGGsa2jOCxYEyNioev4nlZma+1d8zxwg=;
	b=VrH+yvn3fI1sUZLxVO7TgsLwJiIPEXjaKTI9IiFeQ+zd1qFjjk5vZRJU52sP6A0iQWI5
	 GUwjCs/EmPGwqM6X9cxody0hn2AuvFdDq+zslMigYtvFyAw2Y6DdFJNiNntegch1RQpUg
	 LIpyv0AFZWqxpvQITK++J7qQYeOHOg19VB+ldZ1yLEdleA/KhyjDwIsqixjsTipPw89Cy
	 d2RUzC+MLqkRU9Q8Cmo6/6moYHI67lVq/iD69yr5cAEvgbsP3sh6kok2H0xBUHQCXJGvk
	 cdQn8O2/ATkxe4OA7auA76rHZYCS75fuod/Jk6eLk3Nb7q7LFWUV+PnjqhGyiM4a9kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFBlpHEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD03D606A31D;
	Wed, 16 Dec 2026 16:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFBlpHEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C5EE1F00936;
	Wed, 16 Dec 2026 16:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439997;
	bh=oDagO1IXTn8uGGsa2jOCxYEyNioev4nlZma+1d8zxwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFBlpHEpBGUVtEoTlGt6K7hfASEF8fIaZ+XBq1aDftldg78IduWtlgOLSqPX7+mI5
	 LVCiRkd8LFJXOU/W4wEttgJ3x2RTj6/bcXkZ/77ILw37DsV/VPldpsUKoZHlGP7Z/O
	 1zx99WXC9qIGcoLyZGKHmTZG5AUcfkxkJxIdx4z0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 897/986] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Wed, 16 Dec 2026 15:52:36 +0100
Message-ID: <20261216145350.466552388@linuxfoundation.org>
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

From: "William A. Kennington III" <william@wkennington.com>

[ Upstream commit 11815f8f5b3200e209d495e796b0d600110bab53 ]

Per the MAX34451 datasheet, legacy MAX34451 parts return two ISO/IEC
8859-1 characters in MFR_REVISION (0x9b). On an NPCM730 BMC, both
MAX34451 devices (MFR_ID 0x4d, MFR_MODEL 0x59) return 0x3236.

Comparing rv >= MAX34451ETNA6_MFR_REV (0x0012) and rv >=
MAX34451ETNA8_MFR_REV (0x0014) without checking the upper byte
misidentifies these legacy chips as MAX34451ETNA8+. That switches
PSC_VOLTAGE_OUT from 1 mV/LSB to 8 mV/LSB, reporting every voltage
rail 8x too high, and exposes unsupported VIN channels reading -8 mV.

Require rv < 0x0100 before applying the ETNA6+/ETNA8+ quirks. Tested
on that hardware: the voltage rails read 1x again and the bogus VIN
channels disappear.

Fixes: 19932f844f3f ("hwmon: (pmbus/max34440) Fix support for max34451")
Fixes: 596f410c05b1 ("hwmon: (pmbus/max34440): add support for newer version of max34451")
Cc: stable@vger.kernel.org
Signed-off-by: William A. Kennington III <william@wkennington.com>
Link: https://patch.msgid.link/20261128025223.2680033-1-william@wkennington.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Omitted the redundant device ID check because the caller already restricts the helper to MAX34451 devices. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/pmbus/max34440.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -265,7 +265,14 @@ static int max34451_set_supported_funcs(
 	if (rv < 0)
 		return rv;
 
-	if (rv >= MAX34451ETNA6_MFR_REV) {
+	/*
+	 * Legacy MAX34451 parts report MFR_REVISION (0x9b) as two ISO/IEC
+	 * 8859-1 characters (e.g. 0x3236), whereas MAX34451ETNA6+ / ETNA8+
+	 * use single-byte binary revisions 0x0012 / 0x0014. Require a zero
+	 * upper byte so legacy parts keep 1 mV/LSB scaling and do not
+	 * expose unsupported VIN/IIN channels.
+	 */
+	if (rv >= MAX34451ETNA6_MFR_REV && rv < 0x0100) {
 		max34451_na6 = true;
 		data->info.format[PSC_VOLTAGE_IN] = direct;
 		data->info.format[PSC_CURRENT_IN] = direct;


