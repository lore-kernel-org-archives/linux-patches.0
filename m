Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436660;
	b=tGNCqSrSHkjuFrZ9NnhvF92JHnX7bSbOMQbmTboc/ZIl3M8MHNXZjkAUvbDLRAIVHcOO
	 N+EjBo38JGj2rmnhbzT0AoxjEzXNB7Qf+5+8C5mx15RFTu/xJpFoGdR3vC6UNtzKBmuYY
	 d45nmkfaX+49eL+yxmcGfvJoWAx5UgBhAViOzBYvHldHgFxmiWSOijvTWPHxonKbWhrBI
	 mubT3Sld9K385KWDR1p5JPuybQX+bLeLbhGHrS3PIYFqxbyX6mvNq0LX7lZZJb2CZsdDv
	 rGiYKwye1l87emxWZRckiFFJ82GzTf/XoVD+lnoSGsv81Flb15MkmpnBocmohNrK51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uFMDnhz+lzCBUk8WLvTE+Tde3/EW7BbWHeYmBCdMlnA=;
	b=IqrpkMJm/e1CmwDMRWxbexeBmqAZ2mBbRRfLh45zfZhipIbyZEGxEHKvbvJIyJwMlx9O
	 fIVsxpd0DP72hLn/l3YLyLaGhzqbXgWWasb5bQ8oTxyCA9qv7cj/SJRaz3PkZ5UcWVAqF
	 kNOufTqTYflGR0DcorO0VaFQONcboa7CDvqN0sRxcJ36Oz3W82Z5+DQkJXqdUd6SQyyA+
	 GqkxtJdOkOvasDydK6YUFLrf7Uypb9YnvEHE09/fvzkV1umPP3UzJNycRFy0NsYN96c5q
	 Lu29FZf5zCHb+Q6UxrJnNpjBX2fXWmoQS2DUEnf4S/URXUawiKH0xgwBv+/7boKrOTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aJKamNqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5750B606A31D;
	Wed, 16 Dec 2026 15:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aJKamNqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24DE1F00936;
	Wed, 16 Dec 2026 15:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436660;
	bh=uFMDnhz+lzCBUk8WLvTE+Tde3/EW7BbWHeYmBCdMlnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aJKamNqfvbn+EyucbLX1kvDLFjfNRRwnyhCUl2IGK6GeI+sJT66MusbqowyaOZ0Iy
	 n6L33UstPpTCQY6X6eAzZaPMOSWRKX8ML6qAdcgmz7HBlSUbf3SGVzazwdjiWw/Zd3
	 TWuIJAow/hk5xO2t9ymIzTb1NZhaMJQBWyWvhsWk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Abdurrahman Hussain <abdurrahman@nexthop.ai>,
	Guenter Roeck <linux@roeck-us.net>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 014/986] hwmon: (pmbus/core) honor vrm_version in pmbus_data2reg_vid()
Date: Wed, 16 Dec 2026 15:37:53 +0100
Message-ID: <20261216145329.736151429@linuxfoundation.org>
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

From: Abdurrahman Hussain <abdurrahman@nexthop.ai>

commit 828cd614e2af053ca5e1d6da767bbd8a1b5cabfb upstream.

pmbus_data2reg_vid() hardcoded the VR11 encoding regardless of the
vrm_version configured by the driver, while pmbus_reg2data_vid()
already switched on it. Any driver that selects a non-VR11 VID mode
and exposes a regulator (or hwmon vout setter) sent dangerously
wrong codes to PMBUS_VOUT_COMMAND -- e.g. an nvidia195mv part asked
for 200 mV got the VR11 clamp to 500 mV encoded as 0xB2, which the
chip interprets as 1080 mV.

Mirror pmbus_reg2data_vid() so writes round-trip with reads.

Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
Assisted-by: Claude:claude-opus-4-7 [Claude Code]
Link: https://lore.kernel.org/r/20260620-pmbus-data2reg-vid-v1-1-5518030432c4@nexthop.ai
Fixes: 068c227056b92 ("hwmon: (pmbus) Add support for VR12")
Fixes: d4977c083aeb2 ("hwmon: (pmbus) Add support for Intel VID protocol VR13")
Fixes: 9d72340b6ade9 ("hwmon: (pmbus/core) Add support for Intel IMVP9 and AMD 6.25mV modes")
Fixes: 969a4ec86ca5f ("hwmon: (pmbus/core) Add support for NVIDIA nvidia195mv mode")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ adapted to 6.18.y: omit the unsupported nvidia195mv encoding ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/pmbus_core.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index acab5fdf108e7..033742dce4740 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1090,9 +1090,24 @@ static u16 pmbus_data2reg_direct(struct pmbus_data *data,
 static u16 pmbus_data2reg_vid(struct pmbus_data *data,
 			      struct pmbus_sensor *sensor, s64 val)
 {
-	val = clamp_val(val, 500, 1600);
-
-	return 2 + DIV_ROUND_CLOSEST_ULL((1600LL - val) * 100LL, 625);
+	switch (data->info->vrm_version[sensor->page]) {
+	case vr12:
+		val = clamp_val(val, 250, 1520);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 250, 5);
+	case vr13:
+		val = clamp_val(val, 500, 3040);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 500, 10);
+	case imvp9:
+		val = clamp_val(val, 200, 2740);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 200, 10);
+	case amd625mv:
+		val = clamp_val(val, 200, 1550);
+		return DIV_ROUND_CLOSEST_ULL((1550LL - val) * 100LL, 625);
+	case vr11:
+	default:
+		val = clamp_val(val, 500, 1600);
+		return 2 + DIV_ROUND_CLOSEST_ULL((1600LL - val) * 100LL, 625);
+	}
 }
 
 static u16 pmbus_data2reg(struct pmbus_data *data,
-- 
2.53.0



