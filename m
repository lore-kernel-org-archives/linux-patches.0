Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915587;
	b=bmxkpVC0NHwYYxTagKaJ1C4S3wKi7OgcbgJ+BUWDth954x3dRKaW2uII/RTIBmWVeoPc
	 l9hjWJWtnpt9+j4YM5oWMZK3RemhcyOMn/BwcoWb+8MVslRgoDxPkAVLOfBTUDr3dr2n/
	 maLzwZvC82QgOe+bs+dMtDoaDPste73VmI5Op83rpmwZN8HkXwF1NayBbZA8hYGnbMfTv
	 AQ/KqLvnABzIYlQJJ2vTX1VEaAvsGfsdodoL0jyM32A1uNhpDCqWa4z7USvRV3B8AxxjZ
	 0v178YI/mGI8vhNhq7LkGNdtBkIwvt3K85qDze+oMKuzZLuhxNugFZLV373fwGM5SOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Se5lzRFsbQIs3otJP7PQllJnn0QLfP6OngPyAzsv0Ls=;
	b=PlOE59WRGt4lLzYb7iWqvQvjjKxN2E+5ETcl7JCLBWzU2tQbgynu+4lrVF4eR0JYzxLV
	 s97q7p15OlEll+s4Ek50Eb64ZzZWzZG48eMgveeqj02ouwSspEiSk/6TleedlR6CRQk3Q
	 STSSL/mLrqJ+Vag9twTWgtPVKmFXNC1TPO9QoXbJ+ToDOAD4Yqddy3V2EUcFDG8rDfAbq
	 /Pacg1FMESrW3C4FmU4kq6xrLFpBSw+o6eLvXDwS/xhhW+eAFjDW6r4Ro0jOiRE44/s7o
	 cR/5MvhyYg9jJVxqKFJ/sYyj+ZOZ/N+l9lKXsMf9yM25BY1xg3oeh7J6Pn//aXl/V6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUSPVbLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C72606A31D;
	Thu, 10 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUSPVbLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322231F0092B;
	Thu, 10 Dec 2026 15:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915586;
	bh=Se5lzRFsbQIs3otJP7PQllJnn0QLfP6OngPyAzsv0Ls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZUSPVbLm8IxdclVgr7U1s4KpKjNoTDkdAIr21p6VJMTRqi1Pndij0wKKCSg1yCKyx
	 emnB+8ZMemBIt6Y9ssj0vrTvJ7VBiffzibcqLfXfJdgva/RlSHMWqdFAQeo5wN8reH
	 dCV8/a8uYk3Ty6msIS6x2y/6dBKJqtC7PDt2kxK8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 086/502] hwmon: (nct6775) Fix target temp and tolerance for NCT6106/6116/6126
Date: Thu, 10 Dec 2026 14:33:54 +0100
Message-ID: <20261210134025.476770759@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit 73d857b33cdfaf35f8d3f833b36745d91c18db13 ]

In nct6775_probe(), the nct6106, nct6116, and nct6126 chip cases leave
target_temp_mask, tolerance_mask, and speed_tolerance_limit
zero-initialized.

As a result, reading pwm*_target_temp from sysfs always returns 0,
writing to pwm*_target_temp, pwm*_temp_tolerance,
pwm*_crit_temp_tolerance, or fan*_tolerance clamps user-supplied values
to 0, and pwm_update_registers() fails to clear existing tolerance bits
in REG_FAN_MODE when updating fan control modes.

Initialize target_temp_mask to 0xff, tolerance_mask to 0x07, and
speed_tolerance_limit to 63 for NCT6106, NCT6116, and NCT6126, matching
the hardware register layout shared with NCT5525 and NCT6776+.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-76f191d0-4c79-4982-887e-e5c9a2ed7136
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: dropped the NCT6126 hunk, NCT6126D support (437b3c2a4bdc) is not in this tree ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 62545e1867977..99798c6ccef02 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -3531,6 +3531,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
@@ -3607,6 +3610,9 @@ int nct6775_probe(struct device *dev, struct nct6775_data *data,
 
 		data->fan_from_reg = fan_from_reg13;
 		data->fan_from_reg_min = fan_from_reg13;
+		data->target_temp_mask = 0xff;
+		data->tolerance_mask = 0x07;
+		data->speed_tolerance_limit = 63;
 
 		data->temp_label = nct6776_temp_label;
 		data->temp_mask = NCT6776_TEMP_MASK;
-- 
2.53.0



