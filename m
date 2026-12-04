Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379296;
	b=b8Akk0QfPmvHFtMm4PCUjK6HG8Z4QJ75oWZhv+5EF9Pa+H6YltGsfvi8pdMFtIXzcLPj
	 pn8tfeUCeN4aaxWVeR2Bmk4EVzgIjdoM9SYaUJyxG6CiiTDW+YlKZdJv9s+DuQDmrTQ88
	 5fjajAlrS2h5UUE7xlZ/fFaSLxhSRYPFpQcNeJRdFx3/PsOoPYU9ST8/HjYvbbA7SC8Cm
	 Mz+8iASY/0JeFb+cLbitKvAnWjAQ0exzI4/Jt4Bi+Au7fPAaLoHBmbvP+MV/rb3pNgMcY
	 6RPo/baN8I7jLe6a9fdKiGOadynxtldJjIDz8UGUhfFeqQEX7EAgXGkq4z2rTv7s+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S2pqijlW9fkC+LDCWhDcVG8xjFuUr1ma2lQt7Ecrb5c=;
	b=MNxVCuw0APGrrz/xSzD2bR4ZmF0Mk9bX1k6eS3wFTz6JJjmpZkT+Xb18x/o518IQrnsI
	 +HI21xry+rZhcuezALrGv24eM9pY6hKJUdywIwAVGkzam6b6pv4QsHSWX1uHns4ZzliXS
	 PQzgxxHQAK0iQ3+6GP9E887OYDKPJGsKIdmNEMNfByXaYmhhxKneg3p6J/XKDf7wtQBxh
	 PfJgkRMvBVOHn0PivDEQkPQXXq+52l9/zgIwQ9mRLEwl+f85ArHJZnDhlMbLEf5ymSjWK
	 TPGbQSXQ36a0DnuSbA82X7n66GJQL9Bb1OllFaFhPn2orpbT/D9E/3qqvP9Na73zlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VIxl6xLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6209C606A322;
	Fri,  4 Dec 2026 10:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VIxl6xLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F15A1F000C2;
	Fri,  4 Dec 2026 10:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379295;
	bh=S2pqijlW9fkC+LDCWhDcVG8xjFuUr1ma2lQt7Ecrb5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VIxl6xLdTWWAsRpL6JSWmN44HW4iRAgh1LQaXlX7r9UbAslFS0gnWjEw8OsNHD4D2
	 svRwv28NHm1RUE7kwH8MM96k/6NhOAYa3fFtwCv/MeGvgcXkRlr2J4oV+YnFyr8h1L
	 M4ayGEBNP3KglnMCCTF1R+RvL05tUgmIW0mJGmBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 023/742] hwmon: (nct6775) Handle dual use registers
Date: Fri,  4 Dec 2026 18:58:07 +0900
Message-ID: <20261204100635.675424181@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Anton Lundin <glance@ac2.se>

[ Upstream commit ca1abdd1a9b9ce51713a18c8905bf10579533c3b ]

The REG_TARGET register has different meaning, depending on if pwm is in
thermal_cruise or speed_cruise.

This means we can't assume it's always word sized, so we need to handle
it differently depending on which mode we're in.

The code already does this, but the register was configured as word
sized for the speed_cruise mode, which would do the wrong thing in
thermal_cruise mode.

Fixes: 6c009501ff20 ("hwmon: (nct6775) Add support for NCT6102D/6106D")
Fixes: 29c7cb485b32 ("hwmon: (nct6775) Integrate new model nct6116")
Fixes: 437b3c2a4bdc ("hwmon: (nct6775) Add support for NCT6126D")
Cc: stable@vger.kernel.org
Signed-off-by: Anton Lundin <glance@ac2.se>
Link: https://patch.msgid.link/20261109082511.851377-2-glance@ac2.se
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/nct6775-core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/nct6775-core.c b/drivers/hwmon/nct6775-core.c
index 759ea3d1286e3..9096be35448bb 100644
--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -1153,14 +1153,12 @@ bool nct6775_reg_is_word_sized(struct nct6775_data *data, u16 reg)
 	case nct6106:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  (reg >= 0x59 && reg < 0x69 && (reg & 1)) ||
-		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 ||
-		  reg == 0x111 || reg == 0x121 || reg == 0x131;
+		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4;
 	case nct6116:
 		return reg == 0x20 || reg == 0x22 || reg == 0x24 ||
 		  reg == 0x26 || reg == 0x28 || reg == 0x59 || reg == 0x5b ||
 		  reg == 0xe0 || reg == 0xe2 || reg == 0xe4 || reg == 0xe6 ||
-		  reg == 0xe8 || reg == 0x111 || reg == 0x121 || reg == 0x131 ||
-		  reg == 0x191 || reg == 0x1a1;
+		  reg == 0xe8;
 	case nct6775:
 		return (((reg & 0xff00) == 0x100 ||
 		    (reg & 0xff00) == 0x200) &&
-- 
2.53.0



